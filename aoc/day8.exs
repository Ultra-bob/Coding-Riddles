boxes = IO.stream()
|> Enum.map(
  fn line ->
    line
    |> String.trim()
    |> String.split(",")
    |> Enum.map(&String.to_integer/1)
    |> List.to_tuple()
  end
)

indexed = Enum.with_index(boxes)
distance = fn pos1, pos2 ->
  Enum.zip(Tuple.to_list(pos1), Tuple.to_list(pos2))
  |> Enum.map(fn {c1, c2} -> (c1-c2) ** 2 end)
  |> Enum.sum()
  |> :math.sqrt()
end

distances = Enum.flat_map(indexed, fn {box, index} ->
  Enum.map(Enum.slice(indexed, index..length(indexed)), fn {comparison_box, comp_index} ->
    {index, comp_index, distance.(box, comparison_box)}
  end)
end)
|> Enum.reject(fn {i, j, _} -> i == j end)
|> Enum.sort(&(elem(&1, 2) <= elem(&2, 2)))

{circuits, _} = distances |> Enum.take(10) |> Enum.reduce({Map.new(), 0}, fn {c1, c2, _dist}, {connections, current_id} ->
  IO.inspect({Enum.at(boxes, c1), Enum.at(boxes, c2)})
  cond do
    Map.has_key?(connections, c1) and Map.has_key?(connections, c2) and Map.get(connections, c1) != Map.get(connections, c2) ->
      old_id = Map.get(c2)
      new_id = Map.get(c1)
      old_id = Map.get(connections, c2)
      new_id = Map.get(connections, c1)

      updated_connections =
        Map.new(connections, fn {node, circuit_id} ->
          new_value = if circuit_id == old_id, do: new_id, else: circuit_id
          {node, new_value}
        end)

      {updated_connections, current_id}
    Map.has_key?(connections, c1) ->
      {Map.put(connections, c2, Map.get(connections, c1)), current_id}
    Map.has_key?(connections, c2) ->
      {Map.put(connections, c1, Map.get(connections, c2)), current_id}
    true ->
      {Map.put(connections, c1, current_id)
      |> Map.put(c2, current_id), current_id + 1}
  end
end)

circuits
|> Map.values()
|> Enum.frequencies()
|> Map.values()
|> Enum.sort(:desc)
|> IO.inspect()
|> Enum.take(3)
|> Enum.product()
|> IO.inspect()
