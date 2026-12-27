# Command-line demo for ARA 5494 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5494"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5494.summary(lang)
puts Ara5494.privacy_note(lang)
puts
puts "== Ideas =="
Ara5494::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5494.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5494.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5494.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5494::Task.new("venue", true), Ara5494::Task.new("cake")]
guests = [Ara5494::Guest.new("Ana", 1, true), Ara5494::Guest.new("Bob", 1)]
moments = [Ara5494::Moment.new("19:00", "arrival"), Ara5494::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5494.tasks_done(tasks)}/#{tasks.size} (#{Ara5494.progress(Ara5494.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5494.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5494.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5494.budget_share(195.5, guests.size)}"
puts Ara5494.retrospective(moments, lang)
puts Ara5494.welcome("Allyson", lang)
