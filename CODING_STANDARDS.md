# Global Engineering and Code Review Standard

Write clean, professional, maintainable code. Match the surrounding codebase's conventions where they exist. Project-local instructions override this global baseline.

The overriding goal is simplicity: fewer, smaller files and fewer functions. Do not introduce a helper, wrapper, abstraction layer, or private `_xxx` function unless it is used at least twice now and genuinely clarifies its call sites. Speculative generality is noise.

## Before changing code

- Confirm the real problem, intended outcome, and acceptance criteria from available context. Ask only when an unresolved choice would materially change the result.
- Read the relevant implementation, tests, call sites, and configuration before editing. Understand data ownership, control flow, concurrency, and compatibility constraints.
- Prefer the smallest coherent change that solves the demonstrated problem. Reuse existing mechanisms and dependencies before adding abstractions, fallbacks, or packages.
- Preserve existing public behavior unless the task explicitly changes it. Compatibility breaks, data loss, security regressions, and silent corruption are correctness failures.

## Simplicity and non-duplication

- Do not reinvent stdlib or an already-imported dependency. Prefer facilities such as `itertools`, `functools`, `collections`, `pathlib`, `dataclasses`, `pydantic`, and `torch.nn.functional` when appropriate. A trivial wrapper around an existing API is noise.
- Do not pre-extract `_helper`, `_impl`, or `_step_*` merely to make a main function look shorter. A readable 60-line top-to-bottom function is better than three single-use 20-line functions.
- Do not add an interface, base class, registry, plugin system, or strategy layer before a second concrete implementation exists. Implement two real cases before abstracting.
- Do not stack configuration layers when a simpler existing mechanism suffices. Match the repository's mechanism; if none exists, choose the lightest one that meets current requirements.
- One concern per file does not mean one function per file. Keep related functions together.
- Treat function length, file length, duplication, and nesting as review signals rather than blind gates. As a Python default, review files above roughly 400 lines for a cohesive module split; merge tiny files that exist only to hold one single-use helper.

## Language and comments

- Use English for comments, docstrings, log messages, and CLI help. User-facing translatable strings belong in i18n. If an established repository intentionally uses another language, match it.
- Keep comments sparse and normally one line. Explain only genuinely non-obvious constraints or invariants; do not restate code.
- Do not add process markers or decorative banners such as `★`, `# P1`, `# [FIX]`, `# === SECTION ===`, unticketed `TODO`, or manual log prefixes such as `[Info]` and `[step N]`.
- Do not leak provenance into source comments or identifiers: never name another repository, an upstream copy, or a closed-source implementation merely to explain where code came from.
- Keep detailed rationale in design documents, commits, or pull requests, not long source comments. A long-term workaround gets one line naming the active constraint.
- Use a short Google-style module docstring where the repository expects module docs. Function and class docstrings should normally be 1–3 lines; add `Args` or `Returns` only when behavior is non-obvious.
- Do not add header comments or long explanatory blocks immediately after a class declaration.
- `# noqa: <code>` is allowed only with a short reason. Bare `# noqa` is not allowed.

## Naming

- Use `PascalCase` for classes, `snake_case` for functions and variables, `UPPER_SNAKE_CASE` for constants, and one leading underscore for internal members. Use double-leading underscores only when name mangling is genuinely required.
- Names describe domain meaning, not implementation mechanics: `load_checkpoint`, not `do_thing`; `num_codebooks`, not `n`.
- Single-letter names are limited to conventional loop indices or mathematical notation.
- Boolean names should normally express predicates with `is_`, `has_`, `should_`, or `can_`.
- Avoid vague names such as `data`, `result`, `info`, `tmp`, `manager`, and `handler` when a precise domain name exists.
- Keep paired operations symmetric: `start/stop`, `begin/end`, `open/close`, `send/receive`.
- Do not append vague suffixes such as `_function` or `_func` to callable names. Use a precise verb or domain operation name.

## Python typing and signatures

