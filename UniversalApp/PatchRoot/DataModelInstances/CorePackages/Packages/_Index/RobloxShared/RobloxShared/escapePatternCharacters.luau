return {
	escapePatternCharacters = function(Text: string): string
		return string.gsub(Text, "([%(%)%.%%%+%-%*%?%[%^%$])", "%%%1")
	end
}