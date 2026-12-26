-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Map = {
	["&amp;"] = "&",
	["&lt;"] = "<",
	["&gt;"] = ">",
	["&quot;"] = "\"",
	["&apos;"] = "'"
}

return function(Text: string): string
	-- upvalues: Map (copy)
	return (string.gsub(Text, "&%a+;", function(Match)
		-- upvalues: Map (upval)
		return Map[Match] or Match
	end))
end