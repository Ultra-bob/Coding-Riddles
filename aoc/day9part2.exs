tiles = IO.stream()
|> Enum.map(fn line ->
  line
  |> String.trim()
  |> String.split(",")
  |> Enum.map(&String.to_integer/1)
  |> Enum.to_list()
  |> List.to_tuple()
end)

largest_area = Enum.flat_map(tiles, fn {x1, y1} ->
  Enum.map(tiles, fn {x2, y2} ->
    {(abs(x1 - x2) + 1) * (abs(y1 - y2) + 1), {x1, y1}, {x2, y2}}
  end)
end)
|> Enum.sort(:desc)
|> IO.inspect()
|> Enum.reject(fn {_, {x1, y1}, {x2, y2}} ->
  Enum.any?(tiles, fn {x, y} ->
    min(x1, x2) < x and x < max(x1, x2)
    and
    min(y1, y2) < y and y < max(y1, y2)
  end)
end)
|> IO.inspect()
