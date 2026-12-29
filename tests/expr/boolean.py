True
False

# Boolean results
True & True
True & False
False | True
False | False
True ^ True
True ^ False
True & (False | True)

# Mixed operands return integers, even for results equal to True or False.
True & 1
1 & True
True & 2
False | 1
0 | False
True ^ 1
-1 ^ True
True & (False | 1)

# Arithmetic and shifts
True + True
False - True
True * False
True // True
False % True
True << True
True >> False
(True ^ False) + 2
3 - True
True // -2
-3 % True
True << 4
-7 >> True
