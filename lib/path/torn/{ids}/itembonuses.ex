defmodule Torngen.Client.Path.Torn.Ids.Itembonuses do
  @moduledoc """
  Get information about specific weapon and armor bonuses.

  Requires public key. For weapon bonuses, 'items' lists the weapons a bonus can appear on: the weapons that can be generated with it as a random bonus, and the weapons that always have it. For armor bonuses, 'items' lists the armor pieces that have the bonus.

  ## Parmeters
  - ids: Bonus id or a list of bonus ids (comma separated)
  - timestamp: Timestamp to bypass cache
  - comment: Comment for your tool/service/bot/website to be visible in the logs.
  - key: API key (Public)

  ## Response Module(s)
  - TornItemBonusesResponse
  """

  import Torngen.Client.Path, only: [defparameter: 3]

  @behaviour Torngen.Client.Path

  @path "torn/{ids}/itembonuses"
  @response_modules [TornItemBonusesResponse]

  Module.register_attribute(__MODULE__, :parameter_keys, accumulate: true)

  @impl true
  def path(), do: @path

  @impl true
  def path_selection(), do: Torngen.Client.Path.path_selection(@path)

  @impl true
  defparameter :ids, value do
    # Bonus id or a list of bonus ids (comma separated)
    {:path, :ids, value}
  end

  @impl true
  defparameter :timestamp, value do
    # Timestamp to bypass cache
    {:query, :timestamp, value}
  end

  @impl true
  defparameter :comment, value do
    # Comment for your tool/service/bot/website to be visible in the logs.
    {:query, :comment, value}
  end

  @impl true
  defparameter :key, value do
    # API key (Public). It's not required to use this parameter when passing the API key via the Authorization header.
    {:query, :key, value}
  end

  @impl true
  def parameter(parameter_name, _value) when is_atom(parameter_name) do
    :error
  end

  @impl true
  def parameters(), do: @parameter_keys

  @impl true
  def response_modules(), do: @response_modules

  @impl true
  def parse(response), do: Torngen.Client.Path.parse(@response_modules, response)

  @impl true
  def moduledoc(), do: @moduledoc
end
