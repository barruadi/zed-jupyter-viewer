; === Notebook-specific highlights ===

(pair
  key: (string (string_content) @_key)
  value: (string (string_content) @keyword)
  (#eq? @_key "cell_type")
  (#eq? @keyword "code"))


(pair
  key: (string (string_content) @_key)
  value: (string (string_content) @label)
  (#eq? @_key "cell_type")
  (#eq? @label "markdown"))


(pair
  key: (string (string_content) @_key)
  value: (string (string_content) @comment)
  (#eq? @_key "cell_type")
  (#eq? @comment "raw"))


(pair
  key: (string (string_content) @_key)
  (#match? @_key "^(source|outputs|execution_count|cell_type)$"))
@property


(pair
  key: (string (string_content) @_key)
  (#match? @_key "^(metadata|nbformat|nbformat_minor|kernelspec|language_info)$"))
@comment


(pair key: (string) @property.json_key)

(string) @string
(number) @number
[(null) (true) (false)] @constant.builtin
(escape_sequence) @string.escape

; Punctuation
["," ":"] @punctuation.delimiter
["{" "}"] @punctuation.bracket
["[" "]"] @punctuation.bracket
