class ClassSession < ApplicationRecord
  has_many :student_classes
  has_many :students, through: :student_classes
  enum :day, {monday: 1, tuesday: 2, wednesday: 3, thursday: 4, friday: 5, saturday: 6, sunday: 7}
end
