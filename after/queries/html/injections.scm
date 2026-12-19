; extends
((attribute
   (attribute_name) @_name
   (quoted_attribute_value (attribute_value) @injection.content))
 (#lua-match? @_name "^x%-data$")
 (#set! injection.language "javascript"))

((attribute
   (attribute_name) @_name
   (quoted_attribute_value (attribute_value) @injection.content))
 (#lua-match? @_name "^x%-[a-z]*$")
 (#not-any-of? @_name "x-for" "x-transition" "x-ref" "x-cloak" "x-ignore" "x-teleport" "x-id")
 (#set! injection.language "javascript"))

((attribute
   (attribute_name) @_name
   (quoted_attribute_value (attribute_value) @injection.content))
 (#lua-match? @_name "^[@:]")
 (#set! injection.language "javascript"))

((attribute
   (attribute_name) @_name
   (quoted_attribute_value (attribute_value) @injection.content))
 (#lua-match? @_name "^x%-on:")
 (#set! injection.language "javascript"))

((attribute
   (attribute_name) @_name
   (quoted_attribute_value (attribute_value) @injection.content))
 (#lua-match? @_name "^x%-bind:")
 (#set! injection.language "javascript"))
