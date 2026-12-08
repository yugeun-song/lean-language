# lean-language

Lean 4 learning examples for programming, proofs, mathlib, and metaprogramming.

- Use `README.md` for setup, source layout, and style and build commands.
- Keep Lean sources under `LeanLanguage/`. Place examples about Lean or its
  standard library in `LeanLanguage/<Topic>/` and examples about mathlib in
  `LeanLanguage/Mathlib/<Topic>/`. Lake discovers both through the library's glob.
- Scope named definitions and theorems to a `LeanLanguage` namespace. Use
  `example` for statements that other files do not need to reference. Keep
  executable `main` definitions in standalone files.
- Lean and Lake come from `lean-toolchain`. Keep the mathlib and formatter
  versions compatible with that toolchain. Track the Lake-generated
  `lake-manifest.json` and keep `.lake/` out of Git.
- Prefer small imports that show where a mathlib definition or tactic comes
  from. Fetch the relevant cached imports with `lake exe cache get <module>`.
- For Lean changes, run `lake build`, `lake lint`, and
  `lake exe lean-fmt format --check`. Run executable examples with
  `lake env lean --run <file>`.
