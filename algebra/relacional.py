"""A small relational algebra evaluator.

Relations are sets of tuples with named attributes, exactly as in the theory:
there are no duplicates and the order of the tuples does not matter. Every
operator returns a new relation, so expressions compose the same way they are
written on paper.

    sigma   -> Relation.select       pi    -> Relation.project
    rho     -> Relation.rename       x     -> Relation.product
    join    -> Relation.join         theta -> Relation.theta_join
    union   -> |                     intersection -> &
    minus   -> -                     division     -> /
"""
from __future__ import annotations

from typing import Callable, Iterable, Mapping


class Row(Mapping):
    """Read-only view of one tuple: row["sid"] or row.sid."""

    __slots__ = ("_values",)

    def __init__(self, attributes: tuple[str, ...], values: tuple):
        object.__setattr__(self, "_values", dict(zip(attributes, values)))

    def __getitem__(self, name):
        return self._values[name]

    def __getattr__(self, name):
        try:
            return self._values[name]
        except KeyError:
            raise AttributeError(name) from None

    def __iter__(self):
        return iter(self._values)

    def __len__(self):
        return len(self._values)


class Relation:
    def __init__(self, attributes: Iterable[str], rows: Iterable[tuple] = ()):
        self.attributes = tuple(attributes)
        if len(set(self.attributes)) != len(self.attributes):
            raise ValueError(f"repeated attribute in {self.attributes}")
        self.rows = frozenset(tuple(r) for r in rows)
        for r in self.rows:
            if len(r) != len(self.attributes):
                raise ValueError(f"tuple {r} does not match {self.attributes}")

    # --------------------------------------------------------------- unary ops
    def select(self, predicate: Callable[[Row], bool]) -> Relation:
        """sigma: keeps the tuples that satisfy the predicate."""
        return Relation(self.attributes,
                        (r for r in self.rows if predicate(Row(self.attributes, r))))

    def project(self, *attributes: str) -> Relation:
        """pi: keeps only the given attributes (duplicates disappear)."""
        missing = set(attributes) - set(self.attributes)
        if missing:
            raise ValueError(f"cannot project {sorted(missing)} from {self.attributes}")
        idx = [self.attributes.index(a) for a in attributes]
        return Relation(attributes, (tuple(r[i] for i in idx) for r in self.rows))

    def rename(self, *new_names: str, **mapping: str) -> Relation:
        """rho: renames every attribute by position, or some of them by name."""
        if new_names and mapping:
            raise ValueError("rename by position or by name, not both")
        if new_names:
            if len(new_names) != len(self.attributes):
                raise ValueError("rename by position needs one name per attribute")
            names = new_names
        else:
            names = tuple(mapping.get(a, a) for a in self.attributes)
        return Relation(names, self.rows)

    # -------------------------------------------------------------- binary ops
    def product(self, other: Relation) -> Relation:
        """x: every tuple of self combined with every tuple of other."""
        clash = set(self.attributes) & set(other.attributes)
        if clash:
            raise ValueError(f"rename {sorted(clash)} before the cartesian product")
        return Relation(self.attributes + other.attributes,
                        (a + b for a in self.rows for b in other.rows))

    def theta_join(self, other: Relation, predicate: Callable[[Row], bool]) -> Relation:
        """Conditional join: a product followed by a selection."""
        return self.product(other).select(predicate)

    def join(self, other: Relation) -> Relation:
        """Natural join on every attribute with the same name."""
        common = [a for a in self.attributes if a in other.attributes]
        rest = [a for a in other.attributes if a not in common]
        i_self = [self.attributes.index(a) for a in common]
        i_other = [other.attributes.index(a) for a in common]
        i_rest = [other.attributes.index(a) for a in rest]
        rows = (
            a + tuple(b[i] for i in i_rest)
            for a in self.rows
            for b in other.rows
            if all(a[i] == b[j] for i, j in zip(i_self, i_other))
        )
        return Relation(self.attributes + tuple(rest), rows)

    def _check_compatible(self, other: Relation, op: str):
        if len(self.attributes) != len(other.attributes):
            raise ValueError(f"{op} needs union-compatible relations: "
                             f"{self.attributes} vs {other.attributes}")

    def __or__(self, other: Relation) -> Relation:
        self._check_compatible(other, "union")
        return Relation(self.attributes, self.rows | other.rows)

    def __and__(self, other: Relation) -> Relation:
        self._check_compatible(other, "intersection")
        return Relation(self.attributes, self.rows & other.rows)

    def __sub__(self, other: Relation) -> Relation:
        self._check_compatible(other, "difference")
        return Relation(self.attributes, self.rows - other.rows)

    def __truediv__(self, other: Relation) -> Relation:
        """Division: the values of the remaining attributes that appear
        together with every tuple of other.

        R(A, B) / S(B) = pi_A(R) - pi_A((pi_A(R) x S) - R)
        """
        if not set(other.attributes) < set(self.attributes):
            raise ValueError(f"cannot divide {self.attributes} by {other.attributes}")
        keep = tuple(a for a in self.attributes if a not in other.attributes)
        candidates = self.project(*keep)
        needed = candidates.product(other).project(*self.attributes)
        missing = (needed - self).project(*keep)
        return candidates - missing

    # ------------------------------------------------------------------ helpers
    def __eq__(self, other):
        return (isinstance(other, Relation)
                and self.attributes == other.attributes
                and self.rows == other.rows)

    def __hash__(self):
        return hash((self.attributes, self.rows))

    def __len__(self):
        return len(self.rows)

    def __repr__(self):
        return f"Relation({self.attributes}, {sorted(self.rows, key=repr)})"


def from_tables(tables: Mapping[str, tuple[tuple[str, ...], list[tuple]]]) -> dict[str, Relation]:
    """Builds one relation per table from {name: (columns, rows)}."""
    return {name: Relation(cols, rows) for name, (cols, rows) in tables.items()}
