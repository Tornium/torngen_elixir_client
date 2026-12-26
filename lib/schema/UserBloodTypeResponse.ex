defmodule Torngen.Client.Schema.UserBloodTypeResponse do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:bloodtype]

  defstruct [
    :bloodtype
  ]

  @type t :: %__MODULE__{
          bloodtype: nil | Torngen.Client.Schema.UserBloodType.t()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      bloodtype:
        data
        |> Map.get("bloodtype")
        |> Torngen.Client.Schema.parse(
          {:one_of, [static: :null, ref: Torngen.Client.Schema.UserBloodType]}
        )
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

  defp validate_key?(:bloodtype, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:one_of, [static: :null, ref: Torngen.Client.Schema.UserBloodType]}
    )
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
