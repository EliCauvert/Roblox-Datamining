-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local UnescapeRichTextModule = require(script.Parent.unescapeRichText)

return function(Text: string)
	-- upvalues: UnescapeRichTextModule (copy)
	return UnescapeRichTextModule((string.gsub(Text, "<[^>]*>", "")))
end