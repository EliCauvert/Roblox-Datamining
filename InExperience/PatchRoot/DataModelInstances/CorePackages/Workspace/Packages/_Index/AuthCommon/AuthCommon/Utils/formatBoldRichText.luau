-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Map = {
	["<"] = "&lt;",
	[">"] = "&gt;",
	["\""] = "&quot;",
	["'"] = "&apos;"
}

return function(Text: string): string
	-- upvalues: Map (copy)
	local Replaced = string.gsub(Text, "&", "&amp;")
	
	for i, Value in Map do
		Replaced = string.gsub(Replaced, i, Value)
	end
	return `<b>{Replaced}</b>`
end