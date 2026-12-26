-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 21.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local UserInputService = game:GetService("UserInputService")
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local VersionHistoryContainerModule = require(BuildExperience.Components.VersionHistory.VersionHistoryContainer)
local FriendsOnlyShareDialogModule = require(BuildExperience.Components.ShareAudience.FriendsOnlyShareDialog)
local ExperienceShareOverlaysModule = require(BuildExperience.Components.ShareAudience.ExperienceShareOverlays)
local LeaveExperienceModule = require(BuildExperience.utils.leaveExperience)
local UseExperienceShareFlowModule = require(BuildExperience.utils.useExperienceShareFlow)
local UseSharePublishedExperienceFunction = require(BuildExperience.utils.sharePublishedExperience).useSharePublishedExperience
local UseOpenWebViewFunction = require(Parent.WebViewUtils).useOpenWebView
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local DeveloperProducts = if FFlagBuildExperienceMonetizationNativeUIModule then nil else require(Parent.UrlBuilder).UrlBuilder.fromString("create:dashboard/creations/experiences/{universeId}/monetization/developer-products")
local UseCreatorCreditMenuItemFunction = require(script.Parent.useCreatorCreditMenuItem).useCreatorCreditMenuItem
local FFlagBuildExperiencePrivateInvitesModule = require(BuildExperience.Flags.FFlagBuildExperiencePrivateInvites)
local FFlagEnableBuildAdPromotionModule = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperiencePageImpressionsModule = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local UseBuildPageImpressionModule = require(BuildExperience.Telemetry.useBuildPageImpression)
local FFlagBuildExperienceOverflowMenuTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceOverflowMenuTelemetry)
local FFlagBuildPublishSheetReturnOnBackModule = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local UseGamePermissionsModule = require(BuildExperience.useGamePermissions)
local UseGetAdCampaignEligibilityModule = require(BuildExperience.Components.Ads.useGetAdCampaignEligibility)
local AdCampaignEligibilityUtilsModule = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)
local IconButton = FoundationModule.IconButton
local Menu = FoundationModule.Menu
local StatusIndicator = FoundationModule.StatusIndicator
local View = FoundationModule.View
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local BadgeVariant = FoundationModule.Enums.BadgeVariant
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local StatusIndicatorVariant = FoundationModule.Enums.StatusIndicatorVariant
local _ = require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)
local ReleaseAnyFocusModule = require(Parent.BuildExperiencePlaytestLaunch.releaseAnyFocus)
local BuildOverflowMenuWidth = game:DefineFastInt("BuildOverflowMenuWidth", 172)

local function isItemPermitted(p1, p2) --[[ Line: 68 | Recovered 1 call inlined by the compiler ]]
	return p2 == nil or p1.requiredPermission == nil or p2[p1.requiredPermission]
end

local function getSourceText(p1, UseMemoResult) --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	return if p1.getText == nil then p1.text else p1.getText(UseMemoResult)
end

local function sendOverflowMenuEvent(Str, Target, Item)
	-- upvalues: SendBuildExperienceEventModule (copy)
	local Data = {
		isInExperience = if game.GameId == 0 then "false" else "true"
	}
	
	if Item ~= nil then
		Data.item = Item
	end
	SendBuildExperienceEventModule(Str, {
		universeId = Target.universeId,
		placeId = Target.placeId,
		conversationId = Target.sessionId
	}, Data)
end

