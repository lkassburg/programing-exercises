import Base: ==

mutable struct Node
    value::Union{Char, Nothing}
    freq::Int
    left::Union{Node, Nothing}
    right::Union{Node, Nothing}
end

function ==(a::Node, b::Node)   # Hilfsfunktion, um die Gleichheit von Node-Objekten zu prüfen (Test von huffman_tree).
    return a.value == b.value &&
           a.freq == b.freq &&
           a.left == b.left &&
           a.right == b.right
end

"""
    Äußerer Konstruktor, um ein Blatt zu erzeugen.
"""
function Node(value::Union{Char, Nothing}, freq::Int)
    return Node(value, freq, nothing, nothing)
end

"""
    get_frequencies(text::String)::Dict{Char, Int}

Die Funktion soll für einen gegebenen Text ein Dictionary erstellen, 
das jedem Zeichen seine Häufigkeit im Text zuordnet.

Laufzeit: O(n) mit n = |text|

# Beispiel
```julia
julia> freqs = get_frequencies("siu")
Dict{Char, Int64} with 3 entries:
  's' => 1
  'i' => 1
  'u' => 1
```
"""
function get_frequencies(text::String)::Dict{Char, Int}
    frequencies = Dict{Char, Int}()

    for char in text
        if haskey(frequencies, char)
            frequencies[char] += 1
        else
            frequencies[char] = 1
        end
    end

    return frequencies
end

"""
Hilfsfunktion für "huffman_tree"

Laufzeit: O(n^2) mit n = |nodes|
"""
function _sort_nodes!(nodes::Vector{Node})::Vector{Node} # sortiert nodes nach freq mit Selectionsort
    sorted_nodes = Vector{Node}()
    
    while length(nodes) > 0
        current_min = 1    # Index des Knotens mit der geringsten Häufigkeit

        for i in 1:length(nodes)
            if nodes[i].freq < nodes[current_min].freq  ||
                (nodes[i].freq == nodes[current_min].freq && Int(nodes[i].value) < Int(nodes[current_min].value))
                current_min = i
            end
        end

        push!(sorted_nodes, nodes[current_min])
        deleteat!(nodes, current_min)
    end

    return sorted_nodes
end

"""
    huffman_tree(freqs::Dict{Char, Int})::Node

Baut für die gegebenen Häufigkeiten einen Huffman-Baum auf
und gibt dessen Wurzel zurück.

Laufzeit: O(n^2) wegen des Sortierens (eigentliche Funktion in O(n))

# Beispiel
```julia
julia> hufftree = huffman_tree(freqs)
Node(nothing, 3, Node('u', 1, nothing, nothing), Node(nothing, 2, Node('i', 1, nothing, nothing),
Node('s', 1, nothing, nothing)))
```
"""
function huffman_tree(freqs::Dict{Char, Int})::Node
    nodes = Vector{Node}()
    
    for char in keys(freqs)
        push!(nodes, Node(char, freqs[char]))
    end

    if length(nodes) == 1 
        return nodes[1]
    end

    q1 = _sort_nodes!(nodes)     # Enthält die Blattknoten, nach Häufigkeit aufsteigend sortiert. O(n^2)
    q2 = Vector{Node}()         # Enthält die kombinierten Knoten in der Reihenfolge ihrer Entstehung (ebenfalls aufsteigend)

    while length(q1) + length(q2) > 1   # O(n)
        current_nodes = Vector{Node}()
        
        for i in 1:2
            if isempty(q2) || (!isempty(q1) && q1[1].freq <= q2[1].freq)
                push!(current_nodes, popfirst!(q1))
            else
                push!(current_nodes, popfirst!(q2))
            end
        end

        new_node = Node(nothing, current_nodes[1].freq + current_nodes[2].freq,
        current_nodes[1], current_nodes[2])
        push!(q2, new_node)
    end

    return q2[1]
end

