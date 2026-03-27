
(pair
  key: (string (string_content) @_key)
  value: (array
    (object) @item)
  (#eq? @_key "cells"))


(object
  (pair
    key: (string (string_content) @_key)
    value: (string (string_content) @name)
    (#eq? @_key "cell_type")))


(document
  (object
    (pair
      key: (string (string_content) @name)
      value: (_) @item
      (#match? @name "^(cells|metadata)$"))))
