defmodule InputReader do
  # google ai overview generated this module as a helper, all other code written by me
  def get_lines_until_blank(lines \\ []) do
    case IO.gets("") do
      "\n" -> # A blank line was entered
        lines |> Enum.reverse() |> Enum.map(&String.trim/1)
      line -> # A non-blank line was entered
        get_lines_until_blank([line | lines])
    end
  end
end

ranges = InputReader.get_lines_until_blank()
|> Enum.map(fn line ->
  [first, last] = String.split(line, "-")
  String.to_integer(first)..String.to_integer(last)
end)

# IO.inspect(ranges)

total = IO.stream()
|> Enum.filter(fn line ->
  num = line |> String.trim() |> String.to_integer()
  Enum.any?(ranges, &(num in &1))
end)
|> length()

IO.inspect(total)
