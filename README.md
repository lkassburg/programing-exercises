# Programming Exercises

This collection provides an insight into my programming work as a Business Mathematics student at TU Berlin. It contains selected solutions from Computer-Oriented Mathematics I and II.

The Python exercises are from the first semester and cover basic mathematical algorithms. The Julia exercises from the second semester build on these foundations and cover more involved data structures and their applications.

## Python

| File | Contents |
| --- | --- |
| `python/PA06.py` | Checking whether a vertex sequence uses every edge exactly once and adding edges to allow an Eulerian circuit in a connected graph. |
| `python/PA07.py` | Reading a maze from a file and finding the shortest distance between two points using breadth-first search. |
| `python/PA11.py` | LU decomposition and solving systems of linear equations using forward and backward substitution. |

The LU decomposition follows the exercise assumptions of integer-valued factors and solutions. It does not use pivoting and is not a general-purpose numerical solver.

A small input file, `python/labyrinth.dat`, is included for the maze search. `P` denotes traversable cells and `U` denotes obstacles. Coordinates start at 0. Unless an explicit file path is provided, `labyrinth.dat` is read from the current working directory.

## Julia

| File | Contents |
| --- | --- |
| `julia/PA03.jl` | Custom min-heaps and max-heaps, and calculation of the running median of a data stream using two heaps. |
| `julia/PA05.jl` | Huffman coding, including character frequencies, tree construction, and encoding and decoding text. |

## Usage

Python 3 or Julia is required, depending on the exercise. No external packages are needed. The files define functions that can be called after importing them in Python or loading them with `include` in Julia. PA05 also contains tests that run when the file is loaded.

The solutions follow the input assumptions of the respective university exercises and are intended as standalone code samples. The assignment sheets and teaching notebooks are not part of this repository.

## Author

Lennart Kaßburg
