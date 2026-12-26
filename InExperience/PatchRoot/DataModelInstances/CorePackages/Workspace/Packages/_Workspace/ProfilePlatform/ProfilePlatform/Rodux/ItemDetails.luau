-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local RoduxModule = require(Parent.Rodux)
local CryoModule = require(Parent.Cryo)
local NetworkingCurrentlyWearingModule = require(ProfilePlatform.Networking.NetworkingCurrentlyWearing)
local AssetInfoModule = require(ProfilePlatform.Common.AssetInfo)

return RoduxModule.createReducer({}, {
	[NetworkingCurrentlyWearingModule.GetItemDetails.Succeeded.name] = function(p1, p2)
		-- upvalues: AssetInfoModule (copy), CryoModule (copy)
		local FromAssetResults = {}
		
		for _, Entry in p2.responseBody.data do
			local FromAssetResult = AssetInfoModule.fromAsset(Entry)
			FromAssetResults[FromAssetResult.id] = FromAssetResult
		end
		return CryoModule.Dictionary.join(p1, FromAssetResults)
	end
})