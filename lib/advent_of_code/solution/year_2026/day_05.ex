defmodule AdventOfCode.Solution.Year2026.Day05 do
  @moduledoc false

  def parse_input(input) do
    ~r/\[([^\]]+)\]/
    |> Regex.scan(input, capture: :all_but_first)
    |> Enum.map(fn [label] -> parse_button(String.trim(label)) end)
  end

  defp parse_button("oct"), do: :oct
  defp parse_button("bksp"), do: :bksp
  defp parse_button("*" <> a), do: {:mul, String.to_integer(a)}
  defp parse_button("/" <> a), do: {:div, String.to_integer(a)}

  defp parse_button(label) do
    case String.split(label, "->") do
      [a, b] -> {:replace, a, b}
      [a] -> {:append, String.to_integer(a) |> Integer.to_string()}
    end
  end

  def part1(input) do
    buttons = parse_input(input)

    MapSet.new([0])
    |> Stream.iterate(fn values ->
      for v <- values, button <- buttons, into: values, do: press(button, v)
    end)
    |> Enum.at(3)
    |> Enum.sum()
  end

  def part2(input) do
    buttons = parse_input(input)

    [0]
    |> explore(buttons, MapSet.new([0]))
    |> Enum.sum()
  end

  defp explore([], _buttons, seen), do: seen

  defp explore([v | rest], buttons, seen) do
    new =
      for button <- buttons,
          next = press(button, v),
          next <= 9999,
          not MapSet.member?(seen, next),
          uniq: true,
          do: next

    explore(new ++ rest, buttons, MapSet.union(seen, MapSet.new(new)))
  end

  defp press({:append, a}, 0), do: String.to_integer(a)
  defp press({:append, a}, v), do: String.to_integer(Integer.to_string(v) <> a)
  defp press({:mul, a}, v), do: v * a
  defp press({:div, a}, v), do: div(v, a)

  defp press({:replace, a, b}, v),
    do: v |> Integer.to_string() |> String.replace(a, b) |> String.to_integer()

  defp press(:oct, v), do: v |> Integer.to_string(8) |> String.to_integer()
  defp press(:bksp, v) when v < 10, do: 0
  defp press(:bksp, v), do: div(v, 10)
end
