-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local GetDeepValueFunction = require(Parent.SocialCommon).Utils.getDeepValue
local CreateCommonSocialUpsellBannerConfigModule = require(script.Parent.createCommonSocialUpsellBannerConfig)
local _ = require(SocialUpsell.Types)
local ConstantsModule = require(SocialUpsell.Constants)
local SocialUpsellTypeModule = require(SocialUpsell.Enum.SocialUpsellType)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagAgeBasedUXHomepageVerificationBannerLockIcon = SharedFlagsModule.FFlagAgeBasedUXHomepageVerificationBannerLockIcon
local FFlagAgeBasedUXHomepageVerificationBannerGreyButton = SharedFlagsModule.FFlagAgeBasedUXHomepageVerificationBannerGreyButton
local Data = {
	OpenFaeUpsell = ConstantsModule.UPSELL_BUTTON_ACTION.Primary,
	OpenFaeViewDetails = ConstantsModule.UPSELL_BUTTON_ACTION.Secondary,
	Dismiss = ConstantsModule.UPSELL_BUTTON_ACTION.Dismiss
}
local Data1 = { Fae = SocialUpsellTypeModule.FacialAgeEstimation }

local function getButtonAction(p1) --[[ Line: 69 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Data (copy)
	return if p1.action and p1.action.type then Data[p1.action.type] else nil
end

return function(p1, p2)
	-- upvalues: Data1 (copy), SocialUpsellTypeModule (copy), ConstantsModule (copy), Data (copy), FFlagAgeBasedUXHomepageVerificationBannerGreyButton (copy), CreateCommonSocialUpsellBannerConfigModule (copy), GetDeepValueFunction (copy), FFlagAgeBasedUXHomepageVerificationBannerLockIcon (copy), getButtonAction (copy)
	local Entry = Data1[p1.upsellCardType] or SocialUpsellTypeModule.Unknown
	local UpsellCardV2Config = p1.upsellCardV2Config
	local LabelItems = {}
	local Buttons = {}
	
	if UpsellCardV2Config.label_items then
		for _, LabelItem in UpsellCardV2Config.label_items do
			if LabelItem.type == "Countdown" and LabelItem.metadata and LabelItem.metadata.countdown_text then
				table.insert(LabelItems, {
					type = ConstantsModule.UPSELL_LABEL_ITEM_TYPE_COUNTDOWN,
					text = LabelItem.metadata.countdown_text
				})
			end
		end
	end
	if UpsellCardV2Config.buttons then
		for _, Button in UpsellCardV2Config.buttons do
			local ButtonAction = getButtonAction(Button)
			
			if ButtonAction then
				table.insert(Buttons, {
					text = Button.text,
					action = ButtonAction,
					variantOverride = if FFlagAgeBasedUXHomepageVerificationBannerGreyButton and p2 and ButtonAction == ConstantsModule.UPSELL_BUTTON_ACTION.Primary then p2.primaryButtonVariantOverride else nil
				})
			end
		end
	end
	return CreateCommonSocialUpsellBannerConfigModule({
		type = Entry,
		title = GetDeepValueFunction(UpsellCardV2Config, "header.text"),
		body = GetDeepValueFunction(UpsellCardV2Config, "body.text"),
		image = GetDeepValueFunction(UpsellCardV2Config, "image"),
		isDismissable = GetDeepValueFunction(UpsellCardV2Config, "dismissable"),
		labelItems = LabelItems,
		buttons = Buttons,
		icon = if FFlagAgeBasedUXHomepageVerificationBannerLockIcon and p2 then p2.iconOverride else nil
	})
end