# Golden compare sample

This is a tiny standalone Flutter app with one golden test for comparing image
output across two macOS versions.

## Generate the golden

From this directory:

```bash
flutter test --update-goldens test/golden/sample_golden_test.dart
```

The generated image will be:

```text
test/golden/goldens/sample_golden_card.png
```

## Compare two machines

Run the command above on both macOS versions, then compare:

```bash
shasum -a 256 test/golden/goldens/sample_golden_card.png
```

If the hashes differ, you can also diff the files visually or compare them with:

```bash
git diff --no-index \
  /path/to/macos-old/sample_golden_card.png \
  /path/to/macos-new/sample_golden_card.png
```
# golden_compare_sample

A new Flutter project.
