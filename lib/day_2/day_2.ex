defmodule Advent.Day2 do
  def src do
    File.read!("lib/day_2/input.txt")
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      line
      |> String.split(" ", trim: true)
      |> Enum.map(&String.to_integer/1)
    end)
  end

  def count_safe do
    src()
    |> Enum.filter(&is_safe_by_diff?(&1))
    |> Enum.filter(&is_safe_by_direction?(&1))
    |> Enum.count()
  end

  def is_safe_by_diff?(line) do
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

  def is_safe_by_direction?(line) do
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

  def is_safe_by_removing?(line, curr_index)
      when curr_index < length(line) do
    src = Enum.take(line, curr_index) ++ Enum.drop(line, curr_index + 1)

    case is_safe_by_diff?(src) and is_safe_by_direction?(src) do
      true -> true
      false -> is_safe_by_removing?(line, curr_index + 1)
    end
  end

  def is_safe_by_removing?(_line, _curr_index), do: false

  def count_safe_with_removing() do
    src()
    |> Enum.filter(&is_safe_by_removing?(&1, 0))
    |> Enum.count()
  end
end
