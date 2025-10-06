walker pin_matcher {
    has correct_pin : str;

    can show_pin_box() {
        pin_str = self.correct_pin;
        border = "+" + "-" * (len(pin_str) + 2) + "+";
        middle = "| " + pin_str + " |";
        print(border);
        print(middle);
        print(border);
    }

    can prompt_and_check(input: str) {
        print("Please enter your 4-digit PIN:");
        self.show_pin_box();
        if input == self.correct_pin {
            report "PIN correct! Access granted.";
        }
        else {
            report "Incorrect PIN. Try again.";
        }
    }
}

with entry {
    print("Welcome to the 4-digit PIN matcher!");
    w = pin_matcher("1234");
    # Simulate user entering a PIN (replace "0000" with any test PIN)
    w.prompt_and_check("0000");
}

