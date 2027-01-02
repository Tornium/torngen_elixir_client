defmodule Torngen.Client.Schema.UserSelectionName do
  @moduledoc false

  @behaviour Torngen.Client.Schema

  @type t :: String.t() | String.t()

  @values [
    :string,
    "ammo",
    "attacks",
    "attacksfull",
    "auctionhouse",
    "bars",
    "basic",
    "battlestats",
    "bazaar",
    "bloodtype",
    "bounties",
    "calendar",
    "casino",
    "christmastown",
    "competition",
    "cooldowns",
    "crimes",
    "criminalrecord",
    "discord",
    "display",
    "education",
    "enlistedcars",
    "equipment",
    "events",
    "faction",
    "forumfeed",
    "forumfriends",
    "forumposts",
    "forumsubscribedthreads",
    "forumthreads",
    "gym",
    "halloween",
    "hof",
    "honors",
    "icons",
    "inventory",
    "itemmarket",
    "itemmods",
    "job",
    "jobpoints",
    "jobranks",
    "list",
    "log",
    "medals",
    "merits",
    "messages",
    "missions",
    "money",
    "networth",
    "newevents",
    "newmessages",
    "notifications",
    "organizedcrime",
    "organizedcrimes",
    "perks",
    "personalstats",
    "playerlists",
    "profile",
    "properties",
    "property",
    "races",
    "racingrecords",
    "referrals",
    "refills",
    "reports",
    "revives",
    "revivesfull",
    "skills",
    "stocks",
    "trade",
    "trades",
    "travel",
    "travelinventory",
    "virus",
    "weaponexp",
    "workstats",
    "lookup",
    "timestamp"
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
