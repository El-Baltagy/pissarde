# Reusable Prompt: Extract Screen Widgets (`part` / `part of` + `Semantics`)

Use the prompt below whenever you want to split a Flutter screen's inline UI into modular widget files inside a `widgets/` folder using `part` / `part of` and `Semantics`.

---

## Copy-Paste Prompt

```markdown
Refactor this screen: `<PATH_TO_SCREEN_FILE>`

Extract each distinct widget section inside the screen into its own separate file inside a `widgets/` folder next to the main screen file (e.g., `<screen_dir>/widgets/`).

### Rules
1. **Use `part` and `part of` (NO Full Imports for Extracted/Smaller Widgets)**:
   - In the main screen file (`<screen_name>_screen.dart`), add:
     ```dart
     part 'widgets/<widget_file_name>.dart';
     ```
   - At the top of each extracted file inside `widgets/`, add:
     ```dart
     part of '../<screen_name>_screen.dart';
     ```
   - **Never use full `import` statements** for extracted or smaller screen-scoped widgets — do **not** add `import` directives inside `part of` files. Keep all required package imports in the main screen file so `part` files inherit them.
   - Make extracted widgets private (leading `_`) and scoped to the screen library.
   - Only leave/create a widget as a standalone imported file if it is genuinely reused across multiple screens.

2. **Pass All Required Data Explicitly**:
   - Pass every piece of data, controller, cubit, and callback the widget needs through `required` constructor parameters (use nullable types only when genuinely optional).
   - Do **not** couple extracted widgets directly to parent `State` fields or methods.
   - Keep async/debounce safety checks valid inside stateless widgets (e.g., use `context.mounted` instead of `State.mounted`).

3. **Wrap Every Big Widget with `Semantics`**:
   - Wrap every major extracted widget/section (e.g., search bar/header, filter bar, list section, loading/error/empty views, cards, action bars) with a `Semantics` widget using a clear, descriptive `label`:
     ```dart
     Semantics(
       label: '<Clear Human-Readable Section Name>',
       child: ...,
     )
     ```
   - Keep existing `Semantics` wrappers intact and avoid duplicating identical labels on nested widgets.

4. **File & Class Naming Convention**:
   - File name: `snake_case` prefixed with the screen context (e.g., `<screen>_search_field.dart`, `<screen>_list_section.dart`, `<screen>_error_view.dart`, `<screen>_empty_view.dart`, `<screen>_loading_view.dart`).
   - Class name: matching private `PascalCase` (e.g., `_LeavesRecordsSearchField`, `_LeavesRecordsListSection`).
   - Keep small, tightly coupled helper sub-widgets (like a chip used only inside the active filters bar) in the same file as their parent widget.

5. **Preserve Behavior & Styling**:
   - Do not change layout, spacing, theming (`AppColors`, `AppTextStyles`, `AppSizes`, `AppPadding`), localization (`.tr()`), or business logic.
   - Keep `BlocSelector` / `BlocListener` and pagination behavior identical.

6. **Verify**:
   - Run `dart analyze <screen_dir>` and confirm there are zero errors or new warnings in the screen file and all extracted widget files.
   - Return a concise list of the created widget files and their required parameters.
```

---

## Reference Example

See [leaves_records_screen.dart](file:///d:/my projects/000-buisness/pissarde/lib/features/screens/home/ui/leaves_records/leaves_records_screen.dart) and its `widgets/` folder:

```text
lib/features/screens/home/ui/leaves_records/
├── leaves_records_screen.dart
├── leaves_records_base_state.dart
└── widgets/
    ├── leave_record_card_widget.dart          # Existing standalone widget (untouched)
    ├── leaves_records_active_filters_bar.dart # part of '../leaves_records_screen.dart'
    ├── leaves_records_empty_view.dart         # part of '../leaves_records_screen.dart'
    ├── leaves_records_error_view.dart         # part of '../leaves_records_screen.dart'
    ├── leaves_records_filter_button.dart      # part of '../leaves_records_screen.dart'
    ├── leaves_records_list_section.dart       # part of '../leaves_records_screen.dart'
    ├── leaves_records_loading_view.dart       # part of '../leaves_records_screen.dart'
    ├── leaves_records_search_field.dart       # part of '../leaves_records_screen.dart'
    └── leaves_records_search_type_dropdown.dart # part of '../leaves_records_screen.dart'
```
