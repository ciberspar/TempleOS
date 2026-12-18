
#define KBD_LAYOUT_US       0
#define KBD_LAYOUT_UK       1
#define KBD_LAYOUT_ES       2
#define KBD_LAYOUT_LATAM    3
#define KBD_LAYOUT_DE       4
#define KBD_LAYOUT_FR       5
#define KBD_LAYOUT_BR       6

#define KBD_LAYOUT_COUNT    7

U8 *kbd_layout_names[KBD_LAYOUT_COUNT] = {
    "English (US)",
    "English (UK)",
    "Espanol (Espana)",
    "Espanol (Latinoamerica)",
    "Deutsch (Germany)",
    "Francais (France)",
    "Portugues (Brasil)"
};

I64 kbd_layout_current = KBD_LAYOUT_US;

U8 *KbdLayoutName(I64 layout)
{
    if (layout < 0 || layout >= KBD_LAYOUT_COUNT)
        layout = KBD_LAYOUT_US;

    return kbd_layout_names[layout];
}

Bool KbdLayoutSelect(I64 layout)
{
    if (layout < 0 || layout >= KBD_LAYOUT_COUNT)
        return FALSE;

    kbd_layout_current = layout;
    return TRUE;
}

U0 KbdLayoutMenu()
{
    I64 choice;

    Cls;
    "====================================\n";
    "       TEMPLEOS KEYBOARD SETUP\n";
    "====================================\n\n";

    for (choice = 0; choice < KBD_LAYOUT_COUNT; choice++)
        "%d - %s\n", choice, KbdLayoutName(choice);

    "\nCurrent layout: %s\n", KbdLayoutName(kbd_layout_current);
    "\nSelect layout: ";

    choice = GetI64;

    if (KbdLayoutSelect(choice))
        "\nSelected: %s\n", KbdLayoutName(choice);
    else
        "\nInvalid selection.\n";
}
