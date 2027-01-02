defmodule Torngen.Client.Schema.CompanyIncomeChartTotals do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:stock, :income, :amount]

  defstruct [
    :stock,
    :income,
    :amount
  ]

  @type t :: %__MODULE__{
          stock: [Torngen.Client.Schema.CompanyIncomeChartStock.t()],
          income: integer(),
          amount: integer()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      stock:
        data
        |> Map.get("stock")
        |> Torngen.Client.Schema.parse(
          {:array, {:ref, Torngen.Client.Schema.CompanyIncomeChartStock}}
        ),
      income: data |> Map.get("income") |> Torngen.Client.Schema.parse({:static, :integer}),
      amount: data |> Map.get("amount") |> Torngen.Client.Schema.parse({:static, :integer})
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

  defp validate_key?(:stock, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array, {:ref, Torngen.Client.Schema.CompanyIncomeChartStock}}
    )
  end

  defp validate_key?(:income, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  defp validate_key?(:amount, value) do
    Torngen.Client.Schema.validate?(value, {:static, :integer})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
