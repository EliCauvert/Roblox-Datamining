-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local NoneModule = require(script.Parent.Parent.None)
local CopyDeepModule = require(script.Parent.copyDeep)

local function joinDeep(...)
	-- upvalues: NoneModule (copy), CopyDeepModule (copy), joinDeep (copy)
	local NoneModules = {}
	
	for i = 1, select("#", ...) do
		local Selected = select(i, ...)
		
		if Selected then
			for i1, Value in pairs(Selected) do
				if Value == NoneModule then
					NoneModules[i1] = nil
				elseif type(Value) ~= "table" then
					NoneModules[i1] = Value
				elseif NoneModules[i1] == nil or type(NoneModules[i1] ~= "table") then
					NoneModules[i1] = CopyDeepModule(Value)
				else
					NoneModules[i1] = joinDeep(NoneModules[i1], Value)
				end
			end
		end
	end
	return NoneModules
end

return joinDeep