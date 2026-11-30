set -e
sed -f bnftojj.sed < grammarVNM.txt > grammarCC.out
awk '
/^void / { in_atom = ($2 == "value_atom()") }
in_atom { sub(/fn_call/, "LOOKAHEAD(2) fn_call") }
{ print }
' grammarCC.out | sed -e 's/(non_call_stat()/(LOOKAHEAD(2) non_call_stat()/' -e 's/{ non_call_stat()/{ LOOKAHEAD(2) non_call_stat()/' > parser_plain.out
cat VNM.scanner.jj grammar_notes.inc parser_plain.out > VNM.jj
make
