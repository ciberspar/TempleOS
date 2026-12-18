
#include "/Kernel/SerialDev/KeyboardLayouts.HC"

#define KBD_REG_PATH "Keyboard/Layout"

U0 KeyboardSetup()
{
    I64 choice;
    Bool existed;

    // Crear la preferencia si todavía no existe.
    existed = RegDft(KBD_REG_PATH,
        "I64 kbd_layout_saved=0;\n");

    // Cargar la preferencia guardada.
    RegExe(KBD_REG_PATH);

    // Si ya existía una selección válida, aplicarla.
    if (existed &&
        0 <= kbd_layout_saved < KBD_LAYOUT_COUNT) {
        KbdLayoutApply(kbd_layout_saved);
        return;
    }

    // Primera configuración del teclado.
    Cls;

    "\n";
    "========================================\n";
    "               TEMPLEOS\n";
    "            KEYBOARD SETUP\n";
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
        choice = KBD_LAYOUT_US;
        KbdLayoutApply(choice);
    }

    // Guardar la selección para próximos arranques.
    RegWrite(KBD_REG_PATH,
        "I64 kbd_layout_saved=%d;\n", choice);

    "\nKeyboard layout selected: %s\n",
        KbdLayoutName(choice);

    "\nConfiguration saved!\n";
    "\nPress a key to continue...";
    GetKey;
}
