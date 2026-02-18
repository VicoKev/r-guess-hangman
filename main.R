# Main Entry Point (R)

# Load dependencies
source("games/utils.R")
source("games/plus_ou_moins.R")
source("games/pendu.R")

main_menu <- function() {
  while (TRUE) {
    print_header("MENU PRINCIPAL - JEUX R")
    cat("1. Jouer au Plus ou Moins\n")
    cat("2. Jouer au Pendu\n")
    cat("3. Quitter\n")
    
    choice <- get_valid_input(
      "\nVotre choix (1-3): ",
      type_func = as.integer,
      condition = function(x) x >= 1 && x <= 3,
      error_msg = "Veuillez choisir une option valide (1, 2 ou 3)."
    )

    if (choice == 1) {
      clear_screen()
      play_plus_ou_moins()
    } else if (choice == 2) {
      clear_screen()
      play_pendu()
    } else if (choice == 3) {
      cat("\nMerci d'avoir joué ! À bientôt.\n")
      quit(save = "no")
    }
    
    readline("\nAppuyez sur Entrée pour revenir au menu principal...")
  }
}

# Run main loop safely
tryCatch({
  main_menu()
}, interrupt = function(i) {
  cat("\n\nArrêt du programme. Au revoir !\n")
  quit(save = "no")
})
