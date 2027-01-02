defmodule Torngen.Client.Schema.CompanyIncomeChart do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:totals, :chart]

  defstruct [
    :totals,
    :chart
  ]

  @type t :: %__MODULE__{
          totals: Torngen.Client.Schema.CompanyIncomeChartTotals.t(),
          chart: [Torngen.Client.Schema.CompanyIncomeChartDay.t()]
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      totals:
        data
        |> Map.get("totals")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.CompanyIncomeChartTotals}),
      chart:
        data
        |> Map.get("chart")
        |> Torngen.Client.Schema.parse(
          {:array, {:ref, Torngen.Client.Schema.CompanyIncomeChartDay}}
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

  defp validate_key?(:totals, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.CompanyIncomeChartTotals})
  end

  defp validate_key?(:chart, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array, {:ref, Torngen.Client.Schema.CompanyIncomeChartDay}}
    )
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
