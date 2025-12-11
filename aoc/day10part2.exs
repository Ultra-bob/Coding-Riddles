## This code is too slow, and is AI written, but left here until i have time to think about the problem more.

defmodule Solver do
  def run do
    IO.puts("Parsing input...")

    tasks_with_index =
      File.stream!("input.txt")
      |> Enum.map(&String.trim/1)
      |> parse_input()
      |> Enum.with_index(1)

    total_tasks = length(tasks_with_index)

    # 1. LIMIT CONCURRENCY
    # Previous version used all cores. If each core uses 2GB, 8 cores = 16GB -> Crash.
    # We limit to 2 or 4 concurrent solvers to save RAM.
    concurrency = max(1, System.schedulers_online() |> div(2))

    IO.puts("Found #{total_tasks} puzzles. Running with #{concurrency} workers...")

    tasks_with_index
    |> Task.async_stream(
      fn {puzzle, index} ->
        # :erlang.garbage_collect() # Optional: force GC before starting hard work
        cost = solve_astar(puzzle)
        {index, cost}
      end,
      timeout: :infinity,
      ordered: false,
      max_concurrency: concurrency # <--- Key Memory Fix
    )
    |> Enum.reduce({0, 0}, fn {:ok, {index, cost}}, {sum_acc, count_acc} ->
      IO.write(:stderr, "\r\e[K") # Clear line

      result_str = if cost == :infinity, do: "No Solution", else: Integer.to_string(cost)
      IO.puts("Line #{index}: #{result_str}")

      new_count = count_acc + 1
      # Treat infinity as 0 for sum, or handle as needed
      safe_cost = if cost == :infinity, do: 0, else: cost
      new_sum = sum_acc + safe_cost

      print_progress(new_count, total_tasks)
      {new_sum, new_count}
    end)
    |> elem(0)
    |> IO.inspect(label: "\n\nTotal Result")
  end

  defp print_progress(current, total) do
    percent = Float.round((current / total) * 100, 1)
    IO.write(:stderr, "Progress: #{current}/#{total} (#{percent}%)")
  end

  # --- A* (A-Star) Logic ---

  defp solve_astar({target_list, buttons_indices}) do
    target = List.to_tuple(target_list)
    dimension = tuple_size(target)

    # 1. Pre-calculate Button Deltas (Tuples)
    buttons_deltas =
      Enum.map(buttons_indices, fn indices ->
        0..(dimension - 1)
        |> Enum.map(fn i -> if i in indices, do: 1, else: 0 end)
        |> List.to_tuple()
      end)

    # 2. Calculate "Max Power" for Heuristic
    # The maximum amount any single button press can reduce the total distance.
    # This ensures our heuristic is 'admissible' (never overestimates), guaranteeing the shortest path.
    max_button_power =
      buttons_deltas
      |> Enum.map(fn t -> t |> Tuple.to_list() |> Enum.sum() end)
      |> Enum.max()

    initial_state = List.to_tuple(List.duplicate(0, dimension))

    # Priority Queue: Stores {{f_score, state}, g_score}
    # Using :gb_sets (Erlang's General Balanced Trees) as a Priority Queue
    # Key: {F_Score, State} (State added to key to handle ties)
    # Value: nil (We store real data in the key)
    # F = G (cost so far) + H (estimated remaining)
    h_start = heuristic(initial_state, target, max_button_power)
    pq = :gb_sets.singleton({h_start, initial_state}, 0) # Store g_score as value

    # Visited: Maps state -> lowest_g_score_seen
    visited = Map.new([{initial_state, 0}])

    do_astar(target, buttons_deltas, max_button_power, pq, visited)
  end

  defp do_astar(_target, _buttons, _max_p, pq, _visited) do
    if :gb_sets.is_empty(pq) do
      :infinity
    else
      do_astar_step(pq)
    end
  end

  defp do_astar_step(pq) do
    # Extract node with lowest F score
    {{_f, current_state}, current_g, rest_pq} = :gb_sets.take_smallest(pq)

    # Need target/buttons in scope, passed via closure or arguments.
    # To keep code clean, this is logically inside do_astar loop.
    # (Refactored below for proper recursion)
    nil
  end

  # Actual Recursive Loop
  defp do_astar(target, buttons, max_p, pq, visited) do
    if :gb_sets.is_empty(pq) do
      :infinity
    else
      {{_f, current_state}, current_g, rest_pq} = :gb_sets.take_smallest(pq)

      if current_state == target do
        current_g # Found Solution
      else
        # Expand neighbors
        {new_pq, new_visited} =
          Enum.reduce(buttons, {rest_pq, visited}, fn delta, {pq_acc, visited_acc} ->
            neighbor = vector_add(current_state, delta)
            new_g = current_g + 1

            # Pruning 1: Overshoot (assuming buttons only add positive values)
            if overshoot?(neighbor, target) do
              {pq_acc, visited_acc}
            else
              # Check if we found a cheaper way to this state
              prev_g = Map.get(visited_acc, neighbor, :infinity)

              if new_g < prev_g do
                # Found a better path to this neighbor
                h = heuristic(neighbor, target, max_p)
                f = new_g + h

                # Add to PQ
                new_pq_inner = :gb_sets.add({f, neighbor}, new_g, pq_acc)
                new_visited_inner = Map.put(visited_acc, neighbor, new_g)

                {new_pq_inner, new_visited_inner}
              else
                {pq_acc, visited_acc}
              end
            end
          end)

        do_astar(target, buttons, max_p, new_pq, new_visited)
      end
    end
  end

  # --- Heuristic & Math ---

  # Estimated steps remaining = (Sum of vector differences) / (Max reduction per step)
  defp heuristic(current, target, max_power) do
    diff_sum =
      0..(tuple_size(current) - 1)
      |> Enum.reduce(0, fn i, acc -> acc + (elem(target, i) - elem(current, i)) end)

    # Ceiling division: ceil(diff_sum / max_power)
    div(diff_sum + max_power - 1, max_button_power_safe(max_power))
  end

  defp max_button_power_safe(0), do: 1 # Prevent div by zero if buttons are empty
  defp max_button_power_safe(n), do: n

  defp vector_add(t1, t2) do
    List.to_tuple(
      :lists.zipwith(fn a, b -> a + b end, Tuple.to_list(t1), Tuple.to_list(t2))
    )
  end

  defp overshoot?(current, target) do
    0..(tuple_size(current) - 1)
    |> Enum.any?(fn i -> elem(current, i) > elem(target, i) end)
  end

  defp parse_input(lines) do
    lines
    |> Enum.map(fn line ->
      [_ | rest] = String.split(line)

      target =
        List.last(rest)
        |> String.slice(1..-2//1)
        |> String.split(",")
        |> Enum.map(&String.to_integer/1)

      buttons =
        rest
        |> Enum.drop(-1)
        |> Enum.map(&String.slice(&1, 1..-2//1))
        |> Enum.map(&String.split(&1, ","))
        |> Enum.map(fn nums -> Enum.map(nums, &String.to_integer/1) end)

      {target, buttons}
    end)
  end
end

Solver.run()
