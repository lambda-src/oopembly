defmodule Oopembly.Verify do
  alias Oopembly.Parser

  @doc """
  Verifies a list of asmobjs are valid

  ## Examples
      iex> [{:instruction, :mov}, {:reg, :ax}, :comma, {:num, 14}] |> Verify.verify_asm()
      :ok

      iex> [{:instruction, :mov}, {:reg, :ax}, {:num, 14}] |> Verify.verify_asm()
      {:error, "Expected a comma after register}

      iex> [{:instruction, :mov}, {:reg, :uh_sigma_register}, :comma, {:num, 14}] |> Verify.verify_asm()
      {:error, "Invalid register"}
  """
  @spec verify_asm([Parser.asmobj()]) :: :ok | {:error, String.t()}
  def verify_asm(asm), do: raise "s"
end
