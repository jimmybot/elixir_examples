defmodule ElixirExamples do
  @moduledoc """
  Documentation for `ElixirExamples`.
  """

  @doc """
     Example of a function whose type error _does not_ get caught by Elixir v1.20
     Since it's possible that the type is an integer, the compiler will allow it.
  """
  def percentage_or_error_passes(value) when is_integer(value) do
    # Step 1: Return either an integer or a string
    value_or_error =
      if value > 1 do
        value
      else
        "not well"
      end

    # Step 2: Perform operations on the result
    if value > 1 do
      value_or_error / 100
    else
      String.upcase(value_or_error)
    end
  end

  @doc """
     Example of a function whose type error _does_ get caught by Elixir v1.20
     Since it's not possible that the type is a map, the compiler disallows.
  """
  def percentage_or_error_fails(value) when is_integer(value) do
    # Step 1: Return either an integer or a string
    value_or_error =
      if value > 1 do
        value
      else
        "not well"
      end

    # Step 2: Perform operations on the result
    if value > 1 do
      Map.fetch!(value_or_error, :key)
    else
      String.upcase(value_or_error)
    end
  end
end
