


defmodule  Product do
  defstruct [:name] # ==> if you dont specify a default key value
  #when defining a struct, nil will be assumed.
end

#Product{} => %Product{name: nil}
#you can define a structure combining both fields with explicit default values
#and implicit nil values. Here you must first specify the fields with
#implicity default to nil

defmodule User do
  defstruct [:email, name: "John", age: 30]
end
# %User{} => %User{age: 30, email: nil, name: "John"}

#===you can also enforce that certain keys have to be specified when
#creating the struct  via the @enforce_keys module attribute.

defmodule Car do
  @enforce_keys [:make]
  defstruct [:model, :make]
end

#enforcing keys provides a simple compile-time guarantee to aid devs
#when building structs. it is not enforced on updates and it doesnot
#provide any sort of value-validation.



