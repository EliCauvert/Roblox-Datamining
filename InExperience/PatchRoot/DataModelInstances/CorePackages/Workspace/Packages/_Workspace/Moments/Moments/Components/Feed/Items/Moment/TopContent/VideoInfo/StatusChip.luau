-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local ReactModule = require(Parent.React)
local BuilderIconsModule = require(Parent.BuilderIcons)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local Badge = FoundationModule.Badge
local Chip = FoundationModule.Chip
local View = FoundationModule.View
local BadgeShape = FoundationModule.Enums.BadgeShape
local BadgeSize = FoundationModule.Enums.BadgeSize
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local MomentContextModule = require(script.Parent.Parent.Parent.MomentContext)
local Config = {
	partnerContent = "Feature.Moments.Label.RobloxPartnerContent"
}

local function noop() end

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), MomentContextModule (copy), ReactModule (copy), View (copy), Chip (copy), ChipSize (copy), ChipVariant (copy), BuilderIconsModule (copy), noop (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), Badge (copy), BadgeVariant (copy), BadgeSize (copy), BadgeShape (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local Data = MomentContextModule.useMoment().store.getData(false)
	
	if Data.kind == "ad" then
		return ReactModule.createElement(View, {
			tag = "row align-x-left auto-xy",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Chip = ReactModule.createElement(Chip, {
				text = "Ad",
				size = ChipSize.Small,
				variant = ChipVariant.Standard,
				trailing = {
					iconName = BuilderIconsModule.Icon.CircleI,
					onActivated = noop
				},
				onActivated = noop
			})
		})
	elseif Data.kind == "experience" and Data.isOfficialContent then
		return nil
	elseif if FFlagMomentsRenderAvatarPostsInFeed then Data.kind == "experience" and Data.isSponsored else Data.isSponsored == true then
		local PartnerContent = UseLocalizationResult.partnerContent
		
		return ReactModule.createElement(View, {
			tag = "row align-x-left auto-xy",
			LayoutOrder = Frame.LayoutOrder
		}, {
			Badge = ReactModule.createElement(Badge, {
				text = if PartnerContent == nil or PartnerContent == "" then "Roblox Partner Content" else PartnerContent,
				variant = BadgeVariant.Neutral,
				size = BadgeSize.Small,
				shape = BadgeShape.Box
			})
		})
	else
		return nil
	end
end)