


#===recursion===
#=== data structures in elixir are immutable, functional langs rely on
# recursion; a func is called recursively until a cond is reached that
# stops the recursive action from continuing. No data is mutated in this
#process

defmodule Recursion do
  def print_multiple_times(msg, n) when n > 0 do
    IO.puts(msg)
    print_multiple_times(msg, n - 1)
  end

  def print_multiple_times(_msg, 0) do
    :ok
  end
end

Recursion.print_multiple_times("Hello!", 3)

#===Reduce and map algorithms

defmodule Math do
  def sum_list([head | tail], accumulator) do
    sum_list(tail, head + accumulator)
  end

  def sum_list([], accumulator) do
    accumulator
  end
end

IO.puts Math.sum_list([1, 2, 3], 0)


defmodule Math do
  def double_each([head | tail]) do
    [head * 2 | double_each(tail)]
  end

  def double_each([]) do
    []
  end
end

Math.double_each([1, 2, 3]) #=> [2, 4, 6]

#===using Enum over the above cases===
Enum.reduce([1, 2, 3], 0, fn x, acc -> x + acc end)

iex(1)> Enum.reduce([1, 2, 3], 0, fn x, acc -> x + acc end)
6
iex(2)> Enum.map([1, 2, 3], fn x -> x * 2 end)
[2, 4, 6]
iex(3)> Enum.reduce([1, 2, 3], 0, &+/2)
6
iex(4)> Enum.map([1, 2, 3], &(&1 * 2))


Enum.map(1..3, fn x -> x * 2 end) # [2, 4, 6]
Enum.reduce(1..3, 0, &+/2)

#===the funcs in the ENum module are polymorphic because they can  work
# with diverse data types. The funcs in the Enum module can work with
#any data type that implements the Enumerable protocol.

#===this is super cool===
odd? = fn x -> rem(x, 2) != 0 end
Enum.filter(1..3, odd?)  #this here would return => [1, 3]

#===the pipe operator==
  
1..100_000 |> Stream.map(&(&1 * 3)) |> Stream.filter(odd?) |> Enum.sum()

#===Enum and Stream
