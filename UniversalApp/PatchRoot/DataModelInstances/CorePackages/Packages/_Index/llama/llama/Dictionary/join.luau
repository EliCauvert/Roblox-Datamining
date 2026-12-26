-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local NoneModule = require(script.Parent.Parent.None)

return function(...)
	-- upvalues: NoneModule (copy)
	local NoneModules = {}
	
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		
		if Selected then
			for i1, Value in pairs(Selected) do
				if Value == NoneModule then
					NoneModules[i1] = nil
				else
					NoneModules[i1] = Value
				end
			end
		end
	end
	return NoneModules
end