class Student < ApplicationRecord
  has_many :student_classes
  has_many :class_sessions, through: :student_classes

  def first_class_per_day
    class_sessions.order(:day, :start_time).group_by(&:day).transform_values(&:first)
  end
end
