defmodule Torngen.Client.Schema.ForumSearchPost do
  @moduledoc false

  @behaviour Torngen.Client.Schema

  defstruct [:values]

  @type t :: %__MODULE__{
          values: [
            %{thread_title: String.t(), forum_id: Torngen.Client.Schema.ForumId.t()}
            | Torngen.Client.Schema.ForumPost.t()
          ]
        }
  @types [
    {:object,
     %{forum_id: {:ref, Torngen.Client.Schema.ForumId}, thread_title: {:static, :string}}},
    {:ref, Torngen.Client.Schema.ForumPost}
  ]

  @impl true
  def parse(%{} = data) do
    %__MODULE__{
      values: [
        data
        |> Torngen.Client.Schema.parse(
          {:object,
           %{forum_id: {:ref, Torngen.Client.Schema.ForumId}, thread_title: {:static, :string}}}
        ),
        data |> Torngen.Client.Schema.parse({:ref, Torngen.Client.Schema.ForumPost})
      ]
    }
  end

  @impl true
  def parse(_data), do: nil

  @impl true
  def validate?(data) do
    Enum.all?(@types, fn type -> Torngen.Client.Schema.validate?(data, type) end)
  end
end
