

defmodule MyApp.Hello  do
  @moduledoc """
  This is the Hello module
  """
  @moduledoc since: "1.0.0"

  @doc """
  says hello to the given `name`.

  REturns
  """
end

fruits = ["apple", "banana", "orange"]
counts = [3, 1, 6]
Enum.zip_reduce(fruits, counts, 0, fn fruit, count, acc ->
  price = if fruit =~ "e", do: count * 2, else: count
  acc + price
end)


fruits = ["apple", "banana", "orange"]
counts = [3, 1, 6]
Enum.zip_with(fruits, counts, fn fruit, count ->
  %{fruit: fruit, count: count}
end)
[
  %{fruit: "apple", count: 3},
  %{fruit: "banana", count: 1},
  %{fruit: "orange", count: 6}
]

cart |> Enum.map(&{&1.fruit, &1.count}) |> Enum.unzip()
{["apple", "banana", "orange"], [3, 1, 6]}
