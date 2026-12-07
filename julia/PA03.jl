"""
    mutable struct Heap{T <: Real}

Erklärung:

Wird das Schlüsselwortargument "higher_priority" nicht angegeben,
wird die Vergleichsfunktion "<" verwendet.

Durch die Kopie können der übergebene Vektor und Heap.data
unabhängig voneinander verändert werden. Ohne Kopie würden
Änderungen an einem Vektor auch den anderen betreffen.

# Beispiel
```julia
julia> H1 = Heap([1, 2, 3])
julia> H1.higher_priority(1, 2)
true        # 1 hat eine höhere Priorität als 2
```
"""    
mutable struct Heap{T <: Real}
    data::Vector{T}
    higher_priority::Function

    function Heap(data::Vector{T}; higher_priority = <) where T <: Real
        return new{T}(copy(data), higher_priority) 
    end
end

"""
   Hilfsfunktion: swap!(h::Heap, i::Int, j::Int)

Tauscht im Vektor des Heaps die Elemente an den Indizes i und j.
"""
function swap!(h::Heap, i::Int, j::Int)
    h.data[i], h.data[j] = h.data[j], h.data[i]
end

"""
    sift_up!(h::Heap{T}, i::Int)   
"""
function sift_up!(h::Heap{T}, i::Int) where T
    while i > 1 && h.higher_priority(h.data[i], h.data[div(i, 2)])
        swap!(h, i, div(i, 2))
        i = div(i, 2)
    end
end

"""
    sift_down!(h::Heap{T}, i::Int)
"""
function sift_down!(h::Heap{T}, i::Int) where T
    Heap_length = length(h.data)
    left_child, right_child = 2i, 2i+1
    best = i

    if left_child <= Heap_length && h.higher_priority(h.data[left_child], h.data[i])
        best = left_child
    end
    
    if right_child <= Heap_length && h.higher_priority(h.data[right_child], h.data[best])
        best = right_child        
    end

    if best !== i
        swap!(h, i, best)
        sift_down!(h, best)
    end
end

"""
   insert!(h::Heap{T}, val::T) where T
"""
function insert!(h::Heap{T}, val::T) where T
    push!(h.data, val)
    sift_up!(h, length(h.data))
end

"""
    extract!(h::Heap{T})::T where T
"""
function extract!(h::Heap{T})::T where T
    last_element = length(h.data)
    swap!(h, 1, last_element)
    Wurzel = pop!(h.data)
    sift_down!(h, 1)

    return Wurzel
end

"""
    peek(h::Heap{T})::T where T
"""
function peek(h::Heap{T})::T where T
    return h.data[1]
end

"""
    mutable struct MedianTracker{T <: Real}
"""
mutable struct MedianTracker{T <: Real}
    lo::Heap{T}      # Max-Heap
    hi::Heap{T}     # Min-Heap

    function MedianTracker{T}() where T
        return new(Heap(T[], higher_priority = >), Heap(T[]))        
    end
end

"""
    Base.length(h::Heap{T})::Int where T

Gibt die Länge des Heaps zurück, also die Länge des zugrunde liegenden Arrays.
"""
function Base.length(h::Heap{T})::Int where T
    return length(h.data)
end

"""
    Base.push!(tracker::MedianTracker{T}, x::T) where T <: Real
"""
function Base.push!(tracker::MedianTracker{T}, x::T) where T <: Real
    lo = tracker.lo
    hi = tracker.hi
    
    if length(lo) == 0 || x <= peek(lo)     # (i)
        insert!(lo, x)
    else
        insert!(hi, x)        
    end

    if  length(lo) > length(hi)+1       # (ii)
        extracted_val = extract!(lo)
        insert!(hi, extracted_val)
    end

    if length(hi) > length(lo)      # (iii)
        extracted_val = extract!(hi)
        insert!(lo, extracted_val)
    end
end

"""
    median(tracker::MedianTracker{T})::Real where T
"""
function median(tracker::MedianTracker{T})::Real where T
    lo = tracker.lo
    hi = tracker.hi
    
    if length(lo) == length(hi)
        return (peek(lo) + peek(hi)) / 2
    else
        return peek(lo)
    end
end

"""
    running_median(stream::Vector{T})::Vector{Float64} where T
"""
function running_median(stream::Vector{T})::Vector{Float64} where T
    tracker = MedianTracker{T}()
    medians = Float64[]

    for i in 1:length(stream)
        push!(tracker, stream[i])
        push!(medians, median(tracker))
    end

    return medians
end