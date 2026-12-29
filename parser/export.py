import ast
import json
import sys


def integer(node):
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, (ast.USub, ast.UAdd)):
        sign = -1 if isinstance(node.op, ast.USub) else 1
        node = node.operand
    else:
        sign = 1
    if isinstance(node, ast.Constant) and type(node.value) is int:
        return sign * node.value
    raise ValueError("expected an integer literal")


def encode(expr):
    if isinstance(expr, ast.BinOp) and isinstance(expr.op, ast.Add):
        return ["add", encode(expr.left), encode(expr.right)]
    return ["int", integer(expr)]


def export(source):
    return encode(ast.parse(source, mode="eval").body)


if __name__ == "__main__":
    print(json.dumps(export(sys.argv[1])))
