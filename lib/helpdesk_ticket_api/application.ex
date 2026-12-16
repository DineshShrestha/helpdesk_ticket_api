defmodule HelpdeskTicketApi.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      HelpdeskTicketApiWeb.Telemetry,
      HelpdeskTicketApi.Repo,
      {DNSCluster,
       query: Application.get_env(:helpdesk_ticket_api, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: HelpdeskTicketApi.PubSub},
      # Start a worker by calling: HelpdeskTicketApi.Worker.start_link(arg)
      # {HelpdeskTicketApi.Worker, arg},
      # Start to serve requests, typically the last entry
      HelpdeskTicketApiWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: HelpdeskTicketApi.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    HelpdeskTicketApiWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
