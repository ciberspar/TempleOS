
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

U8 kbd_us_normal[0x50];
U8 kbd_us_shift[0x50];
Bool kbd_layout_initialized = FALSE;

U0 KbdLayoutInit()
{
    if (kbd_layout_initialized)
        return;

    MemCpy(kbd_us_normal,
        NORMAL_KEY_SCAN_DECODE_TABLE, 0x50);

    MemCpy(kbd_us_shift,
        SHIFT_KEY_SCAN_DECODE_TABLE, 0x50);

    kbd_layout_initialized = TRUE;
}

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

    KbdLayoutApply(layout);
    return TRUE;
}

U0 KbdLayoutApply(I64 layout)
{
    U8 *normal;
    U8 *shift;

    if (layout < 0 || layout >= KBD_LAYOUT_COUNT)
        return;

    KbdLayoutInit();

    MemCpy(NORMAL_KEY_SCAN_DECODE_TABLE,
        kbd_us_normal, 0x50);

    MemCpy(SHIFT_KEY_SCAN_DECODE_TABLE,
        kbd_us_shift, 0x50);

    normal = NORMAL_KEY_SCAN_DECODE_TABLE;
    shift = SHIFT_KEY_SCAN_DECODE_TABLE;

    switch (layout) {
        case KBD_LAYOUT_US:
            break;

        case KBD_LAYOUT_UK:
            normal[0x0C] = '#';
            shift[0x0C] = '~';
            normal[0x2B] = '#';
            shift[0x2B] = '~';
            break;

        case KBD_LAYOUT_ES:
        case KBD_LAYOUT_LATAM:
            normal[0x27] = 164;
            shift[0x27] = 165;
            normal[0x28] = '\'';
            shift[0x28] = '"';
            break;

        case KBD_LAYOUT_DE:
            normal[0x15] = 'z';
            shift[0x15] = 'Z';
            normal[0x2C] = 'y';
            shift[0x2C] = 'Y';
            break;

        case KBD_LAYOUT_FR:
            normal[0x10] = 'a';
            shift[0x10] = 'A';
            normal[0x11] = 'z';
            shift[0x11] = 'Z';
            normal[0x1E] = 'q';
            shift[0x1E] = 'Q';
            normal[0x2C] = 'w';
            shift[0x2C] = 'W';
            break;

        case KBD_LAYOUT_BR:
            normal[0x1A] = '[';
            shift[0x1A] = '{';
            normal[0x1B] = ']';
            shift[0x1B] = '}';
            normal[0x27] = ';';
            shift[0x27] = ':';
            break;
    }

    kbd_layout_current = layout;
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

    "\nCurrent layout: %s\n",
        KbdLayoutName(kbd_layout_current);

    "\nSelect layout: ";

    choice = GetI64;

    if (KbdLayoutSelect(choice)) {
        "\nSelected: %s\n", KbdLayoutName(choice);
    } else {
        "\nInvalid selection.\n";
    }
}
