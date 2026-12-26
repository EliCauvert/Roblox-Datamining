-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local VerifiedBadges = script:FindFirstAncestor("VerifiedBadges")
local RoduxModule = require(VerifiedBadges.Parent.Rodux)
local CryoModule = require(VerifiedBadges.Parent.Cryo)

return RoduxModule.createReducer({}, {
	AddGameDetails = function(p1, p2)
		-- upvalues: CryoModule (copy)
		local Nones = {}
		
		for _, GameDetail in pairs(p2.gameDetails) do
			local Text = tostring(GameDetail.creator.id)
			local HasVerifiedBadge = GameDetail.creator.hasVerifiedBadge
			
			if GameDetail.creator.type == Enum.CreatorType.Group.Name then
				Nones[Text] = if HasVerifiedBadge then true else CryoModule.None
			end
		end
		return CryoModule.Dictionary.join(p1, Nones)
	end,
	AddGameDetailsV2 = function(p3, p4)
		-- upvalues: CryoModule (copy)
		local Nones = {}
		
		for _, GameDetail in pairs(p4.gameDetails) do
			local Text = tostring(GameDetail.creator.id)
			local HasVerifiedBadge = GameDetail.creator.hasVerifiedBadge
			
			if GameDetail.creator.type == Enum.CreatorType.Group.Name then
				Nones[Text] = if HasVerifiedBadge then true else CryoModule.None
			end
		end
		return CryoModule.Dictionary.join(p3, Nones)
	end,
	SetAssetInfoFromCatalogItemAction = function(p5, p6)
		-- upvalues: CryoModule (copy)
		if p6.assetData.creatorType == Enum.CreatorType.Group.Name then
			return CryoModule.Dictionary.join(p5, {
				[tostring(p6.assetData.creatorTargetId)] = if p6.assetData.creatorHasVerifiedBadge then true else CryoModule.None
			})
		else
			return p5
		end
	end
})