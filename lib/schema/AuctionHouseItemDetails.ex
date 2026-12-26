defmodule Torngen.Client.Schema.AuctionHouseItemDetails do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:uid, :type, :sub_type, :stats, :rarity, :name, :id, :bonuses]

  defstruct [
    :uid,
    :type,
    :sub_type,
    :stats,
    :rarity,
    :name,
    :id,
    :bonuses
  ]

  @type t :: %__MODULE__{
          uid: Torngen.Client.Schema.ItemUid.t(),
          type: Torngen.Client.Schema.TornItemTypeEnum.t(),
          sub_type: nil | Torngen.Client.Schema.TornItemWeaponTypeEnum.t(),
          stats: nil | Torngen.Client.Schema.ItemMarketListingItemStats.t(),
          rarity: nil | String.t(),
          name: String.t(),
          id: Torngen.Client.Schema.ItemId.t(),
          bonuses: nil | [Torngen.Client.Schema.ItemMarketListingItemBonus.t()]
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      uid:
        data
        |> Map.get("uid")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.ItemUid}),
      type:
        data
        |> Map.get("type")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.TornItemTypeEnum}),
      sub_type:
        data
        |> Map.get("sub_type")
        |> Torngen.Client.Schema.parse(
          {:one_of, [static: :null, ref: Torngen.Client.Schema.TornItemWeaponTypeEnum]}
        ),
      stats:
        data
        |> Map.get("stats")
        |> Torngen.Client.Schema.parse(
          {:one_of, [static: :null, ref: Torngen.Client.Schema.ItemMarketListingItemStats]}
        ),
      rarity:
        data
        |> Map.get("rarity")
        |> Torngen.Client.Schema.parse(
          {:one_of, [{:static, :null}, {:enum, :string, ["yellow", "orange", "red"]}]}
        ),
      name: data |> Map.get("name") |> Torngen.Client.Schema.parse({:static, :string}),
      id:
        data |> Map.get("id") |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.ItemId}),
      bonuses:
        data
        |> Map.get("bonuses")
        |> Torngen.Client.Schema.parse(
          {:one_of,
           [static: :null, array: {:ref, Torngen.Client.Schema.ItemMarketListingItemBonus}]}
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

  defp validate_key?(:uid, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.ItemUid})
  end

  defp validate_key?(:type, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.TornItemTypeEnum})
  end

  defp validate_key?(:sub_type, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:one_of, [static: :null, ref: Torngen.Client.Schema.TornItemWeaponTypeEnum]}
    )
  end

  defp validate_key?(:stats, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:one_of, [static: :null, ref: Torngen.Client.Schema.ItemMarketListingItemStats]}
    )
  end

  defp validate_key?(:rarity, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:one_of, [{:static, :null}, {:enum, :string, ["yellow", "orange", "red"]}]}
    )
  end

  defp validate_key?(:name, value) do
    Torngen.Client.Schema.validate?(value, {:static, :string})
  end

  defp validate_key?(:id, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.ItemId})
  end

  defp validate_key?(:bonuses, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:one_of, [static: :null, array: {:ref, Torngen.Client.Schema.ItemMarketListingItemBonus}]}
    )
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
