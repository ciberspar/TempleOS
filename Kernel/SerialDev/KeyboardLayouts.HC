// TempleOS - Global Keyboard Layout Selector
// Supported layout slots: US, UK, ES, LATAM, DE, FR, BR

#define KBD_LAYOUT_US       0
#define KBD_LAYOUT_UK       1
#define KBD_LAYOUT_ES       2
#define KBD_LAYOUT_LATAM    3
#define KBD_LAYOUT_DE       4
#define KBD_LAYOUT_FR       5
#define KBD_LAYOUT_BR       6

#define KBD_LAYOUT_COUNT    7

#define KBD_TABLE_NORMAL   0
#define KBD_TABLE_SHIFT    1
#define KBD_TABLE_CTRL     2

U8 *kbd_layout_names[KBD_LAYOUT_COUNT] = {
    "English (US)",
    "English (UK)",
    "Espanol (Espana)",
    "Espanol (Latinoamerica)",
    "Deutsch (Germany)",
    "Francais (France)",
    "Portugues (Brasil)"
};

// Default layout
I64 kbd_layout_current = KBD_LAYOUT_US;

// Return the selected layout name
U8 *KbdLayoutName(I64 layout)
{
    if (layout < 0 || layout >= KBD_LAYOUT_COUNT)
        layout = KBD_LAYOUT_US;

    return kbd_layout_names[layout];
}

// Select a keyboard layout
Bool KbdLayoutSelect(I64 layout)
{
    if (layout < 0 || layout >= KBD_LAYOUT_COUNT)
        return FALSE;

    kbd_layout_current = layout;
    return TRUE;
}

// Return the appropriate keyboard table.
//
// IMPORTANT:
// Until each layout has its own verified mapping,
// all layouts temporarily use the original US tables.
U8 *KbdLayoutTable(I64 table_type)
{
    switch (table_type) {
        case KBD_TABLE_NORMAL:
            return NORMAL_KEY_SCAN_DECODE_TABLE;

        case KBD_TABLE_SHIFT:
            return SHIFT_KEY_SCAN_DECODE_TABLE;

        case KBD_TABLE_CTRL:
            return CTRL_KEY_SCAN_DECODE_TABLE;
    }

    return NORMAL_KEY_SCAN_DECODE_TABLE;
}

// Display current layout
U0 KbdLayoutShow()
{
    "Current keyboard layout: %s\n",
        KbdLayoutName(kbd_layout_current);
}

// Simple layout selection menu
U0 KbdLayoutMenu()
{
    I64 choice;

    Cls;
    "================================\n";
    "       TEMPLEOS KEYBOARD\n";
    "================================\n\n";

    "Current: %s\n\n",
        KbdLayoutName(kbd_layout_current);

    "0 - English (US)\n";
    "1 - English (UK)\n";
    "2 - Espanol (Espana)\n";
    "3 - Espanol (Latinoamerica)\n";
    "4 - Deutsch (Germany)\n";
    "5 - Francais (France)\n";
    "6 - Portugues (Brasil)\n\n";

    "Select layout: ";

    choice = GetI64;

    if (KbdLayoutSelect(choice))
        "Keyboard layout selected: %s\n",
            KbdLayoutName(choice);
    else
        "Invalid keyboard layout.\n";
}
