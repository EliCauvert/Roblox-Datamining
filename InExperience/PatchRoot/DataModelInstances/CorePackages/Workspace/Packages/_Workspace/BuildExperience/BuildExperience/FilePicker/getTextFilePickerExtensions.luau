local Tbl = { "txt", "md" }
local list = {
	"lua", "luau", "toml", "ts", "tsx", "js", "jsx"
}

return function(Platform)
	-- upvalues: Tbl (copy), list (copy)
	return if Platform == Enum.Platform.Android then table.clone(Tbl) else table.move(list, 1, #list, #Tbl + 1, table.clone(Tbl))
end