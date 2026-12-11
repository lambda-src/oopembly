defmodule Oopembly.Lexxer do
  @type token
    :: {:ident, String.t()}
    |  {:num, integer()}
    |  :comma
    |  :newline

  @doc """
  Lexes an assembly string into a list of tokens.

  ## Example
      iex> Lexxer.lex("start do \\n mov ax, 0x13 \\n end")
      [
        {:ident, "start"},
        {:ident, "do"},
        :newline,
        {:ident, "mov"},
        {:ident, "ax"},
        :comma,
        {:num, 19},
        :newline,
        {:ident, "end"}
      ]
  """
  @spec lex(String.t()) :: [token]
  def lex(src) do
    src
    # split by whitespace and commas
    |> String.split(~r/(\n|[ \t]+|,)/, include_captures: true, trim: true)
    |> Enum.reject(&(&1 in [" ", "\t"]))
    |> lex_str([])
    |> Enum.reverse()
  end

  @spec lex_str([String.t()], [token]) :: [token]
  defp lex_str([], tokens), do: tokens
  defp lex_str([token | xs], tokens), do: lex_str(xs, [lex_token(token) | tokens])

  @spec lex_token(String.t()) :: token()
  defp lex_token("\n"), do: :newline
  defp lex_token(","), do: :comma
  defp lex_token("0x" <> hex_num), do: {:num, String.to_integer(hex_num, 16)}
  defp lex_token(token) do
    case Integer.parse(token) do
      {num, ""} -> {:num, num}
      _ -> {:ident, token}
    end
  end
end
