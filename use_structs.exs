

#===understand structs===
#== they are similar to structs===

map = %{a: 1, b: 2} # => %{a: 1, b: 2}
map[:a] # => 1
%{map | a: 3} # => updating %{a: 3, b: 2}

#==structs are exts built ontop of maps that provide compile-time
# checks and default values

defmodule User do
  defstruct name: "John", age: 27
end

# defstruct defines what fields the struct will have along with their
# default values. structs take the name of the module they are defined in

#=== check out this===
john = %User{} # => %User{age: 28, name: "John"}
john.name
jane = %{john | name: "Jane"}


#===dynamic struct updates===
john = %User{name: "Jose", age: 30} #==> %User{age: 20, name: "Jose}
updates = [name: "John", age: 40]
struct!(john, updates)

(%{john | name: "Jose"}) #use the map update syntax when you know the
#exact fields at compile time, always use struct!/2 instead of Map funcs
# to preserve struct integrity.
