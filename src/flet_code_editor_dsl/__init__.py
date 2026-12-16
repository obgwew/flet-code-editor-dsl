from flet_code_editor_dsl.flet_code_editor_dsl import (
    DEFAULT_SELECTION_MENU_ITEMS,
    DEFAULT_TOOLBAR_ITEMS,
    AutocompleteItem,
    EditorRegex,
    EditorTokens,
    ErrorDisplayMode,
    ErrorPattern,
    HighlightRule,
    ScrollMode,
    ToolbarInput,
    ToolbarPosition,
    VerticalMode,
)
from flet_code_editor_dsl.language import (
    BlockComment,
    BracketPair,
    ErrorRules,
    FoldRule,
    Language,
    Sigil,
    StringRule,
    TokenColors,
    WordGroup,
)
from flet_code_editor_dsl.search import SearchMatch, find_matches

# Deprecated aliases (old names). Delete if you do not need them.
FletCodeEditor = EditorTokens
FletCodeField = EditorRegex

__all__ = [
    "EditorRegex", "EditorTokens",
    "HighlightRule", "ErrorPattern", "AutocompleteItem", "ToolbarInput",
    "ErrorDisplayMode",
    "VerticalMode", "ScrollMode", "ToolbarPosition",
    "DEFAULT_TOOLBAR_ITEMS", "DEFAULT_SELECTION_MENU_ITEMS",
    "Language", "WordGroup", "StringRule", "BlockComment", "Sigil",
    "TokenColors", "FoldRule", "ErrorRules", "BracketPair",
    "FletCodeEditor", "FletCodeField",
    "SearchMatch", "find_matches",
]
