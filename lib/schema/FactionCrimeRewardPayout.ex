defmodule Torngen.Client.Schema.FactionCrimeRewardPayout do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:type, :percentage, :paid_by, :paid_at, :amount]

  defstruct [
    :type,
    :percentage,
    :paid_by,
    :paid_at,
    :amount
  ]

  @type t :: %__MODULE__{
          type: Torngen.Client.Schema.FactionOrganizedCrimePayoutType.t(),
          percentage: integer() | float(),
          paid_by: Torngen.Client.Schema.UserId.t(),
          paid_at: integer(),
          amount: nil | integer()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      type:
        data
        |> Map.get("type")
        |> Torngen.Client.Schema.parse(
          {:ref, Torngen.Client.Schema.FactionOrganizedCrimePayoutType}
        ),
      percentage:
        data |> Map.get("percentage") |> Torngen.Client.Schema.parse({:static, :number}),
      paid_by:
        data
        |> Map.get("paid_by")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.UserId}),
      paid_at: data |> Map.get("paid_at") |> Torngen.Client.Schema.parse({:static, :integer}),
      amount:
        data
        |> Map.get("amount")
        |> Torngen.Client.Schema.parse({:one_of, [static: :null, static: :integer]})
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
      {:ref, Torngen.Client.Schema.FactionOrganizedCrimePayoutType}
    )
  end

  defp validate_key?(:percentage, value) do
    Torngen.Client.Schema.validate?(value, {:static, :number})
  end

  defp validate_key?(:paid_by, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.UserId})
  end

  defp validate_key?(:paid_at, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  defp validate_key?(:amount, value) do
    Torngen.Client.Schema.validate?(value, {:one_of, [static: :null, static: :integer]})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
