class Client < ApplicationRecord
  belongs_to :organization
  has_many :documents
end
