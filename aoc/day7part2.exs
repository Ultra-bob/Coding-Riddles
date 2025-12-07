IO.stream()
|> Enum.map(&String.trim/1)
|> Enum.map(&String.graphemes/1)
|> Enum.reduce(Map.new(), fn row, beam_locs ->
  # IO.inspect(row)
  # IO.inspect(beam_locs)
  if Enum.empty?(beam_locs) do
    Map.put(beam_locs, Enum.find_index(row, &(&1 == "S")), 1)
  else
    Enum.reduce(beam_locs, beam_locs, fn {loc, beams}, new_locs ->
      if (Enum.at(row, loc) == "^") do
        new_locs
        |> Map.delete(loc)
        |> Map.update(loc+1, beams, &(&1 + beams))
        |> Map.update(loc-1, beams, &(&1 + beams))
      else
        new_locs
      end
    end)
  end
end)
|> Map.values()
# |> IO.inspect()
|> Enum.sum()
|> IO.inspect()
