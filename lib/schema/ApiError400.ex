defmodule Torngen.Client.Schema.ApiError400 do
  @moduledoc false

  @behaviour Torngen.Client.Schema

  @type t ::
          Torngen.Client.Schema.ErrorCategorySelectionUnavailableForInteractionLogs.t()
          | Torngen.Client.Schema.ErrorIncorrectLogId.t()
          | Torngen.Client.Schema.ErrorOnlyCategoryOrStatsAllowed.t()
          | Torngen.Client.Schema.ErrorInvalidStatRequested.t()
          | Torngen.Client.Schema.ErrorOnlyAvailableInApiV2.t()
          | Torngen.Client.Schema.ErrorOnlyAvailableInApiV1.t()
          | Torngen.Client.Schema.ErrorIncorrectCategory.t()
          | Torngen.Client.Schema.ErrorWrongFields.t()

  @values [
    ErrorCategorySelectionUnavailableForInteractionLogs,
    ErrorIncorrectLogId,
    ErrorOnlyCategoryOrStatsAllowed,
    ErrorInvalidStatRequested,
    ErrorOnlyAvailableInApiV2,
    ErrorOnlyAvailableInApiV1,
    ErrorIncorrectCategory,
    ErrorWrongFields
  ]

  @spec values() :: [t()]
  def values, do: @values

  @impl true
  def validate?(value) do
    cond do
      Enum.member?(@values, value) ->
        true

      @values
      |> Enum.filter(&is_atom/1)
      |> Enum.map(fn value -> Module.concat(Torngen.Client.Schema, value) end)
      |> Enum.filter(fn value ->
        Code.ensure_loaded?(value) and function_exported?(value, :validate?, 1)
      end)
      |> Enum.find(false, fn mod -> mod.validate?(value) end) ->
        true

      true ->
        (Enum.member?(@values, :string) and is_binary(value)) or
          (Enum.member?(@values, :number) and is_number(value)) or
          (Enum.member?(@values, :integer) and is_integer(value)) or
          (Enum.member?(@values, :boolean) and is_boolean(value))
    end
  end

  @impl true
  def parse(value) do
    cond do
      Enum.member?(@values, value) ->
        true

      @values
      |> Enum.filter(&is_atom/1)
      |> Enum.map(fn value -> Module.concat(Torngen.Client.Schema, value) end)
      |> Enum.filter(fn value ->
        Code.ensure_loaded?(value) and function_exported?(value, :validate?, 1)
      end)
      |> Enum.find(fn mod -> mod.validate?(value) end)
      |> then(&(not is_nil(&1))) ->
        @values
        |> Enum.filter(&is_atom/1)
        |> Enum.map(fn value -> Module.concat(Torngen.Client.Schema, value) end)
        |> Enum.filter(fn value ->
          Code.ensure_loaded?(value) and function_exported?(value, :validate?, 1)
        end)
        |> Enum.find(fn mod -> mod.validate?(value) end)
        |> apply(:parse, [value])

      Enum.member?(@values, :string) and is_binary(value) ->
        value

      Enum.member?(@values, :number) and is_number(value) ->
        value

      Enum.member?(@values, :integer) and is_integer(value) ->
        value

      Enum.member?(@values, :boolean) and is_boolean(value) ->
        value

      true ->
        nil
    end
  end
end
