-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local HttpService = game:GetService("HttpService")
local ReactModule = require(Parent.React)
local UseEffectFunction = ReactModule.useEffect
local AppBloxModule = require(Parent.AppBlox)
local FoundationModule = require(Parent.Foundation)
local UseCallbackFunction = ReactModule.useCallback
local CryoModule = require(Parent.Cryo)
local _ = require(SocialUpsell.Types)
local ConstantsModule = require(SocialUpsell.Constants)
local _ = require(SocialUpsell.Enum.SocialUpsellType)
local IsCompactUpsellBannerModule = require(SocialUpsell.Utils.isCompactUpsellBanner)
local GetUpsellSignalStoreModule = require(SocialUpsell.SignalStores.getUpsellSignalStore)
local SocialUpsellAnalyticsModule = require(SocialUpsell.Analytics.SocialUpsellAnalytics)
local UpsellComponentModule = require(SocialUpsell.Analytics.Enum.UpsellComponent)
local EventTypes = require(Parent.SocialLuaAnalytics).Analytics.Enums.EventTypes
local FFlagAgeBasedUXHomepageVerificationBannerGreyButton = require(Parent.SharedFlags).FFlagAgeBasedUXHomepageVerificationBannerGreyButton
local UpsellButtonAction = ConstantsModule.UPSELL_BUTTON_ACTION
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local Banner = AppBloxModule.Banner
local Flags = { isContained = true }

local function getButtonVariant(p1, p2)
	-- upvalues: FFlagAgeBasedUXHomepageVerificationBannerGreyButton (copy), IsCompactUpsellBannerModule (copy), UpsellButtonAction (copy), ButtonVariant (copy)
	if FFlagAgeBasedUXHomepageVerificationBannerGreyButton and p1.variantOverride then
		return p1.variantOverride
	end
	local IsCompactUpsellBannerModule1 = IsCompactUpsellBannerModule(p2)
	
	if p1.action then
		if p1.action == UpsellButtonAction.Primary then
			return if IsCompactUpsellBannerModule1 then ButtonVariant.SoftEmphasis else ButtonVariant.Emphasis
		elseif p1.action == UpsellButtonAction.Secondary then
			return ButtonVariant.Utility
		end
	end
	return nil
end

local function getBannerPropsFromConfig(BannerPropsFromConfig, p1)
	-- upvalues: FFlagAgeBasedUXHomepageVerificationBannerGreyButton (copy), IsCompactUpsellBannerModule (copy), UpsellButtonAction (copy), ButtonVariant (copy), ConstantsModule (copy), FoundationModule (copy)
	local Badges = {}
	local Buttons = {}
	
	if BannerPropsFromConfig.buttons then
		for _, Button in BannerPropsFromConfig.buttons do
			local Data = { text = Button.text }
			local SoftEmphasis = nil
			
			if FFlagAgeBasedUXHomepageVerificationBannerGreyButton and Button.variantOverride then
				SoftEmphasis = Button.variantOverride
			else
				local IsCompactUpsellBannerModule1 = IsCompactUpsellBannerModule(BannerPropsFromConfig)
				SoftEmphasis = if Button.action then if Button.action == UpsellButtonAction.Primary then if IsCompactUpsellBannerModule1 then ButtonVariant.SoftEmphasis else ButtonVariant.Emphasis elseif Button.action == UpsellButtonAction.Secondary then ButtonVariant.Utility else nil else nil
			end
			Data.variant = SoftEmphasis
			Data.onActivated = p1[Button.action]
			table.insert(Buttons, Data)
		end
	end
	if BannerPropsFromConfig.labelItems then
		for _, LabelItem in BannerPropsFromConfig.labelItems do
			if LabelItem.type == ConstantsModule.UPSELL_LABEL_ITEM_TYPE_COUNTDOWN then
				table.insert(Badges, {
					text = LabelItem.text,
					icon = {
						variant = FoundationModule.Enums.IconVariant.Filled,
						position = FoundationModule.Enums.IconPosition.Left,
						name = FoundationModule.Enums.IconName.Clock
					},
					variant = FoundationModule.Enums.BadgeVariant.Neutral
				})
			end
		end
	end
	return {
		title = BannerPropsFromConfig.title,
		body = BannerPropsFromConfig.body,
		badges = Badges,
		buttons = Buttons,
		onDismiss = if BannerPropsFromConfig.isDismissable then p1[UpsellButtonAction.Dismiss] else nil,
		image = BannerPropsFromConfig.image,
		icon = if BannerPropsFromConfig.image then nil else BannerPropsFromConfig.icon
	}
end

