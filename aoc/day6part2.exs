IO.stream()
|> Enum.map(fn line ->
  String.graphemes(line)
end)
|> Enum.zip()
|> Enum.map(&Tuple.to_list/1)
|> Enum.reduce({0, 0, ""}, fn row, {grand_total, running, op} ->
  num = Enum.map(row, fn char ->
    case Integer.parse(char) do
      {integer, _} -> integer
      :error -> :nil
    end
  end)
  |> Enum.filter(&(&1 != nil))
  |> Integer.undigits()
  cond do
    Enum.at(row, -1) == "*" ->
      {grand_total + running, num, "*"}
    Enum.at(row, -1) == "+" ->
      {grand_total + running, num, "+"}
    num == 0 ->
      {grand_total, running, op}
    op == "*" ->
      {grand_total, running * num, op}
    op == "+" ->
      {grand_total, running + num, op}
  end
end)
|> then(fn {total, running, _} -> total + running end)
|> IO.inspect()
