class Book < ApplicationRecord
	# has_many :issues, class_name: "IssueDetail"
	has_many :issue_details, dependent: :destroy
	validates :name, presence: true, length: {maximum: 50}
	validates :author, presence: true, length: {maximum: 50}
	validates :no_of_copies, presence: true, length: {maximum: 2}
	# validate  :picture_size
	before_save :capitalize_details

	def active_issues
		issue_details.where(act_recieved_date:nil)
	end

	def issue_records
		issue_details.includes(:student)
	end

	private 

	def capitalize_details
		self.name = name.capitalize if name.present?
		self.author = author.capitalize if author.present?
	end
  # Validates the size of an uploaded picture.
  def picture_size
    return unless picture.present?
    # CarrierWave 2.0 compatible size validation
    max_size = 5.megabytes
    if picture.respond_to?(:size) && picture.size > max_size
      errors.add(:picture, "should be less than 5MB")
    end
  end
  
end
