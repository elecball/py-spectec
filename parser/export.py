import ast
import json
import sys


UNOPS = {
    ast.UAdd: "uadd",
    ast.USub: "usub",
    ast.Invert: "invert",
}

BINOPS = {
    ast.Add: "add",
    ast.Sub: "sub",
    ast.Mult: "mult",
    ast.FloorDiv: "floordiv",
    ast.Mod: "mod",
    ast.BitAnd: "bitand",
    ast.BitOr: "bitor",
    ast.BitXor: "bitxor",
    ast.LShift: "lshift",
    ast.RShift: "rshift",
}


def operator(op, names):
    if type(op) not in names:
        raise ValueError(f"unsupported operator: {type(op).__name__}")
    return names[type(op)]


def encode(expr):
    if isinstance(expr, ast.Constant) and type(expr.value) in (bool, int):
        return [type(expr.value).__name__, expr.value]

    if isinstance(expr, ast.UnaryOp):
        return ["unop", operator(expr.op, UNOPS), encode(expr.operand)]

    if isinstance(expr, ast.BinOp):
        op = operator(expr.op, BINOPS)
        return ["binop", op, encode(expr.left), encode(expr.right)]

    raise ValueError(f"unsupported expression: {type(expr).__name__}")


def export(source):
    return encode(ast.parse(source, mode="eval").body)


if __name__ == "__main__":
    print(json.dumps(export(sys.argv[1])))
