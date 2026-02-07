# In this assignment, you'll be using the domain model from hw1 (found in the hw1-solution.sql file)
# to create the database structure for "KMDB" (the Kellogg Movie Database).
# The end product will be a report that prints the movies and the top-billed
# cast for each movie in the database.

# To run this file, run the following command at your terminal prompt:
# `rails runner kmdb.rb`

# Requirements/assumptions
#
# - There will only be three movies in the database – the three films
#   that make up Christopher Nolan's Batman trilogy.
# - Movie data includes the movie title, year released, MPAA rating,
#   and studio.
# - There are many studios, and each studio produces many movies, but
#   a movie belongs to a single studio.
# - An actor can be in multiple movies.
# - Everything you need to do in this assignment is marked with TODO!
# - Note rubric explanation for appropriate use of external resources.

# Rubric
#
# There are three deliverables for this assignment, all delivered within
# this repository and submitted via GitHub and Canvas:
# - Generate the models and migration files to match the domain model from hw1.
#   Table and columns should match the domain model. Execute the migration
#   files to create the tables in the database. (5 points)
# - Insert the "Batman" sample data using ruby code. Do not use hard-coded ids.
#   Delete any existing data beforehand so that each run of this script does not
#   create duplicate data. (5 points)
# - Query the data and loop through the results to display output similar to the
#   sample "report" below. (10 points)
# - You are welcome to use external resources for help with the assignment (including
#   colleagues, AI, internet search, etc). However, the solution you submit must
#   utilize the skills and strategies covered in class. Alternate solutions which
#   do not demonstrate an understanding of the approaches used in class will receive
#   significant deductions. Any concern should be raised with faculty prior to the due date.

# Submission
#
# - "Use this template" to create a brand-new "hw2" repository in your
#   personal GitHub account, e.g. https://github.com/<USERNAME>/hw2
# - Do the assignment, committing and syncing often
# - When done, commit and sync a final time before submitting the GitHub
#   URL for the finished "hw2" repository as the "Website URL" for the
#   Homework 2 assignment in Canvas

# Successful sample output is as shown:

# Movies
# ======
# Batman Begins          2005           PG-13  Warner Bros.
# The Dark Knight        2008           PG-13  Warner Bros.
# The Dark Knight Rises  2012           PG-13  Warner Bros.

# Top Cast
# ========
# Batman Begins          Christian Bale        Bruce Wayne
# Batman Begins          Michael Caine         Alfred
# Batman Begins          Liam Neeson           Ra's Al Ghul
# Batman Begins          Katie Holmes          Rachel Dawes
# Batman Begins          Gary Oldman           Commissioner Gordon
# The Dark Knight        Christian Bale        Bruce Wayne
# The Dark Knight        Heath Ledger          Joker
# The Dark Knight        Aaron Eckhart         Harvey Dent
# The Dark Knight        Michael Caine         Alfred
# The Dark Knight        Maggie Gyllenhaal     Rachel Dawes
# The Dark Knight Rises  Christian Bale        Bruce Wayne
# The Dark Knight Rises  Gary Oldman           Commissioner Gordon
# The Dark Knight Rises  Tom Hardy             Bane
# The Dark Knight Rises  Joseph Gordon-Levitt  John Blake
# The Dark Knight Rises  Anne Hathaway         Selina Kyle

# Represented by agent
# ====================
# Christian Bale

# Delete existing data, so you'll start fresh each time this script is run.
# Use `Model.destroy_all` code.
# TODO!

Role.destroy_all
Actor.destroy_all
Movie.destroy_all
Studio.destroy_all
Agent.destroy_all

# Generate models and tables, according to the domain model.
# TODO!


# Insert data into the database that reflects the sample data shown above.
# Do not use hard-coded foreign key IDs.
# TODO!

#INSERT STUDIO
warner_bros = Studio.new
warner_bros["name"] = "Warner Bros."
warner_bros.save
p warner_bros

#INSERT AGENTS
ari_emanuel = Agent.new
ari_emanuel["name"] = "Ari Emanuel"
ari_emanuel.save
p ari_emanuel

#INSERT MOVIES
batman_begins = Movie.new
batman_begins["title"] = "Batman Begins"
batman_begins["year_released"] = 2005
batman_begins["rated"] = "PG-13"
batman_begins.save
batman_begins.studio = warner_bros
batman_begins.save
p batman_begins

the_dark_knight = Movie.new
the_dark_knight["title"] = "The Dark Knight"
the_dark_knight["year_released"] = 2008
the_dark_knight["rated"] = "PG-13"
the_dark_knight.save
the_dark_knight.studio = warner_bros
the_dark_knight.save
p the_dark_knight

