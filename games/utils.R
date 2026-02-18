# Utility Functions (R)

`clear_screen` <- function() {
  cat("\014")
}

`print_header` <- function(title) {
  clear_screen()
  cat(rep("=", 50), sep = "")
  cat("\n")
  # Center the title within 50 characters
  padding <- (50 - nchar(title)) %/% 2
  cat(rep(" ", padding), sep = "")
  cat(title)
  cat("\n")
  cat(rep("=", 50), sep = "")
  cat("\n\n")
}

`get_valid_input` <- function(prompt, type_func = as.character, condition = function(x) TRUE, error_msg = "Entrée invalide.") {
  repeat {
    if (interactive()) {
      user_input <- readline(prompt = prompt)
    } else {
      cat(prompt)
      user_input <- readLines("stdin", n = 1)
      if (length(user_input) == 0) return(NULL) # Handle EOF
    }
    
    # Try to convert input
    val <- tryCatch({
      type_func(user_input)
    }, warning = function(w) {
      NULL
    }, error = function(e) {
      NULL
    })
    
    if (!is.null(val) && !is.na(val) && condition(val)) {
      return(val)
    } else {
      # Prevent infinite loop on EOF
      if (!interactive() && length(user_input) == 0) break 
      cat(paste0("❌ ", error_msg, "\n"))
    }
  }
}
