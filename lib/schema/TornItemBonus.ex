defmodule Torngen.Client.Schema.TornItemBonus do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:type, :name, :items, :id, :description]

  defstruct [
    :type,
    :name,
    :items,
    :id,
    :description
  ]

  @type t :: %__MODULE__{
          type: Torngen.Client.Schema.TornItemBonusTypeEnum.t(),
          name: String.t(),
          items: [Torngen.Client.Schema.ItemId.t()],
          id: Torngen.Client.Schema.ItemBonusId.t(),
          description: String.t()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      type:
        data
        |> Map.get("type")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.TornItemBonusTypeEnum}),
      name: data |> Map.get("name") |> Torngen.Client.Schema.parse({:static, :string}),
      items:
        data
        |> Map.get("items")
        |> Torngen.Client.Schema.parse({:array, {:ref, Torngen.Client.Schema.ItemId}}),
      id:
        data
        |> Map.get("id")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.ItemBonusId}),
      description:
        data |> Map.get("description") |> Torngen.Client.Schema.parse({:static, :string})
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
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.TornItemBonusTypeEnum})
  end

  defp validate_key?(:name, value) do
    Torngen.Client.Schema.validate?(value, {:static, :string})
  end

  defp validate_key?(:items, value) do
    Torngen.Client.Schema.validate?(value, {:array, {:ref, Torngen.Client.Schema.ItemId}})
  end

  defp validate_key?(:id, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.ItemBonusId})
  end

  defp validate_key?(:description, value) do
    Torngen.Client.Schema.validate?(value, {:static, :string})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
