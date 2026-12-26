-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)
local NetworkingCatalogModule = require(ProfilePlatform.Networking.NetworkingCatalog)
local AssetInfoModule = require(ProfilePlatform.Common.AssetInfo)
local EnumsModule = require(ProfilePlatform.Common.Enums)

return RoduxModule.createReducer({}, {
	[NetworkingCatalogModule.GetItemAndBundleDetails.Succeeded.name] = function(p1, p2)
		-- upvalues: EnumsModule (copy), AssetInfoModule (copy), CryoModule (copy)
		local FromAssetResults = {}
		
		for _, Entry in p2.responseBody.data do
			if Entry.itemType == EnumsModule.ItemTypes.Bundle then
				local FromAssetResult = AssetInfoModule.fromAsset(Entry)
				FromAssetResults[FromAssetResult.id] = FromAssetResult
			end
		end
		return CryoModule.Dictionary.union(p1, FromAssetResults)
	end
})