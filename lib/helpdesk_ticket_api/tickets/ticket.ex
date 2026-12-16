defmodule HelpdeskTicketApi.Tickets.Ticket do
  use Ecto.Schema
  import Ecto.Changeset

  schema "tickets" do
    field :title, :string
    field :description, :string
    field :status, :string, default: "open"

    timestamps(type: :utc_datetime)
  end

  def changeset(ticket, attrs) do
    ticket
    |> cast(attrs, [:title, :description])
    |> validate_required([:title, :description])
  end
end
