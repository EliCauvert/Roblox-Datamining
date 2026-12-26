-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)
local RoduxModule = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local AssetInfoModule = require(Parent.Models.AssetInfo)
local SetAssetsModule = require(Parent.Actions.SetAssets)
local SetBundlesAssetIsPartOfModule = require(Parent.Actions.SetBundlesAssetIsPartOf)
local SetAssetFromBundleInfoModule = require(Parent.Actions.SetAssetFromBundleInfo)
local SetAvatarPreviewDetailsModule = require(Parent.Actions.SetAvatarPreviewDetails)
local SetFavoriteAssetModule = require(Parent.Actions.SetFavoriteAsset)
local UpdateBulkPuchaseResultsModule = require(Parent.Actions.UpdateBulkPuchaseResults)
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local FFlagAXEnableFetchAvatarPreviewModule = require(Parent.Flags.FFlagAXEnableFetchAvatarPreview)

return RoduxModule.createReducer({}, {
	[SetFavoriteAssetModule.name] = function(JoinResults, p1)
		-- upvalues: CryoModule (copy), AssetInfoModule (copy)
		JoinResults[p1.id] = CryoModule.Dictionary.join(CryoModule.Dictionary.join({}, JoinResults[p1.id] or {}), AssetInfoModule.fromGetFavoriteForAsset(p1.id, p1.isFavorite))
		
		return JoinResults
	end,
	[UpdateBulkPuchaseResultsModule.name] = if require(CorePackages.Workspace.Packages.SharedFlags).FFlagAXEnableInspectAndBuyBulkPurchase then function(JoinResults, p1)
		-- upvalues: CryoModule (copy), AssetInfoModule (copy)
		for _, Item in p1.result.Items do
			if Item.type == Enum.MarketplaceProductType.AvatarAsset then
				local JoinResult = CryoModule.Dictionary.join({}, JoinResults[Item.id])
				JoinResults[Item.id] = CryoModule.Dictionary.join(JoinResult, AssetInfoModule.fromBulkPurchaseResult(Item, JoinResult))
			end
		end
		return JoinResults
	end else nil,
	[SetAssetsModule.name] = function(p2, p3)
		-- upvalues: CryoModule (copy), AssetInfoModule (copy)
		local JoinResults = {}
		
		for _, Asset in ipairs(p3.assets) do
			assert(Asset.assetId ~= nil, "Expected an asset id when setting an asset's information.")
			JoinResults[Asset.assetId] = CryoModule.Dictionary.join(p2[Asset.assetId] or {}, Asset)
			
			if JoinResults[Asset.assetId] then
				JoinResults[Asset.assetId] = AssetInfoModule.getSaleDetailsForCollectibles(JoinResults[Asset.assetId])
			end
		end
		return (CryoModule.Dictionary.join(p2, JoinResults))
	end,
	[SetAvatarPreviewDetailsModule.name] = if FFlagAXEnableFetchAvatarPreviewModule then function(p4, p5)
		-- upvalues: ItemTypeEnum (copy), AssetInfoModule (copy), CryoModule (copy)
		local Look = p5.avatarPreviewDetails.look
		
		if not Look.items then
			return p4
		end
		local FromAvatarPreviewItemResults = {}
		
		for _, Item in Look.items do
			if Item.itemType == ItemTypeEnum.Asset then
				FromAvatarPreviewItemResults[tostring(Item.id)] = AssetInfoModule.fromAvatarPreviewItem(Item)
			end
		end
		return CryoModule.Dictionary.join(p4, FromAvatarPreviewItemResults)
	end else nil,
	[SetBundlesAssetIsPartOfModule.name] = function(p6, p7)
		-- upvalues: AssetInfoModule (copy), CryoModule (copy)
		local Text = tostring(p7.assetId)
		
		return CryoModule.Dictionary.join(p6, {
			[Text] = CryoModule.Dictionary.join(p6[Text] or {}, (AssetInfoModule.fromGetAssetBundles(Text, p7.bundleIds)))
		})
	end,
	[SetAssetFromBundleInfoModule.name] = function(p6, p7)
		-- upvalues: AssetInfoModule (copy), CryoModule (copy)
		local BundleInfo = p7.bundleInfo
		local Text = tostring(p7.assetId)
		
		return CryoModule.Dictionary.join(p6, {
			[Text] = CryoModule.Dictionary.join(p6[Text] or {}, (AssetInfoModule.fromBundleInfo(Text, BundleInfo)))
		})
	end
})