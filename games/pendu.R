play_pendu <- function() {
  HANGMAN_PICS <- c(
    "
      +---+
      |   |
          |
          |
          |
          |
    =========",
    "
      +---+
      |   |
      O   |
          |
          |
          |
    =========",
    "
      +---+
      |   |
      O   |
      |   |
          |
          |
    =========",
    "
      +---+
      |   |
      O   |
     /|   |
          |
          |
    =========",
    "
      +---+
      |   |
      O   |
     /|\\  |
          |
          |
    =========",
    "
      +---+
      |   |
      O   |
     /|\\  |
     /    |
          |
    =========",
    "
      +---+
      |   |
      O   |
     /|\\  |
     / \\  |
          |
    ========="
  )

  load_words <- function() {
    # Use script-relative path via sys.frame
    script_dir <- tryCatch({
      # Get the directory of the sourced script (main.R)
      # This works when main.R sources this file
      dirname(sys.frame(1)$ofile)
    }, error = function(e) {
      "."
    })

    # Try multiple paths to be robust
    possible_paths <- c(
      file.path("data", "mots_pendu.txt"),
      file.path(script_dir, "data", "mots_pendu.txt"),
      file.path(script_dir, "..", "data", "mots_pendu.txt")
    )

    for (fp in possible_paths) {
      if (file.exists(fp)) {
        lines <- readLines(fp, warn = FALSE)
        words <- trimws(lines)
        return(toupper(words[nchar(words) > 0]))
      }
    }

    cat("Erreur: Le fichier de mots est introuvable.\n")
    return(c("PYTHON", "PROGRAMMATION", "ORDINATEUR"))
  }

  # Use a local environment to track mutable game state
  state <- new.env(parent = emptyenv())
  state$word_list <- load_words()
  state$secret_word <- ""
  state$guesses <- character(0)
  state$attempts_count <- 0
  max_errors <- length(HANGMAN_PICS) - 1

  display_game_state <- function() {
    print_header("JEU DU PENDU")
    cat(HANGMAN_PICS[state$attempts_count + 1], "\n\n")

    cat("Mot à deviner :  ")
    secret_chars <- strsplit(state$secret_word, "")[[1]]
    for (letter in secret_chars) {
      if (letter %in% state$guesses) {
        cat(paste0(letter, " "))
      } else {
        cat("_ ")
      }
    }
    cat("\n")

    cat(paste0("\nLettres essayées : ", paste(sort(state$guesses), collapse = ", "), "\n"))
    cat(paste0("Essais restants : ", max_errors - state$attempts_count, "\n"))
  }

  ask_replay <- function() {
    replay <- get_valid_input(
      "\nVoulez-vous rejouer ? (o/n): ",
      type_func = as.character,
      condition = function(x) tolower(x) %in% c("o", "n"),
      error_msg = "Répondez par 'o' ou 'n'."
    )
    if (tolower(replay) == "o") {
      play_pendu()
    }
  }

  if (length(state$word_list) == 0) {
    cat("Aucun mot chargé. Impossible de jouer.\n")
    return()
  }

  state$secret_word <- sample(state$word_list, 1)
  state$guesses <- character(0)
  state$attempts_count <- 0

  repeat {
    display_game_state()

    guess <- get_valid_input(
      "\nDevinez une lettre : ",
      type_func = function(x) toupper(x),
      condition = function(x) nchar(x) == 1 && grepl("^[A-Z]$", x),
      error_msg = "Veuillez entrer une SEULE lettre alphabétique."
    )

    if (is.null(guess)) {
      cat("\nFin de l'entrée. Retour au menu.\n")
      return()
    }

    if (guess %in% state$guesses) {
      cat(paste0("\n⚠️ Vous avez déjà essayé la lettre '", guess, "'.\n"))
      get_valid_input("Appuyez sur Entrée pour continuer...", as.character)
      next
    }

    state$guesses <- c(state$guesses, guess)

    if (guess %in% strsplit(state$secret_word, "")[[1]]) {
      if (all(strsplit(state$secret_word, "")[[1]] %in% state$guesses)) {
        display_game_state()
        cat(paste0("\n🎉 FELICITATIONS ! Vous avez trouvé le mot : ", state$secret_word, "\n"))
        ask_replay()
        return()
      }
    } else {
      state$attempts_count <- state$attempts_count + 1
      if (state$attempts_count == max_errors) {
        display_game_state()
        cat(paste0("\n💀 PERDU ! Le mot était : ", state$secret_word, "\n"))
        ask_replay()
        return()
      }
    }
  }
}
