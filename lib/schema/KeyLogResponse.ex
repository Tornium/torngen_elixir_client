defmodule Torngen.Client.Schema.KeyLogResponse do
  @moduledoc false

  use Torngen.Client.SchemaObjectAccess, deprecated: []

  @behaviour Torngen.Client.Schema

  @keys [:log]

  defstruct [
    :log
  ]

  @type t :: %__MODULE__{
          log: [
            %{
              type: String.t(),
              timestamp: integer(),
              selections: String.t(),
              parameters: [
                %{value: String.t(), name: Torngen.Client.Schema.KeyLogParameterNameEnum.t()}
              ],
              is_cached: boolean(),
              ip: String.t(),
              id: nil | String.t() | integer(),
              comment: nil | nil | String.t()
            }
          ]
        }

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      log:
        data
        |> Map.get("log")
        |> Torngen.Client.Schema.parse(
          {:array,
           {:object,
            %{
              id: {:one_of, [static: :null, static: :string, static: :integer]},
              timestamp: {:static, :integer},
              type: {:static, :string},
              ip: {:static, :string},
              comment: {:one_of, [static: :null, one_of: [static: :null, static: :string]]},
              parameters:
                {:array,
                 {:object,
                  %{
                    name: {:ref, Torngen.Client.Schema.KeyLogParameterNameEnum},
                    value: {:static, :string}
                  }}},
              selections: {:static, :string},
              is_cached: {:static, :boolean}
            }}}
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

  defp validate_key?(:log, value) do
    Torngen.Client.Schema.validate?(
      value,
      {:array,
       {:object,
        %{
          id: {:one_of, [static: :null, static: :string, static: :integer]},
          timestamp: {:static, :integer},
          type: {:static, :string},
          ip: {:static, :string},
          comment: {:one_of, [static: :null, one_of: [static: :null, static: :string]]},
          parameters:
            {:array,
             {:object,
              %{
                name: {:ref, Torngen.Client.Schema.KeyLogParameterNameEnum},
                value: {:static, :string}
              }}},
          selections: {:static, :string},
          is_cached: {:static, :boolean}
        }}}
    )
  end

  @spec keys() :: list(atom())
  def keys(), do: @keys
end
