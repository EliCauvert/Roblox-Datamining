-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local CollectionItemSize = require(CollectionViews.CollectionViewTypes).CollectionItemSize
local UseCollectionLayoutParamsModule = require(CollectionViews.useCollectionLayoutParams)
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local DiscoveryTypesModule = require(Parent.DiscoveryTypes)
local AppCompositionModule = require(Parent.AppComposition)
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local GameCarouselSideCompactPadding = DiscoveryTypesModule.Constants.GAME_CAROUSEL_SIDE_COMPACT_PADDING
local GameCarouselSideWidePadding = DiscoveryTypesModule.Constants.GAME_CAROUSEL_SIDE_WIDE_PADDING

return function(p1, p2)
	-- upvalues: AppCompositionModule (copy), FFlagLuaAppCompositionAlways (copy), UseSelectorFunction (copy), UseAppPolicyFunction (copy), FormFactor (copy), GameCarouselSideCompactPadding (copy), GameCarouselSideWidePadding (copy), UseCollectionLayoutParamsModule (copy), CollectionItemSize (copy)
	local Margin = AppCompositionModule.useCompositionLayout().margin
	
	if FFlagLuaAppCompositionAlways then
		return Margin
	else
		local UseSelectorResult = UseSelectorFunction(function(p3)
			return p3.FormFactor
		end)
		local Data = if UseAppPolicyFunction(function(p3)
			return p3.useGridPageLayout()
		end) then nil else {
			sideMargin = if UseSelectorResult == FormFactor.COMPACT then GameCarouselSideCompactPadding else GameCarouselSideWidePadding
		}
		local UseCollectionLayoutParamsModuleResult = UseCollectionLayoutParamsModule(CollectionItemSize.Small, p1, false, Data)
		
		return if p2 then Margin else UseCollectionLayoutParamsModuleResult.sideMargin
	end
end