-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent
local NoneModule = require(Parent.None)
local _ = require(Parent.Types)

return function(Tbl, List)
	-- upvalues: NoneModule (copy)
	local Copy = table.clone(Tbl)
	
	for i, Value in List do
		if Value == NoneModule then
			Copy[i] = nil
		else
			Copy[i] = Value
		end
	end
	return Copy
end