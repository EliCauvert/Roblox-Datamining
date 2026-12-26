-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Tbl = { "txt", "md" }
local List = {
	"lua", "luau", "toml", "ts", "tsx", "js", "jsx"
}

return function(Platform)
	-- upvalues: Tbl (copy), List (copy)
	if Platform == Enum.Platform.Android then
		return table.clone(Tbl)
	else
		return table.move(List, 1, #List, #Tbl + 1, table.clone(Tbl))
	end
end