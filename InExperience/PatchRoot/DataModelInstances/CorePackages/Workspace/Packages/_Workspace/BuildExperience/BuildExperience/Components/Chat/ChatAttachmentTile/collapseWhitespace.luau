local config = {
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	["　"] = " ",
	[" "] = " ",
	[" "] = " "
}

return function(Text: string): string
	-- upvalues: config (copy)
	return (string.match(string.gsub(string.gsub(Text, utf8.charpattern, config), "%s+", " "), "^ ?(.-) ?$"))
end