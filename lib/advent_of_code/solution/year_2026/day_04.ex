defmodule AdventOfCode.Solution.Year2026.Day04 do
  @moduledoc false

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&(&1 |> String.trim() |> String.to_charlist()))
  end

  def part1(input) do
    input
    |> parse_input()
    |> Enum.sum_by(&shortest_period/1)
  end

  def part2(input) do
    input
    |> parse_input()
    |> Enum.concat()
    |> shortest_period()
  end

  defp shortest_period(barcode) do
    known = barcode |> Enum.with_index() |> Enum.reject(fn {c, _} -> c == ?? end)

    Enum.find(1..max(length(barcode), 1), &fits?(known, &1))
  end

  # Stops at the first instruction asked to print two different colors.
  defp fits?(known, p) do
    Enum.reduce_while(known, %{}, fn {c, i}, seen ->
      slot = rem(i, p)

      case seen do
        %{^slot => ^c} -> {:cont, seen}
        %{^slot => _} -> {:halt, :conflict}
        _ -> {:cont, Map.put(seen, slot, c)}
      end
    end) != :conflict
  end
end
