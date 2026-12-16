import unittest

from flet_code_editor_dsl import (
    AutocompleteItem,
    EditorRegex,
    EditorTokens,
    ErrorDisplayMode,
    ToolbarInput,
)


class Version041APITests(unittest.TestCase):
    def test_new_features_preserve_legacy_defaults(self):
        for editor in (EditorRegex(), EditorTokens()):
            self.assertFalse(editor.auto_brackets)
            self.assertEqual(editor.error_display_mode, ErrorDisplayMode.UNDERLINE)
            self.assertFalse(editor.toolbar_autocomplete)
            self.assertFalse(editor.toolbar_exit_button)
            self.assertTrue(editor.line_numbers)
            self.assertEqual(editor.toolbar_button_size, 44.0)
            self.assertEqual(editor.toolbar_height, 44.0)

    def test_completion_entry_separates_label_and_insert_text(self):
        suggestion = AutocompleteItem(label="CIC", insert_text="complete phrase")
        self.assertEqual(suggestion.label, "CIC")
        self.assertEqual(suggestion.insert_text, "complete phrase")

    def test_toolbar_input_exposes_configuration(self):
        field = ToolbarInput(key="query", placeholder="Search", width=180, color="#FFFFFF")
        self.assertEqual(field.key, "query")
        self.assertEqual(field.width, 180)
        self.assertEqual(field.placeholder, "Search")

    def test_line_numbers_can_be_toggled_in_both_controls(self):
        self.assertFalse(EditorRegex(line_numbers=False).line_numbers)
        self.assertFalse(EditorTokens(line_numbers=False).line_numbers)


if __name__ == "__main__":
    unittest.main()
