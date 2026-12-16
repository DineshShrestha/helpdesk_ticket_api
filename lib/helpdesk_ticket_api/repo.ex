defmodule HelpdeskTicketApi.Repo do
  use Ecto.Repo,
    otp_app: :helpdesk_ticket_api,
    adapter: Ecto.Adapters.Postgres
end
