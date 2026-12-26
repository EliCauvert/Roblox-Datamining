-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local NoneModule = require(script.Parent.Parent.None)
local CopyDeepModule = require(script.Parent.copyDeep)

local function joinDeep(...)
	-- upvalues: CopyDeepModule (copy), joinDeep (copy), NoneModule (copy)
	local T = {}
	local Index = 1
	
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		
		if Selected then
			for i1 = 1, #Selected do
				if type(Selected[i1]) == "table" then
					if T[Index] == nil or type(T[Index] ~= "table") then
						T[Index] = CopyDeepModule(Selected[i1])
					else
						T[Index] = joinDeep(T[Index], Selected[i1])
					end
				elseif Selected[i1] ~= NoneModule then
					T[Index] = Selected[i1]
				end
				Index += 1
			end
		end
	end
	return T
end

return joinDeep