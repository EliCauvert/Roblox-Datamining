-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local Parent = FriendsRodux.Parent
local _ = require(FriendsRodux.roduxFriendsTypes)
local RoduxModule = require(Parent.Rodux)
local DashModule = require(Parent.Dash)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), DashModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.friendsNetworking.GetFollowingExists.Succeeded.name] = function(p2, p3)
			-- upvalues: DashModule (upval)
			local T = {}
			DashModule.forEach(p3.responseBody.followings, function(p4)
				-- upvalues: T (copy)
				T[tostring(p4.userId)] = { isFollowed = p4.isFollowed, isFollowing = p4.isFollowing }
			end)
			
			return DashModule.join(p2, T)
		end,
		[p1.userBlockingNetworking.BlockUserById.Succeeded.name] = function(p2, p3)
			-- upvalues: DashModule (upval)
			return DashModule.join(p2, {
				[tostring(p3.namedIds.users)] = { isFollowed = false, isFollowing = false }
			})
		end
	})
end