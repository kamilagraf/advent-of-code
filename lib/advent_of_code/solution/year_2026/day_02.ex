defmodule AdventOfCode.Solution.Year2026.Day02 do
  @moduledoc false

  @colors ~c"roygbv"
  @index @colors |> Enum.with_index() |> Map.new()

  def parse_input(input) do
    input
    |> String.trim()
    |> String.to_charlist()
    |> Enum.map(&Map.fetch!(@index, &1))
  end

  def part1(input) do
    input
    |> parse_input()
    |> Enum.reduce({0, 0}, fn target, {pos, total} ->
      {target, total + distance(pos, target)}
    end)
    |> elem(1)
  end

  def part2(input) do
    input
    |> parse_input()
    |> Enum.frequencies()
    |> rearranged_distance(0, 0)
  end

  defp rearranged_distance(counts, _pos, total) when map_size(counts) == 0, do: total

  defp rearranged_distance(counts, pos, total) do
    case Map.pop(counts, pos) do
      {nil, counts} ->
        target = Enum.max_by(Map.keys(counts), &distance(pos, &1))
        counts = Map.update!(counts, target, &(&1 - 1))
        counts = if counts[target] == 0, do: Map.delete(counts, target), else: counts
        rearranged_distance(counts, target, total + distance(pos, target))

      {n, counts} ->
        rearranged_distance(counts, pos, total + 6 * n)
    end
  end

  defp distance(from, to), do: Integer.mod(to - from - 1, 6) + 1
end
