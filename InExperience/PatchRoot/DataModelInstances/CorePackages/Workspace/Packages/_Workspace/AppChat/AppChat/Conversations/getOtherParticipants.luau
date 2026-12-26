-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CryoModule = require(script:FindFirstAncestor("AppChat").Parent.Cryo)

return function(p1, p2)
	-- upvalues: CryoModule (copy)
	if p1 and p1.participants then
		return CryoModule.List.filter(p1.participants, function(p3): boolean
			-- upvalues: p2 (copy)
			return tostring(p3) ~= tostring(p2)
		end)
	else
		return {}
	end
end