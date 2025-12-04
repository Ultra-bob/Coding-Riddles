IO.stream()
|> Enum.reduce({50, 0}, fn val, {dial, zeroes} ->
    {addition, _} = val |> String.replace_prefix("L", "-") |> String.replace_prefix("R", "") |> Integer.parse
    new_dial = Integer.mod(dial + addition, 100)
    bonus_zeroes = abs(div(addition, 100))
    {new_dial, zeroes + bonus_zeroes + (if not (new_dial == dial or dial == 0) and ((addition > 0 != new_dial > dial) or new_dial == 0) do 1 else 0 end)}
  end)
|> IO.inspect
