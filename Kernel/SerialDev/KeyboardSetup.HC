
#include "/Kernel/SerialDev/KeyboardLayouts.HC"

U0 KeyboardSetup()
{
    I64 choice;

    Cls;
    "\n";
    "========================================\n";
    "             TEMPLEOS\n";
    "          KEYBOARD SETUP\n";
    "========================================\n\n";

    "Welcome to TempleOS!\n";
    "Bienvenido a TempleOS!\n\n";

    "Select your keyboard layout:\n\n";

    for (choice = 0; choice < KBD_LAYOUT_COUNT; choice++)
        "%d. %s\n", choice + 1,
            KbdLayoutName(choice);

    "\nEnter your choice (1-7): ";

    choice = GetI64 - 1;

    if (!KbdLayoutSelect(choice)) {
        "\nInvalid selection.\n";
        "Using English (US).\n";

        choice = KBD_LAYOUT_US;
        KbdLayoutApply(choice);
    }

    "\nKeyboard layout selected: %s\n",
        KbdLayoutName(choice);

    "\nPress a key to continue...";
    GetKey;
}
