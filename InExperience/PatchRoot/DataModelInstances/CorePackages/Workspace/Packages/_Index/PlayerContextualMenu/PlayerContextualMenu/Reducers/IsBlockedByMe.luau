-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local RoduxModule = require(Parent.Rodux)
local DashModule = require(Parent.Dash)
local BlockingModule = require(PlayerContextualMenu.Http.Blocking)

return RoduxModule.createReducer({}, {
	[BlockingModule.GetBlockedUsers.Succeeded.name] = function(_, p1)
		local T = {}
		
		for _, Value in ipairs(p1.responseBody and p1.responseBody.blockedUsers or {}) do
			T[tostring(Value.userId)] = true
		end
		return T
	end,
	[BlockingModule.BlockUserById.Succeeded.name] = function(p2, p3)
		-- upvalues: DashModule (copy)
		return DashModule.join(p2, { [tostring(p3.namedIds.users)] = true })
	end,
	[BlockingModule.UnblockUserById.Succeeded.name] = function(p2, p3)
		-- upvalues: DashModule (copy)
		return DashModule.join(p2, { [tostring(p3.namedIds.users)] = false })
	end
})