defmodule DecisionRegister.Decision do
  use Ecto.Schema
  import Ecto.Changeset

  schema "decisions" do
    field :owner, :string
    field :status, :string
    field :description, :string
    field :title, :string
    field :category, :string
    field :reasoning, :string
    field :alternatives, :string
    field :outcome, :string
    field :decided_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(decision, attrs) do
    decision
    |> cast(attrs, [:title, :description, :reasoning, :alternatives, :outcome, :status, :category, :owner, :decided_at])
    |> validate_required([:title, :description, :reasoning, :alternatives, :outcome, :status, :category, :owner, :decided_at])
  end
end
