IO.stream()
|> Enum.map(fn line ->
  digits = line |> String.trim() |> String.to_integer() |> Integer.digits()
  indexed = Enum.with_index(digits)
  # IO.inspect(indexed)

  {final_value, _final_index} =
    Enum.reduce(12..1//-1, {0, 1}, fn i, {acc_value, acc_search_index} ->
      candidates = Enum.slice(indexed, acc_search_index-1..length(digits)-i)
      # IO.inspect({acc_value, acc_search_index})
      # IO.inspect(candidates)
      {largest, found_index} = Enum.max_by(candidates, fn {digit, _idx} -> digit end)
      # IO.inspect(found_index)
      new_value = acc_value + largest * Integer.pow(10, i-1)

      {new_value, found_index + 2}
    end)

  final_value
end)
|> Enum.sum()
|> IO.inspect()
