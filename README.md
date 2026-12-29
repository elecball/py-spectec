# py-spectec

A small executable specification of Python expressions in [SpecTecX](https://github.com/kaist-plrg/spectecx), tested against CPython.
The [specification](spec/expr/) covers integer and Boolean literals, unary operators (`+`, `-`, `~`), arithmetic (`+`, `-`, `*`, `//`, `%`), and bitwise operations (`&`, `|`, `^`, `<<`, `>>`). Divisors must be nonzero and shift counts nonnegative.
Unary operators return integers. CPython 3.15 deprecates `~` on Booleans. Tests compare results only, excluding warnings.
For two Boolean operands, `&`, `|`, and `^` return a Boolean. All other supported binary operations return an integer.

## Setup

Requires opam and CPython 3.15.3 (pinned in [`.python-version`](.python-version)).

```sh
git submodule update --init
uv venv  # Optional if python3 already matches the pinned version
ac_cv_func_pipe2=no ac_cv_func_dup3=no opam switch create py-spectec 5.1.1 --no-switch
(cd spectecx && opam install --switch=py-spectec ./spectec.opam --deps-only --locked)
make test
```

## Tests

Each non-comment line in `tests/expr/*.py` is an independent expression.
Add expressions to [tests/expr/arithmetic.py](tests/expr/arithmetic.py) and run `make test` to compare the results with CPython.
