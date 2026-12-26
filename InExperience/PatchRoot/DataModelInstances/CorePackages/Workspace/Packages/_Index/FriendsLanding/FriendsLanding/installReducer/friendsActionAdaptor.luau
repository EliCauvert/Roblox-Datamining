-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local DependenciesModule = require(script:FindFirstAncestor("FriendsLanding").dependencies)
local Players = DependenciesModule.Players
local Llama = DependenciesModule.llama
local RoduxFriends = DependenciesModule.RoduxFriends

return function(p1)
	-- upvalues: RoduxFriends (copy), Players (copy), Llama (copy)
	local function friendshipCreatedWithUser(User)
		-- upvalues: RoduxFriends (upval), p1 (copy), Players (upval)
		return RoduxFriends.Actions.FriendshipCreated(User.id, p1 or tostring(Players.LocalPlayer.UserId))
	end
	
	return {
		AddUser = function(p2)
			-- upvalues: friendshipCreatedWithUser (copy)
			return if p2.user.isFriend then { friendshipCreatedWithUser(p2.user) } else { p2 }
		end,
		AddUsers = function(p2)
			-- upvalues: Llama (upval), friendshipCreatedWithUser (copy)
			return Llama.Dictionary.values(Llama.Dictionary.map(p2.users, function(p3, _)
				-- upvalues: friendshipCreatedWithUser (upval)
				if p3.isFriend then
					return friendshipCreatedWithUser(p3)
				else
					return nil
				end
			end))
		end,
		SetFriendRequestsCount = function(p2)
			-- upvalues: RoduxFriends (upval)
			return {
				RoduxFriends.Actions.RequestReceivedCountUpdated(p2.count)
			}
		end
	}
end