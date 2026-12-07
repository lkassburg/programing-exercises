from copy import deepcopy 

def verify_euler(G, C):
    """Prüft, ob die Knotenfolge C jede Kante von G genau einmal durchläuft. G bleibt unverändert."""
    if not C or C[0] != C[-1]:
        return False
    H = deepcopy(G)     # G soll erhalten bleiben, deshalb entfernen wir die Kanten nur aus H.
    i = 0
    while i < len(C) -1:
        if [C[i], C[i+1]] in H:
            H.remove([C[i], C[i+1]])
            i += 1
        elif [C[i+1], C[i]] in H:
            H.remove([C[i+1], C[i]])
            i += 1
        else:
            return False
    if H == []:
        return True
    else:
        return False
    
def fix_euler(G):
    """Bestimmt zusätzliche Kanten, damit der zusammenhängende Graph G eine Eulertour besitzt."""
    A = []      # Spätere Knotenliste
    for i in range(len(G)):
        A.append(G[i][0])
        A.append(G[i][1])
    A = list(set(A))        # Knotenliste, enthält jeden Knoten einmal. Darüber läuft die Schleife.
    B = []  # Soll später die Knoten und ihren jeweiligen Grad enthalten.
    for i in range(len(A)):
        a = 0   # Grad des jeweiligen Knotens während der Schleife
        for j in range(len(G)):
            if A[i] == G[j][0]:
                a += 1
            if A[i] == G[j][1]:
                a += 1
        B.append([A[i], a])
    C = []     # Liste der Knoten mit ungeradem Grad
    for i in range(len(B)):
        if B[i][1]%2 == 1:
            C.append(B[i][0])
    D = [] # Hinzuzufügende Kanten (Knotenpaare), damit eine Eulertour entsteht.
    for i in range(0, len(C)-1, 2): # Den Grad von jeweils zwei Knoten gleichzeitig erhöhen.
        D.append([C[i], C[i+1]])
    return D