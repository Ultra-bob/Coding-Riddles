IO.stream()
|> Enum.map(fn line ->
  String.split(line,)
end)
|> Enum.zip()
|> Enum.map(&Tuple.to_list/1)
|> Enum.map(fn cols ->
  [op | nums] = Enum.reverse(cols)
  nums
  |> Enum.map(&(&1 |> String.to_integer |> Integer.digits))
  |> Transposer.transpose()
  |> IO.inspect()
  |> Enum.map(&(&1 |> Enum.reverse() |> Integer.undigits()))
  |> Enum.reduce(fn num, acc ->
    if op == "*" do
      num * acc
    else
      num + acc
    end
  end)
end)
|> Enum.sum
|> IO.inspect()
