defmodule Torngen.Client.Schema.TornChristmasTown do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:snow_globes, :ornaments, :hats]

  defstruct [
    :snow_globes,
    :ornaments,
    :hats
  ]

  @type t :: %__MODULE__{
          snow_globes: [Torngen.Client.Schema.ChristmasTownOrnament.t()],
          ornaments: [Torngen.Client.Schema.ChristmasTownOrnament.t()],
          hats: [Torngen.Client.Schema.ChristmasTownHat.t()]
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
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
      hats:
        data
        |> Map.get("hats")
        |> Torngen.Client.Schema.parse({:array, {:ref, Torngen.Client.Schema.ChristmasTownHat}})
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

  defp validate_key?(:hats, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array, {:ref, Torngen.Client.Schema.ChristmasTownHat}}
    )
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
