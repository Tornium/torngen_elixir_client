defmodule Torngen.Client.Schema.UserPlayerListsCategoryEnum do
  @moduledoc false

  require Logger

  @behaviour Torngen.Client.Schema

  @type t :: String.t()

  @values ["friends", "enemies", "targets", "ignored", "ignoredby"]

  @spec values() :: [t()]
  def values, do: @values

  @impl true
  def validate?(value), do: Enum.member?(@values, value)

  @impl true
  def parse(data) do
    if validate?(data) do
      data
    else
      Logger.warning("Invalid enum value #{inspect(data)} of UserPlayerListsCategoryEnum")
      nil
    end
  end
end
