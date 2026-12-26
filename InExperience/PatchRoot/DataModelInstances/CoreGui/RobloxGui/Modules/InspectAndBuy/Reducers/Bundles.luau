-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local SetBundlesModule = require(Parent.Actions.SetBundles)
local SetFavoriteBundleModule = require(Parent.Actions.SetFavoriteBundle)
local UpdateBulkPuchaseResultsModule = require(Parent.Actions.UpdateBulkPuchaseResults)
local SetAvatarPreviewDetailsModule = require(Parent.Actions.SetAvatarPreviewDetails)
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local FFlagAXEnableFetchAvatarPreviewModule = require(Parent.Flags.FFlagAXEnableFetchAvatarPreview)
local FFlagAXEnableInspectAndBuyBulkPurchase = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAXEnableInspectAndBuyBulkPurchase
local BundleInfoModule = require(Parent.Models.BundleInfo)

return RoduxModule.createReducer({}, {
	[SetFavoriteBundleModule.name] = function(JoinResults, p1)
		-- upvalues: CryoModule (copy), BundleInfoModule (copy)
		JoinResults[p1.id] = CryoModule.Dictionary.join(CryoModule.Dictionary.join({}, JoinResults[p1.id] or {}), BundleInfoModule.fromGetFavoriteForAsset(p1.id, p1.isFavorite))
		
		return JoinResults
	end,
	[UpdateBulkPuchaseResultsModule.name] = if FFlagAXEnableInspectAndBuyBulkPurchase then function(JoinResults, p1)
		-- upvalues: CryoModule (copy), BundleInfoModule (copy)
		for _, Item in p1.result.Items do
			if Item.type == Enum.MarketplaceProductType.AvatarBundle then
				local JoinResult = CryoModule.Dictionary.join({}, JoinResults[Item.id])
				JoinResults[Item.id] = CryoModule.Dictionary.join(JoinResult, BundleInfoModule.fromBulkPurchaseResult(Item, JoinResult))
			end
		end
		return JoinResults
	end else nil,
	[SetAvatarPreviewDetailsModule.name] = if FFlagAXEnableFetchAvatarPreviewModule then function(p2, p3)
		-- upvalues: ItemTypeEnum (copy), BundleInfoModule (copy), CryoModule (copy)
		local Look = p3.avatarPreviewDetails.look
		local FromAvatarPreviewItemResults = {}
		
		if Look.items then
			for _, Item in Look.items do
				if Item.itemType == ItemTypeEnum.Bundle then
					FromAvatarPreviewItemResults[tostring(Item.id)] = BundleInfoModule.fromAvatarPreviewItem(Item)
				end
			end
		end
		return CryoModule.Dictionary.join(p2, FromAvatarPreviewItemResults)
	end else nil,
	[SetBundlesModule.name] = function(p4, p5)
		-- upvalues: CryoModule (copy), BundleInfoModule (copy)
		local JoinResults = {}
		local AssetsInBundle = nil
		
		for _, Bundle in ipairs(p5.bundles) do
			assert(Bundle.bundleId ~= nil, "Expected a bundle id when setting a bundle's information.")
			local v1 = p4[Bundle.bundleId] or {}
			
			if Bundle.assetsInBundle then
				AssetsInBundle = {}
				
				for _, Value in Bundle.assetsInBundle do
					for _, Value1 in v1.assetsInBundle or {} do
						if Value1.id == Value.id then
							table.insert(AssetsInBundle, (CryoModule.Dictionary.join(Value1, Value)))
							break
						end
					end
				end
				Bundle.assetsInBundle = AssetsInBundle
			end
			JoinResults[Bundle.bundleId] = CryoModule.Dictionary.join(v1, Bundle)
			
			if JoinResults[Bundle.bundleId] then
				JoinResults[Bundle.bundleId] = BundleInfoModule.getSaleDetailsForCollectibles(JoinResults[Bundle.bundleId])
			end
		end
		return CryoModule.Dictionary.join(p4, JoinResults)
	end
})