return function(p2)
	-- upvalues: CryoModule (copy), Flags (copy), ReactModule (copy), HttpService (copy), GetUpsellSignalStoreModule (copy), SocialUpsellAnalyticsModule (copy), UpsellComponentModule (copy), UseEffectFunction (copy), EventTypes (copy), UseCallbackFunction (copy), UpsellButtonAction (copy), getBannerPropsFromConfig (copy), Banner (copy)
	local UnionResult = CryoModule.Dictionary.union(Flags, p2)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UnionResult (copy), HttpService (upval)
		return UnionResult.impressionId or HttpService:GenerateGUID(false)
	end, { UnionResult.impressionId, UnionResult.config.type })
	local UseRefResult = ReactModule.useRef(nil)
	local UpsellSignalStoreModule = GetUpsellSignalStoreModule()
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SocialUpsellAnalyticsModule (upval), UnionResult (copy), UpsellComponentModule (upval)
		return SocialUpsellAnalyticsModule.evaluateUpsellStage(UnionResult.upsellEntrySurface, UpsellComponentModule.Banner, UnionResult.upsellEntryComponent)
	end, {
		UnionResult.upsellEntrySurface,
		UnionResult.upsellEntryComponent
	})
	UseEffectFunction(function()
		-- upvalues: UseMemoResult (copy), UseRefResult (copy), SocialUpsellAnalyticsModule (upval), EventTypes (upval), UnionResult (copy), UseMemoResult1 (copy), UpsellComponentModule (upval)
		if UseMemoResult and UseRefResult.current ~= UseMemoResult then
			SocialUpsellAnalyticsModule.logUpsellEvent(EventTypes.SocialUpsellShown, {
				upsellPurpose = UnionResult.config.type,
				upsellEntrySurface = UnionResult.upsellEntrySurface,
				upsellStage = UseMemoResult1,
				upsellImpressionId = UseMemoResult,
				upsellComponent = UpsellComponentModule.Banner,
				conversationId = UnionResult.conversationId,
				upsellEntryComponent = UnionResult.upsellEntryComponent
			})
			UseRefResult.current = UseMemoResult
		end
	end, {
		UnionResult.config.type,
		UnionResult.upsellEntrySurface,
		UseMemoResult1,
		UseMemoResult,
		UnionResult.upsellEntryComponent
	})
	UseEffectFunction(function()
		-- upvalues: UnionResult (copy), UpsellSignalStoreModule (copy)
		local Type = UnionResult.config.type
		local UpsellEntrySurface = UnionResult.upsellEntrySurface
		UpsellSignalStoreModule.setUpsellBannerData(Type, UpsellEntrySurface, UnionResult.config)
		
		return function()
			-- upvalues: UpsellSignalStoreModule (upval), Type (copy), UpsellEntrySurface (copy)
			UpsellSignalStoreModule.setUpsellBannerData(Type, UpsellEntrySurface, nil)
		end
	end, {
		UnionResult.upsellEntrySurface,
		UnionResult.config,
		UpsellSignalStoreModule
	})
	local UseCallbackResult = UseCallbackFunction(function(Callback, Btn)
		-- upvalues: SocialUpsellAnalyticsModule (upval), EventTypes (upval), UnionResult (copy), UseMemoResult1 (copy), UseMemoResult (copy), UpsellComponentModule (upval)
		return function()
			-- upvalues: SocialUpsellAnalyticsModule (upval), EventTypes (upval), UnionResult (upval), UseMemoResult1 (upval), UseMemoResult (upval), UpsellComponentModule (upval), Btn (copy), Callback (copy)
			SocialUpsellAnalyticsModule.logUpsellEvent(EventTypes.SocialUpsellButtonClick, {
				upsellPurpose = UnionResult.config.type,
				upsellEntrySurface = UnionResult.upsellEntrySurface,
				upsellStage = UseMemoResult1,
				upsellImpressionId = UseMemoResult,
				upsellComponent = UpsellComponentModule.Banner,
				btn = Btn,
				conversationId = UnionResult.conversationId,
				upsellEntryComponent = UnionResult.upsellEntryComponent
			})
			Callback(UseMemoResult)
		end
	end, {
		UnionResult.upsellEntrySurface,
		UnionResult.config.type,
		UseMemoResult1,
		UseMemoResult,
		UnionResult.upsellEntryComponent
	})
	local UseCallbackResult1 = UseCallbackFunction(UseCallbackResult(UnionResult.onPrimaryAction, UpsellButtonAction.Primary), { UseCallbackResult, UnionResult.onPrimaryAction })
	local UseCallbackResult2 = UseCallbackFunction(UseCallbackResult(UnionResult.onSecondaryAction, UpsellButtonAction.Secondary), { UseCallbackResult, UnionResult.onSecondaryAction })
	local UseCallbackResult3 = UseCallbackFunction(UseCallbackResult(UnionResult.onDismiss, "Dismiss"), { UseCallbackResult, UnionResult.onDismiss })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: getBannerPropsFromConfig (upval), UnionResult (copy), UpsellButtonAction (upval), UseCallbackResult1 (copy), UseCallbackResult2 (copy), UseCallbackResult3 (copy)
		return (getBannerPropsFromConfig(UnionResult.config, {
			[UpsellButtonAction.Primary] = UseCallbackResult1,
			[UpsellButtonAction.Secondary] = UseCallbackResult2,
			[UpsellButtonAction.Dismiss] = UseCallbackResult3
		}))
	end, {
		UnionResult.config,
		UseCallbackResult1,
		UseCallbackResult2,
		UseCallbackResult3
	})
	
	return ReactModule.createElement(Banner, CryoModule.Dictionary.join(UseMemoResult2, { isContained = UnionResult.isContained }))
end