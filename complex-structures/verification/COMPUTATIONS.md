# Computation and reproduction record

**CX v1.0.0** · [Inventory](CLAIMS.md) · [Hashes](../SHA256SUMS) · [Release record](RELEASE.md)

## K01 · Mathematical computations

There are none required. The proof uses no numerical approximation, case search, experimental classification, program-generated certificate or formal axiom. The parameterized constructions and all inequalities are given in the paper. Their verification is in C01–C21 and F01–F09. In particular the countable tests in §§4–6 define Borel sets. They are not asserted to be terminating decision algorithms for arbitrary real inputs.

## K02 · Build

Use a checkout of tag `complex-structures-v1.0.0`. Run the commands below from the `complex-structures` directory. Python 3.10 or newer suffices for the two scripts. They use the standard library. The build requires a local pdfLaTeX installation and the packages listed in the [TeX source](../manuscript/complex-structures.tex).

```sh
python scripts/build.py --check
```

The only manuscript input is `manuscript/complex-structures.tex`, SHA-256 `cba268e180cff70f2fad956e07c347e067028fa3cec1cfef60759be0cff9fd4e`. The [build program](../scripts/build.py) copies that file to a fresh temporary directory for each invocation. It runs pdfLaTeX with shell escape off, noninteractive error reporting, a fixed time environment, and automatic package installation disabled on MiKTeX. The TeX file suppresses automatic time, path and trailer identifiers. Each invocation stops when the auxiliary and bookmark files stabilize and the engine no longer requests a rerun. There is a hard limit of five passes. A nonzero engine exit, an unresolved reference, missing character, final package or LaTeX warning, or an overfull box fails the build. The distributed PDF is read only for the final comparison in `--check` mode.

The release environment was Windows x64 with CPython 3.12.14 and MiKTeX 25.3. The engine log identifies pdfTeX 3.141592653-2.6-1.40.27, pdfLaTeX format 2025.3.30 and LaTeX2e 2024-11-01 patch level 2. Packages included amsart 2.20.6, lmodern 1.6.1, amssymb 3.01, geometry 5.9, microtype 3.2a and hyperref 7.01l. The final build and fresh replay each took three passes. Replay output was

```text
Python 3.12.14
MiKTeX-pdfTeX 4.21 (MiKTeX 25.3)
Stable after 3 passes
SHA256 cff09494c640537144c4c1a1006615473fe8ee06fa141a046cb582aebde6a482
PDF matches the release byte for byte
```

With other fonts, engines or package versions, byte identity can fail even for equivalent typography. To generate a separate reading copy and keep the final build log, use

```sh
python scripts/build.py --output ../complex-structures-local.pdf --log ../complex-structures-local.log
```

## K03 · Release integrity

```sh
python scripts/verify.py --self-test
```

The [verifier](../scripts/verify.py) reads the twelve declared files and the manifest. It recreates the exact SHA-256 lines in sorted relative path order, with two spaces after each digest and LF line endings. The manifest omits itself and is bound by the Git commit. The script checks the declared files, simple inline local Markdown links, manuscript labels and citations, the title and byline policy, inventory entry names and the manuscript hashes in the release record. It does not scan arbitrary extra files or resolve external URLs. Publication checks the actual Git file list separately.

The seven negative controls run on copies in memory. The first changes a TeX byte without updating the checksum. For each remaining test, the verifier regenerates the in-memory checksums before testing the damaged input. It inserts a TeX author command, adds a PDF author, introduces an unresolved reference or an unknown citation, breaks a Markdown link, and removes the first claim identifier, one mutation at a time. Each test must fail for the anticipated reason. Expected successful output follows.

```text
Verified 12 hashes, local references and document identifiers
Rejected 7 deliberately damaged inputs in memory
These checks concern the artifacts only.
```

The tests measure detection of these specific faults. The header and metadata checks are tailored to this PDF serialization. They are not a general renderer or a proof checker.

## K04 · Human-readable output

Rendered all eleven pages with Poppler `pdftoppm` 26.11.0. Inspected the title and byline area, displayed equations, breaks, headings, citations and bibliography. Read the delivered PDF with pypdf 6.21.4 in strict mode. It contains 405123 bytes, eleven letter-size pages, an empty author field, the manuscript title, twenty embedded font resources by distinct font name and the five bibliography links. No unresolved reference markers, author attribution or private file paths were found. A comparable visual check can be made using

```sh
pdftoppm -png -r 110 manuscript/complex-structures.pdf ../cx-page
pdfinfo manuscript/complex-structures.pdf
```

Image previews, input literature and build intermediates are excluded. Git and checksum utilities establish the identity of the inspected files. None of these software checks is a premise of the mathematical argument.
