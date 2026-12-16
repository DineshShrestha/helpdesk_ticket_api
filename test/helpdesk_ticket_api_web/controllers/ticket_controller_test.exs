defmodule HelpdeskTicketApiWeb.TicketControllerTest do
  use HelpdeskTicketApiWeb.ConnCase
  alias HelpdeskTicketApi.Repo
  alias HelpdeskTicketApi.Tickets.Ticket

  test "POST /api/tickets create an open ticket", %{conn: conn} do
    params = %{
      ticket: %{
        title: "Lost Connection",
        description: "The camera server lost its network connection. Live feeds are unavailable"
      }
    }

    conn = post(conn, ~p"/api/tickets", params)

    assert %{
             "data" => %{
               "id" => ticket_id,
               "status" => "open",
               "title" => "Lost Connection",
               "description" =>
                 "The camera server lost its network connection. Live feeds are unavailable"
             }
           } = json_response(conn, 201)

    assert is_integer(ticket_id)
  end

  test "POST /api/tickets rejects a ticket without a title", %{conn: conn} do
    params = %{
      ticket: %{
        description: "Live feeds are unavailable"
      }
    }

    conn = post(conn, ~p"/api/tickets", params)
    # body = json_response(conn, 422)
    assert %{
             "errors" => %{
               "detail" => "ticket could not be created"
             }
           } = json_response(conn, 422)

    assert Repo.aggregate(Ticket, :count) == 0
  end
end
