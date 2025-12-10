

#== a function defined with def/2 can be invoked from other
#modules while a private func can only be invoked locally

defmodule Math do
  def sum(a, b) do
    do_sum(a, b)
  end

  defp do_sum(a, b) do
    a + b
  end
  #priavte funcs are declared with defp

  #def zero?(0) do
  #  true
  #end

  #def zero?(x) when is_integer(x) do
  #  false
  #end
  def zero?(0), do: true
  def zero?(x) when is_integer(x), do: false
end

IO.puts Math.sum(1, 2) # => 3
IO.puts Math.do_sum(1, 2) #=>
