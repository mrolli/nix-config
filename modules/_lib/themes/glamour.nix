# glamour style (JSON) from a theme: `theme: attrset`. glamour renders
# Markdown for glow and gh. Format and element names:
# https://github.com/charmbracelet/glamour/tree/master/styles
#
# Layout (margins, prefixes, bullets) is glamour's built-in `dark.json` at
# commit cf874d7039af3485a38afa7d2e8e87ee42a7bbaa; every colour comes from
# the theme. Code tokens follow common editor roles: keywords red, types
# yellow, functions blue, strings green, numbers purple.
theme:
let
  c = theme.colors;
  hex = v: "#${v}";
  fg = v: { color = hex v; };
in
{
  document = {
    block_prefix = "\n";
    block_suffix = "\n";
    color = hex c.fg;
    margin = 2;
  };
  block_quote = {
    indent = 1;
    indent_token = "│ ";
    color = hex c.fg_dim;
  };
  paragraph = { };
  list.level_indent = 2;
  heading = {
    block_suffix = "\n";
    color = hex c.accent;
    bold = true;
  };
  h1 = {
    prefix = " ";
    suffix = " ";
    color = hex c.bg;
    background_color = hex c.accent;
    bold = true;
  };
  h2.prefix = "## ";
  h3.prefix = "### ";
  h4.prefix = "#### ";
  h5.prefix = "##### ";
  h6 = {
    prefix = "###### ";
    color = hex c.gray;
    bold = false;
  };
  text = { };
  strikethrough.crossed_out = true;
  emph.italic = true;
  strong.bold = true;
  hr = {
    color = hex c.gray;
    format = "\n--------\n";
  };
  item.block_prefix = "• ";
  enumeration.block_prefix = ". ";
  task = {
    ticked = "[✓] ";
    unticked = "[ ] ";
  };
  link = {
    color = hex c.aqua;
    underline = true;
  };
  link_text = {
    color = hex c.blue;
    bold = true;
  };
  image = {
    color = hex c.purple;
    underline = true;
  };
  image_text = {
    color = hex c.gray;
    format = "Image: {{.text}} →";
  };
  code = {
    prefix = " ";
    suffix = " ";
    color = hex c.orange;
    background_color = hex c.bg1;
  };
  code_block = {
    color = hex c.fg_dim;
    margin = 2;
    chroma = {
      text = fg c.fg;
      error = {
        color = hex c.bg;
        background_color = hex c.red;
      };
      comment = fg c.gray;
      comment_preproc = fg c.orange;
      keyword = fg c.red;
      keyword_reserved = fg c.purple;
      keyword_namespace = fg c.red;
      keyword_type = fg c.yellow;
      operator = fg c.orange;
      punctuation = fg c.fg_dim;
      name = fg c.fg;
      name_builtin = fg c.orange;
      name_tag = fg c.blue;
      name_attribute = fg c.yellow;
      name_class = {
        color = hex c.yellow;
        underline = true;
        bold = true;
      };
      name_constant = fg c.purple;
      name_decorator = fg c.aqua;
      name_exception = fg c.red;
      name_function = fg c.blue;
      name_other = { };
      literal = { };
      literal_number = fg c.purple;
      literal_date = { };
      literal_string = fg c.green;
      literal_string_escape = fg c.aqua;
      generic_deleted = fg c.red;
      generic_emph.italic = true;
      generic_inserted = fg c.green;
      generic_strong.bold = true;
      generic_subheading = fg c.gray;
      background.background_color = hex c.bg1;
    };
  };
  table = { };
  definition_list = { };
  definition_term = { };
  definition_description.block_prefix = "\n🠶 ";
  html_block = { };
  html_span = { };
}
