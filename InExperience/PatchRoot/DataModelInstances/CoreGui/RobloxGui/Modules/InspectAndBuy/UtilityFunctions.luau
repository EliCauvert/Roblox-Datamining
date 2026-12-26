-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script.Parent
local ConstantsModule = require(Parent.Constants)
local GetFFlagIBEnableCollectiblesSystemSupportModule = require(Parent.Flags.GetFFlagIBEnableCollectiblesSystemSupport)
local Module = {
	getBundleId = function(p1)
		return if p1.parentBundleId == nil then nil else p1.parentBundleId
	end,
	isCollectibles = function(p1): boolean
		-- upvalues: ConstantsModule (copy)
		return p1 and (p1.productType and p1.productType == ConstantsModule.ProductType.CollectibleItem)
	end,
	hasLimitedQuantity = function(p1)
		-- upvalues: GetFFlagIBEnableCollectiblesSystemSupportModule (copy)
		if p1 then
			local IsLimited = p1.isLimited
			local IsLimitedUnique = if GetFFlagIBEnableCollectiblesSystemSupportModule() then p1.isLimitedUnique else nil
			local CollectibleIsLimited = p1.collectibleIsLimited
			
			return IsLimited or (IsLimitedUnique or CollectibleIsLimited)
		else
			return nil
		end
	end,
	isLimited1Point0 = function(p1)
		return if p1 then p1.isLimited or p1.isLimitedUnique else nil
	end,
	isLimited1Point0_LimitedUnique = function(p1)
		return if p1 then p1.isLimitedUnique else nil
	end,
	isLimited2Point0_Or_LimitedCollectible = function(p1)
		return if p1 then p1.collectibleIsLimited else nil
	end
}

function Module.isUnlimitedCollectibleAsset(Asset, p1): boolean?
	-- upvalues: Module (copy), ConstantsModule (copy)
	if Asset and p1 then
		local IsProductTypeMatch = p1.productType == ConstantsModule.ProductType.CollectibleItem
		local IsAssetMatch = Asset == ConstantsModule.ItemType.Asset
		
		return not Module.hasLimitedQuantity(p1) and (IsProductTypeMatch and IsAssetMatch)
	else
		return nil
	end
end

function Module.isLimitedBundle(Bundle, p1): boolean?
	-- upvalues: ConstantsModule (copy)
	if Bundle and p1 then
		local IsBundleMatch = Bundle == ConstantsModule.ItemType.Bundle
		
		return p1.collectibleIsLimited and IsBundleMatch
	else
		return nil
	end
end

function Module.isUnlimitedCollectibleBundle(Bundle, p1): boolean?
	-- upvalues: ConstantsModule (copy)
	if Bundle and p1 then
		local IsProductTypeMatch = p1.productType == ConstantsModule.ProductType.CollectibleItem
		local IsBundleMatch = Bundle == ConstantsModule.ItemType.Bundle
		
		return not p1.collectibleIsLimited and (IsProductTypeMatch and IsBundleMatch)
	else
		return nil
	end
end

function Module.isLimitedCollectible(p1): boolean?
	-- upvalues: Module (copy), ConstantsModule (copy)
	if p1 then
		local IsProductTypeMatch = p1.productType == ConstantsModule.ProductType.CollectibleItem
		
		return Module.hasLimitedQuantity(p1) and IsProductTypeMatch
	else
		return nil
	end
end

return Module