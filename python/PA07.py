def abstand(s, t, dateiname="labyrinth.dat"):
    """
    Berechnet mit Breitensuche die kürzeste Entfernung von Punkt s zu t im Labyrinth.
    Die Felder sind entweder passierbar (P) oder unpassierbar (U).
    """
    Dateitext = open(dateiname, "r").read() 
    Zeilenliste = Dateitext.split("\n") 
    Zeilenliste.remove("")  
    Q = [s]  
    R = {s} 
    KVD = {} 
    while len(Q) > 0:   
        v = Q[0]    
        i = v[0]
        j = v[1]
        arp = [(i-1, j), (i+1, j), (i, j-1), (i, j+1)] 
        for w in arp:   
            if len(Zeilenliste) > w[0] >= 0 and len(Zeilenliste[0]) > w[1] >= 0 and w not in R:
                if Zeilenliste[w[0]][w[1]] == "P":
                    Q.append(w)
                    R.add(w)
                    KVD[w] = v
        Q.pop(0)    
    if t not in R:
        return -1   
    v = t   
    Schritte = 0
    while v != s:   
        v = KVD[v] 
        Schritte += 1
    return Schritte