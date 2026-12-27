"""The practice schemas in relational algebra (docs/practica.md).

Every exercise that relational algebra can express is here. The missing ones need
a sum, an average or the largest count, which it does not have.
"""
from __future__ import annotations

from functools import reduce

from .relacional import Relation
from .unidad4 import DB, at_least

THIS_YEAR = 2019  # the year of the questions about the football league


# ------------------------------------------------------------------- football
def ej6_01(db: DB) -> Relation:
    """A <- sigma_temporadas is null and 2019 - desde > 5(Dirigio)
    pi_nombre,telefono(Entrenador join A)"""
    a = db["Dirigio"].select(lambda t: t.temporadas is None and THIS_YEAR - t.añoDesde > 5)
    return db["Entrenador"].join(a).project("nombre", "telefono")


def ej6_02(db: DB) -> Relation:
    """A <- pi_noEquipo(sigma_nombre='Deportivo Cali'(Equipo))
    B <- sigma_temporadas>4 or (temporadas is null and 2019 - desde > 4)(JugoEn)
    pi_nombre(Jugador join pi_noJugador(A join B))"""
    a = db["Equipo"].select(lambda t: t.nombre == "Deportivo Cali").project("noEquipo")
    b = db["JugoEn"].select(lambda t: (THIS_YEAR - t.añoDesde if t.temporadas is None else t.temporadas) > 4)
    return db["Jugador"].join(a.join(b).project("noJugador")).project("nombre")


def ej6_03(db: DB) -> Relation:
    """A <- pi_noEquipo(sigma_ciudad='Bogotá'(Equipo))
    B <- pi_nombre(A join Dirigio); C <- pi_noEquipo(B join Dirigio)
    pi_nombre(Jugador join pi_noJugador(C join JugoEn))"""
    a = db["Equipo"].select(lambda t: t.ciudad == "Bogotá").project("noEquipo")
    b = a.join(db["Dirigio"]).project("nombre")
    c = b.join(db["Dirigio"]).project("noEquipo")
    return db["Jugador"].join(c.join(db["JugoEn"]).project("noJugador")).project("nombre")


def ej6_04(db: DB) -> Relation:
    """J1 <- rho(j1, edad1)(pi_noJugador,edad(Jugador)); J2, the same with a 2
    M <- pi_noJugador(Jugador) - pi_j1(J1 join_{edad1 < edad2} J2)
    A <- pi_noEquipo(M join sigma_temporadas is null(JugoEn))
    pi_nombre(A join Dirigio)"""
    ages = db["Jugador"].project("noJugador", "edad")
    younger = ages.rename("j1", "edad1").theta_join(ages.rename("j2", "edad2"), lambda t: t.edad1 < t.edad2)
    oldest = ages.project("noJugador") - younger.project("j1")
    a = oldest.join(db["JugoEn"].select(lambda t: t.temporadas is None)).project("noEquipo")
    return a.join(db["Dirigio"]).project("nombre")


def ej6_05(db: DB) -> Relation:
    """More than five is at least six: six copies of pi_noJugador,noEquipo(JugoEn)."""
    six = at_least(db["JugoEn"].project("noJugador", "noEquipo"), 6)
    return db["Jugador"].join(six).project("nombre")


def ej6_06(db: DB) -> Relation:
    """A <- pi_noJugador(JugoEn join pi_noEquipo(sigma_nombre='América'(Equipo)))
    pi_nombre(Jugador join (pi_noJugador(Jugador) - A))"""
    america = db["Equipo"].select(lambda t: t.nombre == "América").project("noEquipo")
    a = db["JugoEn"].join(america).project("noJugador")
    return db["Jugador"].join(db["Jugador"].project("noJugador") - a).project("nombre")


def ej6_07(db: DB) -> Relation:
    """E <- pi_noEquipo(Equipo)
    pi_nombre(Jugador join (pi_noJugador,noEquipo(JugoEn) / E)) union (pi_nombre,noEquipo(Dirigio) / E)"""
    teams = db["Equipo"].project("noEquipo")
    players = db["JugoEn"].project("noJugador", "noEquipo") / teams
    return db["Jugador"].join(players).project("nombre") | (db["Dirigio"].project("nombre", "noEquipo") / teams)


def ej6_09(db: DB) -> Relation:
    """pi_nombre,noEquipo(Dirigio) / pi_noEquipo(sigma_ciudad='Costa Sur'(Equipo))"""
    south = db["Equipo"].select(lambda t: t.ciudad == "Costa Sur").project("noEquipo")
    return db["Dirigio"].project("nombre", "noEquipo") / south


# ------------------------------------------------------------------- invoices
def ej7_01(db: DB) -> Relation:
    """A <- sigma_iva=11 and fecha in 2020(Facturas)
    pi_nombre(Clientes join pi_codcli(A))"""
    a = db["Facturas"].select(lambda t: t.iva == 11 and "2020-01-01" <= t.fecha <= "2020-12-31")
    return db["Clientes"].join(a.project("codcli")).project("nombre")


