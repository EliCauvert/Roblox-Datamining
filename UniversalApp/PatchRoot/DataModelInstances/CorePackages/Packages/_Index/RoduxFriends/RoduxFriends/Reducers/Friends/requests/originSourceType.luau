-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("RoduxFriends").Parent
local RoduxModule = require(Parent.Rodux)
local GetDeepValueModule = require(script.Parent.Parent.Parent.Parent.getDeepValue)
local LlamaModule = require(Parent.llama)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), LlamaModule (copy), GetDeepValueModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.friendsNetworking.GetFriendRequests.Succeeded.name] = function(_, p2)
			-- upvalues: LlamaModule (upval), GetDeepValueModule (upval)
			return (LlamaModule.Dictionary.map(p2.responseBody.data, function(p3)
				-- upvalues: GetDeepValueModule (upval)
				return GetDeepValueModule(p3, "friendRequest.originSourceType"), (tostring(p3.id))
			end))
		end
	})
end