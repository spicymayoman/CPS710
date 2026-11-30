// Part II: BNF translated with the supplied bnftojj.sed.
// Separate call statements from non_call_stat to remove duplicate derivations.
// A shared value grammar removes overlapping expression/condition choices.
// Precedence levels and operator repetitions give left-to-right processing.
// Most choices use one token; start, statement, and value_atom use two.
// Type/context validation belongs to the later semantic-analysis stage.

