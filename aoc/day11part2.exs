machine_map = File.stream!("input.txt")
|> Enum.map(&String.trim/1)
|> Enum.reduce(Map.new(), fn line, mapping ->
  [label, outputs] = String.split(line, ":")
  Map.put(mapping, label, String.split(outputs))
end)
# |> IO.inspect()

# Code is more complicated than necessary because memoization was needed to finish in a reasonable time
count_paths_cached = fn (position, dest, cache, self) ->
  cond do
    position == dest ->
      {1, cache}
    position == "out" ->
      {0, cache}
    Map.has_key?(cache, position) ->
      # IO.puts("CACHE HIT #{position}")
      {Map.get(cache, position), cache}
    true ->
      # IO.puts("CACHE MISS #{position}")
      {result, new_cache} = Map.get(machine_map, position)
      |> Enum.reduce({0, cache}, fn pos, {total, current_cache} ->
        {child_paths, new_cache} = self.(pos, dest, current_cache, self)
        {total + child_paths, new_cache}
      end)
      {result, Map.put(new_cache, position, result)}
  end
end

count_paths = fn (start, dest) ->
  {count, _} = count_paths_cached.(start, dest, Map.new(), count_paths_cached)
  count
end

# key insight: all valid paths must either be svr -> dac -> fft -> out or svr -> fft -> dac -> out
valid_dac_first_paths =
  count_paths.("svr", "dac")
  * count_paths.("dac", "fft")
  * count_paths.("fft", "out")

valid_fft_first_paths =
  count_paths.("svr", "fft")
  * count_paths.("fft", "dac")
  * count_paths.("dac", "out")

IO.inspect(valid_dac_first_paths + valid_fft_first_paths)
