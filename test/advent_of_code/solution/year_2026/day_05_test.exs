defmodule AdventOfCode.Solution.Year2026.Day05Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Solution.Year2026.Day05

  setup do
    [
      input: """
      [9] [*9] [/2] [1->9] [oct] [bksp]
      """
    ]
  end

  test "part1", %{input: input} do
    assert part1(input) == 4268
  end

  test "part2", %{input: input} do
    assert part2(input) == 35_332_647
  end
end