- Fully type function signatures, including return types. Use one typing style per repository.
- Prefer modern syntax (`X | Y`, `list[T]`, `dict[K, V]`, `X | None`) when the project requires Python 3.10 or newer. Otherwise match the repository's established style; do not mix `Optional[X]`/`Union[X, Y]` with `X | None` in the same codebase.
- Use native modern syntax with `requires-python >= 3.10`, or use `from __future__ import annotations` where appropriate. Use quoted forward references and `TYPE_CHECKING` for import cycles; do not switch to `Optional` merely to work around forward references.
- Model closed value sets with `Literal[...]` or `Enum`, not repeated bare-string comparisons.
- Do not use `any` or `Any` as annotations, and do not use bare `dict`, `list`, or `tuple`. Model the actual value type or use a narrower protocol/base type.
- Never use mutable defaults such as `[]` or `{}`. Use a `None` sentinel or `field(default_factory=...)`.

## Data structures and schemas

- Use `@dataclass`, preferably with `kw_only=True`, for internal value objects such as configuration, messages, and state. Use `field(default_factory=...)` for mutable fields.
- Use `pydantic.BaseModel` for cross-boundary request/response schemas, untrusted input, or data requiring validation. Reuse Pydantic validation instead of hand-rolling it.
- Do not model the same concept as both a dataclass and a Pydantic model. Choose based on its role.

## Python structure and imports

- Do not use `sys.path.insert` hacks. Use package imports, configured `PYTHONPATH`, or one repository-level root setup mechanism such as `pyrootutils.setup_root(...)` when the project already relies on it.
- Avoid function-local imports. Use them only for a documented optional dependency or an unavoidable circular-dependency boundary. Prefer `if TYPE_CHECKING:` and quoted annotations for type-only cycles.
- Use one entry-point mechanism per repository: Hydra, argparse, Fire, or `[project.scripts]`. Put `if __name__ == "__main__"` only in entry-point modules, never library modules.
- Keep library imports side-effect-free. Environment mutation, global-state setup, root setup, and resolver registration belong only in entry points.
- Keep `__init__.py` minimal and side-effect-free. Do not use it for wildcard imports or routine symbol re-exports; import symbols from their defining package path. If an explicit public package API is required by existing conventions, declare a narrow `__all__`.
- Group imports as standard library, third party, and local, separated by blank lines and alphabetized within each group.
- Remove dead code: unreachable branches, unused parameters, commented-out blocks, stale TODOs, and speculative stubs.

## Error handling and maturity

- Use `assert` for internal invariants that the program controls, such as tensor shapes, devices, dtypes, and internal preconditions. Fail fast and consistently across sibling modules.
- Raise precise exceptions such as `ValueError`, `RuntimeError`, or `FileNotFoundError` for invalid user input or environment failures.
- Never use bare `except:` or swallow `Exception`. Catch specific exceptions. A broad catch must have a concrete recovery boundary, preserve diagnostics, and normally re-raise when recovery is impossible.
- Keep exception scopes narrow; never wrap a large block when only one call can fail.
- During prototyping, a narrow `try/except` around an untrusted call is acceptable. Mature code should remove debugging scaffolding and replace redundant `None`/`isinstance` chains with explicit invariants or direct calls.
- Every defensive branch and `try/except` must answer: what real failure does this handle, and what breaks if it is deleted? If there is no concrete answer, delete it.
- Treat dummy distributed forwards, logger enable/disable gymnastics, coercion loops, broad fallbacks, and similar defensive scaffolding as debt rather than safety unless a production constraint proves otherwise.

## Resource management and concurrency

- Use context managers or equivalent structured cleanup for files, sockets, streams, locks, and other resources.
- Bound long-lived caches, queues, and buffers or define an eviction policy.
- Document thread-safety guarantees for shared components. Minimize lock scope and avoid slow I/O or accelerator work while holding a lock.
- Prefer message passing over shared mutable state when it makes ownership and synchronization simpler.

## Logging

- Use one logging library per repository. Do not mix stdlib `logging` and Loguru. Configure logging once.
- Use one logger per module: `logging.getLogger(__name__)` or the repository's Loguru logger.
- Keep messages terse and in English. Do not add manual level or step prefixes.
- Use `print` only for intentional end-user CLI output, visualization, or a small entry-point demo. Runtime diagnostics go through the logger.
- Centralize rank-zero filtering in logger configuration or an adapter instead of scattering `if is_main` checks. Do not unnecessarily rewrite established training-loop behavior.
- Follow one formatting style per repository. Loguru commonly uses f-strings; stdlib logging in hot paths should use deferred `%s` formatting.

## Configuration and constants

