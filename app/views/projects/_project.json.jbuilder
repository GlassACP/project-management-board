json.extract! project, :id, :name, :stage, :priority, :eta, :next_activity_date, :created_at, :updated_at
json.url project_url(project, format: :json)
