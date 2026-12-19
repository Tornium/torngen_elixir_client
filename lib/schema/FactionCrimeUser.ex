defmodule Torngen.Client.Schema.FactionCrimeUser do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:progress, :outcome_duration, :outcome, :name, :joined_at, :item_outcome, :id]

  defstruct [
    :progress,
    :outcome_duration,
    :outcome,
    :name,
    :joined_at,
    :item_outcome,
    :id
  ]

  @type t :: %__MODULE__{
          progress: integer() | float(),
          outcome_duration: nil | nil | integer(),
          outcome: nil | Torngen.Client.Schema.FactionCrimeUserOutcome.t(),
          name: String.t(),
          joined_at: integer(),
          item_outcome: nil | Torngen.Client.Schema.FactionCrimeUserItemOutcome.t(),
          id: Torngen.Client.Schema.UserId.t()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      progress: data |> Map.get("progress") |> Torngen.Client.Schema.parse({:static, :number}),
      outcome_duration:
        data
        |> Map.get("outcome_duration")
        |> Torngen.Client.Schema.parse(
          {:one_of, [static: :null, one_of: [static: :null, static: :integer]]}
        ),
      outcome:
        data
        |> Map.get("outcome")
        |> Torngen.Client.Schema.parse(
          {:one_of, [static: :null, ref: Torngen.Client.Schema.FactionCrimeUserOutcome]}
        ),
      name: data |> Map.get("name") |> Torngen.Client.Schema.parse({:static, :string}),
      joined_at: data |> Map.get("joined_at") |> Torngen.Client.Schema.parse({:static, :integer}),
      item_outcome:
        data
        |> Map.get("item_outcome")
        |> Torngen.Client.Schema.parse(
          {:one_of, [static: :null, ref: Torngen.Client.Schema.FactionCrimeUserItemOutcome]}
        ),
      id:
        data |> Map.get("id") |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.UserId})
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

  defp validate_key?(:progress, value) do
    Torngen.Client.Schema.validate?(value, {:static, :number})
  end

  defp validate_key?(:outcome_duration, value) do
    Torngen.Client.Schema.validate?(value, {:one_of, [static: :null, static: :integer]})
  end

  defp validate_key?(:outcome, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:one_of, [static: :null, ref: Torngen.Client.Schema.FactionCrimeUserOutcome]}
    )
  end

  defp validate_key?(:name, value) do
    Torngen.Client.Schema.validate?(value, {:static, :string})
  end

  defp validate_key?(:joined_at, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  defp validate_key?(:item_outcome, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:one_of, [static: :null, ref: Torngen.Client.Schema.FactionCrimeUserItemOutcome]}
    )
  end

  defp validate_key?(:id, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.UserId})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
