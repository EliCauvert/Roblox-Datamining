-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Map = {
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	[" "] = " ",
	["　"] = " ",
	["\226\128\168"] = " ",
	["\226\128\169"] = " "
}

return function(Text: string): string
	-- upvalues: Map (copy)
	return (string.match(string.gsub(string.gsub(Text, utf8.charpattern, Map), "%s+", " "), "^ ?(.-) ?$"))
end