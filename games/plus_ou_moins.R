play_plus_ou_moins <- function() {
  min_val <- 1
  max_val <- 100
  max_attempts <- 10
  target_number <- 0

  select_difficulty <- function() {
    print_header("PLUS OU MOINS - Difficulté")
    cat("1. Facile (1-50, 4 essais)\n")
    cat("2. Normal (1-100, 6 essais)\n")
    cat("3. Difficile (1-500, 8 essais)\n")
    cat("4. Expert (1-1000, 10 essais)\n")
    
    choice <- get_valid_input(
      "\nChoisissez une difficulté (1-4): ",
      type_func = as.integer,
      condition = function(x) x >= 1 && x <= 4,
      error_msg = "Veuillez entrer un nombre entre 1 et 4."
    )

    if (choice == 1) {
      max_val <<- 50
      max_attempts <<- 4
    } else if (choice == 2) {
      max_val <<- 100
      max_attempts <<- 6
    } else if (choice == 3) {
      max_val <<- 500
      max_attempts <<- 8
    } else if (choice == 4) {
      max_val <<- 1000
      max_attempts <<- 10
    }
    
    target_number <<- sample(min_val:max_val, 1)
  }

  internal_play <- function() {
    select_difficulty()
    print_header(paste0("PLUS OU MOINS (1-", max_val, ")"))
    cat(paste0("Devinez le nombre mystère entre ", min_val, " et ", max_val, ".\n"))
    cat(paste0("Vous avez ", max_attempts, " essais.\n\n"))
    
    attempts <- 0
    while (attempts < max_attempts) {
      guess <- get_valid_input(
        paste0("Essai ", attempts + 1, "/", max_attempts, " - Votre proposition: "),
        type_func = as.integer,
        condition = function(x) !is.na(x),
        error_msg = "Veuillez entrer un nombre entier."
      )
      
      attempts <- attempts + 1
      
      if (guess < target_number) {
        cat(">>> C'est PLUS (+) !\n\n")
      } else if (guess > target_number) {
        cat(">>> C'est MOINS (-) !\n\n")
      } else {
        cat(paste0("\n🎉 BRAVO ! Vous avez trouvé le nombre ", target_number, " en ", attempts, " essais !\n"))
        ask_replay()
        return()
      }
    }
    
    cat(paste0("\n💀 PERDU ! Le nombre mystère était ", target_number, ".\n"))
    ask_replay()
  }

  ask_replay <- function() {
    replay <- get_valid_input(
      "\nVoulez-vous rejouer ? (o/n): ",
      type_func = as.character,
      condition = function(x) tolower(x) %in% c("o", "n"),
      error_msg = "Répondez par 'o' ou 'n'."
    )
    
    if (tolower(replay) == "o") {
      target_number <<- 0
      internal_play()
    }
  }

  internal_play()
}
