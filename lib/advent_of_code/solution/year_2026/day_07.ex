defmodule AdventOfCode.Solution.Year2026.Day07 do
  @moduledoc false

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&(&1 |> String.trim() |> parse_line()))
  end

  defp parse_line(line) do
    cond do
      m = Regex.run(~r/^(\w+) is at ([-+]?\d+),([-+]?\d+)$/, line) ->
        [_, name, x, y] = m
        {%{name => 1}, {int(x), int(y)}}

      m = Regex.run(~r/^(\w+) is ([-+]?\d+),([-+]?\d+) from (\w+)$/, line) ->
        [_, name, dx, dy, from] = m
        {combine([{name, 1}, {from, -1}]), {int(dx), int(dy)}}

      m = Regex.run(~r/^(\w+) is between (\w+) and (\w+)$/, line) ->
        [_, name, a, b] = m
        {combine([{name, 2}, {a, -1}, {b, -1}]), {0, 0}}

      true ->
        raise "unrecognized instruction: #{inspect(line)}"
    end
  end

  defp int("+" <> s), do: String.to_integer(s)
  defp int(s), do: String.to_integer(s)

  def part1(input), do: input |> parse_input() |> locate!("SHOVEL")
  def part2(input), do: input |> parse_input() |> locate!("X")

  defp locate!(equations, name) do
    case equations |> solve() |> Map.fetch(name) do
      {:ok, {coefs, {x, y}}} when map_size(coefs) == 1 ->
        c = coefs[name]

        if rem(x, c) != 0 or rem(y, c) != 0 do
          raise "#{name} is not at whole-number coordinates"
        end

        "#{div(x, c)},#{div(y, c)}"

      _ ->
        raise "the instructions don't pin down #{name}"
    end
  end

  defp solve(equations) do
    Enum.reduce(equations, %{}, fn eq, pivots ->
      eq = Enum.reduce(pivots, eq, fn {p, prow}, eq -> eliminate(eq, p, prow) end)

      case eq do
        {coefs, {0, 0}} when coefs == %{} ->
          pivots

        {coefs, _} when coefs == %{} ->
          raise "the instructions contradict each other"

        {coefs, _} ->
          p = coefs |> Map.keys() |> hd()
          pivots = Map.new(pivots, fn {q, qrow} -> {q, eliminate(qrow, p, eq)} end)
          Map.put(pivots, p, eq)
      end
    end)
  end

  defp eliminate({coefs, _} = row, p, {pcoefs, _} = prow) do
    case coefs do
      %{^p => a} ->
        b = pcoefs[p]
        normalize(add(scale(row, b), scale(prow, -a)))

      _ ->
        row
    end
  end

  defp scale({coefs, {x, y}}, k),
    do: {Map.new(coefs, fn {n, c} -> {n, c * k} end), {x * k, y * k}}

  defp add({c1, {x1, y1}}, {c2, {x2, y2}}) do
    coefs = Map.merge(c1, c2, fn _, a, b -> a + b end) |> Map.reject(fn {_, c} -> c == 0 end)
    {coefs, {x1 + x2, y1 + y2}}
  end

  defp normalize({coefs, {x, y}} = row) do
    case Enum.reduce(Map.values(coefs), Integer.gcd(x, y), &Integer.gcd/2) do
      g when g in [0, 1] -> row
      g -> {Map.new(coefs, fn {n, c} -> {n, div(c, g)} end), {div(x, g), div(y, g)}}
    end
  end

  defp combine(terms) do
    terms
    |> Enum.reduce(%{}, fn {n, c}, acc -> Map.update(acc, n, c, &(&1 + c)) end)
    |> Map.reject(fn {_, c} -> c == 0 end)
  end
end
