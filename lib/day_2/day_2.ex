defmodule Advent.Day2 do
  def src do
    # File.read!("lib/day_2/input.txt")
    File.read!("lib/day_2/test_input.txt")
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      line
      |> String.split(" ", trim: true)
      |> Enum.map(&String.to_integer/1)
    end)
  end

  def count_safe do
    src()
    |> Enum.filter(&is_safe_by_diff(&1))
    |> Enum.filter(&is_safe_by_direction(&1))
    |> Enum.count()
  end

  def is_safe_by_diff(line) do
    line
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.all?(fn [curr, next] ->
      diff = abs(curr - next)

      case diff < 1 or diff > 3 do
        true -> false
        false -> true
      end
    end)
  end

  def is_safe_by_direction(line) do
    uniq_items =
      line
      |> Enum.chunk_every(2, 1, :discard)
      |> Enum.map(fn [curr, next] ->
        case curr > next do
          true -> :decreasing
          false -> :increasing
        end
      end)
      |> Enum.uniq()

    length(uniq_items) == 1
  end
end
