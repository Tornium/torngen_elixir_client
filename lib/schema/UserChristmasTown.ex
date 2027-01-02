defmodule Torngen.Client.Schema.UserChristmasTown do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:today, :snow_globes, :ornaments, :modifiers, :keys, :hats, :coupons, :bucks]

  defstruct [
    :today,
    :snow_globes,
    :ornaments,
    :modifiers,
    :keys,
    :hats,
    :coupons,
    :bucks
  ]

  @type t :: %__MODULE__{
          today: %{
            wheel_spun: boolean(),
            santa_visited: boolean(),
            present_picked: boolean(),
            coupons_earned: integer()
          },
          snow_globes: [Torngen.Client.Schema.ChristmasTownOrnament.t()],
          ornaments: [Torngen.Client.Schema.ChristmasTownOrnament.t()],
          modifiers: %{speed: integer(), item_spawn: integer()},
          keys: %{silver: integer(), golden: integer(), bronze: integer()},
          hats: [Torngen.Client.Schema.ChristmasTownHat.t()],
          coupons: integer(),
          bucks: integer()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      today:
        data
        |> Map.get("today")
        |> Torngen.Client.Schema.parse(
          {:object,
           %{
             wheel_spun: {:static, :boolean},
             santa_visited: {:static, :boolean},
             present_picked: {:static, :boolean},
             coupons_earned: {:static, :integer}
           }}
        ),
      snow_globes:
        data
        |> Map.get("snow_globes")
        |> Torngen.Client.Schema.parse(
          {:array, {:ref, Torngen.Client.Schema.ChristmasTownOrnament}}
        ),
      ornaments:
        data
        |> Map.get("ornaments")
        |> Torngen.Client.Schema.parse(
          {:array, {:ref, Torngen.Client.Schema.ChristmasTownOrnament}}
        ),
      modifiers:
        data
        |> Map.get("modifiers")
        |> Torngen.Client.Schema.parse(
          {:object, %{speed: {:static, :integer}, item_spawn: {:static, :integer}}}
        ),
      keys:
        data
        |> Map.get("keys")
        |> Torngen.Client.Schema.parse(
          {:object,
           %{
             silver: {:static, :integer},
             golden: {:static, :integer},
             bronze: {:static, :integer}
           }}
        ),
      hats:
        data
        |> Map.get("hats")
        |> Torngen.Client.Schema.parse({:array, {:ref, Torngen.Client.Schema.ChristmasTownHat}}),
      coupons: data |> Map.get("coupons") |> Torngen.Client.Schema.parse({:static, :integer}),
      bucks: data |> Map.get("bucks") |> Torngen.Client.Schema.parse({:static, :integer})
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

  defp validate_key?(:today, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:object,
       %{
         wheel_spun: {:static, :boolean},
         santa_visited: {:static, :boolean},
         present_picked: {:static, :boolean},
         coupons_earned: {:static, :integer}
       }}
    )
  end

  defp validate_key?(:snow_globes, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array, {:ref, Torngen.Client.Schema.ChristmasTownOrnament}}
    )
  end

  defp validate_key?(:ornaments, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array, {:ref, Torngen.Client.Schema.ChristmasTownOrnament}}
    )
  end

  defp validate_key?(:modifiers, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:object, %{speed: {:static, :integer}, item_spawn: {:static, :integer}}}
    )
  end

  defp validate_key?(:keys, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:object,
       %{silver: {:static, :integer}, golden: {:static, :integer}, bronze: {:static, :integer}}}
    )
  end

  defp validate_key?(:hats, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array, {:ref, Torngen.Client.Schema.ChristmasTownHat}}
    )
  end

  defp validate_key?(:coupons, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  defp validate_key?(:bucks, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
