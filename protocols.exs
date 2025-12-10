

#protocols are a mechanism to achieve polymorphism in elixir where you want the
#behavior to vary depending on the data type.

#===simple utility module that would tell us the type of input variable

defmodule Utility do
  def type(value) when is_binary(value), do: "string"
  def type(value) when is_integer(value), do: "integer"
  #... other implementations ....
end

#protocols allow us to extend the original behavior for as many data types as we need.
#dispatching on a protocol is available to any data type that has implemented the
#protocol and a protocol can be implemented by anyone, at anytime

#===now using a protocol
defprotocol Utility do
  @spec type(t) :: String.t()
  def type(value)
end

defimpl Utility, for: BitString do
  def type(_value), do: "string"
end

defimpl Utility, for: Integer do
  def type(_value), do: "integer"
end

#we define the protocol using defprotocol
#==funcs defined in aprotocol may have more than one input, but the dispatching
#== will always be based on the data type of the first input

# tuple_size(tuple) and byte_size(binary) donot depend on the tuple and binary size
# as the info is pre-computed in the data structure

defprotocol Size do
  @doc "Calculates the size (and not the length!) of a data structure"
  def size(data)
end

#the Size protocol expects a fucntion called Size that receives one argument(the data
# structure we want to know the size of) to be implemented.

defimpl Size, for: BitString do
  def size(string), do: byte_size(string)
end

defimpl Size, for: Map do
  def size(map), do: map_size(map)
end

defimpl Size, for: Tuple do
  def size(tuple), do: tuple_size(tuple)
end

#==No implementation for the Size protocol for lists as there is no size
# information pre-computed for lists, and the length of a list has to be computed

#===protocols and structs===
#although structs are maps, they donot share protocol immplementations with maps.

defimpl Size, for: MapSet do
  def size(set), do: Map.size(set)
end

# deriving ==>
defimpl Size, for Any do
  def size(_), do: 0
end


defmodule OtherUser do
  @derive [Size]
  defstruct [:name, :age]
end


#Another alternative to @derive is to explicitly tell teh protocol to fallback
#to Any when an implementation cannot be found. achieved by setting
# @fallback_to_any to true in protocol defn

defprotocol Size do
  @fallback_to_any true
  def size(data)
end

defimmpl Size, for: Any do
  def size(_), do: 0
end


Enum.map([1, 2, 3], fn x -> x * 2 end)

#===the Inspect protocol is the protocol ued to transfomr any data structure into
#a textual represenation

#===regular expressions===
# the i modifier makes a regular expression case insensitive
"HELLO" =~ ~r/hello/ #= false
"HELLO" =~ ~r/hello/i #= true

#==documentation===
@doc ~S"""
Converts double-quotes to single quotes.
## Examples
  iex> convert("\"foo\"")
  "'foo'"
"""
def converrt(...)
