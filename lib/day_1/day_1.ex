defmodule Advent.Day1 do
  def src do
    File.read!("lib/day_1/input.txt")
    # File.read!("lib/day_1/test-input.txt")
    |> String.split("\n", trim: true)
    |> Enum.map(&String.split(&1))
    |> Enum.reduce([[], []], fn i, acc ->
      [
        Enum.at(acc, 0) ++ [String.to_integer(Enum.at(i, 0))],
        Enum.at(acc, 1) ++ [String.to_integer(Enum.at(i, 1))]
      ]
    end)
  end

  def sum do
    src()
    |> Enum.map(&Enum.sort/1)
    |> then(fn [a, b] -> Enum.zip_with(a, b, &abs(&1 - &2)) end)
    |> Enum.sum()
  end

  def similarity do
    src()
    |> then(fn [a, b] ->
      count =
        Enum.reduce(b, %{}, fn i, acc ->
          Map.update(acc, to_string(i), 1, fn current -> current + 1 end)
        end)

      [a, b, count]
    end)
    |> then(fn [a, _, count] ->
      Enum.map(
        a,
        fn i -> {i, Map.get(count, to_string(i), 0)} end
      )
    end)
    |> Enum.map(fn {i, count} -> i * count end)
    |> Enum.sum()
  end
end