the_dark_knight_rises = Movie.new
the_dark_knight_rises["title"] = "The Dark Knight Rises"
the_dark_knight_rises["year_released"] = 2012
the_dark_knight_rises["rated"] = "PG-13"
the_dark_knight_rises.save
the_dark_knight_rises.studio = warner_bros
the_dark_knight_rises.save
p the_dark_knight_rises

#INSERT ACTORS
christian_bale = Actor.new
christian_bale["name"] = "Christian Bale"
christian_bale.agent = ari_emanuel
christian_bale.save
p christian_bale

michael_caine = Actor.new
michael_caine["name"] = "Michael Caine"
michael_caine.save
p michael_caine

liam_neeson = Actor.new
liam_neeson["name"] = "Liam Neeson"
liam_neeson.save
p liam_neeson

katie_holmes = Actor.new
katie_holmes["name"] = "Katie Holmes"
katie_holmes.save
p katie_holmes

gary_oldman = Actor.new
gary_oldman["name"] = "Gary Oldman"
gary_oldman.save
p gary_oldman

heath_ledger = Actor.new
heath_ledger["name"] = "Heath Ledger"
heath_ledger.save
p heath_ledger

aaron_eckhart = Actor.new
aaron_eckhart["name"] = "Aaron Eckhart"
aaron_eckhart.save
p aaron_eckhart

maggie_gyllenhaal = Actor.new
maggie_gyllenhaal["name"] = "Maggie Gyllenhaal"
maggie_gyllenhaal.save
p maggie_gyllenhaal

tom_hardy = Actor.new
tom_hardy["name"] = "Tom Hardy"
tom_hardy.save
p tom_hardy

joseph_gordon_levitt = Actor.new
joseph_gordon_levitt["name"] = "Joseph Gordon-Levitt"
joseph_gordon_levitt.save
p joseph_gordon_levitt

anne_hathaway = Actor.new
anne_hathaway["name"] = "Anne Hathaway"
anne_hathaway.save
p anne_hathaway

#INSERT ROLES 
new_role = Role.new
new_role["character_name"] = "Bruce Wayne"
new_role.movie = batman_begins
new_role.actor = christian_bale
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Alfred"
new_role.movie = batman_begins
new_role.actor = michael_caine
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Ra's Al Ghul"
new_role.movie = batman_begins
new_role.actor = liam_neeson
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Rachel Dawes"
new_role.movie = batman_begins
new_role.actor = katie_holmes
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Commissioner Gordon"
new_role.movie = batman_begins
new_role.actor = gary_oldman
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Bruce Wayne"
new_role.movie = the_dark_knight
new_role.actor = christian_bale
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Joker"
new_role.movie = the_dark_knight
new_role.actor = heath_ledger
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Harvey Dent"
new_role.movie = the_dark_knight
new_role.actor = aaron_eckhart
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Alfred"
new_role.movie = the_dark_knight
new_role.actor = michael_caine
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Rachel Dawes"
new_role.movie = the_dark_knight
new_role.actor = maggie_gyllenhaal
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Bruce Wayne"
new_role.movie = the_dark_knight_rises
new_role.actor = christian_bale
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Commissioner Gordon"
new_role.movie = the_dark_knight_rises
new_role.actor = gary_oldman
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Bane"
new_role.movie = the_dark_knight_rises
new_role.actor = tom_hardy
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "John Blake"
new_role.movie = the_dark_knight_rises
new_role.actor = joseph_gordon_levitt
new_role.save
p new_role

new_role = Role.new
new_role["character_name"] = "Selina Kyle"
new_role.movie = the_dark_knight_rises
new_role.actor = anne_hathaway
new_role.save
p new_role

# Prints a header for the movies output
puts "Movies"
puts "======"
puts ""

# Query the movies data and loop through the results to display the movies output.
# TODO!

Movie.includes(:studio).each do |movie|
  puts "#{movie.title.ljust(22)} #{movie.year_released} #{movie.rated.ljust(6)} #{movie.studio.name}"
end

# Prints a header for the cast output
puts ""
puts "Top Cast"
puts "========"
puts ""

# Query the cast data and loop through the results to display the cast output for each movie.
# TODO!

Role.includes(:movie, :actor).each do |role|
  puts "#{role.movie.title.ljust(22)} #{role.actor.name.ljust(20)} #{role.character_name}"
end

# Prints a header for the agent's list of represented actors output
puts ""
puts "Represented by agent"
puts "===================="
puts ""


# Query the actor data and loop through the results to display the agent's list of represented actors output.
# TODO!
ari = Agent.find_by(name: "Ari Emanuel")

ari.actors.each do |actor|
  puts actor.name
end
