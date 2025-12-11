tiles = File.stream!("input.txt")
|> Enum.map(fn line ->
  line
  |> String.trim()
  |> String.split(",")
  |> Enum.map(&String.to_integer/1)
  |> Enum.to_list()
  |> List.to_tuple()
end)

edges = Enum.chunk_every(tiles, 2, 1, Enum.take(tiles, 1))
|> Enum.map(fn [{x1, y1}, {x2, y2}] ->
  cond do
    x1 == x2 -> # vertical edge
      {:vertical, x1, min(y1, y2), max(y1, y2)}
    y1 == y2 -> # horizontal edge
      {:horizontal, y1, min(x1, x2), max(x1, x2)}
  end
end)

# IO.inspect(edges)

Enum.flat_map(tiles, fn {x1, y1} ->
  Enum.map(tiles, fn {x2, y2} ->
    {(abs(x1 - x2) + 1) * (abs(y1 - y2) + 1), {x1, y1}, {x2, y2}}
  end)
end)
|> Enum.sort(:desc)
# |> IO.inspect()
|> Enum.find(fn {_, {x1, y1}, {x2, y2}} ->
  {min_x, max_x} = {min(x1, x2), max(x1, x2)}
  {min_y, max_y} = {min(y1, y2), max(y1, y2)}
  not Enum.any?(edges, fn edges ->
    case edges do
      {:horizontal, edge_y, edge_min_x, edge_max_x} ->
        edge_y > min_y and edge_y < max_y and not (edge_max_x <= min_x or edge_min_x >= max_x)
      {:vertical, edge_x, edge_min_y, edge_max_y} ->
        edge_x > min_x and edge_x < max_x and not (edge_max_y <= min_y or edge_min_y >= max_y)
    end
  end)
end)
|> IO.inspect()
