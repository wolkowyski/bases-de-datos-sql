"""Unit 4 solutions in relational algebra, step by step.

Each function follows the steps of docs/unidad-4-algebra-relacional.md, with the
names of the SQL schema.

Exercises 3 and 5 of unit 4 are exercises 1 and 2 of the SQL guide, so their
functions take the numbers of the guide: 1.x is the suppliers schema and 2.x the
flights schema. That way the tests compare both units on the same data.
"""
from __future__ import annotations

from .relacional import Relation

DB = dict[str, Relation]


# ------------------------------------------------------------------ suppliers
def ej1_01(db: DB) -> Relation:
    """pi_sname(Proveedores join (Catalog join sigma_color='roja'(Parts)))"""
    a = db["Parts"].select(lambda t: t.color == "roja")
    b = db["Catalog"].join(a)
    c = db["Proveedores"].join(b)
    return c.project("sname")


def ej1_02(db: DB) -> Relation:
    """pi_sid(Catalog join sigma_color='roja' or color='verde'(Parts))"""
    a = db["Parts"].select(lambda t: t.color in ("roja", "verde"))
    b = db["Catalog"].join(a)
    return b.project("sid")


def ej1_03(db: DB) -> Relation:
    """pi_sid(Catalog join sigma_color='roja'(Parts))
       union pi_sid(sigma_address='221 Packer Street'(Proveedores))"""
    a = db["Catalog"].join(db["Parts"].select(lambda t: t.color == "roja")).project("sid")
    b = db["Proveedores"].select(lambda t: t.address == "221 Packer Street").project("sid")
    return a | b


def ej1_04(db: DB) -> Relation:
    """pi_sid(Catalog join red parts) intersection pi_sid(Catalog join green parts)

    The projection goes before the intersection: a whole red row never equals a
    green one.
    """
    a = db["Parts"].select(lambda t: t.color == "roja")
    b = db["Parts"].select(lambda t: t.color == "verde")
    c = db["Catalog"].join(a).project("sid")
    d = db["Catalog"].join(b).project("sid")
    return c & d


def ej1_05(db: DB) -> Relation:
    """pi_sid,pid(Catalog) / pi_pid(Parts)"""
    a = db["Parts"].project("pid")
    b = db["Catalog"].project("sid", "pid")
    return b / a


def ej1_06(db: DB) -> Relation:
    """pi_sid,pid(Catalog) / pi_pid(sigma_color='roja'(Parts))"""
    a = db["Parts"].select(lambda t: t.color == "roja").project("pid")
    b = db["Catalog"].project("sid", "pid")
    return b / a


def ej1_07(db: DB) -> Relation:
    """pi_sid,pid(Catalog) / pi_pid(sigma_color='roja' or color='verde'(Parts))"""
    a = db["Parts"].select(lambda t: t.color in ("roja", "verde")).project("pid")
    b = db["Catalog"].project("sid", "pid")
    return b / a


def ej1_08(db: DB) -> Relation:
    """(pi_sid,pid(Catalog) / red parts) union (pi_sid,pid(Catalog) / green parts)"""
    catalog = db["Catalog"].project("sid", "pid")
    red = db["Parts"].select(lambda t: t.color == "roja").project("pid")
    green = db["Parts"].select(lambda t: t.color == "verde").project("pid")
    return (catalog / red) | (catalog / green)


def ej1_09(db: DB) -> Relation:
    """C1 <- rho(sid1, pid1, cost1)(Catalog); C2 <- rho(sid2, pid2, cost2)(Catalog)
    pi_sid1,sid2(C1 join_{pid1 = pid2 and cost1 > cost2} C2)"""
    c1 = db["Catalog"].rename("sid1", "pid1", "cost1")
    c2 = db["Catalog"].rename("sid2", "pid2", "cost2")
    a = c1.theta_join(c2, lambda t: t.pid1 == t.pid2 and t.cost1 > t.cost2)
    return a.project("sid1", "sid2")


