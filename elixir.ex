defmodule Buffer9 do
  def buffer9(n) when is_integer(n) do
    if digit_sum(n) == 9, do: n, else: buffer9(n + 1)
  end

  defp digit_sum(n) do
    n
    |> abs()
    |> Integer.digits()
    |> Enum.sum()
  end
end