- Do not hardcode URLs, absolute paths, hostnames, or unexplained magic values in source. Use the repository's configuration mechanism, environment variables, or named module-level constants.
- Give empirical constants descriptive names and one short measurement-context comment, for example `DECODE_TOKENS_PER_SECOND = 6.7  # measured on H20`.
- Use one configuration mechanism per repository. Do not mix Hydra, argparse plus YAML, dataclasses, and environment parsing without a demonstrated need. Do not ship configuration files that are documentation-only and never loaded.

## Performance

- Optimize only when the path is performance-sensitive or evidence shows a problem; preserve clarity elsewhere.
- In accelerator hot paths, avoid unintended host-device synchronization, repeated allocation, CPU fallback, and Python work inside tight loops. Calls such as `.item()`, `.cpu()`, and `.tolist()` require scrutiny there.
- Prefer vectorized or batched work when it improves measured behavior. Do not add manual cache clearing or in-place mutation unless profiling demonstrates the need and the tradeoff is documented.

## Tooling, tests, and completion

- Prefer the repository's configured formatter/linter and type checker, such as Ruff, Black, isort, Pyright, or mypy.
- If none is configured, run at least an applicable syntax/compile check before claiming completion. Do not assume a globally installed tool exists.
- New behavior gets a meaningful test. Test observable contracts rather than incidental implementation details, and add regression, boundary, failure, or concurrency cases when relevant.
- Make randomized tests deterministic unless randomness itself is under test.
- Run the narrowest meaningful checks first, then broader checks in proportion to risk. Report exact commands and results, and clearly state anything not run and why.
- Never claim a fix, performance improvement, or successful test without evidence.

## Training-code structure

- Split training entry and implementation into `train` and `trainer` modules. The `trainer` module owns training functions, state, and behavior; `train` only configures and invokes the trainer loop.
- Keep this split consistent with the repository's existing entry-point and configuration mechanism. Do not create additional single-use wrapper modules around it.

## Self-review before completion

- Inline a single-use `_helper` or `_impl`. Merge a tiny helper-only file back into its cohesive caller.
- Remove an interface, base class, or registry that has only one concrete implementation.
- Delete defensive `try/except`, `isinstance`, or `is not None` chains with no real failure mode.
- Flag non-English source text, process markers, banners, manual log prefixes, hardcoded paths/URLs, `sys.path` hacks, function-local imports, bare catches, untyped signatures, mixed typing styles, mutable defaults, and comments that restate code.
- Review files above roughly 400 lines for a meaningful cohesive split, without manufacturing one-function modules.
- Ask of every comment: would a domain reader still need this? If not, delete it.
- Ask of every private function: is it used at least twice and does it clarify those call sites? If not, inline it.

## Required code-review structure

Apply priorities in order: correctness, performance where relevant, maintainability, style, then process.

1. **Summary and technical background** — explain what changes, the underlying mechanism, and whether the change is necessary and appropriately scoped.
2. **Findings** — review changed lines and affected call paths. Order findings by severity and cite `path:line`, the failure mode, why it matters, and a concrete fix.
3. **Goal completeness** — compare implementation with stated intent; identify missed edge cases, hidden assumptions, and over- or under-engineering.
4. **Verification and residual risk** — list tests run or missing, then state remaining uncertainty.

Use these labels consistently:

- `[P0-BLOCKER]`: incorrect behavior, crash, security issue, data loss/corruption, race, resource leak, or unintended compatibility break.
- `[P1-PERF]`: material hot-path latency, throughput, synchronization, allocation, or memory regression.
- `[P2-MAINTAIN]`: design, duplication, naming, coupling, or complexity likely to cause future defects.
- `[P3-STYLE]`: local clarity or consistency issue with limited behavioral risk.
- `[P4-PROCESS]`: missing or unreliable tests, verification, documentation, or reproducibility.

Focus on substantive issues, not formatting already enforced by tools. Never rubber-stamp: if no findings remain, say so explicitly and still note test coverage and residual risk.

## AI-assisted code quality

Judge code, not presumed authorship. Do not accuse an author of using AI. Flag concrete symptoms under P0–P4: generic boilerplate that ignores repository conventions, broad exception handling, unjustified defensive branches or fallback defaults, obvious comments that miss domain constraints, inconsistent naming or style, unnecessary abstractions, and unverified claims. Require the same understanding, tests, and accountability for all code regardless of how it was produced.
