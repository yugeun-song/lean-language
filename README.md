# lean-language

A Lean 4 learning project with runnable examples covering Hello World,
arithmetic, and functions.

## Quick start

Install [Elan](https://lean-lang.org/install/manual/) and run these commands from
the repository root. Elan selects Lean and Lake from the pinned toolchain.

```sh
lean --run LeanLanguage/HelloWorld/HelloWorld.lean
lean LeanLanguage/Arithmetic/BasicOperation.lean
lean LeanLanguage/Function/BasicDefinitions.lean
lean LeanLanguage/Function/Lambda.lean
```

- `LeanLanguage/HelloWorld/HelloWorld.lean`: prints `Hello, Lean!`.
- `LeanLanguage/Arithmetic/BasicOperation.lean`: compares arithmetic and
  exponentiation with `Nat` and `Float`, and evaluates a natural-number
  remainder.
- `LeanLanguage/Function/BasicDefinitions.lean`: defines and evaluates typed
  `String`, `Nat`, and `Bool` values.
- `LeanLanguage/Function/Lambda.lean`: evaluates anonymous functions and curried
  application.

Open the repository root in Neovim with
[lean.nvim](https://github.com/Julian/lean.nvim), or in VS Code with the
recommended Lean 4 extension.

## Source layout

Lake checks the modules under `LeanLanguage/` when you run `lake build`.
`LeanLanguage/HelloWorld/HelloWorld.lean` is the module
`LeanLanguage.HelloWorld.HelloWorld`.

- `LeanLanguage/<Topic>/` covers Lean syntax, language features, and the
  standard library. Use topic names such as `Arithmetic`, `IO`, or `Proofs`.
- `LeanLanguage/Mathlib/<Topic>/` covers mathlib's definitions, theorems, and
  tactics. Use topic names such as `Data` or `Tactic`.

Choose the directory based on what the example teaches. Add topic directories
as you add examples.

## Toolchain and dependencies

| File or directory    | Role                                                                              |
| -------------------- | --------------------------------------------------------------------------------- |
| `lean-toolchain`     | Exact Lean and Lake version. Elan reuses the installed toolchain across projects. |
| `lakefile.toml`      | Package, build targets, and direct dependencies.                                  |
| `lake-manifest.json` | Lake-generated lockfile with exact direct and transitive Git revisions.           |
| `.lake/`             | Project-local dependency checkouts and build outputs.                             |

To upgrade, choose matching releases of Lean, mathlib, and `lean-fmt`. Edit
`lean-toolchain` and the direct dependency revisions in `lakefile.toml`, run
`lake update`, then run the build and style checks. Commit the regenerated
manifest with the two configuration files.

## Build cache and cleanup

`lake build` uses Lake's shared artifact cache for the pinned toolchain. Lake
also restores artifacts to the build directory for tools that use those paths.

Mathlib reuses downloaded archives from its user cache (`$XDG_CACHE_HOME/mathlib`
or `~/.cache/mathlib`). Use `lake exe cache get <module>` to fetch the import
closure for a module. Use `lake exe cache get` to warm the full mathlib cache
when working across several areas.

Run the cleanup that matches what you need to rebuild from the repository root.

| Scope                                                                     | Command                           |
| ------------------------------------------------------------------------- | --------------------------------- |
| This package's build outputs                                              | `lake clean lean-language`        |
| All workspace build outputs, including dependencies                       | `lake clean`                      |
| All local Lake state, including dependency checkouts, and formatter cache | `rm -rf -- .lake .lean-fmt-cache` |

After cleanup, run `lake build`. For a build that imports mathlib, restore its
prebuilt files first with `lake exe cache get`. Lake recreates missing dependency
checkouts from `lake-manifest.json`.

These workspace cleanup commands keep the shared Lake artifact cache and mathlib
archives available for reuse. To diagnose a problem in the shared Lake cache,
run a clean build with a new cache directory, for example
`LAKE_CACHE_DIR="$PWD/.lake/fresh-cache" lake build` after `lake clean`.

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
