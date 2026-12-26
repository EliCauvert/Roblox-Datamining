-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CorePackages = game:GetService("CorePackages")
local RoduxModule = require(CorePackages.Packages.Rodux)
local CryoModule = require(CorePackages.Packages.Cryo)
local Actions = script.Parent.Parent.Actions

return (RoduxModule.createReducer({}, {
	[require(Actions.AddPlayer).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			[p2.userId] = {
				isBlocked = false,
				isFollowing = false,
				isFollower = false,
				friendStatus = Enum.FriendStatus.Unknown
			}
		})
	end,
	[require(Actions.RemovePlayer).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, { [p2.userId] = CryoModule.None })
	end,
	[require(Actions.SetPlayerIsBlocked).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			[p2.userId] = {
				isBlocked = p2.isBlocked,
				friendStatus = p1[p2.userId].friendStatus,
				isFollowing = p1[p2.userId].isFollowing,
				isFollower = p1[p2.userId].isFollower
			}
		})
	end,
	[require(Actions.SetPlayerFollowRelationship).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			[p2.userId] = {
				isBlocked = p1[p2.userId].isBlocked,
				friendStatus = p1[p2.userId].friendStatus,
				isFollowing = p2.isFollowing,
				isFollower = p2.isFollower
			}
		})
	end,
	[require(Actions.SetPlayerIsFollowing).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			[p2.userId] = {
				isBlocked = p1[p2.userId].isBlocked,
				friendStatus = p1[p2.userId].friendStatus,
				isFollowing = p2.isFollowing,
				isFollower = p1[p2.userId].isFollower
			}
		})
	end,
	[require(Actions.SetPlayerFriendStatus).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.join(p1, {
			[p2.userId] = {
				isBlocked = p1[p2.userId].isBlocked,
				friendStatus = p2.friendStatus,
				isFollowing = p1[p2.userId].isFollowing,
				isFollower = p1[p2.userId].isFollower
			}
		})
	end
}))