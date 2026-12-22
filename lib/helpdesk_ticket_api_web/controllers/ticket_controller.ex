defmodule HelpdeskTicketApiWeb.TicketController do
  use HelpdeskTicketApiWeb, :controller
  alias HelpdeskTicketApi.Tickets

  def create(conn, %{"ticket" => ticket_params}) do
    case Tickets.create_ticket(ticket_params) do
      {:ok, ticket} ->
        conn
        |> put_status(:created)
        |> json(%{
          data: %{
            id: ticket.id,
            title: ticket.title,
            description: ticket.description,
            status: ticket.status
          }
        })

      {:error, _changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: %{detail: "ticket could not be created"}})
    end
  end

  def index(conn, _params) do
    tickets = Tickets.list_tickets()

    data =
      Enum.map(tickets, fn ticket ->
        %{
          id: ticket.id,
          title: ticket.title,
          description: ticket.description
        }
      end)

    json(conn, %{data: data})
  end

  def close(conn, %{"id" => id}) do
    with {ticket_id, ""} when ticket_id > 0 <- Integer.parse(id) do
      ticket = Tickets.close_ticket(ticket_id)

      case ticket do
        {:ok, closed} ->
          conn
          |> put_status(:ok)
          |> json(%{data: %{id: closed.id, status: closed.status}})

        {:error, :ticket_not_found} ->
          conn
          |> put_status(:not_found)
          |> json(%{errors: %{detail: "ticket not found"}})
      end
    else
      _ ->
        conn
        |> put_status(:bad_request)
        |> json(%{errors: %{detail: "Invalid ticket ID"}})
    end
  end
end
