defmodule HelpdeskTicketApiWeb.TicketControllerTest do
  use HelpdeskTicketApiWeb.ConnCase
  alias HelpdeskTicketApi.Repo
  alias HelpdeskTicketApi.Tickets.Ticket
  alias HelpdeskTicketApi.Tickets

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

  test "GET /api/tickets returns an empty list when there are no tickets", %{conn: conn} do
    conn = get(conn, ~p"/api/tickets")

    assert %{"data" => []} == json_response(conn, 200)
  end

  test "GET /api/tickets returns a saved ticket", %{conn: conn} do
    {:ok, ticket} =
      Tickets.create_ticket(%{
        title: "Lost Connection",
        description: "The camera server lost its network connection. Live feeds are unavailable"
      })

    ticket_id = ticket.id
    conn = get(conn, ~p"/api/tickets")

    assert %{
             "data" => [
               %{
                 "id" => ^ticket_id
               }
             ]
           } = json_response(conn, 200)
  end

  test "PATCH /api/tickets/:id/close closes an open ticket", %{conn: conn} do
    {:ok, ticket} =
      Tickets.create_ticket(%{
        title: "Close Ticket",
        description: "Close the open ticket",
        status: "closed"
      })

    conn = patch(conn, ~p"/api/tickets/#{ticket.id}/close")
    ticket_id = ticket.id

    assert %{
             "data" => %{"id" => ^ticket_id, "status" => "closed"}
           } = json_response(conn, 200)

    assert Repo.reload!(ticket).status == "closed"
  end

  test "PATCH /api/tickets/:id/close returns 404 for missing ticked", %{conn: conn} do
    conn = patch(conn, ~p"/api/tickets/123/close")
    assert conn.status == 404
  end

  test "closing a ticket rejects invalid ID" do
    for id <- ["abc", "12x", "0"] do
      conn = patch(build_conn(), ~p"/api/tickets/#{id}/close")

      assert json_response(conn, 400) == %{
               "errors" => %{
                 "detail" => "Invalid ticket ID"
               }
             }
    end
  end
end
