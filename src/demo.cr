# Command-line demo for ARA 5442 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5442"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5442.summary(lang)
puts Ara5442.privacy_note(lang)
puts
puts "== Ideas =="
Ara5442::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5442.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5442.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5442.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5442::Task.new("venue", true), Ara5442::Task.new("cake")]
guests = [Ara5442::Guest.new("Ana", 1, true), Ara5442::Guest.new("Bob", 1)]
moments = [Ara5442::Moment.new("19:00", "arrival"), Ara5442::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5442.tasks_done(tasks)}/#{tasks.size} (#{Ara5442.progress(Ara5442.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5442.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5442.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5442.budget_share(195.5, guests.size)}"
puts Ara5442.retrospective(moments, lang)
puts Ara5442.welcome("Allyson", lang)
