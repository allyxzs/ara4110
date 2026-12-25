# Command-line demo for ARA 4110 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4110"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4110.summary(lang)
puts Ara4110.privacy_note(lang)
puts
puts "== Ideas =="
Ara4110::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4110.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4110.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4110.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4110::Task.new("venue", true), Ara4110::Task.new("cake")]
guests = [Ara4110::Guest.new("Ana", 1, true), Ara4110::Guest.new("Bob", 1)]
moments = [Ara4110::Moment.new("19:00", "arrival"), Ara4110::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4110.tasks_done(tasks)}/#{tasks.size} (#{Ara4110.progress(Ara4110.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4110.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4110.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4110.budget_share(195.5, guests.size)}"
puts Ara4110.retrospective(moments, lang)
puts Ara4110.welcome("Allyson", lang)
