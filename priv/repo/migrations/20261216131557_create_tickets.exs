defmodule HelpdeskTicketApi.Repo.Migrations.CreateTickets do
  use Ecto.Migration

  def change do
    create table(:tickets) do
      add :title, :string, null: false
      add :description, :text, null: false
      add :status, :string, null: false, default: "open"

      timestamps(type: :utc_datetime)
    end
  end
end
