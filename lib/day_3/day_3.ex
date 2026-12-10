defmodule Advent.Day3 do
  def src do
    File.cwd!()

    content =
      File.read!("lib/day_3/input.txt")
      # File.read!("lib/day_3/test_input.txt")
      |> String.split("mul(", trim: true)
      |> Enum.map(fn i -> parse_int(i) end)
      |> Enum.filter(& &1)
      |> Enum.map(fn {a, b} -> a * b end)
      |> Enum.sum()

    # |> Enum.map(fn {a, b} -> "#{a},#{b}" end)
    # |> Enum.join("\n")
    # |> then(&File.write!("lib/day_3/test_output.txt", &1))

    # |> Enum.reduce(0, fn {a, b}, acc ->
    #   acc + a * b
    # end)

    IO.puts(content)
  end

  def parse_int(src) do
    src
    |> String.split("", trim: true)
    |> Enum.reduce(%{first: "", second: "", found: false, finished: false}, fn char, acc ->
      case acc.finished do
        true ->
          acc

        false ->
          case Integer.parse(char) do
            :error ->
              handle_char(char, acc)

            _ ->
              case acc.found do
                false -> %{acc | first: acc.first <> char}
                true -> %{acc | second: acc.second <> char}
              end
          end
      end
    end)
    |> then(fn res ->
      case res.finished do
        true -> {String.to_integer(res.first), String.to_integer(res.second)}
        false -> false
      end
    end)
  end

  def handle_char(char, acc) do
    case char do
      "," ->
        %{acc | found: true}

      ")" ->
        case String.length(acc.first) > 0 && String.length(acc.second) > 0 do
          true -> %{acc | finished: true}
          false -> acc
        end

      _ ->
        acc
    end
  end
end
