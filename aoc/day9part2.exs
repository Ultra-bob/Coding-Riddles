defmodule MovieTheater do
  @doc """
  Solves the Day 9 problem.
  Expects the input string as an argument.
  """
  def solve(input) do
    points = parse_input(input)

    # Part 1: Any two red tiles as opposite corners
    {t1, part1_ans} = :timer.tc(fn -> solve_part1(points) end)
    IO.puts("Part 1: #{part1_ans} (Time: #{t1 / 1000}ms)")

    # Part 2: Rectangle must consist only of Red or Green tiles
    # (i.e., inside or on the boundary of the polygon)
    {t2, part2_ans} = :timer.tc(fn -> solve_part2(points) end)
    IO.puts("Part 2: #{part2_ans} (Time: #{t2 / 1000}ms)")
  end

  defp parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      [x, y] =
        line
        |> String.trim()
        |> String.split(",")
        |> Enum.map(&String.to_integer/1)
      {x, y}
    end)
  end

  # --- Part 1 Logic ---

  defp solve_part1(points) do
    # Iterate all unique pairs. Order doesn't matter for max area.
    # Using a triangular loop to avoid duplicates and self-comparison.
    points_indexed = Enum.with_index(points)

    points_indexed
    |> Enum.reduce(0, fn {{x1, y1}, i}, max_area ->
      # Check against all subsequent points
      Enum.drop(points_indexed, i + 1)
      |> Enum.reduce(max_area, fn {{x2, y2}, _}, current_max ->
        area = rect_area(x1, y1, x2, y2)
        max(current_max, area)
      end)
    end)
  end

  defp rect_area(x1, y1, x2, y2) do
    (abs(x1 - x2) + 1) * (abs(y1 - y2) + 1)
  end

  # --- Part 2 Logic ---

  defp solve_part2(points) do
    # Define polygon edges. The list wraps around.
    edges =
      (points ++ [hd(points)])
      |> Enum.chunk_every(2, 1, :discard)
      |> Enum.map(fn [p1, p2] -> {p1, p2} end)

    points_indexed = Enum.with_index(points)

    # Use parallel processing because geometric checks are CPU bound
    # and we have ~125,000 pairs to check.
    points_indexed
    |> Task.async_stream(fn {{x1, y1}, i} ->

      # Check against all subsequent points
      Enum.reduce(Enum.drop(points_indexed, i + 1), 0, fn {{x2, y2}, _}, local_max ->
        area = rect_area(x1, y1, x2, y2)

        # Optimization: No need to check complex validity if this area isn't
        # bigger than what we've already found locally (heuristic).
        # We perform the check if it's a candidate for max.
        if area > local_max and is_valid_rect?({x1, y1}, {x2, y2}, edges) do
          area
        else
          local_max
        end
      end)
    end, ordered: false, timeout: :infinity)
    |> Enum.reduce(0, fn {:ok, local_max}, global_max ->
      max(local_max, global_max)
    end)
  end

  # A rectangle is valid if it is entirely inside or on the boundary of the polygon.
  # For a rectilinear polygon and axis-aligned rectangle, this is true if:
  # 1. No polygon edge crosses the STRICT INTERIOR of the rectangle.
  # 2. The center point of the rectangle is either inside the polygon or on a boundary edge.
  defp is_valid_rect?({x1, y1}, {x2, y2}, edges) do
    min_x = min(x1, x2); max_x = max(x1, x2)
    min_y = min(y1, y2); max_y = max(y1, y2)

    # Step 1: Intersection Test
    # If any edge cuts through the middle of the rect, it's invalid.
    has_intersection = Enum.any?(edges, fn {ea, eb} ->
      edge_intersects_rect_interior?(ea, eb, min_x, max_x, min_y, max_y)
    end)

    if has_intersection do
      false
    else
      # Step 2: Point in Polygon Test (Ray Casting)
      # We check the geometric center of the rectangle.
      cx = (min_x + max_x) / 2.0
      cy = (min_y + max_y) / 2.0

      # Check if center is exactly on an edge (valid)
      on_edge = Enum.any?(edges, fn {ea, eb} -> point_on_segment?({cx, cy}, ea, eb) end)

      if on_edge do
        true
      else
        # Ray cast to the right.
        # We perturb Y slightly to avoid hitting horizontal edges or vertices exactly.
        ray_y = cy + 0.00001

        crossings = Enum.count(edges, fn {{ex1, ey1}, {ex2, ey2}} ->
          # Only vertical edges matter for a horizontal ray
          if ex1 == ex2 do
            # Does the edge vertically span our ray?
            y_low = min(ey1, ey2)
            y_high = max(ey1, ey2)

            if ray_y > y_low and ray_y < y_high do
              # Is the edge to the right of our point?
              ex1 > cx
            else
              false
            end
          else
            false
          end
        end)

        # Odd number of crossings means inside
        rem(crossings, 2) == 1
      end
    end
  end

  defp edge_intersects_rect_interior?({ex1, ey1}, {ex2, ey2}, min_x, max_x, min_y, max_y) do
    if ex1 == ex2 do
      # Vertical Edge
      # It intersects interior if its X is strictly between rect X bounds
      # AND its Y range strictly overlaps rect Y bounds.
      if ex1 > min_x and ex1 < max_x do
        e_min_y = min(ey1, ey2)
        e_max_y = max(ey1, ey2)
        # Strict overlap check: max(starts) < min(ends)
        max(e_min_y, min_y) < min(e_max_y, max_y)
      else
        false
      end
    else
      # Horizontal Edge
      if ey1 > min_y and ey1 < max_y do
        e_min_x = min(ex1, ex2)
        e_max_x = max(ex1, ex2)
        max(e_min_x, min_x) < min(e_max_x, max_x)
      else
        false
      end
    end
  end

  defp point_on_segment?({px, py}, {ex1, ey1}, {ex2, ey2}) do
    epsilon = 0.00001
    if ex1 == ex2 do
      # Vertical segment
      abs(px - ex1) < epsilon and py >= min(ey1, ey2) - epsilon and py <= max(ey1, ey2) + epsilon
    else
      # Horizontal segment
      abs(py - ey1) < epsilon and px >= min(ex1, ex2) - epsilon and px <= max(ex1, ex2) + epsilon
    end
  end
end

# To run the solution, you can uncomment the following lines and pipe in input,
# or call MovieTheater.solve(input_string) from IEx.

input = File.read!("input.txt")
MovieTheater.solve(input)
