-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local NoneModule = require(script.Parent.Parent.None)

return function(...)
	-- upvalues: NoneModule (copy)
	local T = {}
	local Index = 1
	
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		
		if Selected then
			for i1 = 1, #Selected do
				if Selected[i1] ~= NoneModule then
					T[Index] = Selected[i1]
					Index += 1
				end
			end
		end
	end
	return T
end