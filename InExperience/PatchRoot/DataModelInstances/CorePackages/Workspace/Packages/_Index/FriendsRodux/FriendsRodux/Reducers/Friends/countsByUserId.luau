-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local Parent = FriendsRodux.Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)
local _ = require(FriendsRodux.roduxFriendsTypes)
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), CryoModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.friendsNetworking.GetFriendsCountFromUserId.Succeeded.name] = function(p2, p3)
			-- upvalues: CryoModule (upval)
			return CryoModule.Dictionary.union(p2, { [tostring(p3.namedIds.users)] = p3.responseBody.count })
		end
	})
end