defmodule Torngen.Client.Schema.TornChristmasTownResponse do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:christmastown]

  defstruct [
    :christmastown
  ]

  @type t :: %__MODULE__{
          christmastown: Torngen.Client.Schema.TornChristmasTown.t()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      christmastown:
        data
        |> Map.get("christmastown")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.TornChristmasTown})
    }
  end

  @impl true
  def parse(_data), do: nil

  @impl true
  def validate?(%{} = data) do
    @keys
    |> Enum.map(fn key -> {key, Map.get(data, Atom.to_string(key))} end)
    |> Enum.map(fn {key, value} -> validate_key?(key, value) end)
    |> Enum.all?()
  end

  defp validate_key?(:christmastown, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.TornChristmasTown})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
