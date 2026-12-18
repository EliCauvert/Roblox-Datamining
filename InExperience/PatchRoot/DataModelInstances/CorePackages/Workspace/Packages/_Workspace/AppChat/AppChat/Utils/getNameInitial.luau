return function(Text)
	return if Text == nil or Text == "" then nil else string.upper(utf8.char(utf8.codepoint(Text)))
end