def ej7_02(db: DB) -> Relation:
    """A <- pi_codpue(Vendedores) intersection pi_codpue(Clientes)
    pi_codpue,nombre(Pueblos join A)"""
    a = db["Vendedores"].project("codpue") & db["Clientes"].project("codpue")
    return db["Pueblos"].join(a).project("codpue", "nombre")


def ej7_03(db: DB) -> Relation:
    """Ten copies of the pairs (article, invoice) of July 2020."""
    july = db["Facturas"].select(lambda t: "2020-07-01" <= t.fecha <= "2020-07-31").project("codfac")
    pairs = db["Lineas_fac"].project("codart", "codfac").join(july)
    return db["Articulos"].join(at_least(pairs, 10)).project("codart", "descrip")


def ej7_04(db: DB) -> Relation:
    """M_k <- pi_codven(sigma_fecha in the month k of 2019(Facturas)), k = 1..12
    pi_nombre(Vendedores join (M_1 intersection ... intersection M_12))"""
    months = [db["Facturas"].select(lambda t, k=k: t.fecha[:7] == f"2019-{k:02}").project("codven")
              for k in range(1, 13)]
    return db["Vendedores"].join(reduce(Relation.__and__, months)).project("nombre")


def ej7_08(db: DB) -> Relation:
    """P <- pi_codpro(sigma_nombre='Corrientes' or nombre='Chaco'(Provincias))
    S <- pi_codpue(P join pi_codpue,codpro(Pueblos))
    J <- rho(codven, codpue)(pi_codjefe,codpue(Vendedores)) / S
    pi_nombre(Vendedores join J)"""
    provinces = db["Provincias"].select(lambda t: t.nombre in ("Corrientes", "Chaco")).project("codpro")
    towns = provinces.join(db["Pueblos"].project("codpue", "codpro")).project("codpue")
    bosses = db["Vendedores"].project("codjefe", "codpue").rename("codven", "codpue") / towns
    return db["Vendedores"].join(bosses).project("nombre")


# ------------------------------------------------------------ human resources
def _worked_in(db: DB, name: str) -> Relation:
    department = db["Departamentos"].select(lambda t: t.dnombre == name).project("idd")
    return db["TrabajanEn"].join(department).project("ide")


def ej8_a(db: DB) -> Relation:
    """A <- pi_ide(TrabajanEn join sigma_dnombre='I+D'(Departamentos)); B, the same with the other one
    pi_enombre,salario(Empleados join (A intersection B))"""
    both = _worked_in(db, "I+D") & _worked_in(db, "Innovación Productiva")
    return db["Empleados"].join(both).project("enombre", "salario")


def _only_large_budgets(db: DB) -> Relation:
    managed = db["Departamentos"].select(lambda t: t.idadm is not None)
    return managed.project("idadm") - managed.select(lambda t: t.presupuesto <= 10_000_000).project("idadm")


def ej8_b(db: DB) -> Relation:
    """D <- sigma_idadm is not null(Departamentos)
    pi_idadm(D) - pi_idadm(sigma_presupuesto<=10000000(D))"""
    return _only_large_budgets(db)


def ej8_e(db: DB) -> Relation:
    """pi_enombre,salario(Empleados join (pi_ide,idd(TrabajanEn) / pi_idd(Departamentos)))"""
    everywhere = db["TrabajanEn"].project("ide", "idd") / db["Departamentos"].project("idd")
    return db["Empleados"].join(everywhere).project("enombre", "salario")


def ej8_f(db: DB) -> Relation:
    """B <- the result of 8.b; C <- pi_idadm(sigma_presupuesto<15000000(Departamentos))
    pi_enombre(Empleados join rho(ide)(B intersection C))"""
    c = db["Departamentos"].select(lambda t: t.presupuesto < 15_000_000).project("idadm")
    return db["Empleados"].join((_only_large_budgets(db) & c).rename("ide")).project("enombre")


def ej8_g(db: DB) -> Relation:
    """A <- sigma_dnombre='Ventas'(Departamentos)
    B <- sigma_desde in the first half of 2020(TrabajanEn)
    pi_enombre(Empleados join pi_ide(B join pi_idd(A)))"""
    sales = db["Departamentos"].select(lambda t: t.dnombre == "Ventas").project("idd")
    b = db["TrabajanEn"].select(lambda t: "2020-01-01" <= t.desde <= "2020-06-30")
    return db["Empleados"].join(b.join(sales).project("ide")).project("enombre")


SOLUTIONS = {
    "futbol/01": ej6_01, "futbol/02": ej6_02, "futbol/03": ej6_03, "futbol/04": ej6_04, "futbol/05": ej6_05,
    "futbol/06": ej6_06, "futbol/07": ej6_07, "futbol/09": ej6_09,
    "facturacion/01": ej7_01, "facturacion/02": ej7_02, "facturacion/03": ej7_03, "facturacion/04": ej7_04,
    "facturacion/08": ej7_08,
    "rrhh/a": ej8_a, "rrhh/b": ej8_b, "rrhh/e": ej8_e, "rrhh/f": ej8_f, "rrhh/g": ej8_g,
}
