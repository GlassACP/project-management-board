# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "🌱 Creando proyectos de prueba..."

# Limpiar proyectos existentes
Project.destroy_all

projects_data = [
  { name: "Sistema de Gestión ERP", stage: "Propuesta", priority: 1, eta: Date.current + 15, next_activity_date: Date.current + 5 },
  { name: "App Móvil Bancaria", stage: "Propuesta", priority: 2, eta: Date.current + 30, next_activity_date: Date.current + 7 },
  { name: "Portal E-commerce Retail", stage: "Propuesta", priority: 3, eta: Date.current + 45, next_activity_date: Date.current + 10 },
  
  { name: "Migración a Cloud AWS", stage: "En Ejecucion", priority: 1, eta: Date.current + 20, next_activity_date: Date.current + 2 },
  { name: "Dashboard Analytics", stage: "En Ejecucion", priority: 2, eta: Date.current + 35, next_activity_date: Date.current + 5 },
  { name: "API Microservicios", stage: "En Ejecucion", priority: 3, eta: Date.current + 60, next_activity_date: Date.current + 15 },
  
  { name: "Sistema de Reportes BI", stage: "Autorizacion de Cliente", priority: 1, eta: Date.current + 10, next_activity_date: Date.current + 1 },
  { name: "App Logística", stage: "Autorizacion de Cliente", priority: 2, eta: Date.current + 25, next_activity_date: Date.current + 3 },
  
  { name: "Plataforma E-learning", stage: "Garantia", priority: 2, eta: Date.current + 90, next_activity_date: Date.current + 30 },
  { name: "Sistema de Inventarios", stage: "Garantia", priority: 3, eta: Date.current + 120, next_activity_date: Date.current + 45 }
]

projects_data.each do |project_data|
  Project.create!(project_data)
  puts "✅ Creado: #{project_data[:name]}"
end

puts "¡Datos de prueba creados exitosamente!"
puts "Total proyectos: #{Project.count}"
puts "Inicia la aplicación con: docker-compose up"