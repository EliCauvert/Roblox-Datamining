-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local RoduxModule = require(VerifiedBadges.Parent.Rodux)
local CryoModule = require(VerifiedBadges.Parent.Cryo)
local DependenciesModule = require(VerifiedBadges.dependencies)

local function v4(p1, List)
	-- upvalues: CryoModule (copy)
	local Nones = {}
	
	for _, Value in ipairs(List) do
		Nones[tostring(Value.id)] = if Value.hasVerifiedBadge then true else CryoModule.None
	end
	return CryoModule.Dictionary.join(p1, Nones)
end

return RoduxModule.createReducer({}, {
	[DependenciesModule.UsersNetworking.GetUserV2FromUserId.Succeeded.name] = function(p2, p3)
		-- upvalues: v4 (copy)
		return v4(p2, { p3.responseBody })
	end,
	[DependenciesModule.FriendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(p2, p3)
		-- upvalues: v4 (copy)
		return v4(p2, p3.responseBody.data)
	end,
	AddGameDetails = function(p2, p3)
		-- upvalues: CryoModule (copy)
		local Nones = {}
		
		for _, GameDetail in pairs(p3.gameDetails) do
			local Text = tostring(GameDetail.creator.id)
			local HasVerifiedBadge = GameDetail.creator.hasVerifiedBadge
			
			if GameDetail.creator.type == Enum.CreatorType.User.Name then
				Nones[Text] = if HasVerifiedBadge then true else CryoModule.None
			end
		end
		return CryoModule.Dictionary.join(p2, Nones)
	end,
	AddGameDetailsV2 = function(p4, p5)
		-- upvalues: CryoModule (copy)
		local Nones = {}
		
		for _, GameDetail in pairs(p5.gameDetails) do
			local Text = tostring(GameDetail.creator.id)
			local HasVerifiedBadge = GameDetail.creator.hasVerifiedBadge
			
			if GameDetail.creator.type == Enum.CreatorType.User.Name then
				Nones[Text] = if HasVerifiedBadge then true else CryoModule.None
			end
		end
		return CryoModule.Dictionary.join(p4, Nones)
	end,
	SetAssetInfoFromCatalogItemAction = function(p6, p7)
		-- upvalues: CryoModule (copy)
		if p7.assetData.creatorType == Enum.CreatorType.User.Name then
			return CryoModule.Dictionary.join(p6, {
				[tostring(p7.assetData.creatorTargetId)] = if p7.assetData.creatorHasVerifiedBadge then true else CryoModule.None
			})
		else
			return p6
		end
	end
})