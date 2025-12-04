IO.stream()
|> Enum.map(fn line ->
  digits = line |> String.trim() |> String.to_integer() |> Integer.digits()
  {tens, idx} = Enum.take(digits, length(digits)-1) |> Enum.with_index() |> Enum.max_by(fn {digit, _i} -> digit end)
  ones = Enum.slice(digits, idx+1..length(digits)) |> Enum.max()
  tens * 10 + ones
end)
|> Enum.sum()
|> IO.inspect()
