defmodule AdventOfCode.Solution.Year2026.Day07Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Solution.Year2026.Day07

  setup do
    [
      input: """
      A is at 10606,13707
      B is +17,-161 from A
      C is -91,+60 from D
      E is at 10379,13888
      G is +0,-0 from H
      SHOVEL is between F and C
      F is at 9960,13817
      D is between E and B
      """
    ]
  end

  test "part1", %{input: input} do
    assert part1(input) == "10185,13797"
  end

  test "part2" do
    input = """
    A is at 10,20
    B is between P and Q
    B is between A and C
    C is at 30,40
    X is between Q and P
    Q is +4,+6 from R
    """

    assert part2(input) == "20,30"
  end
end
