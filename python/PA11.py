def LU_decomposition(A):
    A = [[int(x) for x in row.split(" ")] for row in A.split(", ")]
    n = len(A)
    L = [[1 if col == row else 0 for col in range(n)] for row in range(n)]
    U = A # [[x if j >= i else 0 for j, x in enumerate(row)]for i, row in enumerate(A)]

    for j in range(n):
        pivot = U[j][j]
        for i in range(j+1, n):
            factor = U[i][j]//pivot
            L[i][j] = factor
            for k in range(n):
                U[i][k] -= factor * U[j][k]

    for i in range(n):
        for j in range(i):
            U[i][j] = L[i][j]

    return ", ".join([" ".join([str(x) for x in row]) for row in U])

def solve_LGS(A, B):
    U = LU_decomposition(A)
    U = [[int(x) for x in row.split(" ")] for row in U.split(", ")]
    B = [[int(x) for x in row.split(" ")] for row in B.split(", ")]
    n = len(U)

    def solve_rightside(A, b):      # A enthält die LU-Zerlegung in einer Matrix wie in der Aufgabe beschrieben (verschachtelte Liste, kein String).
        n = len(A)
        y = [0] * n
        x = [0] * n

        for k in range(n):  # Vorwärtseinsetzen
            y[k] = b[k] - sum(A[k][j] * y[j] for j in range(k))

        for k in range(n-1, -1, -1):     # Rückwärtseinsetzen
            x[k] = (y[k] - sum(A[k][j] * x[j] for j in range(k+1, n))) // A[k][k]

        return x

    X = []

    for k in range(len(B[0])):
        X.append(solve_rightside(U, [B[i][k] for i in range(n)]))

    return ", ".join(" ".join([str(x[j]) for x in X]) for j in range(n))