def ej1_10(db: DB) -> Relation:
    """pi_pid1(C1 join_{pid1 = pid2 and sid1 <> sid2} C2)"""
    c1 = db["Catalog"].rename("sid1", "pid1", "cost1")
    c2 = db["Catalog"].rename("sid2", "pid2", "cost2")
    a = c1.theta_join(c2, lambda t: t.pid1 == t.pid2 and t.sid1 != t.sid2)
    return a.project("pid1")


def ej1_11(db: DB) -> Relation:
    """Relational algebra has no MAX, but "most expensive" is "not cheaper than
    another part of the same supplier":

    Y  <- pi_pid,cost(Catalog join sigma_sname='Yosemite Sham'(Proveedores))
    Y1 <- rho(pid1, cost1)(Y); Y2 <- rho(pid2, cost2)(Y)
    pi_pid(Y - pi_pid1,cost1(Y1 join_{cost1 < cost2} Y2))

    The difference is between (pid, cost) pairs: if two suppliers have that
    name, the same part can have two prices and only one of them is the highest.
    """
    ys = db["Proveedores"].select(lambda t: t.sname == "Yosemite Sham")
    y = db["Catalog"].join(ys).project("pid", "cost")
    y1 = y.rename("pid1", "cost1")
    y2 = y.rename("pid2", "cost2")
    cheaper = y1.theta_join(y2, lambda t: t.cost1 < t.cost2).project("pid1", "cost1")
    return (y - cheaper).project("pid")


def ej1_12(db: DB) -> Relation:
    """pi_pid,sid(sigma_cost<200(Catalog)) / pi_sid(Proveedores)"""
    a = db["Catalog"].select(lambda t: t.cost < 200).project("pid", "sid")
    b = db["Proveedores"].project("sid")
    return a / b


# ------------------------------------- exercise 4: what does each one compute?
def _under_100(db: DB, color: str) -> Relation:
    """sigma_color(Parts) join sigma_cost<100(Catalog) join Proveedores"""
    parts = db["Parts"].select(lambda t: t.color == color)
    catalog = db["Catalog"].select(lambda t: t.cost < 100)
    return parts.join(catalog).join(db["Proveedores"])


def ej4_a(db: DB) -> Relation:
    """pi_sname(pi_sid(red parts join under 100) join Proveedores)"""
    return _under_100(db, "roja").project("sid").join(db["Proveedores"]).project("sname")


def ej4_b(db: DB) -> Relation:
    """pi_sname(pi_sid(red parts join under 100 join Proveedores))

    It fails: after pi_sid there is no sname to project.
    """
    return _under_100(db, "roja").project("sid").project("sname")


def ej4_c(db: DB) -> Relation:
    """The intersection of the names."""
    return _under_100(db, "roja").project("sname") & _under_100(db, "verde").project("sname")


def ej4_d(db: DB) -> Relation:
    """The intersection of the sids."""
    return _under_100(db, "roja").project("sid") & _under_100(db, "verde").project("sid")


def ej4_e(db: DB) -> Relation:
    """The intersection of the pairs (sid, sname), and then their names."""
    red, green = (_under_100(db, color).project("sid", "sname") for color in ("roja", "verde"))
    return (red & green).project("sname")


# -------------------------------------------------------------------- flights
def _is_boeing(t) -> bool:
    # The expressions write aname = 'Boeing'. The sample data stores full model
    # names, so the condition checks the manufacturer prefix.
    return t.aname.startswith("Boeing")


def ej2_a(db: DB) -> Relation:
    """pi_eid(sigma_aname='Boeing'(Avion) join Certificados)"""
    a = db["Avión"].select(_is_boeing)
    b = a.join(db["Certificados"])
    return b.project("eid")


def ej2_b(db: DB) -> Relation:
    """pi_ename(sigma_aname='Boeing'(Avion) join Certificados join Empleados)"""
    a = db["Avión"].select(_is_boeing)
    b = a.join(db["Certificados"])
    return b.join(db["Empleados"]).project("ename")


def ej2_c(db: DB) -> Relation:
    """A <- sigma_from='Bonn' and to='Madras'(Vuelos)
    pi_aid(Avion join_{cruisingrange >= distance} A)"""
    a = db["Vuelos"].select(lambda t: t["from"] == "Bonn" and t["to"] == "Madras")
    b = db["Avión"].theta_join(a, lambda t: t.cruisingrange >= t.distance)
    return b.project("aid")


