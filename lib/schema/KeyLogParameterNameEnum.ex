defmodule Torngen.Client.Schema.KeyLogParameterNameEnum do
  @moduledoc false

  require Logger

  @behaviour Torngen.Client.Schema

  @type t :: String.t()

  @values [
    "bonus",
    "cache",
    "cat",
    "cursor",
    "filters",
    "from",
    "id",
    "ids",
    "legacy",
    "limit",
    "log",
    "name",
    "nanostamp",
    "offset",
    "report",
    "sort",
    "sortby",
    "stat",
    "striptags",
    "stripTags",
    "target",
    "test",
    "timestamp",
    "to",
    "type"
  ]

  @spec values() :: [t()]
  def values, do: @values

  @impl true
  def validate?(value), do: Enum.member?(@values, value)

  @impl true
  def parse(data) do
    if validate?(data) do
      data
    else
      Logger.warning("Invalid enum value #{inspect(data)} of KeyLogParameterNameEnum")
      nil
    end
  end
end
