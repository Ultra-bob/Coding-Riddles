defmodule InputReader do
  def get_lines_until_blank(lines \\ []) do
    case IO.gets("") do
      "\n" -> # A blank line was entered
        lines |> Enum.reverse() |> Enum.map(&String.trim/1)
      line -> # A non-blank line was entered
        get_lines_until_blank([line | lines])
    end
  end
end

InputReader.get_lines_until_blank()
|> Enum.map(fn line ->
  [first, last] = String.split(line, "-") |> Enum.map(&String.to_integer(&1))
  first..last
end)
|> Enum.sort(&(&1.first < &2.first))
|> Enum.reduce([1..1], fn range, acc -> # start with 1..1 in the accumulator to prevent match errors
  [head | tail] = acc
  # IO.inspect({range, head})
  if Range.disjoint?(head, range) do
    [range | acc]
  else
    [Range.new(
      min(range.first, head.first),
      max(range.last, head.last)
    ) | tail]
  end
end)
|> Enum.reduce(0, &(Range.size(&1) + &2))
|> Kernel.-(1)
|> IO.inspect()
