defmodule AdventOfCode.Solution.Year2026.Day06 do
  @moduledoc false

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.flat_map(fn line ->
      [id, others] = line |> String.trim() |> String.split("-")
      for other <- String.split(others, ","), do: {id, other}
    end)
    |> Enum.reduce(%{}, fn {a, b}, graph ->
      graph
      |> Map.update(a, MapSet.new([b]), &MapSet.put(&1, b))
      |> Map.update(b, MapSet.new([a]), &MapSet.put(&1, a))
    end)
  end

  def part1(input) do
    input
    |> parse_input()
    |> peel_to_middle()
    |> String.to_integer()
  end

  @anchors %{"1" => {47, 30}, "2" => {29, 59}, "3" => {56, 35}}

  def part2(input, anchors \\ @anchors, target \\ "2026") do
    grid = input |> parse_input() |> layout()

    g1 = grid["1"]
    {x1, y1} = anchors["1"]

    transform =
      solve_linear(
        {sub(grid["2"], g1), sub(anchors["2"], {x1, y1})},
        {sub(grid["3"], g1), sub(anchors["3"], {x1, y1})}
      )

    {dx, dy} = apply_linear(transform, sub(grid[target], g1))
    "#{x1 + dx},#{y1 + dy}"
  end

  defp layout(graph) do
    n = graph |> map_size() |> :math.sqrt() |> round()
    corners = for {id, neighbors} <- graph, MapSet.size(neighbors) == 2, do: id

    c0 = hd(corners)
    from_c0 = distances(graph, c0)
    c1 = Enum.find(corners, &(from_c0[&1] == n - 1))
    from_c1 = distances(graph, c1)

    Map.new(graph, fn {id, _} ->
      {d0, d1} = {from_c0[id], from_c1[id]}
      {id, {div(d0 - d1 + n - 1, 2), div(d0 + d1 - (n - 1), 2)}}
    end)
  end

  defp distances(graph, start), do: bfs([start], graph, %{start => 0})

  defp bfs([], _graph, dist), do: dist

  defp bfs(frontier, graph, dist) do
    {next, dist} =
      for id <- frontier, n <- graph[id], reduce: {[], dist} do
        {next, dist} when is_map_key(dist, n) -> {next, dist}
        {next, dist} -> {[n | next], Map.put(dist, n, dist[id] + 1)}
      end

    bfs(next, graph, dist)
  end

  defp solve_linear({{a1, a2}, {b1, b2}}, {{c1, c2}, {d1, d2}}) do
    det = a1 * c2 - c1 * a2
    if det == 0, do: raise("lights 1, 2 and 3 are in a line; orientation is ambiguous")

    m = {
      {b1 * c2 - d1 * a2, d1 * a1 - b1 * c1},
      {b2 * c2 - d2 * a2, d2 * a1 - b2 * c1}
    }

    {{p, q}, {r, s}} = m

    if Enum.any?([p, q, r, s], &(rem(&1, det) != 0)) do
      raise "anchor coordinates don't fit an integer grid"
    end

    m = {{div(p, det), div(q, det)}, {div(r, det), div(s, det)}}
    {{p, q}, {r, s}} = m

    unless p * q + r * s == 0 and p * p + r * r == q * q + s * s do
      raise "anchors don't describe a rotated/flipped square grid: #{inspect(m)}"
    end

    m
  end

  defp apply_linear({{p, q}, {r, s}}, {x, y}), do: {p * x + q * y, r * x + s * y}
  defp sub({a, b}, {c, d}), do: {a - c, b - d}

  defp peel_to_middle(graph) when map_size(graph) == 1, do: graph |> Map.keys() |> hd()

  defp peel_to_middle(graph) do
    ring = for {id, neighbors} <- graph, MapSet.size(neighbors) < 4, into: MapSet.new(), do: id

    if MapSet.size(ring) == map_size(graph) do
      raise "grid has no single middle light (even side length?)"
    end

    graph
    |> Map.drop(MapSet.to_list(ring))
    |> Map.new(fn {id, neighbors} -> {id, MapSet.difference(neighbors, ring)} end)
    |> peel_to_middle()
  end
end
