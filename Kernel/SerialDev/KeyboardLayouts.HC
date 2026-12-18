// KeyboardLayouts.HC

#define KBD_LAYOUT_US       0
#define KBD_LAYOUT_UK       1
#define KBD_LAYOUT_ES       2
#define KBD_LAYOUT_LATAM    3
#define KBD_LAYOUT_DE       4
#define KBD_LAYOUT_FR       5
#define KBD_LAYOUT_BR       6

U8 *kbd_layout_names[] = {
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
    if (layout < KBD_LAYOUT_US || layout > KBD_LAYOUT_BR)
        return kbd_layout_names[KBD_LAYOUT_US];

    return kbd_layout_names[layout];
}

I64 KbdLayoutSelect(I64 layout)
{
    if (layout < KBD_LAYOUT_US || layout > KBD_LAYOUT_BR)
        return FALSE;

    kbd_layout_current = layout;
    return TRUE;
}
