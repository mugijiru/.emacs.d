# Repository Guidelines

## Project Structure & Module Organization

This is a personal Emacs configuration, centered on `init.org`. Treat it as
the source of truth: it documents the configuration and tangles most generated
Emacs Lisp. `init.el` bootstraps `el-get` and `init-loader`; numbered files in
`inits/` are loaded in order (for example, `40-go.el`). Keep custom package
recipes in `recipes/`, file templates in `insert/`, and Yasnippet snippets in
`snippets/`. `custom.el` is Emacs-managed Customize output; avoid hand-editing
it unless that is the intended change. Tests live in `inits/test/`; supporting
notes live under `hugo/content/testing/`.

## Build, Test, and Development Commands

Open Emacs with this directory as `~/.emacs.d` to exercise normal startup.
After changing code blocks in `init.org`, tangle it in Org mode with
`org-babel-tangle` and review the resulting `.el` changes before committing.

Run the ERT suite in batch mode:

```sh
emacs -Q --batch \
  -l ~/.emacs.d/inits/test/*-test.el \
  -l ~/.emacs.d/inits/test/run-tests.el
```

This loads all test files and exits nonzero on a failure. There is no separate
build system or coverage target.

## Coding Style & Naming Conventions

Use Emacs Lisp conventions: two-space indentation, lexical constructs only
when required by the file, and `;;` comments for concise rationale. Follow the
numeric load-order prefix for new modules: `NN-feature.el`. Use the existing
`my/` namespace for personal functions and variables. When an `inits/` or
`recipes/` file is generated from `init.org`, update the Org source rather than
editing only the generated file.

## Testing Guidelines

Add focused ERT coverage for behavioral changes in
`inits/test/NN-feature-test.el`. Name tests after the subject using the current
pattern, such as `test:my/org-todo`. Prefer isolated tests: bind configuration
variables locally and replace interactive or external functions with stubs.
Run the batch suite above before proposing a change.

## Commit & Pull Request Guidelines

Recent history uses concise imperative messages, commonly `Update package`,
and automated dependency commits such as `Update forge <compare URL>`.
Keep hand-authored commits similarly specific (for example,
`Add protobuf mode settings`). In pull requests, describe the user-visible
configuration effect, list validation performed, and include any required
manual setup or package update details. Do not include unrelated local changes
or generated edits that do not correspond to `init.org`.

## Security & Local Configuration

Never commit credentials, tokens, or machine-specific paths. Preserve local
authentication files and use environment variables or ignored local settings
for secrets.
