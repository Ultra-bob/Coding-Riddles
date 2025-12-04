IO.stream()
|> Enum.reduce({50, 0}, fn val, {dial, zeroes} ->
    {addition, _} = val |> String.replace_prefix("L", "-") |> String.replace_prefix("R", "") |> Integer.parse
    new_dial = Integer.mod(dial + addition, 100)
    {new_dial, if new_dial == 0 do zeroes + 1 else zeroes end}
  end)
|> IO.inspect
