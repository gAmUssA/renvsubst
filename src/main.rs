use clap::{Arg, Command};
use regex::Regex;
use std::collections::HashSet;
use std::env;
use std::io::{self, Read, Write};

const VERSION: &str = "1.0.0";

fn main() {
    let matches = Command::new("envsubst")
        .version(VERSION)
        .about("Substitutes the values of environment variables")
        .long_about("The 'envsubst' program substitutes the values of environment variables.\n\nIn normal operation mode, standard input is copied to standard output, with references to environment variables of the form '$VARIABLE' or '${VARIABLE}' being replaced with the corresponding values.")
        .arg(
            Arg::new("variables")
                .short('v')
                .long("variables")
                .help("Output the variables occurring in SHELL-FORMAT")
                .action(clap::ArgAction::SetTrue),
        )
        .arg(
            Arg::new("shell_format")
                .help("Shell format string containing variable references")
                .value_name("SHELL-FORMAT")
                .index(1),
        )
        .get_matches();

    let variables_mode = matches.get_flag("variables");
    let shell_format = matches.get_one::<String>("shell_format");

    if variables_mode {
        handle_variables_mode(shell_format);
    } else {
        handle_substitution_mode(shell_format);
    }
}

fn handle_variables_mode(shell_format: Option<&String>) {
    let input = if let Some(format) = shell_format {
        format.clone()
    } else {
        // Read from stdin
        let mut buffer = String::new();
        if let Err(e) = io::stdin().read_to_string(&mut buffer) {
            eprintln!("Error reading from stdin: {}", e);
            std::process::exit(1);
        }
        buffer
    };

    let variables = extract_variables(&input);
    for var in variables {
        println!("{}", var);
    }
}

fn handle_substitution_mode(shell_format: Option<&String>) {
    // Always read from stdin in substitution mode
    let mut input = String::new();
    if let Err(e) = io::stdin().read_to_string(&mut input) {
        eprintln!("Error reading from stdin: {}", e);
        std::process::exit(1);
    }

    let result = substitute_variables(&input, shell_format);
    print!("{}", result);
    
    // Ensure we flush stdout
    if let Err(e) = io::stdout().flush() {
        eprintln!("Error flushing stdout: {}", e);
        std::process::exit(1);
    }
}

fn extract_variables(input: &str) -> Vec<String> {
    let mut variables = HashSet::new();
    
    // Match $VARIABLE and ${VARIABLE} patterns
    let re = Regex::new(r"\$\{([A-Za-z_][A-Za-z0-9_]*)\}|\$([A-Za-z_][A-Za-z0-9_]*)\b").unwrap();
    
    for cap in re.captures_iter(input) {
        if let Some(var) = cap.get(1) {
            // ${VARIABLE} format
            variables.insert(var.as_str().to_string());
        } else if let Some(var) = cap.get(2) {
            // $VARIABLE format
            variables.insert(var.as_str().to_string());
        }
    }
    
    let mut result: Vec<String> = variables.into_iter().collect();
    result.sort();
    result
}

fn substitute_variables(input: &str, shell_format: Option<&String>) -> String {
    // If shell_format is provided, only substitute variables that appear in it
    let allowed_variables = if let Some(format) = shell_format {
        let vars = extract_variables(format);
        Some(vars.into_iter().collect::<HashSet<String>>())
    } else {
        None
    };

    let re = Regex::new(r"\$\{([A-Za-z_][A-Za-z0-9_]*)\}|\$([A-Za-z_][A-Za-z0-9_]*)\b").unwrap();
    
    re.replace_all(input, |caps: &regex::Captures| {
        let var_name = if let Some(var) = caps.get(1) {
            // ${VARIABLE} format
            var.as_str()
        } else if let Some(var) = caps.get(2) {
            // $VARIABLE format
            var.as_str()
        } else {
            return caps.get(0).unwrap().as_str().to_string();
        };

        // If shell_format was provided, only substitute allowed variables
        if let Some(ref allowed) = allowed_variables {
            if !allowed.contains(var_name) {
                return caps.get(0).unwrap().as_str().to_string();
            }
        }

        // Get the environment variable value
        match env::var(var_name) {
            Ok(value) => value,
            Err(_) => {
                // If variable is not set, substitute with empty string
                String::new()
            }
        }
    }).to_string()
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::env;

    #[test]
    fn test_extract_variables() {
        let input = "Hello $USER, your home is ${HOME} and path is $PATH";
        let vars = extract_variables(input);
        assert_eq!(vars, vec!["HOME", "PATH", "USER"]);
    }

    #[test]
    fn test_extract_variables_braced_only() {
        let input = "Only ${HOME} and ${USER}";
        let vars = extract_variables(input);
        assert_eq!(vars, vec!["HOME", "USER"]);
    }

    #[test]
    fn test_extract_variables_unbraced_only() {
        let input = "Only $HOME and $USER";
        let vars = extract_variables(input);
        assert_eq!(vars, vec!["HOME", "USER"]);
    }

    #[test]
    fn test_substitute_variables() {
        env::set_var("TEST_VAR_1", "test_value");
        env::set_var("ANOTHER_VAR_1", "another_value");
        
        let input = "Hello $TEST_VAR_1 and ${ANOTHER_VAR_1}";
        let result = substitute_variables(input, None);
        assert_eq!(result, "Hello test_value and another_value");
        
        env::remove_var("TEST_VAR_1");
        env::remove_var("ANOTHER_VAR_1");
    }

    #[test]
    fn test_substitute_variables_with_format() {
        env::set_var("TEST_VAR_2", "test_value");
        env::set_var("ANOTHER_VAR_2", "another_value");
        
        let input = "Hello $TEST_VAR_2 and ${ANOTHER_VAR_2}";
        let format = "$TEST_VAR_2".to_string();
        let result = substitute_variables(input, Some(&format));
        // Only TEST_VAR_2 should be substituted
        assert_eq!(result, "Hello test_value and ${ANOTHER_VAR_2}");
        
        env::remove_var("TEST_VAR_2");
        env::remove_var("ANOTHER_VAR_2");
    }

    #[test]
    fn test_substitute_undefined_variable() {
        let input = "Hello $UNDEFINED_VAR";
        let result = substitute_variables(input, None);
        assert_eq!(result, "Hello ");
    }
}
