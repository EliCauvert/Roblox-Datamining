-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Gifting)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local _ = require(script.Parent.AvatarItemGiftEntryPointView)
local UseAvatarItemGiftEligibilityModule = require(AvatarExperienceGifting.Hooks.useAvatarItemGiftEligibility)
local AvatarScreen = AvatarExperienceNavigationModule.Enums.AvatarScreen

return function(Frame)
	-- upvalues: UseNavigationFunction (copy), UseAvatarItemGiftEligibilityModule (copy), ReactModule (copy), AvatarScreen (copy)
	local CollectibleItemId = Frame.collectibleItemId
	local IsCircular = Frame.isCircular
	local LayoutOrder = Frame.LayoutOrder
	local UseNavigationResult = UseNavigationFunction()
	local UseAvatarItemGiftEligibilityModuleResult = UseAvatarItemGiftEligibilityModule(CollectibleItemId, Frame.eligibilityDeps)
	local AreItemsGiftable = UseAvatarItemGiftEligibilityModuleResult.areItemsGiftable
	local CanGift = UseAvatarItemGiftEligibilityModuleResult.canGift
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: CanGift (copy), CollectibleItemId (copy), UseNavigationResult (copy), AvatarScreen (upval)
		if CanGift and CollectibleItemId ~= nil and CollectibleItemId ~= "" then
			UseNavigationResult.navigate(AvatarScreen.SendGiftRecipientPicker, { collectibleItemId = CollectibleItemId })
		end
	end, { CanGift, CollectibleItemId, UseNavigationResult })
	
	return {
		isVisible = AreItemsGiftable,
		buttonProps = ReactModule.useMemo(function()
			-- upvalues: UseResult (copy), IsCircular (copy), LayoutOrder (copy)
			return {
				onActivated = UseResult,
				isCircular = IsCircular,
				LayoutOrder = LayoutOrder
			}
		end, { UseResult, IsCircular, LayoutOrder })
	}
end