"""
    huffman_code(tree::Node)::Dict{Char, String}

Die Funktion traversiert den Huffman-Baum und gibt das Codewort
jedes Zeichens zurück: Linke Kante = "0", rechte Kante = "1".

Laufzeit: O(n^2) mit n = Anzahl der Knoten bzw. Kanten (im Binärbaum: Kanten = Knoten - 1)

# Beispiel
```julia
julia> huffcode = huffman_code(hufftree)
Dict{Char, String} with 3 entries:
  's' => "11"
  'u' => "0"
  'i' => "10"
```
"""
function huffman_code(tree::Node)::Dict{Char, String}
    code = Dict{Char, String}()
    tree = deepcopy(tree)
    
    if tree.left === nothing && tree.right === nothing
        code[tree.value] = "0"
        return code
    end
    
    while tree.left !== nothing || tree.right !== nothing
        current_node = tree
        parent = tree
        string = ""
        
        while current_node.left !== nothing || current_node.right !== nothing
            if current_node.left !== nothing
                string *= "0"
                parent = current_node
                current_node = current_node.left
            else
                string *= "1"
                parent = current_node
                current_node = current_node.right
            end
        end
        
        if current_node.value !== nothing
            code[current_node.value] = string
        end
        
        if parent.left == current_node
            parent.left = nothing
        else
            parent.right = nothing
        end
    end

    return code 
end

"""
    encode(text::String, code::Dict{Char, String})::String

Ersetzt jedes Zeichen im Text durch sein Codewort aus code.

Laufzeit: O(n)

# Beispiel
```julia
julia> code = encode("siu", huffcode)
"11100"
``` 
"""
function encode(text::String, code::Dict{Char, String})::String
    encoded_string = ""


    for char in text
        encoded_string *= code[char]
    end

    return encoded_string
end

"""
    decode(encoded::String, tree::Node)::String

Rekonstruiert den ursprünglichen Text aus der kodierten Bitfolge,
indem die Funktion den Baum bitweise traversiert und bei jedem
Blattknoten das Zeichen ausgibt.

Laufzeit: O(n)

# Beispiel
```julia
julia> encrypted_string = decode(code, hufftree)
"siu"
```
"""
function decode(encoded::String, tree::Node)::String
    decoded_string = ""
    current_node = tree

    if tree.left === nothing && tree.right === nothing
        return string(tree.value) ^ length(encoded)
    end


    for i in eachindex(encoded)
        if encoded[i] == '0'
            current_node = current_node.left
        else
            current_node = current_node.right
        end
        
        if current_node.left === nothing && current_node.right === nothing
            decoded_string *= string(current_node.value)
            current_node = tree
        end
    end

    return decoded_string
end


# Tests

using Test

@testset verbose=true "PA05" begin
    text = "Banane!"
    freqs = Dict('n' => 2, '!' => 1, 'a' => 2, 'e' => 1, 'B' => 1)
    hufftree = Node(nothing, 7, Node(nothing, 3, Node('e', 1, nothing, nothing), Node('a', 2, nothing, nothing)), Node(nothing, 4, Node('n', 2, nothing, nothing), Node(nothing, 2, Node('!', 1, nothing, nothing), Node('B', 1, nothing, nothing))))
    huffcode = Dict('n' => "10", '!' => "110", 'a' => "01", 'e' => "00", 'B' => "111")
    code = "1110110011000110"
    
    @testset verbose=true "get_frequencies" begin
        @test get_frequencies(text) == freqs
    end

    @testset verbose=true "huffman_tree" begin
        @test huffman_tree(freqs) == hufftree
    end

    @testset verbose=true "huffman_code" begin
        @test huffman_code(hufftree) == huffcode
    end

    @testset verbose=true "encode" begin
        @test encode(text, huffcode) == code 
    end

    @testset verbose=true "decode" begin
        @test decode(code, hufftree) == text  
    end
end