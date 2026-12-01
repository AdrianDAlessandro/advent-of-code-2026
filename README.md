# Advent of Code 2026

[![Build Status](https://github.com/AdrianDAlessandro/advent-of-code-2026/actions/workflows/CI.yml/badge.svg)](https://github.com/AdrianDAlessandro/advent-of-code-2026/actions/workflows/CI.yml)

## Installation

Requires an installation of Julia (minimum version 1.10)

Clone this repo. It is a Julia package, so requires julia to be run with
awareness of that package. Do this with the `--project=.` flag, i.e. to open
the REPL:

```bash
julia --project=.
```

## Usage

Run the main script with:

```bash
julia --project=. run.jl
```

## Testing

Run the tests from the commandline with:

```bash
julia --project=. test/runtests.jl
```

Alternatively, open the REPL and enter pkg mode (by pressing `]`) and run `test`:

```julia
julia>]
(AdventOfCode2026) pkg> test
```
