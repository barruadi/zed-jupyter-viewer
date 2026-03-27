(pair
  key: (string (string_content) @_key)
  value: (array (string (string_content) @injection.content))
  (#eq? @_key "source")
  (#set! injection.language "python")
  (#set! injection.combined))
