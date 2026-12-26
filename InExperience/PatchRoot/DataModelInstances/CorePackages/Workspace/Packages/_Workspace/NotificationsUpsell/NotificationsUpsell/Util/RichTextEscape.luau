-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Map = {
	["<"] = "&lt;",
	[">"] = "&gt;",
	["\""] = "&quot;",
	["'"] = "&apos;"
}

return function(Text: string)
	-- upvalues: Map (copy)
	local Text1 = Text:gsub("&", "&amp;")
	
	for i, Value in pairs(Map) do
		Text1 = Text1:gsub(i, Value)
	end
	return Text1
end