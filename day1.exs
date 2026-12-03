IO.puts("Advent Of Code Day 1")

input = File.read!("inputs/d1.txt") |> String.split(~r/\R/)
uniqueNumFreqs = Enum.frequencies(input)

solution = fn part ->
  List.keysort(
    Map.to_list(uniqueNumFreqs),
    1,
    if(part == 2, do: :asc, else: :desc)
  )
  |> Enum.take(3)
  |> Enum.reduce(1, fn {x, _y}, acc -> String.to_integer(x) * acc end)
end

IO.puts("Part 1: #{solution.(1)}")
IO.puts("Part 2: #{solution.(2)}")
