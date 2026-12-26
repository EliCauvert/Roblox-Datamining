-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local RoduxModule = require(ProfilePlatform.Parent.Rodux)
local GamesModule = require(ProfilePlatform.Rodux.Games)
local ItemDetailsModule = require(ProfilePlatform.Rodux.ItemDetails)
local BundleDetailsModule = require(ProfilePlatform.Rodux.BundleDetails)
local AssetDetailsModule = require(ProfilePlatform.Rodux.AssetDetails)
local MyRoduxNetworkingModule = require(ProfilePlatform.Networking.myRoduxNetworking)
local ProfilesModule = require(ProfilePlatform.Rodux.Profiles)

return function()
	-- upvalues: RoduxModule (copy), GamesModule (copy), ItemDetailsModule (copy), BundleDetailsModule (copy), AssetDetailsModule (copy), MyRoduxNetworkingModule (copy), ProfilesModule (copy)
	return RoduxModule.combineReducers({
		Games = GamesModule.installReducer(),
		ItemAssets = ItemDetailsModule,
		BundleDetails = BundleDetailsModule,
		AssetDetails = AssetDetailsModule,
		NetworkStatus = MyRoduxNetworkingModule.installReducer(),
		Profiles = ProfilesModule
	})
end