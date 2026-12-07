defmodule AdventOfCode.Solution.Year2026.Day06Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Solution.Year2026.Day06

  setup do
    [
      input: """
      7-8
      6-9,8
      1-4,6
      5-7,6,2
      9-2,4
      3-1
      8-3
      """
    ]
  end

  test "part1", %{input: input} do
    assert part1(input) == 6
  end

  test "part2", %{input: input} do
    anchors = %{"1" => {11, 20}, "2" => {10, 22}, "3" => {12, 20}}
    assert part2(input, anchors, "7") == "12,22"
  end
end
