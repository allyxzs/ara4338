# Command-line demo for ARA 4338 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4338"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4338.summary(lang)
puts Ara4338.privacy_note(lang)
puts
puts "== Ideas =="
Ara4338::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4338.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4338.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4338.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4338::Task.new("venue", true), Ara4338::Task.new("cake")]
guests = [Ara4338::Guest.new("Ana", 1, true), Ara4338::Guest.new("Bob", 1)]
moments = [Ara4338::Moment.new("19:00", "arrival"), Ara4338::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4338.tasks_done(tasks)}/#{tasks.size} (#{Ara4338.progress(Ara4338.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4338.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4338.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4338.budget_share(195.5, guests.size)}"
puts Ara4338.retrospective(moments, lang)
puts Ara4338.welcome("Allyson", lang)
