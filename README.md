# Push_Swap

Sorts a list of numbers using two stacks and a small set of moves, in as few moves as possible. A Hive Helsinki (42 network) project.

![Demo: the moves for five numbers, the move counts for 100 and 500 numbers, and bad input](docs/demo.gif)

The program prints the moves it would make. The numbers start on stack **a**, and stack **b** starts empty. The allowed moves are:

| Move | What it does |
|---|---|
| `sa`, `sb`, `ss` | swap the top two numbers of a, b, or both |
| `pa`, `pb` | push the top number from b onto a, or from a onto b |
| `ra`, `rb`, `rr` | rotate a, b, or both: the top number goes to the bottom |
| `rra`, `rrb`, `rrr` | reverse rotate: the bottom number comes to the top |

## Build and run

```bash
make
./push_swap 3 2 5 1 4
```

Count the moves for 100 random numbers:

```bash
./push_swap $(shuf -i 1-1000 -n 100 | tr '\n' ' ') | wc -l
```

Bad input (a non-number, a duplicate, or a value outside the int range) prints `Error`. A list that is already sorted prints nothing.

## How it works

- Two numbers take one swap at most, and three take two moves at most.
- For longer lists, everything but three numbers moves to b, the smaller half first when there are more than six. The three left on a are sorted.
- Each number on b then gets a cost: how many rotations it takes to bring it to the top of b, and to turn a so it lands in the right place. The cheapest number goes first, and `rr` or `rrr` rotate both stacks at once whenever they can.
- A final rotation brings the smallest number to the top.

## Results

Measured over 20 random runs each:

| Numbers | Average moves | Worst |
|---|---|---|
| 100 | 591 | 648 |
| 500 | 4733 | 4931 |

Both are under Hive's limits for full marks (700 and 5500).
