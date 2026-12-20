# Grow the CPU pool, run hundreds of two-leaf turns, then use the full
# tree again. Each pair adds 3; a depth-10 tree sums 1024 leaves whose
# mean is the seed + 5 (right edges) + 1 (leaf).
import Base

def leaf(i: U32) -> U32:
  U32.inc(i)

def pairs(n: Nat, +i: U32) -> U32:
  match n:
    case 0n:
      i
    case 1n+p:
      a b = leaf(i) leaf(U32.inc(i))
      pairs(p, U32.sub(U32.add(a, b), i))

def tree(+d: Nat, +i: U32) -> U32:
  match d:
    case 0n:
      leaf(i)
    case 1n+p:
      a b = tree(p, i) tree(p, U32.inc(i))
      U32.add(a, b)

def main() -> IO(Unit):
  IO.print(U32.show(tree(10n, pairs(300n, tree(10n, 0)))))

#|7219200
