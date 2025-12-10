apply_buttons = fn state, buttons ->
  state
  |> Enum.with_index()
  |> Enum.map(fn {value, index} ->
    if index in buttons do
      value + 1
    else
      value
    end
  end)
end

explore = fn target, q, self ->
  case :queue.out(q) do
    {:empty, _} -> 1000000

    {{:value, {state, _, depth}}, _} when state == target -> depth

    {{:value, {state, buttons, depth}}, rest_q} ->
      next_moves = Enum.map(buttons, fn button ->
        {apply_buttons.(state, button), buttons, depth + 1}
      end)

      ok_moves = Enum.reject(next_moves, fn {state, _, _} ->
        Enum.any?(Enum.zip(target, state), fn {target_value, current_value} ->
          current_value > target_value
        end)
      end)

      # Efficiently push to back of queue
      new_q = Enum.reduce(ok_moves, rest_q, &:queue.in/2)
      self.(target, new_q, self)
  end
end

IO.stream()
|> Enum.map(&String.trim/1)
|> Enum.map(fn line ->
  [_ | rest] = String.split(line)

  target = rest
  |> Enum.at(-1)
  |> String.slice(1..-2//1)
  |> String.split(",")
  |> Enum.map(&String.to_integer/1)


  buttons = rest
  |> Enum.drop(-1)
  |> Enum.map(&String.slice(&1, 1..-2//1))
  |> Enum.map(&String.split(&1, ","))
  |> Enum.map(fn nums ->
    Enum.map(nums, &String.to_integer/1)
  end)

  IO.inspect({target, buttons})
  {target, buttons}
end)
|> Enum.with_index()
|> Enum.map(fn {{target, buttons}, i} ->
  IO.inspect(i)
  # Assuming initial variables: target, initial_state, all_buttons
  initial_queue = :queue.from_list([{List.duplicate(0, length(target)), buttons, 0}])

  # Call the function
  result = explore.(target, initial_queue, explore)
  IO.inspect(result)
end)
|> IO.inspect()
|> Enum.sum()
|> IO.inspect()
