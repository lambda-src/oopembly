defmodule Oopembly.Parser do
  alias Oopembly.Lexxer

  @regs ["ax", "bx", "cx", "dx", "si", "di", "sp", "bp", "ip", "cs", "ds", "es", "ss",
         "al", "ah", "bl", "bh", "cl", "ch", "dl", "dh"]

  @keywords ["do", "end"]

  @instructions ["add", "mov"]

  @type realasm_keyword
    :: :do
    |  :end

  @type reg
    :: :ax # general purpose registers
    |  :bx
    |  :cx
    |  :dx
    |  :si # pointer registers
    |  :di
    |  :bp
    |  :sp
    |  :ip
    |  :cs # segment registers
    |  :ds
    |  :ss
    |  :es
    |  :al # lower and upper halves of general purpose registers
    |  :ah
    |  :bl
    |  :bh
    |  :cl
    |  :ch
    |  :dl
    |  :dh

  @type instruction
    :: :mov
    |  :add
    |  :int

  @type asmobj
    :: {:keyword, realasm_keyword()}
    |  {:num, integer()}
    |  {:reg, reg()}
    |  {:instruction, instruction()}
    |  {:string, String.t()}
    |  {:label, String.t()}
    |  :comma
    |  :newline

  @doc """
  Parses a list of tokens into a list of asmobjs.

  ## Example
      iex> Lexxer.lex("start do \\n mov ax, 14 \\n end") |> Parser.parse()
      [
        {:label, "start"},
        {:keyword, :do},
        :newline,
        {:instruction, :mov},
        {:reg, :ax},
        :comma,
        {:num, 14},
        :newline,
        {:keyword, :end}
      ]
  """
  @spec parse([Lexxer.token()]) :: [asmobj()]
  def parse([]), do: []
  def parse(tokens) do
    {asmobj, xs} = parse_tokens(tokens)
    [asmobj | parse(xs)]
  end

  @spec parse_tokens([Lexxer.token()]) :: {asmobj(), [Lexxer.token()]}
  defp parse_tokens([]), do: raise "No tokens were parsed"
  defp parse_tokens([:comma | xs]), do: {:comma, xs}
  defp parse_tokens([:newline | xs]), do: {:newline, xs}
  defp parse_tokens([{:num, num} | xs]), do: {{:num, num}, xs}
  defp parse_tokens([{:ident, ident} | xs]), do: parse_ident(ident, xs)

  @spec parse_ident(String.t(), [Lexxer.token()]) :: {asmobj(), [Lexxer.token()]}
  defp parse_ident(ident, xs) when ident in @regs, do: {{:reg, String.to_atom(ident)}, xs}
  defp parse_ident(ident, xs) when ident in @keywords, do: {{:keyword, String.to_atom(ident)}, xs}
  defp parse_ident(ident, xs) when ident in @instructions, do: {{:instruction, String.to_atom(ident)}, xs}
  # if the next token is {:ident, "do"} then the current ident is a label
  defp parse_ident(ident, xs) when hd(xs) == {:ident, "do"}, do: {{:label, ident}, xs}
  # if all other cases dont match then its a string
  defp parse_ident(ident, xs), do: {{:string, ident}, xs}
end

