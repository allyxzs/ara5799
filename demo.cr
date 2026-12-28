# Command-line demo for ARA 5799 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5799"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5799.summary(lang)
puts Ara5799.privacy_note(lang)
puts
puts "== Ideas =="
Ara5799::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5799.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5799.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5799.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5799::Task.new("venue", true), Ara5799::Task.new("cake")]
guests = [Ara5799::Guest.new("Ana", 1, true), Ara5799::Guest.new("Bob", 1)]
moments = [Ara5799::Moment.new("19:00", "arrival"), Ara5799::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5799.tasks_done(tasks)}/#{tasks.size} (#{Ara5799.progress(Ara5799.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5799.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5799.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5799.budget_share(195.5, guests.size)}"
puts Ara5799.retrospective(moments, lang)
puts Ara5799.welcome("Allyson", lang)
