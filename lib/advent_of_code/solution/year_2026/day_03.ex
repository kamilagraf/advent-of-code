defmodule AdventOfCode.Solution.Year2026.Day03 do
  @moduledoc false

  import Bitwise

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      line
      |> String.trim()
      |> String.to_charlist()
      |> Enum.with_index()
      |> Enum.reduce(0, fn
        {?#, x}, acc -> acc ||| 1 <<< x
        _, acc -> acc
      end)
    end)
  end

  def part1(input) do
    rows = input |> parse_input() |> List.to_tuple()
    height = tuple_size(rows)

    for y <- 0..(height - 2)//1, d <- 1..(height - 1 - y)//1, reduce: 0 do
      acc ->
        common = elem(rows, y) &&& elem(rows, y + d)
        acc + popcount(common &&& common >>> d)
    end
  end

  def part2(input) do
    trees = tree_set(input)

    for {x, y} <- trees,
        {qx, qy} <- trees,
        a = qx - x,
        b = qy - y,
        a > 0 and b >= 0,
        MapSet.member?(trees, {x - b, y + a}),
        MapSet.member?(trees, {qx - b, qy + a}),
        reduce: 0 do
      acc -> acc + 1
    end
  end

  defp tree_set(input) do
    for {line, y} <- input |> String.split("\n", trim: true) |> Enum.with_index(),
        {?#, x} <- line |> String.trim() |> String.to_charlist() |> Enum.with_index(),
        into: MapSet.new(),
        do: {x, y}
  end

  @byte_counts List.to_tuple(
                 for b <- 0..255, do: for(<<(bit::1 <- <<b>>)>>, reduce: 0, do: (n -> n + bit))
               )

  defp popcount(n) do
    for <<byte <- :binary.encode_unsigned(n)>>,
      reduce: 0,
      do: (acc -> acc + elem(@byte_counts, byte))
  end
end
