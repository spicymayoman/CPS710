# VNM compiler project

JavaCC/JJTree coursework for the VNM language, organized by compiler stage.

| Folder | Stage |
| --- | --- |
| `parts/part1` | Scanner and token values |
| `parts/part2` | Grammar and parser |
| `parts/part3` | Abstract syntax tree construction |
| `parts/part4` | Visitor-based evaluation |

The evaluator's scope is literals, printing, integer arithmetic, Boolean
operations, numeric comparisons, and `if`/`elif`/`else` statements.

Part III uses a small `DisplayNode` subclass inside `VNM.jjt` to preserve the
handout's comparator classes and print-list nodes while producing the supplied
test display format. Part IV evaluates the actual nodes and comparator IDs.

Validation: all 27 supplied test groups passed on Windows (8, 7, 7, and 5 by
part). Part IV also rebuilt and passed all five supplied groups on moon; its
uploaded sources and two-file submission archive matched the local SHA-256
checksums.

## Build and test on Windows

Use JDK 8, JavaCC 7.0.9, PowerShell, and GNU `diff` from Git for Windows.
The project uses the same JavaCC version as the course server.

```powershell
./scripts/BuildAndTest.ps1 -Part 4 -JdkHome 'C:\path\to\jdk8' -JavaCCJar 'C:\path\to\javacc-7.0.9.jar'
```

Use `-Part all` to build and test all four stages. When local dependencies are
placed under `.tools/jdk8/` and `.tools/javacc-7.0.9.jar`, those tool paths are
detected automatically. The Windows runner reads the test groups from each
supplied `runtests` script and compares actual output with the unchanged expected
files using `diff -b`.

## Build and test on the course server

In an individual part's folder, with JavaCC/JJTree on `PATH`:

```sh
make -B
./runtests
```

The supplied makefiles and test files are preserved. Generated parser/AST Java
files, class files, test output, local tools, submission archives, and private
process notes are excluded from version control.

## Submission files

Part I: `VNM.jj`, `Token.java`, `NumberToken.java`, `StringToken.java`,
`IdNumToken.java`, `IdBoolToken.java`, `IdVecToken.java`, `IdMatToken.java`.

Part II: `VNM.jj`, `grammarVNM.txt`.

Part III: `VNM.jjt`.

Part IV: `VNM.jjt`, `VNMEval.java`.

The GitHub project and its build scripts are separate from these submission
archives. Do not include generated JavaCC/JJTree files in the archives.