return function(p1)
	-- upvalues: UseScaledValueFunction (copy), BuildOverflowMenuWidth (copy), UseOpenWebViewFunction (copy), ReactModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), FFlagBuildCheckGamePermissionsModule (copy), UseGamePermissionsModule (copy), UseExperienceShareFlowModule (copy), UseSharePublishedExperienceFunction (copy), FFlagEnableBuildAdPromotionModule (copy), UseGetAdCampaignEligibilityModule (copy), AdCampaignEligibilityUtilsModule (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), UseLocalizationFunction (copy), UseCreatorCreditMenuItemFunction (copy), BadgeVariant (copy), StatusIndicatorVariant (copy), UserInputService (copy), FFlagBuildExperienceOverflowMenuTelemetryModule (copy), sendOverflowMenuEvent (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), DeveloperProducts (copy), LocalizationStringsModule (copy), ReleaseAnyFocusModule (copy), FFlagBuildExperiencePrivateInvitesModule (copy), LeaveExperienceModule (copy), FFlagBuildPublishSheetReturnOnBackModule (copy), VersionHistoryContainerModule (copy), IconButton (copy), ButtonVariant (copy), InputSize (copy), Menu (copy), PopoverSide (copy), PopoverAlign (copy), View (copy), StatusIndicator (copy), ExperienceShareOverlaysModule (copy), FriendsOnlyShareDialogModule (copy), getSourceText (copy), isItemPermitted (copy)
	local UseScaledValueResult = UseScaledValueFunction(BuildOverflowMenuWidth)
	local UseOpenWebViewResult = UseOpenWebViewFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	
	if FFlagBuildExperiencePageImpressionsModule then
		UseBuildPageImpressionModule("version-history", p1.target, UseStateResult1 and p1.target.placeId ~= nil)
	end
	local UseGamePermissionsModuleResult = if FFlagBuildCheckGamePermissionsModule then UseGamePermissionsModule({
		universeId = p1.target.universeId,
		isNewGame = p1.target.isNewGameTarget
	}) else nil
	local UseExperienceShareFlowModuleResult = UseExperienceShareFlowModule(p1.target.universeId, p1.target.placeId)
	local OnShareFunction = UseExperienceShareFlowModuleResult.onShare
	local UseSharePublishedExperienceResult = UseSharePublishedExperienceFunction(p1.target.universeId)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local HasOnOpenCreatorCreditPage = p1.onOpenCreatorCreditPage ~= nil
	local IsNotUniverseIdMatch: boolean = FFlagEnableBuildAdPromotionModule and (p1.onOpenGetUsersPage ~= nil and (p1.target.universeId ~= nil and p1.target.universeId ~= 0))
	local UseGetAdCampaignEligibilityModuleResult = if FFlagEnableBuildAdPromotionModule then UseGetAdCampaignEligibilityModule(if IsNotUniverseIdMatch then p1.target.universeId else nil) else nil
	local IsUserEligible: boolean = UseGetAdCampaignEligibilityModuleResult ~= nil and UseGetAdCampaignEligibilityModuleResult.userEligible == true
	local IsIsUniversePublic: boolean = UseGetAdCampaignEligibilityModuleResult ~= nil and (UseGetAdCampaignEligibilityModuleResult.universeEligible == true and p1.isUniversePublic == true)
	local FreeCreditsRemainingResult = AdCampaignEligibilityUtilsModule.freeCreditsRemaining(UseGetAdCampaignEligibilityModuleResult)
	local HasOnOpenCreatorCreditPage1: boolean = p1.target.universeId == nil and HasOnOpenCreatorCreditPage
	local IsIsDisabled: boolean = p1.isDisabled == true or p1.target.universeId == nil and not HasOnOpenCreatorCreditPage1
	local IsHasPublishedTurn = p1.hasPublishedTurn == true
	local NoUseGamePermissionsModuleResult = FFlagBuildExperienceSuggestedContentRatingModule and (p1.hasPublishAttention == true and (not IsIsDisabled and (UseGamePermissionsModuleResult == nil or UseGamePermissionsModuleResult.canPublish and UseGamePermissionsModuleResult.canEdit)))
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), UseExperienceShareFlowModuleResult (copy), IsHasPublishedTurn (copy), IsNotUniverseIdMatch (copy), IsUserEligible (copy), IsIsUniversePublic (copy), FreeCreditsRemainingResult (copy)
		return if p1.target.universeId == nil then nil else {
			universeId = p1.target.universeId,
			placeId = p1.target.placeId,
			sessionId = p1.target.sessionId,
			shareAudience = UseExperienceShareFlowModuleResult.audience,
			isNewGameTarget = p1.target.isNewGameTarget,
			hasPublishedTurn = IsHasPublishedTurn,
			hasPublishedVersion = p1.hasPublishedVersion == true,
			canOpenGetUsers = IsNotUniverseIdMatch,
			getUsersUserEligible = IsUserEligible,
			getUsersUniverseEligible = IsIsUniversePublic,
			getUsersFreeCreditsRemaining = FreeCreditsRemainingResult
		}
	end, {
		p1.target.universeId, p1.target.placeId, p1.target.sessionId,
		UseExperienceShareFlowModuleResult.audience, p1.target.isNewGameTarget,
		IsHasPublishedTurn, p1.hasPublishedVersion, IsNotUniverseIdMatch,
		IsUserEligible, IsIsUniversePublic, FreeCreditsRemainingResult
	})
	local UseItemsResult = p1.store.useItems(UseMemoResult)
	local TrailingTexts = {}
	
	if UseMemoResult ~= nil then
		for _, Value in UseItemsResult do
			for _, Item in Value.items do
				TrailingTexts[Item.id] = getSourceText(Item, UseMemoResult)
				local TrailingText = if Item.getTrailingText == nil then nil else Item.getTrailingText(UseMemoResult)
				
				if TrailingText ~= nil then
					TrailingTexts[Item.id .. ":trailing"] = TrailingText
				end
			end
		end
	end
	local UseLocalizationResult = UseLocalizationFunction(TrailingTexts)
	local UseCreatorCreditMenuItemResult = UseCreatorCreditMenuItemFunction({ onOpenCreatorCreditPage = p1.onOpenCreatorCreditPage })
	
	local function getItemText(p2) --[[ Line: 234 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseLocalizationResult (copy)
		return UseLocalizationResult[p2.id]
	end
	
	local function getItemTrailing(p2) --[[ Line: 240 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseMemoResult (copy), UseLocalizationResult (copy), BadgeVariant (upval)
		return if p2.getTrailingText == nil then nil elseif p2.getTrailingText(UseMemoResult) == nil then nil else {
			type = "Badge",
			text = UseLocalizationResult[p2.id .. ":trailing"],
			variant = BadgeVariant.Standard
		}
	end
	
	local function buildMenuItems()
		-- upvalues: IsIsDisabled (copy), UseMemoResult (copy), UseItemsResult (copy), UseGamePermissionsModuleResult (ref), UseLocalizationResult (copy), FFlagBuildExperienceSuggestedContentRatingModule (upval), NoUseGamePermissionsModuleResult (copy), StatusIndicatorVariant (upval), BadgeVariant (upval), HasOnOpenCreatorCreditPage (copy), UseCreatorCreditMenuItemResult (copy), getItemText (copy), getItemTrailing (copy), isItemPermitted (upval)
		local List = {}
		
		if not IsIsDisabled then
			if UseMemoResult ~= nil then
				for _, Value in UseItemsResult do
					local Config = { items = {} }
					
					for _, Item in Value.items do
						local UseGamePermissionsModuleResult1 = UseGamePermissionsModuleResult
						table.insert(Config.items, {
							id = Item.id,
							text = getItemText(Item),
							icon = Item.icon,
							isDisabled = not isItemPermitted(Item, UseGamePermissionsModuleResult1) or (if Item.isDisabled == nil then nil else Item.isDisabled(UseMemoResult)),
							trailing = if FFlagBuildExperienceSuggestedContentRatingModule and NoUseGamePermissionsModuleResult and Item.id == "publish" then {
								type = "StatusIndicator",
								variant = StatusIndicatorVariant.Emphasis
							} else getItemTrailing(Item)
						})
					end
					table.insert(List, Config)
				end
			end
			if HasOnOpenCreatorCreditPage then
				table.insert(List, { items = { UseCreatorCreditMenuItemResult.item } })
			end
		end
		return List
	end
	
	local Items = buildMenuItems()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: IsIsDisabled (copy), UserInputService (upval), FFlagBuildExperienceOverflowMenuTelemetryModule (upval), UseStateResult (copy), sendOverflowMenuEvent (upval), p1 (copy), UseStateResult2 (copy)
		if IsIsDisabled then return end
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		
		if FocusedTextBox then
			FocusedTextBox:ReleaseFocus()
		end
		if FFlagBuildExperienceOverflowMenuTelemetryModule and not UseStateResult then
			sendOverflowMenuEvent("OVERFLOW_MENU_OPEN", p1.target)
		end
		UseStateResult2(function(p2): boolean
			return not p2
		end)
		
		if p1.onActivated then
			p1.onActivated()
		end
	end, {
		IsIsDisabled,
		p1.onActivated,
		if FFlagBuildExperienceOverflowMenuTelemetryModule then UseStateResult else nil,
		if FFlagBuildExperienceOverflowMenuTelemetryModule then p1.target else nil
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(Id)
		-- upvalues: UserInputService (upval), FFlagBuildExperienceOverflowMenuTelemetryModule (upval), sendOverflowMenuEvent (upval), p1 (copy), HasOnOpenCreatorCreditPage (copy), UseCreatorCreditMenuItemResult (copy), UseStateResult2 (copy), UseMemoResult (copy), UseItemsResult (copy), FFlagBuildExperienceMonetizationNativeUIModule (upval), UseOpenWebViewResult (copy), DeveloperProducts (upval), LocalizationStringsModule (upval), ReleaseAnyFocusModule (upval), UseStateResult2_1 (copy), FFlagBuildExperiencePrivateInvitesModule (upval), OnShareFunction (copy), UseSharePublishedExperienceResult (copy), UseStateResult2_2 (copy), LeaveExperienceModule (upval)
		local FocusedTextBox = UserInputService:GetFocusedTextBox()
		
		if FocusedTextBox then
			FocusedTextBox:ReleaseFocus()
		end
		if FFlagBuildExperienceOverflowMenuTelemetryModule then
			sendOverflowMenuEvent("OVERFLOW_MENU_ITEM_CLICK", p1.target, (tostring(Id)))
		end
		if HasOnOpenCreatorCreditPage and UseCreatorCreditMenuItemResult ~= nil and Id == UseCreatorCreditMenuItemResult.item.id then
			UseCreatorCreditMenuItemResult.activate()
			UseStateResult2(false)
			
			return
		end
		if UseMemoResult == nil then return end
		for _, Value in UseItemsResult do
			for _, Item in Value.items do
				if Item.id == Id then
					local OnActivatedResult = if Item.onActivated then Item.onActivated(UseMemoResult) else nil
					
					if OnActivatedResult ~= nil then
						if OnActivatedResult.type == "openPage" then
							if OnActivatedResult.page == "monetization" and not FFlagBuildExperienceMonetizationNativeUIModule then
								UseOpenWebViewResult(DeveloperProducts({ universeId = UseMemoResult.universeId }), LocalizationStringsModule.GAME_CONFIGURATION_CREATOR_HUB)
							elseif p1.onAction then
								p1.onAction(OnActivatedResult)
							end
						elseif OnActivatedResult.type == "openInvitePicker" then
							if p1.onAction then
								p1.onAction(OnActivatedResult)
							end
						elseif OnActivatedResult.type == "openInviteManagement" then
							if p1.onAction then
								p1.onAction(OnActivatedResult)
							end
						elseif OnActivatedResult.type == "openGetUsers" then
							if p1.onOpenGetUsersPage then
								p1.onOpenGetUsersPage()
							end
						elseif OnActivatedResult.type == "openVersionHistory" then
							ReleaseAnyFocusModule()
							UseStateResult2_1(true)
						elseif OnActivatedResult.type == "share" then
							if FFlagBuildExperiencePrivateInvitesModule then
								OnShareFunction()
							elseif OnActivatedResult.placeId ~= nil then
								UseSharePublishedExperienceResult(OnActivatedResult.placeId)
							end
						elseif OnActivatedResult.type == "confirmFriendsShare" then
							UseStateResult2_2(OnActivatedResult.placeId)
						elseif OnActivatedResult.type == "leaveExperience" then
							UseStateResult2(false)
							LeaveExperienceModule()
							break
						end
					end
					UseStateResult2(false)
					break
				end
			end
		end
	end, {
		UseItemsResult, UseMemoResult, UseOpenWebViewResult, p1.onAction,
		p1.onOpenGetUsersPage, OnShareFunction, UseSharePublishedExperienceResult,
		HasOnOpenCreatorCreditPage, UseCreatorCreditMenuItemResult,
		if FFlagBuildExperienceOverflowMenuTelemetryModule then p1.target else nil
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(false)
	end, {})
	local UseResult4 = if FFlagBuildPublishSheetReturnOnBackModule then ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), p1 (copy)
		UseStateResult2_1(false)
		
		if p1.onAction then
			p1.onAction({
				type = "openPage",
				page = "publish",
				onReturn = function()
					-- upvalues: UseStateResult2_1 (upval)
					UseStateResult2_1(true)
				end
			})
		end
	end, { p1.onAction }) else nil
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult3 (copy), UseStateResult2_2 (copy), UseSharePublishedExperienceResult (copy)
		UseStateResult2_2(nil)
		
		if UseStateResult3 ~= nil then
			UseSharePublishedExperienceResult(UseStateResult3)
		end
	end, { UseStateResult3, UseSharePublishedExperienceResult })
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(nil)
	end, {})
	local Element = if UseStateResult1 and p1.target.placeId ~= nil then ReactModule.createElement(VersionHistoryContainerModule, {
		isOpen = true,
		testId = "build-version-history",
		universeId = p1.target.universeId,
		placeId = p1.target.placeId,
		sessionId = p1.target.sessionId,
		onClose = UseResult3,
		onAgentRollbackStarted = UseResult3,
		onOpenPublish = if FFlagBuildPublishSheetReturnOnBackModule and p1.onAction ~= nil then UseResult4 else nil
	}) else nil
	local Element1 = ReactModule.createElement(IconButton, {
		isCircular = true,
		testId = "build-header-overflow-button",
		icon = p1.icon,
		variant = ButtonVariant.Utility,
		size = InputSize.Medium,
		isDisabled = IsIsDisabled,
		onActivated = UseResult
	})
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Menu = ReactModule.createElement(Menu, {
			isOpen = UseStateResult and not IsIsDisabled,
			items = Items,
			side = PopoverSide.Bottom,
			size = InputSize.Large,
			align = PopoverAlign.End,
			onPressedOutside = UseResult1,
			onActivated = UseResult2,
			LayoutOrder = p1.layoutOrder,
			width = UDim.new(0, UseScaledValueResult)
		}, if FFlagBuildExperienceSuggestedContentRatingModule then ReactModule.createElement(View, { tag = "auto-xy" }, {
			Button = Element1,
			PublishAttention = if NoUseGamePermissionsModuleResult then ReactModule.createElement(StatusIndicator, {
				ZIndex = 2,
				testId = "build-header-overflow-button.PublishAttention",
				variant = StatusIndicatorVariant.Emphasis,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.fromScale(1, 0)
			}) else nil
		}) else Element1),
		ShareOverlays = if FFlagBuildExperiencePrivateInvitesModule then ReactModule.createElement(ExperienceShareOverlaysModule, {
			activeDialog = UseExperienceShareFlowModuleResult.activeDialog,
			hasShareError = UseExperienceShareFlowModuleResult.hasShareError,
			onCancel = UseExperienceShareFlowModuleResult.onCancelDialog,
			onConfirmFriends = UseExperienceShareFlowModuleResult.onConfirmFriends,
			onConfirmPlaytesters = UseExperienceShareFlowModuleResult.onConfirmPlaytesters
		}) else nil,
		FriendsOnlyShareDialog = if FFlagBuildExperiencePrivateInvitesModule or UseStateResult3 == nil then nil else ReactModule.createElement(FriendsOnlyShareDialogModule, { onCancel = UseResult6, onShare = UseResult5 }),
		VersionHistory = Element
	})
end