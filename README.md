# py-spectec

A small executable specification of Python expressions in [SpecTecX](https://github.com/kaist-plrg/spectecx), tested against CPython.
The [specification](spec/expr.spectec) covers signed integer literals and addition, including nested sums.

## Setup

Requires opam and CPython 3.14.10 (pinned in [`.python-version`](.python-version)).

```sh
git submodule update --init
uv venv  # Optional if python3 already matches the pinned version
ac_cv_func_pipe2=no ac_cv_func_dup3=no opam switch create py-spectec 5.1.1 --no-switch
(cd spectecx && opam install --switch=py-spectec ./spectec.opam --deps-only --locked)
make test
```

## Tests

Each non-comment line in `tests/*.py` is an independent expression.
Add sums to [tests/arithmetic.py](tests/arithmetic.py) and run `make test` to compare the results with CPython.
