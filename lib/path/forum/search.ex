defmodule Torngen.Client.Path.Forum.Search do
  @moduledoc """
  Search forum posts.

  Requires public access key. Searches the publicly available forum categories the same way the forum search does and returns 20 posts per page, newest first. Use the 'prev' and 'next' links in '_metadata' to move between pages; 'total' is counted on the first page and carried over by these links. This selection is standalone and cannot be used together with other selections. Limited to 20 searches per minute per player; error 5 is returned once the limit is reached. The 'name' parameter is the search text. It supports the forum search syntax: '+word' (required), '-word' (excluded) and quoted phrases. The 'target' parameter limits the search to posts of one player ID. The 'cat' parameter limits the search to one forum category ID. Examples: * `name=test` - posts containing 'test'. * `name=test&target=1` - posts by player 1 containing 'test'. * `name=test&target=1&filters=titles` - threads by player 1 with 'test' in the title. * `name=+test -bug` - posts containing 'test' but not 'bug'. * `name="test server"` - posts containing the exact phrase 'test server'.

  ## Parmeters
  - name: Name to search for.
  - target: N/A
  - filters: Which posts to search
  - cat: N/A
  - striptags: Determines if fields include HTML or not ('Hospitalized by <a href=...>user</a>' vs 'Hospitalized by user').
  - cursor: Opaque cursor from the pagination links.
  - timestamp: Timestamp to bypass cache
  - comment: Comment for your tool/service/bot/website to be visible in the logs.
  - key: API key (Public)

  ## Response Module(s)
  - ForumSearchResponse
  """

  import Torngen.Client.Path, only: [defparameter: 3]

  @behaviour Torngen.Client.Path

  @path "forum/search"
  @response_modules [ForumSearchResponse]

  Module.register_attribute(__MODULE__, :parameter_keys, accumulate: true)

  @impl true
  def path(), do: @path

  @impl true
  def path_selection(), do: Torngen.Client.Path.path_selection(@path)

  @impl true
  defparameter :name, value do
    # Name to search for.
    {:query, :name, value}
  end

  @impl true
  defparameter :target, value do
    # N/A
    {:query, :target, value}
  end

  @impl true
  defparameter :filters, value do
    # Which posts to search. Default is 'all'.
    {:query, :filters, value}
  end

  @impl true
  defparameter :cat, value do
    # N/A
    {:query, :cat, value}
  end

  @impl true
  defparameter :striptags, value do
    # Determines if fields include HTML or not ('Hospitalized by <a href=...>user</a>' vs 'Hospitalized by user').
    {:query, :striptags, value}
  end

  @impl true
  defparameter :cursor, value do
    # Opaque cursor from the pagination links.
    {:query, :cursor, value}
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
