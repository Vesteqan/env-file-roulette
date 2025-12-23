#!/bin/bash
# ENV File Roulette - Because debugging environment variables should feel like gambling!
# Russian Roulette with your production environment - what could go wrong?

# Colors for that casino feeling
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# The main event - where dreams (and production) go to die
play_roulette() {
    echo -e "${YELLOW}🎰 ENV FILE ROULETTE 🎰${NC}"
    echo -e "${YELLOW}Spinning the chamber...${NC}"
    
    # Find all .env files (because who needs organization?)
    env_files=$(find . -name ".env*" -type f 2>/dev/null)
    
    if [ -z "$env_files" ]; then
        echo -e "${RED}No .env files found! Did you forget to create them?${NC}"
        echo "Pro tip: You might want some environment variables. Just saying."
        return 1
    fi
    
    # Count the files like counting bullets
    file_count=$(echo "$env_files" | wc -l)
    echo -e "Found ${GREEN}$file_count${NC} potential ways to break things!"
    
    # Pick a random file (the "roulette" part)
    random_line=$((RANDOM % file_count + 1))
    chosen_file=$(echo "$env_files" | sed -n "${random_line}p")
    
    echo -e "\n${YELLOW}🎯 CHOSEN FILE:${NC} $chosen_file"
    echo -e "${YELLOW}Loading environment variables...${NC}"
    
    # The moment of truth - will it work or will it break everything?
    if [ -f "$chosen_file" ]; then
        # Load the file (fingers crossed!)
        set -a
        source "$chosen_file"
        set +a
        
        echo -e "${GREEN}✅ Environment loaded!${NC}"
        echo "Your fate has been decided. Good luck!"
        
        # Show a few variables (but not secrets, we're not THAT reckless)
        echo -e "\n${YELLOW}Sample of your new reality:${NC}"
        env | grep -E "^(DEBUG|NODE_ENV|PORT|DATABASE)" | head -5
    else
        echo -e "${RED}❌ File disappeared! Was it ever really there?${NC}"
        echo "Existential crisis loading..."
    fi
}

# Help function for when users realize they're in over their head
show_help() {
    echo "Usage: $0 [command]"
    echo "Commands:"
    echo "  spin     - Play ENV Roulette (default)"
    echo "  help     - Show this message (you're already here)"
    echo "  list     - Show all .env files without loading them"
    echo ""
    echo "Remember: If it breaks, you get to keep both pieces!"
}

# List files without the danger (where's the fun in that?)
list_files() {
    echo -e "${YELLOW}All the ways you could break things:${NC}"
    find . -name ".env*" -type f 2>/dev/null
    echo -e "\n${YELLOW}Pick one and source it manually like a coward.${NC}"
}

# Main dispatcher - because every casino needs a pit boss
case "${1:-spin}" in
    "spin")
        play_roulette
        ;;
    "list")
        list_files
        ;;
    "help"|*)
        show_help
        ;;
esac
