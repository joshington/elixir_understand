

for n <- [1, 2, 3, 4], do: n * n
#a comprehension is made of 3 parts;generators, filters and collectables

#===generators and filters
# n <- [1, 2, 3, 4] = generator, it is literally generating values to be
# used in the comprehension, any enumerable can be passed on the right hand
# side of the generator expression

#==generator expressions also support pattern matching on their left-hand side
#all non-matching patterns are ignored.

values = [good: 1, good: 2, bad: 3, good: 4]
for {:good, n} <- values, do: n * n
#[1,4,16]

for n <- 0,..5, rem(n, 3) == 0, do: n * n # [0, 9]

#comprehensions also allow multiple generators and filters to be given


#comprehensions discard all elements for which the filter expression
#returns false or nil, all other values are selected

#===comprehensions generally provide a much more concise representation
#than using the equivalent funcs from the Enum and Stream modules.
#comprehensions also allow multiple generators and filters to be given
#


dirs = ["/home/mikey", "/home/james"]

for dir <- dirs,   #first iteration over the dirs list
  file <- File.ls!(dir),
  path = Path.join(dir, file),
  File.regular?(path) do
    File.stat!(path).size
  end

#File.ls!(dir) =>  function is called to list the contents of the directory
# specified by dir. it returns a list of filenames or raises an error
# if it cant read the directory (because of the ! suffix)

# == for each directory(dir), this step iterates over the filenames (file) in
#that directory

#path = Path.join(dir, file) => for each file in the directory, this line combines the
# directory path(dir) and the filename(file) into a full file path(path).This is done
#using Path.join/2, which ensures that the file path is correctly formed.

#== File.regular?(path) - checks if the file at path is a regular file(not a directory or)
# special file. it returns true if the file is aregular file, and false otherwise.

#==this cond filters out directories or non-regular files from further processing.

#=== Body of the comprehension===
#==> File.stat!(path).size - For each regular file, File.stat!(path) retrieves the file's
# metadata and .size accesses the size of the file in bytes.
# ==> The ! indicates that the func, will raise an error if it fails to get the file's
# statistics (if the file doesnt exist)

#====multiple generators can also be used to calculate the cartesian product of 2 lists

for i <- [:a, :b, :c], j <- [1, 2], do:  {i, j}


#variable assignments inside the comprehension, be it in generators, filters or inside the
#block, are not reflected outside of the comprehension.

#A bitstring generator can be mixed with regular enumerable generators and supports
#filters aswell.


#=== The :into option -> all the comprehensions returned lists as their result.
# However the result of a comprehension can be inserted into different data structures
# by passing the :into option to the

#==a bitstring generator can be used with the :into option in order to easily remove
#all spaces in a string


for <<c <- " hello world ">>, c != ?\s,  into: "", do: <<c>>
#==here is a breakdown for the above
# = the above is a binary comprehension used to process a string at the byte/character level
#=== for <<c <- " hello world ">>
# this pattern <<c <- binary>> iterates over each byte in the given binary
# a string like " hello world " is a UTF-8 binary, so this iterates through each xter
# (ASCII in this case).
# on each iteration, c becomes the byte value of each xter.
# => ?\s - the elixir character literal for a space (" "). - filters out spaces.
# only xters not equal to a space are allowed thru.

#== into: "" - tells the comprehension to build the output into a bianry (string)
#== if into were omitted, you'd get a list instead.
#since its an empty string "", the result becomes a concatenated binary.

#== do:<<c>>
#-- for each filtered byte c, it is wrapped back into a 1-byte binary using <<c>>.
# these are appended to the output string.

#== it is equivalent to this===
# String.replace(" hello world ", " ", "")

#===Sets, maps and other dictionaries can also be given to the :into option
#:into accepts any structure that implements the Collectable protocol.

#===a common use case of :into can be transforming values in a map.

for {key, val} <- %{"a" => 1, "b" => 2}, into: %{}, do: {key, val * val}

#=== using Streams, since the IO module provides streams(that are both Enumerables
# and Collectable an echo terminal that echoes back the upcased version of whatever
#) is typed

stream = IO.stream(:stdio, :line)
for line <- stream, into: stream do
  String.upcase(line) <> "\n"
end


#===comprehensions support other options, such as :reduce and :uniq
