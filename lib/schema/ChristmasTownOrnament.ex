defmodule Torngen.Client.Schema.ChristmasTownOrnament do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:name, :modifier_type, :modifier, :id]

  defstruct [
    :name,
    :modifier_type,
    :modifier,
    :id
  ]

  @type t :: %__MODULE__{
          name: String.t(),
          modifier_type: Torngen.Client.Schema.ChristmasTownModifierTypeEnum.t(),
          modifier: integer(),
          id: integer()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      name: data |> Map.get("name") |> Torngen.Client.Schema.parse({:static, :string}),
      modifier_type:
        data
        |> Map.get("modifier_type")
        |> Torngen.Client.Schema.parse(
          {:ref, Torngen.Client.Schema.ChristmasTownModifierTypeEnum}
        ),
      modifier: data |> Map.get("modifier") |> Torngen.Client.Schema.parse({:static, :integer}),
      id: data |> Map.get("id") |> Torngen.Client.Schema.parse({:static, :integer})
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

  defp validate_key?(:name, value) do
    Torngen.Client.Schema.validate?(value, {:static, :string})
  end

  defp validate_key?(:modifier_type, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:ref, Torngen.Client.Schema.ChristmasTownModifierTypeEnum}
    )
  end

  defp validate_key?(:modifier, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  defp validate_key?(:id, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
