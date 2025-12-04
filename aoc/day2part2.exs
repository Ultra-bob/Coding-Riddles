is_invalid = fn digits ->
  Enum.map(1..Integer.floor_div(length(digits), 2), fn i ->
    if rem(length(digits), i) != 0 do
      false
    else
      first_chunk = Enum.take(digits, i)
      Enum.chunk_every(digits, i)
      |> Enum.map(&(&1 == first_chunk))
      |> Enum.all?()
    end
  end)
  |> Enum.any?()
end

IO.gets("")
|> String.split(",")
|> Enum.map(fn range ->
  [range_start, range_end] = String.split(range, "-")
  Enum.reduce(String.to_integer(range_start)..String.to_integer(range_end), 0, fn num, total ->
    digits = Integer.digits(num)
    if length(digits) <= 1 or not is_invalid.(digits) do
      total
    else
      total + num
    end
  end)
end)
|> Enum.sum()
|> IO.inspect()
