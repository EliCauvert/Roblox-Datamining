return function(Text: string): string
	return (string.gsub(string.gsub(string.gsub(string.gsub(string.gsub(Text, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), "\"", "&quot;"), "'", "&apos;"))
end