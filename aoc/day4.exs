grid = IO.stream() |> Enum.map(fn line -> line |> String.trim() |> String.graphemes() end)

# IO.inspect(grid)

rows = length(grid)
cols = length(Enum.at(grid, 0))

get_value = fn (row, col) ->
  if row >= rows or row < 0 or col >= cols or col < 0 do
    "."
  else
    grid |> Enum.at(row) |> Enum.at(col)
  end
end

get_nearby = fn (row, col) ->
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
      if get_value.(row + row_offset, col + col_offset) == "@" do
        1
      else
        0
      end
    end
  ) |> Enum.sum()
end

Enum.flat_map(0..rows-1, fn row ->
  Enum.map(0..cols-1, fn col ->
    if get_value.(row, col) == "@" and get_nearby.(row, col) < 4 do
      # IO.inspect({row, col})
      1
    else
      0
    end
  end)
end)
|> Enum.sum()
|> IO.inspect()
