-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local RoduxModule = require(Parent1.Rodux)
local LlamaModule = require(Parent1.llama)
local _ = require(Parent.roduxFriendsTypes)
local FriendRequestCreatedModule = require(Parent.Actions.FriendRequestCreated)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), LlamaModule (copy), FriendRequestCreatedModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.friendsNetworking.GetFriendRequests.Succeeded.name] = function(p2, p3)
			-- upvalues: LlamaModule (upval)
			local ContactNames = {}
			
			for _, Entry in pairs(p3.responseBody.data) do
				ContactNames[tostring(Entry.id)] = Entry.friendRequest.contactName
			end
			return LlamaModule.Dictionary.join(p2, ContactNames)
		end,
		[FriendRequestCreatedModule.name] = function(p4, p5)
			-- upvalues: LlamaModule (upval)
			return LlamaModule.Dictionary.join(p4, { [tostring(p5.requesteeId)] = p5.contactName })
		end
	})
end