# Roadmap

In order. Each item names its acceptance check. A finished item moves to `CHANGELOG.md`.

## 1. Live plugin test

Load the plugin in a real session in a scratch repository. Confirm that "audit this repo"
starts the `audit` skill without the command form, that the stop hook blocks a turn while a
`fast` gate is red, and that the marketplace install works on a clean machine.

Acceptance: a transcript excerpt for each of the three.

## 2. First adoption from zero

Run `adopt` on one layered repository that has no guides. Record what each phase cost and
where a skill was unclear.

Acceptance: the repository passes `audit` with no NO verdict; each unclear step is fixed here.

## 3. Evals per skill

Each skill gets prompts that must trigger it and prompts that must not.

Acceptance: `skills/<name>/evals/` with at least two entries each, and a gate that checks it.

## 4. Benchmark

Same model, same tasks, three setups: no framework, a flat rules file, this framework. Measure
starting context, cost per task, conventions followed and walk results.

Acceptance: a `bench/` folder with the tasks, the runner and one results file.

## 5. A night run on a second tracker

The `night` skill comes from a project that uses hosted issues. Run this version once on hosted issues and once on the file tracker.

Acceptance: a morning report from that run, and each gap fixed in `skills/night` or `skills/item`.
