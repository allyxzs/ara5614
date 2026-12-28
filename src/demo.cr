# Command-line demo for ARA 5614 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5614"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5614.summary(lang)
puts Ara5614.privacy_note(lang)
puts
puts "== Ideas =="
Ara5614::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5614.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5614.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5614.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5614::Task.new("venue", true), Ara5614::Task.new("cake")]
guests = [Ara5614::Guest.new("Ana", 1, true), Ara5614::Guest.new("Bob", 1)]
moments = [Ara5614::Moment.new("19:00", "arrival"), Ara5614::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5614.tasks_done(tasks)}/#{tasks.size} (#{Ara5614.progress(Ara5614.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5614.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5614.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5614.budget_share(195.5, guests.size)}"
puts Ara5614.retrospective(moments, lang)
puts Ara5614.welcome("Allyson", lang)
