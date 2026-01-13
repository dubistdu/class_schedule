StudentClass.destroy_all
ClassSession.destroy_all
Student.destroy_all

students = [
  { first_name: "Alice", last_name: "Johnson", email: "alice.johnson@example.com" },
  { first_name: "Bob", last_name: "Smith", email: "bob.smith@example.com" },
  { first_name: "Charlie", last_name: "Brown", email: "charlie.brown@example.com" },
  { first_name: "Diana", last_name: "Prince", email: "diana.prince@example.com" },
  { first_name: "Ethan", last_name: "Martinez", email: "ethan.martinez@example.com" },
  { first_name: "Fiona", last_name: "Chen", email: "fiona.chen@example.com" },
  { first_name: "George", last_name: "Williams", email: "george.williams@example.com" },
  { first_name: "Hannah", last_name: "Davis", email: "hannah.davis@example.com" }
]

created_students = students.map { |attrs| Student.create!(attrs) }

class_sessions = [
  { name: "Mathematics 101", day: :monday, start_time: "09:00" },
  { name: "Physics Lab", day: :monday, start_time: "10:30" },
  { name: "English Literature", day: :monday, start_time: "13:00" },
  { name: "Computer Science", day: :monday, start_time: "14:30" },
  { name: "History", day: :monday, start_time: "16:00" },
  { name: "Chemistry 101", day: :tuesday, start_time: "08:00" },
  { name: "Biology Lab", day: :tuesday, start_time: "09:30" },
  { name: "Calculus", day: :tuesday, start_time: "11:00" },
  { name: "Art History", day: :tuesday, start_time: "13:30" },
  { name: "Spanish", day: :tuesday, start_time: "15:00" },
  { name: "Statistics", day: :wednesday, start_time: "09:00" },
  { name: "Philosophy", day: :wednesday, start_time: "10:00" },
  { name: "Economics", day: :wednesday, start_time: "11:30" },
  { name: "Music Theory", day: :wednesday, start_time: "14:00" },
  { name: "Psychology", day: :wednesday, start_time: "15:30" },
  { name: "Linear Algebra", day: :thursday, start_time: "08:30" },
  { name: "World History", day: :thursday, start_time: "10:00" },
  { name: "Organic Chemistry", day: :thursday, start_time: "12:00" },
  { name: "French", day: :thursday, start_time: "13:00" },
  { name: "Data Structures", day: :thursday, start_time: "14:30" },
  { name: "Differential Equations", day: :friday, start_time: "09:00" },
  { name: "Political Science", day: :friday, start_time: "10:30" },
  { name: "Creative Writing", day: :friday, start_time: "12:00" },
  { name: "Physical Education", day: :friday, start_time: "13:30" },
  { name: "Research Methods", day: :friday, start_time: "15:00" },
  { name: "Yoga", day: :saturday, start_time: "10:00" },
  { name: "Photography", day: :saturday, start_time: "11:00" },
  { name: "Study Group", day: :sunday, start_time: "14:00" }
]

created_sessions = class_sessions.map do |attrs|
  ClassSession.create!(
    name: attrs[:name],
    day: attrs[:day],
    start_time: attrs[:start_time]
  )
end

alice = created_students[0]
StudentClass.create!(student: alice, class_session: created_sessions.find { |s| s.name == "Mathematics 101" })
StudentClass.create!(student: alice, class_session: created_sessions.find { |s| s.name == "Physics Lab" })
StudentClass.create!(student: alice, class_session: created_sessions.find { |s| s.name == "Chemistry 101" })
StudentClass.create!(student: alice, class_session: created_sessions.find { |s| s.name == "Statistics" })
StudentClass.create!(student: alice, class_session: created_sessions.find { |s| s.name == "Linear Algebra" })
StudentClass.create!(student: alice, class_session: created_sessions.find { |s| s.name == "Differential Equations" })

bob = created_students[1]
StudentClass.create!(student: bob, class_session: created_sessions.find { |s| s.name == "Chemistry 101" })
StudentClass.create!(student: bob, class_session: created_sessions.find { |s| s.name == "Biology Lab" })
StudentClass.create!(student: bob, class_session: created_sessions.find { |s| s.name == "Linear Algebra" })
StudentClass.create!(student: bob, class_session: created_sessions.find { |s| s.name == "Differential Equations" })
StudentClass.create!(student: bob, class_session: created_sessions.find { |s| s.name == "Yoga" })

