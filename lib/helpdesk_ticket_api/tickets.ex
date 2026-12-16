defmodule HelpdeskTicketApi.Tickets do
  alias HelpdeskTicketApi.Tickets.Ticket
  alias HelpdeskTicketApi.Repo
  import Ecto.Query

  def create_ticket(attrs) do
    %Ticket{}
    |> Ticket.changeset(attrs)
    |> Repo.insert()
  end

  def list_tickets() do
    from(ticket in Ticket, order_by: [asc: ticket.id])
    |> Repo.all()
  end
end
