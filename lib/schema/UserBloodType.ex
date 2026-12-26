defmodule Torngen.Client.Schema.UserBloodType do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:type, :compatible_bags, :bag]

  defstruct [
    :type,
    :compatible_bags,
    :bag
  ]

  @type t :: %__MODULE__{
          type: String.t(),
          compatible_bags: [Torngen.Client.Schema.UserBloodTypeBag.t()],
          bag: Torngen.Client.Schema.UserBloodTypeBag.t()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      type:
        data
        |> Map.get("type")
        |> Torngen.Client.Schema.parse(
          {:enum, :string, ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]}
        ),
      compatible_bags:
        data
        |> Map.get("compatible_bags")
        |> Torngen.Client.Schema.parse({:array, {:ref, Torngen.Client.Schema.UserBloodTypeBag}}),
      bag:
        data
        |> Map.get("bag")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.UserBloodTypeBag})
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

  defp validate_key?(:type, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:enum, :string, ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"]}
    )
  end

  defp validate_key?(:compatible_bags, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array, {:ref, Torngen.Client.Schema.UserBloodTypeBag}}
    )
  end

  defp validate_key?(:bag, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.UserBloodTypeBag})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
