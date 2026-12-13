<!-- provenance: ours (searched: DEDUKTI-CLOSE-0, Level1.lean, Dedukti 2.7 grammar, Lambdapi 2.3.0 Dedukti exporter) -->
# Dedukti Level 1 grammar

The reader attaches the signature, definitions, proof bodies, and rewrite rules of modules accepted by the pinned Dedukti checker. Every Level 1 witness and composition claim assumes `GlobalWf` for its theory, including rule typing and product compatibility. The HOL bridge supplies its own preservation theorem in [DEDUKTI-HOL-C.md](../polyproof/DEDUKTI-HOL-C.md).

The grammar pin is Dedukti 2.7 at `d73a00d04766a7b0ed44f8c00834eb908662a50e`. The two source files are [menhir_parser.mly](https://github.com/Deducteam/Dedukti/blob/d73a00d04766a7b0ed44f8c00834eb908662a50e/parsing/menhir_parser.mly) and [lexer.mll](https://github.com/Deducteam/Dedukti/blob/d73a00d04766a7b0ed44f8c00834eb908662a50e/parsing/lexer.mll).

Run `sh reports/dedukti-web/level1-grammar.recipe LEVEL1 DK LAMBDAPI` with the pinned tools. The positive inputs pass Dedukti before the reader runs. The recipe checks both record kinds, E1 composition, and four E1 faults. Named checker controls begin with `DK_GRAMMAR_REFUSAL`. Named reader controls first pass Dedukti when the syntax belongs to the pinned grammar, then require the reader's reason and an absent record table.

## Dedukti module entries

| Grammar production | Disposition | Positive fixture | Negative fixture or refusal |
|---|---|---|---|
| Static declaration, public or `private`, with optional parameters | In the layer as a constant. E0 checks visibility. Parameters become dependent products. | `A`, `hidden`, `fibre`, `private_fibre` | `static`, `static-params` |
| Free `def` declaration and `injective` declaration, public or private | In the layer as constants. E0 checks the declaration's constraints. | `open_def`, `private_open_def`, `tag`, `private_tag` | `def-signature`, `injective` |
| `def` with body, explicit or inferred type, public or private, with or without parameters | In the layer as a typed constant and definitional reduction. Parameters become products and lambdas. | `typed`, `inferred`, `typed_params`, `inferred_params`, their private counterparts, `escaped_param` | `typed-body`, `untyped-body`, `telescope` |
| `thm` with explicit type and body, with or without parameters | In the layer as an opaque constant with a separately checked proof body. | `opaque_proof`, `opaque_params`, the opacity assertion | `opaque` |
| `defac`, public or private | Refused by name. Associative and commutative conversion is absent from `Layer.Step`. | E0 accepts both `defac f [A].` forms | `unsupported_algebraic_conversion:defac`, `ac` |
| `defacu`, public or private | Refused by name. Conversion with an associative and commutative operation and a unit is absent from `Layer.Step`. | E0 accepts both `defacu f [A,a].` forms | `unsupported_algebraic_conversion:defacu`, `acu` |
| One rule or consecutive rules sharing a final period, with an optional local or qualified rule label | In the layer as the ordered rewrite rules. Labels are dropped and a grouped rule list is split at rule boundaries. | Three `choice` clauses with local, qualified, and absent labels, and the proof `use_conversion` | `rule-group`, `rule-name` |
| Empty or comma-separated rule context, with or without type annotations | In the layer as scoped pattern binders. Annotations guide elaboration. | `choice`, `keep`, `keep_two` | `rule-context` |
| Local or qualified constant pattern head with zero or more arguments | In the layer as a constant applied to patterns. | `choice`, `grammar.choice`, and the nullary rule in the directives fixture | `rule-head` |
| Identifier, qualified identifier, tight application, grouped pattern, and lambda pattern with named or anonymous binder | In the layer as scoped terms in a rewrite rule. Untyped lambdas acquire domains from the signature. | `tag support.a`, `support.a`, `higher`, `higher_anon` | `rule-pattern` |
| Pattern wildcard `_` | Desugared to a fresh pattern variable. | `erase` and its conversion assertion | `wildcard` |
| Conditional pattern `{term}` | Refused by name. A matching condition can compare by conversion, which requires a separate rule representation in the layer. | E0 accepts `f {a} a --> a` | `unsupported_conditional_pattern`, `condition` |
| `#NAME` | Confirms the module's file stem and is erased. The stem is the module identity used by E0. | `#NAME grammar.` | `name`, `module_name_mismatch:other:bad` |
| `#REQUIRE` | In the attachment as an import ahead of dependent entries. | `#REQUIRE support.` directly followed by a declaration | `require`, `malformed_directive:#REQUIRE` |
| End of file | Terminates the entry stream. A partial entry or comment fails lexical or syntax checking. | `support.dk` ending after a declaration | `comment` |

## Terms and tokens

| Grammar production | Disposition | Positive fixture | Negative fixture or refusal |
|---|---|---|---|
| `Type` | In the layer as the sort. | `A : Type.` | `sort` |
| Local identifier and qualified name | In the layer as a scoped variable or constant reference. A qualified name occupies one token. | `typed_params`, `support.a`, `compact` and `after_compact` | `reference` |
| Nonempty application and parenthesized term | In the layer as left-associated application with explicit grouping. | `used_rules` | `application`, `group` |
| Named or anonymous dependent product, parenthesized domain binder, and nondependent arrow | In the layer as a product. `(x : A) -> B` becomes `x : A -> B`. | `product`, `unparenthesized_product`, `anon_product`, `open_def` | `product` |
| Named or anonymous lambda with inferred or explicit domain | In the layer as a lambda. The declared or application type supplies omitted domains. | `used_rules`, `product`, `anon_product`, `explicit_lambda` | `lambda` |
| Typed local binding `(x : A := t) => u` | Desugared to a typed lambda applied to `t`. | `local_binding` | `let` |
| Plain identifier, escaped identifier, and either or both parts of a qualified escaped name | In the layer as names. Periods, whitespace, and keywords inside escapes belong to the name. | `generic!?'`, `qualified_escapes`, `escaped_param`, qualified references to `space and . dot` | `identifier`, `escape` |
| Backslash-escaped closing delimiter inside an escaped identifier | Refused by name. The byte reader cannot represent this delimiter boundary. | E0 accepts the escaped-delimiter declaration | `unsupported_escaped_identifier_delimiter` |
| Whitespace, nested comments, delimiters, declaration and rule operators, reserved words | Trivia is removed and punctuation is retained as syntax. Periods ending entries are distinguished from qualified names. | The compact entries, nested comment, and escaped `Type` name in `grammar.dk` | `comment`, `group`, `condition`, `identifier` |

## Checker queries

E0 reads the queries and runs their Dedukti semantics. The attachment erases them without changing the signature or using a diagnostic as evidence. The positive query inputs use the forms below in [level1-directives.recipe](level1-directives.recipe), with additional conversion assertions in the grammar fixture.

| Grammar production | Disposition | Positive fixture | Negative fixture or refusal |
|---|---|---|---|
| `#EVAL` and `#INFER`, default or a nonempty configuration | Erased after E0. Configurations exercise `SNF`, `WHNF`, `CBN`, `CBV`, `CBSV`, and a step count. | Evaluation and inference of `support.a` and a cross-module escaped name | `eval`, `infer`, `unterminated_directive:#EVAL` |
| `#CHECK` and `#CHECKNOT`, type and conversion forms | Erased after E0. | `support.a : support.A`, `support.a == support.a`, and the negative checks against `Type` or `support.b` | `check`, `checknot` |
| `#ASSERT` and `#ASSERTNOT`, type and conversion forms | Erased after E0. A failed assertion fails E0. | The same positive and negative comparisons and the opacity assertion | `assert`, `assertnot` |
| `#PRINT` and a string literal | Erased after E0. The scanner respects quoted periods, directive text, and escape pairs. | String containing a period, fake directives, and an escaped quote | `print`, `malformed_directive:#PRINT`, `unterminated_directive:#PRINT` |
| `#GDT`, local or qualified name | Erased after E0. | The two decision trees for the escaped symbol | `gdt`, `misplaced_directive:#GDT` |
| Further directives | Refused by name because they have no recorded semantics. | The eight declared query kinds above | `directive`, `unsupported_directive:#UNKNOWN` |

## Lambdapi Dedukti export

The exporter pin is Lambdapi 2.3.0 at `4939b93c2721c8aa4dc88a7b8190dd43e3badfdc`. It exports a checked signature in source position order and emits dependencies before declarations. The mapping below follows [src/export/dk.ml](https://github.com/Deducteam/lambdapi/blob/4939b93c2721c8aa4dc88a7b8190dd43e3badfdc/src/export/dk.ml).

| Exporter case | Disposition in the attachment | Positive fixture | Negative fixture or refusal |
|---|---|---|---|
| Dependencies and qualified symbols, with paths joined by underscores | `#REQUIRE` and qualified references enter as above. The recipe verifies unique output module names before attaching. | `require open fixture.base` and the `fixture_base` references | `require`, `dedukti_export_module_collision` |
| Escaped module in an exported require | Refused by E0 because `#REQUIRE` expects a plain module identifier. The reader also names the malformed import. | Lambdapi checks and exports `require fixture.bad-path` | `escaped-module-import`, `malformed_directive:#REQUIRE` |
| Plain or escaped symbol and variable names | In the layer under the names emitted by the exporter. The exporter escapes Dedukti keywords and replaces spaces in already escaped names. | `Type` symbol and the bound names in `grammar.lp` | `identifier`, `escape` |
| Constant, definable, injective, and protected declaration | Exports as a declaration with E0 checking the restrictions, including `private` for protected symbols. | `A`, `open_def`, `tag`, `hidden` | `def-signature`, `injective`, `static` |
| Transparent definition and opaque definition | Exports a `def` body or a `thm` body respectively. | `id`, `proven` | `typed-body`, `opaque` |
| `Type`, variables, symbols, products, abstractions, applications, let bindings | In the layer via the corresponding Dedukti term forms. Lambda domains are emitted in terms and omitted in LHS patterns. | `dependent`, `with_let`, `used_rule` | `sort`, `reference`, `product`, `lambda`, `application`, `let` |
| Rules on local and dependency symbols, pattern variables, term-environment variables | Exports a scoped Dedukti rule and prefixes pattern-variable names with an underscore. | The higher-order `higher` rule and `used_rule` | `rule-context`, `rule-head`, `rule-pattern` |
| Associative and commutative symbol | Exports `defac`, which E0 accepts and the reader refuses by name. | `associative commutative symbol combine` | `unsupported_algebraic_conversion:defac` |
| Associative-only symbol | The source checker rejects associativity alone and recommends a rewrite rule. | The associative and commutative symbol above | `LAMBDAPI_SOURCE_REFUSAL associative` |
| Commutative-only symbol | The source checker accepts the declaration. The Dedukti exporter fails its assertion in `modifiers`. | Lambdapi checks the commutative signature | `LAMBDAPI_EXPORT_REFUSAL commutative` |

The export function has no output production for `Kind`, `TRef`, `Wild`, `Meta`, `Plac`, `TE_Some`, or `TE_None`. Reaching these internal forms in the printer triggers an assertion and fails the export. The source checker discharges metavariables and elaborates source wildcards before the checked signature reaches the printer. The exporter also filters dependencies and extension rules for the internal Ghost signature. The attachment requires successful export of every selected source and E0 acceptance of the resulting module set.

The legacy Holide form `{theorem} : …` desugars to `thm theorem : …` when the legacy input has its own mature checker receipt. It is outside the pinned 2.7 grammar.
