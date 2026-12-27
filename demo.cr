# Command-line demo for ARA 5378 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5378"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5378.summary(lang)
puts Ara5378.privacy_note(lang)
puts
puts "== Ideas =="
Ara5378::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5378.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5378.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5378.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5378::Task.new("venue", true), Ara5378::Task.new("cake")]
guests = [Ara5378::Guest.new("Ana", 1, true), Ara5378::Guest.new("Bob", 1)]
moments = [Ara5378::Moment.new("19:00", "arrival"), Ara5378::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5378.tasks_done(tasks)}/#{tasks.size} (#{Ara5378.progress(Ara5378.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5378.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5378.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5378.budget_share(195.5, guests.size)}"
puts Ara5378.retrospective(moments, lang)
puts Ara5378.welcome("Allyson", lang)
