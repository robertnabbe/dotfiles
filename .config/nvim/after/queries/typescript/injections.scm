;; extends

; Raw SQL in template strings: SELECT … or \n    UPDATE …. Uppercase keywords only,
; so UI text like Update ${name} is left alone. (\_s can't see newlines here; [\x0a] can.)
; Also subquery/JOIN fragments; AND … / WHERE … fragments are left out because the sql
; parser can't highlight them on their own.
((template_string) @injection.content
  (#match? @injection.content "\\v^`[ \\t\\x0a]*(\\([ \\t\\x0a]*)?(SELECT|INSERT|UPDATE|DELETE|REPLACE|WITH|CREATE|ALTER|(NOT )?EXISTS|(LEFT|RIGHT|INNER|CROSS|OUTER) JOIN|JOIN|FROM|UNION)[ \\t\\x0a(]")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "sql"))
