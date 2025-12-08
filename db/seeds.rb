# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
require 'faker'

puts "🌱 Iniciando o Seed..."

# 1. Limpeza de tabelas (ordem importa devido às foreign keys)
puts "🧹 Limpando banco de dados..."
Payment.destroy_all
Charge.destroy_all
PaymentPlan.destroy_all
CostCenter.destroy_all
FinancialResponsible.destroy_all

# 2. Centros de Custo (Diferencial Plus - API Customizável)
puts "🏢 Criando Centros de Custo..."
cost_centers = []
['MATRICULA', 'MENSALIDADE', 'MATERIAL_DIDATICO', 'TRANSPORTE', 'ATIVIDADE_EXTRA'].each do |desc|
  cost_centers << CostCenter.create!(description: desc)
end

# 3. Responsáveis Financeiros
puts "👤 Criando Responsáveis..."

# Vamos criar 3 perfis específicos para facilitar seu teste manual
# Perfil 1: O "Certinho" (João Adimplente)
joao = FinancialResponsible.create!(
  name: "João Adimplente",
  cpf_cnpj: Faker::IdNumber.brazilian_citizen_number
)

# Perfil 2: O "Devedor" (Maria Atrasada)
maria = FinancialResponsible.create!(
  name: "Maria Atrasada",
  cpf_cnpj: Faker::IdNumber.brazilian_citizen_number
)

# Perfil 3: O "Novato" (Pedro Futuro)
pedro = FinancialResponsible.create!(
  name: "Pedro Futuro",
  cpf_cnpj: Faker::IdNumber.brazilian_citizen_number
)

# +7 Aleatórios
7.times do
  FinancialResponsible.create!(
    name: Faker::Name.name,
    cpf_cnpj: Faker::IdNumber.brazilian_citizen_number
  )
end

all_responsibles = FinancialResponsible.all

# 4. Planos e Cobranças
puts "📝 Criando Planos e Cobranças..."

# === PLANO 1: João (MENSALIDADE - 3 parcelas PAGAS) ===
plan_joao = PaymentPlan.create!(
  financial_responsible: joao,
  cost_center: cost_centers.find { |cc| cc.description == 'MENSALIDADE' }
)

3.times do |i|
  # Datas passadas
  date = Date.current - (3 - i).months
  amount = 500.00
  
  charge = Charge.create!(
    payment_plan: plan_joao,
    amount: amount,
    due_date: date,
    payment_method: :boleto,
    status: :paga # Já nasce paga
  )

  # Registra o pagamento para consistência
  Payment.create!(
    charge: charge,
    amount: amount,
    payment_date: date + 2.days # Pagou 2 dias depois do vencimento
  )
end

# === PLANO 2: Maria (MATERIAL - 2 parcelas VENCIDAS e NÃO PAGAS) ===
plan_maria = PaymentPlan.create!(
  financial_responsible: maria,
  cost_center: cost_centers.find { |cc| cc.description == 'MATERIAL_DIDATICO' }
)

2.times do |i|
  Charge.create!(
    payment_plan: plan_maria,
    amount: 250.50,
    due_date: Date.current - (i + 1).weeks, # Venceu semana passada
    payment_method: :pix,
    status: :emitida # Está emitida, mas como data < hoje, a API vai retornar "is_overdue: true"
  )
end

# === PLANO 3: Pedro (TRANSPORTE - 6 parcelas FUTURAS) ===
plan_pedro = PaymentPlan.create!(
  financial_responsible: pedro,
  cost_center: cost_centers.find { |cc| cc.description == 'TRANSPORTE' }
)

6.times do |i|
  Charge.create!(
    payment_plan: plan_pedro,
    amount: 120.00,
    due_date: Date.current + (i + 1).months, # Vence no futuro
    payment_method: :boleto,
    status: :emitida
  )
end

# === Gerando dados aleatórios para os outros ===
puts "🎲 Gerando dados aleatórios para volume..."
(all_responsibles - [joao, maria, pedro]).each do |resp|
  # Cada um ganha 1 plano aleatório
  plan = PaymentPlan.create!(
    financial_responsible: resp,
    cost_center: cost_centers.sample
  )

  # Com 1 a 5 cobranças aleatórias
  rand(1..5).times do
    Charge.create!(
      payment_plan: plan,
      amount: Faker::Commerce.price(range: 100.0..1000.0),
      due_date: Faker::Date.between(from: 2.months.ago, to: 2.months.from_now),
      payment_method: [:boleto, :pix].sample,
      status: :emitida
    )
  end
end

puts "✅ Seed concluído com sucesso!"
puts "------------------------------------------------"
puts "📊 Resumo:"
puts "   Centros de Custo: #{CostCenter.count}"
puts "   Responsáveis:     #{FinancialResponsible.count}"
puts "   Planos:           #{PaymentPlan.count}"
puts "   Cobranças:        #{Charge.count}"
puts "   Pagamentos:       #{Payment.count}"
puts "------------------------------------------------"