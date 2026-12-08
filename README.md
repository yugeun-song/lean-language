# lean-language

Runnable examples for learning Lean 4 as a programming language and using it for
proofs, mathematics, and metaprogramming.

## Quick start

Install [Elan](https://lean-lang.org/install/manual/) and run these commands from
the repository root. Elan selects Lean and Lake from the pinned toolchain.

```sh
lake exe cache get Mathlib.Tactic.Ring
lake build
lake env lean --run LeanLanguage/Programming/HelloWorld.lean
```

Open the repository root in Neovim with [lean.nvim](https://github.com/Julian/lean.nvim),
or in VS Code with the recommended Lean 4 extension. Move the cursor into a
proof to see the current goal in the Infoview.

```sh
lake env lean LeanLanguage/Programming/Functions.lean
lake build +LeanLanguage.Mathlib.Algebra.PolynomialIdentities
```

The first command checks one file and displays its `#check` and `#eval` output.
The second command builds one module and its imports.

## Study topics

| Path                                                | What to try                                                                                 |
| --------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| [`Programming/`](LeanLanguage/Programming/)         | Define and evaluate functions, pattern-match on an inductive type, and run an `IO` program. |
| [`Proofs/`](LeanLanguage/Proofs/)                   | Prove a property of a recursive function with induction and simplification.                 |
| [`Mathlib/`](LeanLanguage/Mathlib/)                 | Prove a polynomial identity over a commutative semiring with `ring`.                        |
| [`Metaprogramming/`](LeanLanguage/Metaprogramming/) | Define local syntax and expand it with a term macro.                                        |

All paths in the table are under `LeanLanguage/`. Give each example a focused
`.lean` file with an `UpperCamelCase` name. Add a directory for a new topic.
Lake discovers all modules below `LeanLanguage/`, so each file is checked by
`lake build`. Import the modules an example uses directly.

## Toolchain and dependencies

| File or directory    | Role                                                                              |
| -------------------- | --------------------------------------------------------------------------------- |
| `lean-toolchain`     | Exact Lean and Lake version. Elan reuses the installed toolchain across projects. |
| `lakefile.toml`      | Package, build targets, and direct dependencies.                                  |
| `lake-manifest.json` | Lake-generated lockfile with exact direct and transitive Git revisions.           |
| `.lake/`             | Project-local dependency checkouts and build outputs.                             |

Learn the standard library with the toolchain's `Init` and `Std` modules.
Lake manages mathlib and its dependencies for this project. Mathlib reuses
downloaded archives from its user cache (`$XDG_CACHE_HOME/mathlib` or
`~/.cache/mathlib`). The quick start fetches the import closure for the initial
example. Use `lake exe cache get <module>` to fetch another import closure
or `lake exe cache get` to prepare the full mathlib cache.

To upgrade, choose matching releases of Lean, mathlib, and `lean-fmt`. Edit
`lean-toolchain` and the direct dependency revisions in `lakefile.toml`, run
`lake update`, then run the build and style checks. Commit the regenerated
manifest with the two configuration files.

## Style and editors

Follow the [mathlib style guide](https://mathlib.org/contribute/style.html) for
Lean layout. Use two-space indentation, a 100-character line limit,
`lowerCamelCase` for definitions, and `snake_case` for theorems. EditorConfig
sets UTF-8, LF, final newlines, and indentation across editors.

```sh
lake lint
lake exe lean-fmt format --check
```

Run `lake exe lean-fmt format` to apply formatting. In VS Code, use
**Tasks: Run Task → Lean: Format project** or **Lean: Check formatting**.
In Neovim, run the CLI command from the repository root. You can also connect the
[formatter's language server](https://github.com/jcreinhold/lean-fmt/blob/c190b2272a4514c1f29f8537ff141a8091e53451/docs/editor-setup.md)
alongside lean.nvim.

| File type                   | Formatter                                          |
| --------------------------- | -------------------------------------------------- |
| Lean                        | Project-pinned `lean-fmt`                          |
| TOML                        | Tombi                                              |
| JSON, JSONC, Markdown, YAML | Prettier                                           |
| Shell                       | `shfmt` on `PATH`, configured through EditorConfig |

VS Code runs the configured formatters for TOML, JSON, JSONC, Markdown, YAML,
and shell on save when the corresponding recommended extensions are installed.
Prettier skips the generated Lake lockfile and the shared agent instructions.
The protected entry files `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md` share
`docs/agent-rules.md`. See [the project guide](docs/agent-guide.md) for
repository-specific agent instructions.

## References

- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)
- [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)
- [Lean Language Reference for 4.36.0](https://lean-lang.org/doc/reference/4.36.0/)

## License

[BSD Zero Clause License (0BSD)](LICENSE).
