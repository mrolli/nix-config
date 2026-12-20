# TextMate theme rules with colours as theme keys instead of hex values.
#
# Converted from the bat source of gruvbox-tmTheme by Subhaditya Nath (MIT),
# https://github.com/subnut/gruvbox-tmTheme, branch bat-source, commit
# 40503472826e51d87666e548a0634c4f1d74938c: every colour of gruvbox-dark is
# replaced by its theme key; gruvbox-light resolves to the same keys.
#
# Colour values: "<group>.<key>" from a theme (`colors` or `muted`), with an
# optional "@<alpha>" hex suffix. Exceptions: `3a3a3a` (light `fdf9e8`) has no
# palette colour and uses colors.bg1; `popupCss` is left out (bat ignores it).
#
# Read by ./tmtheme.nix.
{
  settings = {
    background = "colors.bg";
    caret = "colors.fg_dim";
    foreground = "colors.fg@80";
    invisibles = "colors.fg@26";
    lineHighlight = "colors.bg1";
    selection = "colors.bg1";
    inactiveSelection = "colors.bg1";
    guide = "colors.fg@26";
    activeGuide = "colors.fg@80";
    stackGuide = "colors.fg@40";
    bracketContentsOptions = "underline";
    bracketContentsForeground = "colors.fg3";
    bracketsOptions = "underline";
    bracketsForeground = "colors.fg3";
    gutterForeground = "colors.gray";
    highlight = "colors.fg0";
    highlightForeground = "colors.fg0";
    findHighlight = "muted.yellow";
    findHighlightForeground = "colors.bg";
    tagsOptions = "underline";
    selectionBorder = "colors.bg1";
  };

  rules = [
    {
      name = "Text and Source Base Colors";
      scope = "meta.group, meta.method-call.source.cs, meta.method.attribute.source.cs, meta.method.body.java, meta.method.body.source.cs, meta.method.source.cs, none, source, text";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Punctuation";
      scope = "entity.quasi.element meta.group.braces, keyword.operator keyword.operator.neon, keyword.operator operator.neon, keyword.operator.accessor, keyword.other.accessor, meta.attribute-selector keyword.operator.stylus, meta.brace, meta.delimiter, meta.group.braces, meta.punctuation.separator, meta.separator, punctuation";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Comments";
      scope = "comment, comment text, markup.strikethrough, punctuation.definition.comment, punctuation.whitespace.comment, string.comment, text.cancelled";
      settings = {
        fontStyle = "italic";
        foreground = "colors.gray";
      };
    }
    {
      name = "Keywords Inside Comments";
      scope = "comment.keyword, comment.keyword.punctuation";
      settings = {
        foreground = "colors.fg2";
      };
    }
    {
      name = "DocBlockr & Other Keywords Inside Comments";
      scope = "comment.parameter, comment.punctuation, comment.string, comment.type, keyword.other.phpdoc.php, punctuation.definition.keyword.javadoc, source.groovy keyword.other.documentation, source.java keyword.other.documentation, storage.type.annotation.coffeescript, storage.type.class.jsdoc";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Entity";
      scope = "constant.language.name, entity.name.type, entity.other.inherited-class";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "Template String Punctuation";
      scope = "constant.other.placeholder, entity.name.tag.mustache, entity.tag.tagbraces, punctuation.definition.string.template, punctuation.definition.template-expression, punctuation.quasi, punctuation.section.embedded, string.interpolated, variable.other.interpolation.scss";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "Keywords";
      scope = "js.embedded.control.flow keyword.operator.js, keyword, keyword.control, keyword.operator.logical.python, meta.at-rule.media support.function.misc, meta.prolog.haml, meta.tag.sgml.doctype.html, storage.type.function.jade, storage.type.function.pug, storage.type.import.haxe, storage.type.import.include.jade, storage.type.import.include.pug, support.keyword.timing-direction, variable.documentroot";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      name = "CSS At-Rule Punctuation (@) & At-Rule Vendor Prefixes";
      scope = "keyword.control.at-rule support.type.property-vendor, punctuation.definition.keyword";
      settings = {
        foreground = "muted.red";
      };
    }
    {
      name = "Operators";
      scope = "keyword.control.new, keyword.control.operator, keyword.operator, keyword.other.arrow, keyword.other.double-colon, punctuation.operator";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "Constants Punctuation";
      scope = "constant.other.color punctuation.definition.constant, constant.other.symbol punctuation.definition.constant, constant.other.unit, keyword.other.unit, punctuation.section.flowtype, support.constant.unicode-range.prefix";
      settings = {
        foreground = "muted.purple";
      };
    }
    {
      name = "Storage";
      scope = "storage, storage.type.annotation, storage.type.primitive";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      scope = "storage.modifier.import, storage.modifier.package, storage.type.import, variable.import, variable.package";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Function Keyword";
      scope = "entity.quasi.tag.name, meta.function storage.type.matlab, storage.type.function";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "Variables";
      scope = "entity.name.val.declaration, entity.name.variable, meta.definition.variable, storage.type.variable, support.type.custom-property, support.type.variable-name, variable, variable.interpolation variable, variable.other.interpolation variable, variable.parameter.dosbatch, variable.parameter.output.function.matlab, variable.parameter.sass";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "Variable - Punctuation";
      scope = "keyword.other.custom-property.prefix, punctuation.definition.custom-property, punctuation.definition.variable, support.constant.custom-property-name.prefix, variable.interpolation, variable.other.dollar punctuation.dollar, variable.other.object.dollar punctuation.dollar";
      settings = {
        foreground = "muted.blue";
      };
    }
    {
      name = "Function Declaration - Punctuation";
      scope = "entity.name.function punctuation.dollar";
      settings = {
        foreground = "muted.green";
      };
    }
    {
      name = "Object Properties";
      scope = "meta.property.object";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Object Literal Properties";
      scope = "constant.other.object.key string, meta.object-literal.key";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Parameters";
      scope = "meta.parameters, variable.parameter";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "SASS Import URL";
      scope = "variable.parameter.url";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "Language Constants";
      scope = "constant, constant.numeric, constant.other, constant.other.color, constant.other.symbol, support.constant, support.constant.color, support.constant.font-name, support.constant.media, support.constant.prototype, variable.language";
      settings = {
        foreground = "colors.purple";
      };
    }
    {
      name = "Language Constants Punctuation";
      scope = "variable.language punctuation.definition.variable";
      settings = {
        foreground = "muted.purple";
      };
    }
    {
      name = "User-Defined Constants";
      scope = "entity.name.constant, variable.other.constant";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "Escaped Characters";
      scope = "constant.character.escape, constant.character.escaped, constant.character.quoted, constant.other.character-class.escape";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      name = "Invalids and Illegals";
      scope = "invalid";
      settings = {
        foreground = "colors.fg0";
        background = "colors.red";
      };
    }
    {
      name = "Inner Scopes of Invalids and Illegals";
      scope = "invalid keyword.other.custom-property.prefix, invalid support.type.custom-property.name";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Errors";
      scope = "message.error";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      name = "Strings";
      scope = "meta.object-literal.key string, string";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "JSON Keys";
      scope = "meta.structure.dictionary.key.json string";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "Regular Expressions Text";
      scope = "source.regexp, string.regexp";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "Regular Expressions Start & End Punctuation";
      scope = "string.regexp punctuation.definition.string";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Regular Expressions Character Class Punctuation ([])";
      scope = "keyword.control.set.regexp, punctuation.definition.character-class, string.regexp.character-class.ruby";
      settings = {
        foreground = "colors.purple";
      };
    }
    {
      name = "Regular Expressions Capturing Group";
      scope = "string.regexp.group";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Regular Expressions Assertions";
      scope = "constant.other.assertion.regexp, punctuation.definition.group.assertion.regexp, punctuation.definition.group.capture.regexp";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "Regular Expressions Character Class";
      scope = "constant.other.character-class.escape.backslash.regexp, keyword.control.character-class.regexp, string.regexp.character-class constant.character.escape";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "Regular Expressions Quantifiers & Operators";
      scope = "string.regexp.arbitrary-repetition, string.regexp.arbitrary-repetition punctuation";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "Hyperlinks";
      scope = "constant.other.reference.link, string.other.link";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "Hyperlink Punctuation";
      scope = "meta.image.inline punctuation.definition.string, meta.link.inline punctuation.definition.string, meta.link.reference punctuation.definition.constant, meta.link.reference.literal punctuation.definition.constant, meta.link.reference.literal punctuation.definition.string";
      settings = {
        foreground = "muted.aqua";
      };
    }
    {
      name = "Markup Tag Punctuation";
      scope = "punctuation.definition.tag";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "Markdown Heading";
      scope = "markup.heading";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "Markdown Heading Punctuation";
      scope = "punctuation.definition.heading, punctuation.definition.identity";
      settings = {
        foreground = "muted.green";
      };
    }
    {
      name = "Markdown Bold Text";
      scope = "markup.bold";
      settings = {
        foreground = "colors.orange";
        fontStyle = "bold";
      };
    }
    {
      name = "Markdown Bold Text Punctuation";
      scope = "punctuation.definition.bold";
      settings = {
        foreground = "muted.orange";
        fontStyle = "bold";
      };
    }
    {
      name = "Markdown Italic Text";
      scope = "markup.italic";
      settings = {
        foreground = "colors.red";
        fontStyle = "italic";
      };
    }
    {
      name = "Markdown Italic Text Punctuation";
      scope = "punctuation.definition.italic";
      settings = {
        foreground = "muted.red";
        fontStyle = "italic";
      };
    }
    {
      name = "Markdown Inline Code";
      scope = "markup.raw.inline";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "Markdown Inline Code Punctuation";
      scope = "markup.raw.inline punctuation.definition.raw";
      settings = {
        foreground = "muted.yellow";
      };
    }
    {
      name = "Markdown Quoted";
      scope = "markup.quote";
      settings = {
        foreground = "colors.purple";
      };
    }
    {
      name = "Markdown Quoted Punctuation";
      scope = "markup.quote punctuation.definition.blockquote";
      settings = {
        foreground = "muted.purple";
      };
    }
    {
      name = "Markdown List";
      scope = "markup.list";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "Markdown List Punctuation";
      scope = "markup.list punctuation.definition.list_item";
      settings = {
        foreground = "muted.blue";
      };
    }
    {
      name = "Markdown Separators";
      scope = "meta.separator.markdown";
      settings = {
        foreground = "colors.gray";
      };
    }
    {
      name = "Support";
      scope = "meta.function-call.constructor variable.type, support.class, support.type, variable.other.class";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "Supporting Type - Dollar Punctuation";
      scope = "support.class punctuation.dollar";
      settings = {
        foreground = "muted.yellow";
      };
    }
    {
      name = "Function Calls";
      scope = "entity.name.function.jade, entity.name.function.pug, keyword.other.special-method, meta.function-call variable.function, meta.function-call variable.other.dollar.only punctuation.dollar, support.function";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "Method Calls";
      scope = "meta.function-call.method support.function, meta.function-call.method variable.function, meta.function-call.static variable.function, meta.method-call, meta.method-call support.function, meta.method-call variable.function, support.function.mutator";
      settings = {
        foreground = "muted.aqua";
      };
    }
    {
      name = "Special Variables";
      scope = "support.module";
      settings = {
        foreground = "colors.purple";
      };
    }
    {
      name = "Entities";
      scope = "entity.name.accessor, entity.name.function, entity.name.label, entity.name.section";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "Modules";
      scope = "entity.name.module";
      settings = {
        foreground = "colors.orange";
      };
    }
    {
      name = "HTML & CSS ID";
      scope = "constant.id.tag, entity.name.tag.id, entity.other.attribute-name.id";
      settings = {
        foreground = "colors.orange";
      };
    }
    {
      name = "HTML & CSS ID Punctuation (#)";
      scope = "entity.other.attribute-name.id punctuation.definition.entity";
      settings = {
        foreground = "muted.orange";
      };
    }
    {
      name = "HTML & CSS Class";
      scope = "entity.name.tag.class, entity.other.attribute-name.class";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "HTML & CSS Class Punctuation (.)";
      scope = "entity.other.attribute-name.class punctuation.definition.entity";
      settings = {
        foreground = "muted.yellow";
      };
    }
    {
      name = "CSS Attribute Selector Attribute Name";
      scope = "meta.attribute-selector entity.other.attribute-name";
      settings = {
        foreground = "muted.yellow";
      };
    }
    {
      name = "HTML & XML Entity Punctuation";
      scope = "constant.character.entity punctuation.definition.constant, constant.character.entity punctuation.definition.entity";
      settings = {
        foreground = "muted.purple";
      };
    }
    {
      scope = "entity.name.class, entity.name.type.class, entity.name";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "Markup Tag";
      scope = "entity.name.function.neon, entity.name.namespace.wildcard, entity.name.tag, entity.tag, keyword.control.untitled, keyword.doctype.xml, keyword.operator support.other.neon, punctuation.definition.prolog.haml, source.less keyword.control.html.elements";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "HTML Attribute Names";
      scope = "entity.name.attribute-name, entity.other.attribute-name, meta.section.attributes.haml constant.other.symbol.ruby";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "CSS Pseudo Elements/Classes & Vendor Prefixes";
      scope = "entity.other.attribute-name.placeholder punctuation.definition.entity, entity.other.attribute-name.pseudo-class, entity.other.attribute-name.pseudo-element, entity.other.attribute-name.tag.pseudo-class, entity.other.attribute-name.tag.pseudo-element, entity.other.pseudo-class, entity.other.pseudo-element, support.type.vendor-prefix";
      settings = {
        foreground = "muted.yellow";
      };
    }
    {
      name = "CSS Animations / Keyframes";
      scope = "entity.function-name.stylus, entity.other.animation-keyframe.stylus, entity.other.animation-name, keyword.language.function.misc.stylus, meta.at-rule.keyframes entity.name.function, variable.other.animation-name";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "Author-Defined Names";
      scope = "entity.other.namespace-prefix";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      scope = "meta.class.body, meta.tag";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "Markdown Image & Hyperlink";
      scope = "meta.image, meta.link";
      settings = {
        foreground = "colors.purple";
      };
    }
    {
      name = "Markdown Image & Hyperlink Punctuation";
      scope = "meta.image punctuation.definition.metadata, meta.link punctuation.definition.metadata";
      settings = {
        foreground = "muted.purple";
      };
    }
    {
      scope = "meta.require";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "Function Call Braces";
      scope = "constant.name.attribute.tag.jade, constant.name.attribute.tag.pug, meta.brace.round, meta.function-call meta.group punctuation.definition.group, punctuation.definition.method-parameters, punctuation.definition.parameters";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "CSS Property Names";
      scope = "meta.property-name, support.type.property-name, support.type.shape.definition support.constant.property-value";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "CSS Property Name Vendor Prefixes";
      scope = "meta.property-name support.type.vendor-prefix, support.type.property-name.media support.type.vendor-prefix";
      settings = {
        foreground = "muted.green";
      };
    }
    {
      name = "CSS Property Values";
      scope = "constant.string.sass, meta.property-value, support.constant.property-value";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "CSS Property Value Vendor Prefixes";
      scope = "meta.property-value support.type.vendor-prefix";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Diff Foreground Text";
      scope = "source.diff";
      settings = {
        foreground = "colors.fg_dim";
      };
    }
    {
      name = "Diff Header Text From";
      scope = "meta.diff.header.from-file";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "Diff Header Text From Punctuation";
      scope = "punctuation.definition.from-file";
      settings = {
        foreground = "muted.blue";
      };
    }
    {
      name = "Diff Header Text To";
      scope = "meta.diff.header.to-file";
      settings = {
        foreground = "colors.purple";
      };
    }
    {
      name = "Diff Header Text To Punctuation";
      scope = "punctuation.definition.to-file";
      settings = {
        foreground = "muted.purple";
      };
    }
    {
      name = "Diff Additions & Deletions Stats";
      scope = "meta.diff.range, meta.toc-list.line-number";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "Diff Additions & Deletions Stats Punctuation";
      scope = "punctuation.definition.range.diff";
      settings = {
        foreground = "muted.yellow";
      };
    }
    {
      name = "FiF Line Number";
      scope = "constant.numeric.line-number";
      settings = {
        foreground = "colors.gray";
      };
    }
    {
      name = "FiF Line Number Matched";
      scope = "constant.numeric.line-number.match";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "FiF Filename";
      scope = "entity.name.filename";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "GitGutter & Diff Deleted";
      scope = "markup.deleted, punctuation.definition.deleted";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      name = "GitGutter & Diff Inserted";
      scope = "markup.inserted, punctuation.definition.inserted";
      settings = {
        foreground = "colors.green";
      };
    }
    {
      name = "GitGutter & Diff Changed";
      scope = "markup.changed, punctuation.definition.changed";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "GitGutter ignored";
      scope = "markup.ignored";
      settings = {
        foreground = "colors.gray";
      };
    }
    {
      name = "GitGutter untracked";
      scope = "markup.untracked";
      settings = {
        foreground = "colors.gray";
      };
    }
    {
      name = "Bracket Tag";
      scope = "brackethighlighter.tag";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Bracket Curly";
      scope = "brackethighlighter.curly";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Bracket Round";
      scope = "brackethighlighter.round";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Bracket Square";
      scope = "brackethighlighter.square";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Bracket Angle";
      scope = "brackethighlighter.angle";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Bracket Quote";
      scope = "brackethighlighter.quote";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "Bracket Unmatched";
      scope = "brackethighlighter.unmatched";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      name = "SublimeLinter Error";
      scope = "sublimelinter.mark.error";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      name = "SublimeLinter Gutter Mark";
      scope = "sublimelinter.gutter-mark";
      settings = {
        foreground = "colors.gray";
      };
    }
    {
      name = "SublimeLinter Warning";
      scope = "sublimelinter.mark.warning";
      settings = {
        foreground = "colors.yellow";
      };
    }
    {
      name = "HexViewer Upper Byte Nibble";
      scope = "raw.nibble.upper";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "HexViewer Lower Byte Nibble";
      scope = "raw.nibble.lower";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "HexViewer Highlight";
      scope = "hexviewer.highlight";
      settings = {
        foreground = "colors.bg";
        background = "colors.yellow";
      };
    }
    {
      name = "HexViewer Edited Highlight";
      scope = "hexviewer.highlight.edited";
      settings = {
        foreground = "colors.bg";
        background = "colors.orange";
      };
    }
    {
      name = "Raw New Line: Carriage Return";
      scope = "glyph.carriage-return";
      settings = {
        foreground = "colors.fg@26";
      };
    }
    {
      name = "Raw New Line: New Line Glyph";
      scope = "glyph.new-line";
      settings = {
        foreground = "colors.fg@26";
      };
    }
    {
      name = "PlainTasks: Header";
      scope = "keyword.control.header.todo";
      settings = {
        foreground = "colors.green";
        background = "colors.bg1";
      };
    }
    {
      name = "PlainTasks: Notes";
      scope = "notes.todo";
      settings = {
        foreground = "colors.fg3";
      };
    }
    {
      name = "PlainTasks: Punctuation";
      scope = "text.todo punctuation.definition.bold, text.todo punctuation.definition.italic";
      settings = {
        foreground = "colors.bg4";
      };
    }
    {
      name = "PlainTasks: Task Pending";
      scope = "meta.item.todo.pending";
      settings = {
        foreground = "colors.fg0";
      };
    }
    {
      name = "PlainTasks: Task Pending Punctuation";
      scope = "punctuation.definition.bullet.pending.todo";
      settings = {
        foreground = "colors.gray";
      };
    }
    {
      name = "PlainTasks: Task Completed Punctuation";
      scope = "punctuation.definition.bullet.completed.todo";
      settings = {
        foreground = "colors.aqua";
      };
    }
    {
      name = "PlainTasks: Task Cancelled Punctuation";
      scope = "punctuation.definition.bullet.cancelled.todo";
      settings = {
        foreground = "colors.red";
      };
    }
    {
      name = "PlainTasks: Tag Critical";
      scope = "string.other.tag.todo.critical";
      settings = {
        foreground = "colors.red";
        fontStyle = "bold";
      };
    }
    {
      name = "PlainTasks: Tag High";
      scope = "string.other.tag.todo.high";
      settings = {
        foreground = "colors.orange";
        fontStyle = "bold";
      };
    }
    {
      name = "PlainTasks: Tag Low";
      scope = "string.other.tag.todo.low";
      settings = {
        foreground = "colors.blue";
        fontStyle = "bold";
      };
    }
    {
      name = "PlainTasks: Tag Today";
      scope = "string.other.tag.todo.today";
      settings = {
        foreground = "colors.yellow";
        fontStyle = "bold";
      };
    }
    {
      name = "PlainTasks: Tag";
      scope = "meta.tag.todo";
      settings = {
        foreground = "colors.purple";
      };
    }
    {
      name = "PlainTasks: URL";
      scope = "punctuation.definition.url, todo.url";
      settings = {
        foreground = "colors.blue";
      };
    }
    {
      name = "PlainTasks: Separator";
      scope = "meta.punctuation.archive.todo, meta.punctuation.separator.todo";
      settings = {
        fontStyle = "italic";
        foreground = "colors.gray";
      };
    }
  ];
}
