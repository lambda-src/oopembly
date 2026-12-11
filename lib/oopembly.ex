defmodule Oopembly do
  @usage "realasm <input_asm> <output_file.out>"

  def main(args) do
    {input, output} = case args do
      [] -> raise @usage
      [in_] -> {in_, nil}
      [in_, out] -> {in_, out}
      _ -> raise @usage
    end
    content = File.read!(input)

  end
end
