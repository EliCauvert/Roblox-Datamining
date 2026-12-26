-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local String1 = require(script.Parent.Parent.Parent.LuauPolyfill).String
local _ = require(script.Parent.source)

return {
	getLocation = function(p1, Column: number)
		-- upvalues: String1 (copy)
		local List = { "\r\n", "\r", "\n" }
		local Line = 1
		local Column1: number = Column
		local Or = String1.findOr(p1.body, List)
		while Or ~= nil and Or.index < Column do
			local NewIndex = Or.index + string.len(Or.match)
			Line += 1
			Column1 = Column + 1 - NewIndex
			Or = String1.findOr(p1.body, List, NewIndex)
		end
		return { line = Line, column = Column1 }
	end
}