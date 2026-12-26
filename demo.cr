# Command-line demo for ARA 4435 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4435"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4435.summary(lang)
puts Ara4435.privacy_note(lang)
puts
puts "== Ideas =="
Ara4435::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4435.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4435.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4435.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4435::Task.new("venue", true), Ara4435::Task.new("cake")]
guests = [Ara4435::Guest.new("Ana", 1, true), Ara4435::Guest.new("Bob", 1)]
moments = [Ara4435::Moment.new("19:00", "arrival"), Ara4435::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4435.tasks_done(tasks)}/#{tasks.size} (#{Ara4435.progress(Ara4435.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4435.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4435.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4435.budget_share(195.5, guests.size)}"
puts Ara4435.retrospective(moments, lang)
puts Ara4435.welcome("Allyson", lang)
