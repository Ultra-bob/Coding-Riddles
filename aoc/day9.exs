tiles = IO.stream()
|> Enum.map(fn line ->
  line
  |> String.trim()
  |> String.split(",")
  |> Enum.map(&String.to_integer/1)
  |> Enum.to_list()
  |> List.to_tuple()
end)

largest_area = Enum.flat_map(tiles, fn tile ->
  {x1, y1} = tile
  Enum.map(tiles, fn {x2, y2} ->
    (abs(x1 - x2) + 1) * (abs(y1 - y2) + 1)
  end)
end)
|> Enum.max()

IO.inspect(largest_area)
