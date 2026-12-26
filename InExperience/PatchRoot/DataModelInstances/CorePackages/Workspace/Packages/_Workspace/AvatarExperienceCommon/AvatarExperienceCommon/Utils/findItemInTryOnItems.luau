-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DashModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.Dash)
local GetTryOnItemReducerKeyModule = require(script.Parent.getTryOnItemReducerKey)

return function(p1, p2, p3)
	-- upvalues: GetTryOnItemReducerKeyModule (copy), DashModule (copy)
	if p3 then
		return p1[GetTryOnItemReducerKeyModule(tostring(p2), p3)]
	else
		return DashModule.find(p1, function(p4): boolean
			-- upvalues: p2 (copy)
			return tostring(p4.itemId) == tostring(p2)
		end)
	end
end