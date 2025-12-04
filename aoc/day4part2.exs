grid = IO.stream() |> Enum.map(fn line ->
  line |> String.trim() |> String.graphemes() |> Enum.map(&Map.fetch!(%{"." => :air, "@" => :roll}, &1))
end)

IO.inspect(grid)

rows = length(grid)
cols = length(Enum.at(grid, 0))

get_value = fn (grid, row, col) ->
  if row >= rows or row < 0 or col >= cols or col < 0 do
    :air
  else
    grid |> Enum.at(row) |> Enum.at(col)
  end
end

get_nearby = fn (grid, row, col) ->
  Enum.map([
    {-1, 0},
    {1, 0},
    {0, 1},
    {0, -1},
    {1, 1},
    {-1, 1},
    {1, -1},
    {-1, -1}
  ],
    fn {row_offset, col_offset} ->
      if get_value.(grid, row + row_offset, col + col_offset) == :roll do
        1
      else
        0
      end
    end
  ) |> Enum.sum()
end

pickup_rolls = fn grid, count, self ->
  # IO.inspect(grid)
  {new_grid, total} = Enum.map_reduce(0..rows-1, 0, fn row, acc ->
    {new_row, count} = Enum.map_reduce(0..cols-1, 0, fn col, acc ->
      if get_value.(grid, row, col) == :roll and get_nearby.(grid, row, col) < 4 do
        {:air, acc + 1}
      else
        {get_value.(grid, row, col), acc}
      end
    end)
    {new_row, acc + count}
  end)
  if (total == 0) do
    count
  else
    self.(new_grid, count + total, self)
  end
end

IO.inspect(pickup_rolls.(grid, 0, pickup_rolls))
