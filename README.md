# Homebrew Tap for normalizer

This tap publishes the `normalizer` command-line tool from
[`mikakoivisto/normalizer`](https://github.com/mikakoivisto/normalizer).

## Install

Once the first tagged release has been published and the formula workflow has
completed:

```sh
brew tap mikakoivisto/normalizer
brew install normalizer
```

You can also install it without adding the tap permanently:

```sh
brew install mikakoivisto/normalizer/normalizer
```

## Publishing a release

1. Publish a signed/tagged release of `normalizer` (for example, `v0.1.0`).
2. In this repository, run the **Publish Formula** GitHub Actions workflow and
   enter that tag.
3. The workflow downloads the exact GitHub source archive, computes its
   SHA-256 checksum, renders `Formula/normalizer.rb`, verifies its Ruby syntax,
   and commits the formula to this tap.

The tag must be immutable after publishing: changing a tag changes the source
archive and invalidates the formula checksum.

The first formula is deliberately not committed before a real release exists.
Homebrew requires an exact archive checksum, so a placeholder formula would be
misleading and unusable.
