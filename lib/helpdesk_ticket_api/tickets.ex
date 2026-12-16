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

  def get_ticket(id) do
    Repo.get(Ticket, id)
  end

  def close_ticket(id) do
    case get_ticket(id) do
      nil ->
        {:error, :ticket_not_found}

      %Ticket{} = ticket ->
        ticket
        |> Ecto.Changeset.change(status: "closed")
        |> Repo.update()
    end
  end
end
