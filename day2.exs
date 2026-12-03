IO.puts("Advent Of Code Day 2")

inputs = File.read!("inputs/d2.txt") |> String.trim() |> String.codepoints()
posVals = %{"r" => 1, "o" => 2, "y" => 3, "g" => 4, "b" => 5, "v" => 6}

inputFreqs = Enum.frequencies(inputs)
presentLetters =
  Map.keys(inputFreqs)
  |> Enum.sort(&(Map.get(posVals, &1) < Map.get(posVals, &2)))
  |> Enum.reverse_slice(1, 7)

getForwardDistance = fn x, y ->
  if x < y do
    y - x
  else
    6 - x + y
  end
end

getFullDistance = fn defInputs ->
  {_i, val} = List.foldl(defInputs, {1, 0},
    fn x, {prev, distance} ->
      {Map.get(posVals, x), distance + getForwardDistance.(prev, Map.get(posVals, x))}
    end
  )
  val
end

partOne = getFullDistance.(inputs)
partTwo = (Map.values(inputFreqs) |> List.foldl(0, fn x, acc -> acc + (x - 1) * 6 end)) + getFullDistance.(presentLetters)

IO.puts("Part 1: #{partOne}")
IO.puts("Part 2: #{partTwo}")