charlie = created_students[2]
StudentClass.create!(student: charlie, class_session: created_sessions.find { |s| s.name == "English Literature" })
StudentClass.create!(student: charlie, class_session: created_sessions.find { |s| s.name == "Computer Science" })
StudentClass.create!(student: charlie, class_session: created_sessions.find { |s| s.name == "Art History" })
StudentClass.create!(student: charlie, class_session: created_sessions.find { |s| s.name == "Music Theory" })
StudentClass.create!(student: charlie, class_session: created_sessions.find { |s| s.name == "Creative Writing" })
StudentClass.create!(student: charlie, class_session: created_sessions.find { |s| s.name == "Photography" })

diana = created_students[3]
StudentClass.create!(student: diana, class_session: created_sessions.find { |s| s.name == "Mathematics 101" })
StudentClass.create!(student: diana, class_session: created_sessions.find { |s| s.name == "Calculus" })
StudentClass.create!(student: diana, class_session: created_sessions.find { |s| s.name == "Philosophy" })
StudentClass.create!(student: diana, class_session: created_sessions.find { |s| s.name == "World History" })
StudentClass.create!(student: diana, class_session: created_sessions.find { |s| s.name == "Political Science" })
StudentClass.create!(student: diana, class_session: created_sessions.find { |s| s.name == "Study Group" })

ethan = created_students[4]
StudentClass.create!(student: ethan, class_session: created_sessions.find { |s| s.name == "Physics Lab" })
StudentClass.create!(student: ethan, class_session: created_sessions.find { |s| s.name == "Chemistry 101" })
StudentClass.create!(student: ethan, class_session: created_sessions.find { |s| s.name == "Biology Lab" })
StudentClass.create!(student: ethan, class_session: created_sessions.find { |s| s.name == "Organic Chemistry" })
StudentClass.create!(student: ethan, class_session: created_sessions.find { |s| s.name == "Research Methods" })

fiona = created_students[5]
StudentClass.create!(student: fiona, class_session: created_sessions.find { |s| s.name == "English Literature" })
StudentClass.create!(student: fiona, class_session: created_sessions.find { |s| s.name == "Spanish" })
StudentClass.create!(student: fiona, class_session: created_sessions.find { |s| s.name == "French" })
StudentClass.create!(student: fiona, class_session: created_sessions.find { |s| s.name == "Art History" })
StudentClass.create!(student: fiona, class_session: created_sessions.find { |s| s.name == "Music Theory" })
StudentClass.create!(student: fiona, class_session: created_sessions.find { |s| s.name == "Creative Writing" })

george = created_students[6]
StudentClass.create!(student: george, class_session: created_sessions.find { |s| s.name == "Economics" })
StudentClass.create!(student: george, class_session: created_sessions.find { |s| s.name == "Psychology" })
StudentClass.create!(student: george, class_session: created_sessions.find { |s| s.name == "World History" })
StudentClass.create!(student: george, class_session: created_sessions.find { |s| s.name == "Political Science" })
StudentClass.create!(student: george, class_session: created_sessions.find { |s| s.name == "Research Methods" })

hannah = created_students[7]
StudentClass.create!(student: hannah, class_session: created_sessions.find { |s| s.name == "Computer Science" })
StudentClass.create!(student: hannah, class_session: created_sessions.find { |s| s.name == "Data Structures" })
StudentClass.create!(student: hannah, class_session: created_sessions.find { |s| s.name == "Mathematics 101" })
StudentClass.create!(student: hannah, class_session: created_sessions.find { |s| s.name == "Calculus" })
StudentClass.create!(student: hannah, class_session: created_sessions.find { |s| s.name == "Statistics" })
StudentClass.create!(student: hannah, class_session: created_sessions.find { |s| s.name == "Linear Algebra" })

puts "Seeded #{created_students.count} students"
puts "Seeded #{created_sessions.count} class sessions"
puts "Seeded #{StudentClass.count} student-class enrollments"
