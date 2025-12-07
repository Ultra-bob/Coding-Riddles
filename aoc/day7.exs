IO.stream()
|> Enum.map(&String.trim/1)
|> Enum.map(&String.graphemes/1)
|> Enum.reduce({MapSet.new(), 0}, fn row, {beam_locs, total} ->
  # IO.inspect({row, {beam_locs, total}})
  if MapSet.size(beam_locs) == 0 do
    # IO.inspect(Enum.find_index(row, &(&1 == "S")))
    {MapSet.put(beam_locs, Enum.find_index(row, &(&1 == "S"))), 0}
  else
    {new_beams, splits} = Enum.reduce(beam_locs, {beam_locs, 0}, fn loc, {new_locs, splits} ->
      if (Enum.at(row, loc) == "^") do
        {new_locs
        |> MapSet.delete(loc)
        |> MapSet.put(loc+1)
        |> MapSet.put(loc-1),
        splits + 1}
      else
        {new_locs, splits}
      end
    end)
    {new_beams, total + splits}
  end
end)
|> IO.inspect()
