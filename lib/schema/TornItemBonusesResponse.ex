defmodule Torngen.Client.Schema.TornItemBonusesResponse do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:itembonuses]

  defstruct [
    :itembonuses
  ]

  @type t :: %__MODULE__{
          itembonuses: [Torngen.Client.Schema.TornItemBonus.t()]
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      itembonuses:
        data
        |> Map.get("itembonuses")
        |> Torngen.Client.Schema.parse({:array, {:ref, Torngen.Client.Schema.TornItemBonus}})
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

  defp validate_key?(:itembonuses, value) do
    Torngen.Client.Schema.validate?(value, {:array, {:ref, Torngen.Client.Schema.TornItemBonus}})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
