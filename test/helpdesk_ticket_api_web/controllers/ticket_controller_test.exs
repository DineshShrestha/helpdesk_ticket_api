defmodule HelpdeskTicketApiWeb.TicketControllerTest do
  use HelpdeskTicketApiWeb.ConnCase

  test "POST /api/tickets create an open ticket", %{conn: conn} do
    params = %{
      ticket: %{
        title: "Lost Connection",
        description: "The camera server lost its network connection. Live feeds are unavailable"
      }
    }

    conn = post(conn, ~p"/api/tickets", params)
    body = json_response(conn, 201)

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
end
