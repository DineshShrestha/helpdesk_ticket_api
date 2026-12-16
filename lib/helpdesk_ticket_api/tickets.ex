defmodule HelpdeskTicketApi.Tickets do
  alias HelpdeskTicketApi.Tickets.Ticket
  alias HelpdeskTicketApi.Repo

  def create_ticket(attrs) do
    %Ticket{}
    |> Ticket.changeset(attrs)
    |> Repo.insert()
  end
end
