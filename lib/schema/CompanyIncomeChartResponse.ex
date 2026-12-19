defmodule Torngen.Client.Schema.CompanyIncomeChartResponse do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:incomechart]

  defstruct [
    :incomechart
  ]

  @type t :: %__MODULE__{
          incomechart: Torngen.Client.Schema.CompanyIncomeChart.t()
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      incomechart:
        data
        |> Map.get("incomechart")
        |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.CompanyIncomeChart})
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

  defp validate_key?(:incomechart, value) do
    Torngen.Client.Schema.validate?(value, {:ref, Torngen.Client.Schema.CompanyIncomeChart})
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
