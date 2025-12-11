machine_map = File.stream!("input.txt")
|> Enum.map(&String.trim/1)
|> Enum.reduce(Map.new(), fn line, mapping ->
  [label, outputs] = String.split(line, ":")
  Map.put(mapping, label, String.split(outputs))
end)
|> IO.inspect()

traverse = fn (position, self) ->
  cond do
    position == "out" ->
      1
    true ->
      Map.get(machine_map, position) |> Enum.map(&self.(&1, self)) |> Enum.sum()
  end
end

traverse.("you", traverse)
|> IO.inspect()
