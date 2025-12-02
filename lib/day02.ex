defmodule Day02 do
  @only_twice ~r/^(\d+)\1$/
  @at_least_twice ~r/^(\d+)\1+$/

  def part1(file_name) do
    sum_of_matching_regex(file_name, @only_twice)
  end

  def part2(file_name) do
    sum_of_matching_regex(file_name, @at_least_twice)
  end

  defp sum_of_matching_regex(file_name, regex) do
    file_name
    |> parse_from_file()
    |> Stream.flat_map(fn range -> find_invalid_ids(range, regex) end)
    |> Enum.sum()
  end

  defp find_invalid_ids(range, regex) do
    Enum.filter(range, fn n ->
      str = Integer.to_string(n)
      Regex.run(regex, str, capture: :first)
    end)
  end

  defp parse_from_file(file_name) do
    file_name
    |> File.stream!()
    |> Stream.flat_map(fn line ->
      line
      |> String.trim_trailing()
      |> String.split(",")
      |> Enum.map(fn range_text ->
        range_text
        |> String.split("-")
        |> Enum.map(&String.to_integer/1)
        |> then(fn [first, second] -> first..second end)
      end)
    end)
  end
end
