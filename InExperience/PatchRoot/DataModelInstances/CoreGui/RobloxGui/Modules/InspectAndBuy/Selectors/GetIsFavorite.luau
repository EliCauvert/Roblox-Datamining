-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local IsDetailsItemPartOfBundleAndOffsaleModule = require(Parent.Selectors.IsDetailsItemPartOfBundleAndOffsale)
local UtilityFunctionsModule = require(Parent.UtilityFunctions)

return function(p1)
	-- upvalues: IsDetailsItemPartOfBundleAndOffsaleModule (copy), UtilityFunctionsModule (copy)
	local AssetId = p1.detailsInformation.assetId
	
	if not AssetId then
		return false
	end
	local IsDetailsItemPartOfBundleAndOffsaleModule1 = IsDetailsItemPartOfBundleAndOffsaleModule(p1)
	
	if IsDetailsItemPartOfBundleAndOffsaleModule1 == nil then
		return false
	end
	local Asset = p1.assets[AssetId]
	
	if not Asset then
		return false
	elseif IsDetailsItemPartOfBundleAndOffsaleModule1 then
		local BundleId = UtilityFunctionsModule.getBundleId(Asset)
		
		return p1.favorites.bundles[BundleId]
	else
		return p1.favorites.assets[AssetId]
	end
end