IO.gets("")
|> String.split(",")
|> Enum.map(fn range ->
  [range_start, range_end] = String.split(range, "-")
  Enum.reduce(String.to_integer(range_start)..String.to_integer(range_end), 0, fn num, total ->
    digits = Integer.digits(num)
    num_digits = length(digits)
    if rem(num_digits, 2) != 0 or Enum.take(digits, Integer.floor_div(num_digits, 2)) != Enum.take(digits, -Integer.floor_div(num_digits, 2)) do
      total
    else
      total + num
    end
  end)
end)
|> Enum.sum()
|> IO.inspect()
