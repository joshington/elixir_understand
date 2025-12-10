

defmodule MyError do
  defexception message: "default message"
end

#Erros can be rescued using the try/rescue construct
try do
  raise "oops"
rescue
  e in RuntimeError -> e
end

#Elixir provides a File.read func which returns a tuple containing information
#about whether the file was opened succ

File.read("hello") #==> returns {:error, :enoent}
File.write("hello", "world") #returns => :ok
File.read("hello")  #=> {:ok, "world"}

case File.read("hello") do
  {:ok, body} -> IO.puts("Success: #{body}")
  {:error, reason} -> IO.puts("Error: #{reason}")
end


#==using Reraise
try do
rescue
  e ->
    Logger.error(Exception.format(:error, e, __STACKTRACE__))
    reraise e, __STACKTRACE__
end

#In elixir, throws are preferred over errror handling
#==avalue can be thrown and later be caught, throw and catch are reserved for situations
#where it is not possible to retrieve a value unless by usng throw
try do
  Enum.each(-50..50, fn x -> 
    if rem(x, 13) == 0, do: throw(x)  
  end)
  "Got nothing"
catch
  x -> "Got #{x}"
end

#catch can also be used within a function body without amatching try
defmodule Example do
  def matched_catch do
    exit(:timeout)
  catch
    :exit, :timeout -> 
      {:error, :timeout}
  end
  
  def mismatched_catch do
    exit(:timeout)
  catch
    #sicne no clause matches, this catch will have no effect
    :exit, :explosion ->
      {:error, :explosion}
  end
end

#===How to use AFter==
#The after clause will be executed regardless of whether or not the tried block succeeds