# Reproduction

From this project's directory:

```sh
sha256sum -c SHA256SUMS
bash formal/check.sh
python3 verification/check_samples.py | diff verification/samples_output.txt -
```

The Lean check needs elan and Lean 4.36.0. The Python script uses the standard library and comes from the original collection. It tests finite calculations from the full volume, including papers not reproduced here, and does not test the arithmetic theorems.

The six threshold papers were rebuilt from their TeX with pdfLaTeX without warnings. The extracted text agrees with the PDFs here. The four cited papers were not rebuilt.
