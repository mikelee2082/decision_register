defmodule DecisionRegister.Repo do
  use Ecto.Repo,
    otp_app: :decision_register,
    adapter: Ecto.Adapters.Postgres
end
