class Project < ApplicationRecord
    ETAPAS = ['Propuesta', 'En Ejecucion', 'Autorizacion de Cliente', 'Garantia'].freeze

    validates :name, presence: true
    validates :stage, inclusion: { in: ETAPAS }
    validates :priority, inclusion: { in: [1, 2, 3] }
    validates :eta, presence: true
    validate :eta_no_puede_ser_pasado

    scope :por_prioridad, -> { order(priority: :asc) }

    def nombre_prioridad
        case priority
        when 1 then 'Alta'
        when 2 then 'Media' 
        when 3 then 'Baja'
        end
    end

    private

    def eta_no_puede_ser_pasado
    errors.add(:eta, "no puede ser menor a la fecha actual") if eta.present? && eta < Date.current
    end
end