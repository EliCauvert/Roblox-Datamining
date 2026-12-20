return {
	default = function(Text: string)
		return Text:gsub("<", "&lt;"):gsub(">", "&gt;")
	end
}