-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CursorType = require(script.Parent.Parent.Parent.Parent.Foundation).Enums.CursorType

return function(p1, p2)
	-- upvalues: CursorType (copy)
	return CursorType[string.gsub(tostring(p1), if p2 then "CursorKind%." else "CursorType%.", "")]
end