IO.stream()
|> Enum.map(fn line ->
  String.split(line)
end)
|> Enum.zip()
|> Enum.map(&Tuple.to_list/1)
|> Enum.map(fn cols ->
  [op | nums] = Enum.reverse(cols)
  Enum.reduce(nums |> Enum.map(&String.to_integer(&1)), fn num, acc ->
    if op == "*" do
      num * acc
    else
      num + acc
    end
  end)
end)
|> Enum.sum
|> IO.inspect
