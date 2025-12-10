apply_buttons = fn state, buttons ->
  state
  |> Enum.with_index()
  |> Enum.map(fn {current, index} ->
    if index in buttons do
      not current
    else
      current
    end
  end)
end

explore = fn target, q, self ->
  case :queue.out(q) do
    {:empty, _} -> 1000000

    {{:value, {state, _, depth}}, _} when state == target -> depth

    {{:value, {state, buttons, depth}}, rest_q} ->
      next_moves = Enum.map(buttons, fn button ->
        {apply_buttons.(state, button), List.delete(buttons, button), depth + 1}
      end)

      # Efficiently push to back of queue
      new_q = Enum.reduce(next_moves, rest_q, &:queue.in/2)
      self.(target, new_q, self)
  end
end

IO.stream()
|> Enum.map(&String.trim/1)
|> Enum.map(fn line ->
  [pattern | rest] = String.split(line)

  target = pattern
  |> String.graphemes()
  |> Enum.slice(1..-2//1)
  |> Enum.map(fn char ->
    case char do
      "#" -> true
      "." -> false
    end
  end)
  # |> List.to_tuple()

  buttons = rest
  |> Enum.drop(-1)
  |> Enum.map(&String.slice(&1, 1..-2//1))
  |> Enum.map(&String.split(&1, ","))
  |> Enum.map(fn nums ->
    Enum.map(nums, &String.to_integer/1)
  end)
  # |> Enum.map(&List.to_tuple/1)

  {target, buttons}
end)
|> Enum.with_index()
|> Enum.map(fn {{target, buttons}, i} ->
  IO.inspect(i)
  # Assuming initial variables: target, initial_state, all_buttons
  initial_queue = :queue.from_list([{List.duplicate(false, length(target)), buttons, 0}])

  # Call the function
  result = explore.(target, initial_queue, explore)
end)
|> IO.inspect()
|> Enum.sum()
|> IO.inspect()
