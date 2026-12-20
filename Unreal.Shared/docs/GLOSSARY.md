# MindAtticGlossary: hyperlinked words

Runtime module `MindAtticGlossary` of the `MindAtticShared` plugin (UNRE-T26). Glossary words in UMG rich text become
links: hover with a mouse opens a tooltip card, a click pins it, a touch tap opens it, and a tap or click anywhere else
closes it. The owner wants this in every MindAttic game, so the data shape is the one Unity.Shared uses (MAU-T50),
modelled on Convergence.Game's `Assets/Convergence/Core/Content/Glossary.cs`.

Depends on Core, CoreUObject, Engine, UMG, Slate, SlateCore and InputCore. `LoadingPhase` `Default`.

## The data

`FMindAtticGlossaryTerm` (`MindAtticGlossaryTypes.h`) is a DataTable row (`FTableRowBase`) and the element of a
`UMindAtticGlossaryAsset` (`UPrimaryDataAsset`, `Terms` array).

| Field | Unity / Convergence | Meaning |
|---|---|---|
| `Id` (FName) | `Id` | The key. None means the DataTable row name, or else `Term`. |
| `Term` (FString) | `Term` | The headword text links to. |
| `Aliases` (FString array) | `Aliases` | Other spellings: verbs, irregular plurals ("Burn" for Burning). Regular plurals need none. |
| `Title` (FText) | `Term` on the card | The card heading. Empty means `Term`. |
| `Body` (FText) | `Text` | The definition, one or two short sentences. |
| `Icon` (soft UTexture2D) | | Optional picture on the card. |

Convergence's `LinkKind` and `LinkId` are game-specific (buff, ability, stat, item) and stay in the game.

## The matching rules

`FMindAtticGlossaryMatcher` (`MindAtticGlossaryMatcher.h`) is plain C++, no UObject, tested by the Automation spec
`MindAttic.Glossary.Matcher`.

- An entry answers to its Id, Term and every Alias, compared case-insensitively. The first entry to claim a key keeps
  it, as `Glossary.Index` does in Convergence. A blank key or one with a bracket is refused.
- A key also matches its regular plurals: `+s`, `+es`, and consonant + `y` as `+ies` ("Ally" matches "Allies").
- A match starts and ends on a word boundary, so "Burn" is never linked inside "Sunburn" or "Burnt". Letters, digits
  and `_` are word characters; an apostrophe or hyphen ends a word, so "Burn's" links "Burn".
- Where keys overlap, the longest match wins: "Mass Heal" beats "Heal", "Burning" beats "Burn". A space in a key
  matches any run of whitespace.
- Rich-text tags (`<...>`) are skipped, never matched.
- The bracket grammar is Convergence's `Glossary.Parse`: `[`, at least one character that is neither bracket nor
  newline, then `]`. A bracketed word resolves like a key (plurals included) and reads without its brackets whether
  or not it resolves. Unmatched, nested or empty brackets stay literal: `[a [b] c]` is `[a `, term `b`, ` c]`.

`Markup(Text, Tag = "gloss", bAutoMatch = true)` returns the text with each linked word wrapped as
`<gloss id="TermId">word</>`. With `bAutoMatch` false only bracketed words link, the Convergence behaviour.

## The registry

`UMindAtticGlossaryRegistry` holds the entries and the matcher: `AddTerm`, `AddTable`, `AddAsset`, `Clear`,
`FindTerm(Id)`, `ResolveTerm(Word)` and `Markup(FText)`, all Blueprint-callable. The game-wide one is
`UMindAtticGlossarySubsystem::GetRegistry()` (a game-instance subsystem); fill it at start-up:

```cpp
UMindAtticGlossaryRegistry* Glossary = GetGameInstance()->GetSubsystem<UMindAtticGlossarySubsystem>()->GetRegistry();
Glossary->AddTable(GlossaryTable);
RichText->SetText(Glossary->Markup(Description));
```

## The decorator

`UMindAtticGlossaryDecorator` (a `URichTextBlockDecorator`) renders the `<gloss id="...">` spans as link widgets. Make
a Blueprint subclass, set its defaults, and add it to the rich text block's Decorator Classes.

- `TagName` (default `gloss`), `LinkColor`, `HoverColor`, `bUnderline` and `UnderlineBrush`.
- Terms come from, in order: `SetRegistry`, the decorator's own `Table` and `Asset`, then the game-wide subsystem.
- Mouse: hover opens an unpinned card that closes on leave; a click pins it; a second click closes it. Touch: a tap
  opens a pinned card; a tap on the word again or anywhere else closes it (Slate's click-outside notification).
- `OnTermOpened(Term, AbsolutePosition, bTouch)` and `OnTermClosed(Term)` fire for every card. A game that shows its
  own card sets `bShowCard` false and binds them. `CloseCard()` closes whatever is open.

## The card

`UMindAtticGlossaryCard` (a `UUserWidget`) is added to the viewport at `CardZOrder` (1000), hit-test invisible, under
the word, flipped above it when there is no room below, and kept `Margin` (8) inside the viewport
(`ClampToViewport`, tested by `MindAttic.Glossary.Card`). Used as is it builds a plain card: icon, title and body,
wrapped at `MaxWidth` (320). A Widget Blueprint subclass set as the decorator's `CardClass` lays out its own and binds
`TitleText`, `BodyText` and `IconImage` by name, or overrides `SetTerm`.

## Not yet

Convergence's `LimitTerms` (link each word once across a list) and its validation (every bracketed word resolves)
are not here yet; a game that needs them keeps them in its own code until a ticket moves them.
