-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local Parent1 = Parent.Parent
local RoduxModule = require(Parent1.Rodux)
local FriendRequestCreatedModule = require(Parent.Actions.FriendRequestCreated)
local _ = require(Parent.roduxFriendsTypes)
local LlamaModule = require(Parent1.llama)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), LlamaModule (copy), FriendRequestCreatedModule (copy)
	local FriendsNetworking = p1.friendsNetworking
	
	return RoduxModule.createReducer(T, {
		[FriendsNetworking.GetFriendRequests.Succeeded.name] = function(p2, p3)
			-- upvalues: LlamaModule (upval)
			local T = {}
			
			for _, Entry in pairs(p3.responseBody.data) do
				T[tostring(Entry.id)] = Entry.isUnseen
			end
			return (LlamaModule.Dictionary.join(p2, T))
		end,
		[FriendRequestCreatedModule.name] = function(p4, p5)
			-- upvalues: LlamaModule (upval)
			return LlamaModule.Dictionary.join(p4, { [tostring(p5.requesteeId)] = true })
		end,
		[FriendsNetworking.ClearNewFriendRequests.Succeeded.name] = function(_, _)
			-- upvalues: T (upval)
			return T
		end
	})
end