def ej2_d(db: DB) -> Relation:
    """The divisor has only the pilots: with an employee who earns over 100,000 and
    has no certification (Diego in the sample data) no flight would be left.

    A <- pi_eid(sigma_salary>100000(Empleados)) intersection pi_eid(Certificados)
    B <- Vuelos join_{distance <= cruisingrange} Avion
    D <- pi_flno,eid(B join Certificados)
    D / A
    """
    pilots = db["Certificados"].project("eid")
    a = db["Empleados"].select(lambda t: t.salary > 100000).project("eid") & pilots
    b = db["Vuelos"].theta_join(db["Avión"], lambda t: t.distance <= t.cruisingrange)
    c = b.join(db["Certificados"])
    d = c.project("flno", "eid")
    return d / a


def ej2_e(db: DB) -> Relation:
    """B <- pi_eid(Certificados join sigma_cruisingrange>3000(Avion))
    D <- pi_eid(Certificados join sigma_aname='Boeing'(Avion))
    pi_ename((B - D) join Empleados)"""
    a = db["Avión"].select(lambda t: t.cruisingrange > 3000)
    b = db["Certificados"].join(a).project("eid")
    c = db["Avión"].select(_is_boeing)
    d = db["Certificados"].join(c).project("eid")
    e = b - d
    return e.join(db["Empleados"]).project("ename")


def _earns_less_than_someone(emp: Relation) -> Relation:
    e1 = emp.project("eid", "salary").rename("eid1", "sal1")
    e2 = emp.project("eid", "salary").rename("eid2", "sal2")
    return e1.theta_join(e2, lambda t: t.sal1 < t.sal2).project("eid1")


def ej2_f(db: DB) -> Relation:
    """pi_eid(Empleados) - pi_eid1(E1 join_{sal1 < sal2} E2)"""
    emp = db["Empleados"]
    return emp.project("eid") - _earns_less_than_someone(emp)


def ej2_g(db: DB) -> Relation:
    """Max <- the employees of 2.f
    B <- Empleados - (Empleados join Max)
    pi_eid(B) - pi_eid1(B1 join_{sal1 < sal2} B2)"""
    emp = db["Empleados"]
    top = emp.project("eid") - _earns_less_than_someone(emp)
    b = emp - emp.join(top)
    return b.project("eid") - _earns_less_than_someone(b)


def at_least(pairs: Relation, n: int) -> Relation:
    """From pairs (who, what), those who appear with n different values or more.

    It takes n copies joined on the same who, with what in increasing order so
    that each combination comes out once. The number n is fixed in the expression:
    the algebra cannot compare against a count that depends on the data.
    """
    r = pairs.rename("who1", "what1")
    for k in range(2, n + 1):
        r = r.theta_join(pairs.rename(f"who{k}", f"what{k}"),
                         lambda t, k=k: t[f"who{k}"] == t[f"who{k-1}"] and t[f"what{k}"] > t[f"what{k-1}"])
    return r.project("who1").rename(pairs.attributes[0])


def ej2_i(db: DB) -> Relation:
    """at_least(Certificados, 3) - at_least(Certificados, 4)"""
    return at_least(db["Certificados"], 3) - at_least(db["Certificados"], 4)


SOLUTIONS = {
    "proveedores/01": ej1_01, "proveedores/02": ej1_02, "proveedores/03": ej1_03,
    "proveedores/04": ej1_04, "proveedores/05": ej1_05, "proveedores/06": ej1_06,
    "proveedores/07": ej1_07, "proveedores/08": ej1_08, "proveedores/09": ej1_09,
    "proveedores/10": ej1_10, "proveedores/11": ej1_11, "proveedores/12": ej1_12,
    "vuelos/a": ej2_a, "vuelos/b": ej2_b, "vuelos/c": ej2_c, "vuelos/d": ej2_d,
    "vuelos/e": ej2_e, "vuelos/f": ej2_f, "vuelos/g": ej2_g, "vuelos/i": ej2_i,
}
