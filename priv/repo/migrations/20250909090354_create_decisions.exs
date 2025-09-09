defmodule DecisionRegister.Repo.Migrations.CreateDecisions do
  use Ecto.Migration

  def change do
    create table(:decisions) do
      add :title, :string
      add :description, :text
      add :reasoning, :text
      add :alternatives, :text
      add :outcome, :text
      add :status, :string
      add :category, :string
      add :owner, :string
      add :decided_at, :utc_datetime

      timestamps(type: :utc_datetime)
    end
  end
end
