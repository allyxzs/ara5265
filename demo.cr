# Command-line demo for ARA 5265 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5265"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5265.summary(lang)
puts Ara5265.privacy_note(lang)
puts
puts "== Ideas =="
Ara5265::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5265.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5265.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5265.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5265::Task.new("venue", true), Ara5265::Task.new("cake")]
guests = [Ara5265::Guest.new("Ana", 1, true), Ara5265::Guest.new("Bob", 1)]
moments = [Ara5265::Moment.new("19:00", "arrival"), Ara5265::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5265.tasks_done(tasks)}/#{tasks.size} (#{Ara5265.progress(Ara5265.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5265.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5265.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5265.budget_share(195.5, guests.size)}"
puts Ara5265.retrospective(moments, lang)
puts Ara5265.welcome("Allyson", lang)
