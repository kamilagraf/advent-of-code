defmodule AdventOfCode.Solution.Year2026.Day02Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Solution.Year2026.Day02

  setup do
    [
      input: """
      obbvb
      """
    ]
  end

  test "part1", %{input: input} do
    assert part1(input) == 16
    assert part1("roygbv") == 11
    assert part1("vbgyor") == 30
    assert part1("vvvvvv") == 35
  end

  test "part2" do
    assert part2("rybryb") == 32
    assert part2("vrvbvg") == 33
    assert part2("groovyyoyo") == 55
    assert part2("roygbvroygbvroygbv") == 103
  end
end
