defmodule AdventOfCode.Solution.Year2026.Day01 do
  @moduledoc false

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end


  def part1(input) do
    input
    |> parse_input()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, v} -> v end, :desc)
    |> Enum.take(3)
    |> Enum.product_by(fn {k, _} -> k end)
  end

  def part2(input) do
    input
    |> parse_input()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, v} -> v end, :asc)
    |> Enum.take(3)
    |> Enum.product_by(fn {k, _} -> k end)
  end
end
