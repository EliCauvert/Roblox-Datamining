local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local PublishBottomSheetContainerModule = require(script.Parent.PublishBottomSheetContainer)
local VersionHistoryContainerModule = require(BuildExperience.Components.VersionHistory.VersionHistoryContainer)
local GameInfoUtilsModule = require(BuildExperience.utils.GameInfoUtils)
local FFlagBuildExperiencePageImpressionsModule = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local FFlagBuildPublishSheetDismissOnPublishModule = require(BuildExperience.Flags.FFlagBuildPublishSheetDismissOnPublish)
local FFlagBuildPublishSheetReturnOnBackModule = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local UsePublishConfirmationModule = if FFlagBuildPublishSheetDismissOnPublishModule then require(script.Parent.usePublishConfirmation) else nil
local UseBuildPageImpressionModule = require(BuildExperience.Telemetry.useBuildPageImpression)
local Screens = require(BuildExperience.Components.BuildPillMenu.BuildOverflowMenuScreens).Screens

local function _(p1, p2)
	-- upvalues: GameInfoUtilsModule (copy)
	return if p1.placeId == nil then if GameInfoUtilsModule.isGameInfoReady(p2) then tonumber(p2.rootPlaceId) else nil else p1.placeId
end

return function(p1)
	-- upvalues: ReactModule (copy), GameInfoUtilsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), FFlagBuildPublishSheetReturnOnBackModule (copy), Screens (copy), FFlagBuildPublishSheetDismissOnPublishModule (copy), UsePublishConfirmationModule (copy), PublishBottomSheetContainerModule (copy), VersionHistoryContainerModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local NavigateToSubPageFunction = p1.navigateToSubPage
	local OnCloseFunction = p1.onClose
	local Target = p1.target
	local UseGameInfoResult = GameInfoUtilsModule.useGameInfo(Target.universeId)
	local Number = if Target.placeId == nil then if GameInfoUtilsModule.isGameInfoReady(UseGameInfoResult) then tonumber(UseGameInfoResult.rootPlaceId) else nil else Target.placeId
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Target (copy), Number (copy)
		return {
			universeId = Target.universeId,
			placeId = Number,
			sessionId = Target.sessionId,
			experienceName = Target.experienceName,
			gameIcon = Target.gameIcon,
			isNewGameTarget = Target.isNewGameTarget
		}
	end, {
		Target.universeId, Number, Target.sessionId, Target.experienceName,
		Target.gameIcon, Target.isNewGameTarget
	})
	
	if FFlagBuildExperiencePageImpressionsModule then
		UseBuildPageImpressionModule("publish", UseMemoResult, p1.isOpen)
		UseBuildPageImpressionModule("version-history", UseMemoResult, UseStateResult and Number ~= nil)
	end
	local IsTitleDescriptionReady = GameInfoUtilsModule.isTitleDescriptionReady(UseGameInfoResult)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: IsTitleDescriptionReady (copy), FFlagBuildPublishSheetReturnOnBackModule (upval), OnCloseFunction (copy), NavigateToSubPageFunction (copy), Screens (upval), UseMemoResult (copy)
		if not IsTitleDescriptionReady then return end
		if not FFlagBuildPublishSheetReturnOnBackModule then
			OnCloseFunction()
		end
		NavigateToSubPageFunction(Screens.BuildTitleDescription, UseMemoResult)
	end, {
		OnCloseFunction,
		NavigateToSubPageFunction,
		IsTitleDescriptionReady,
		UseMemoResult
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildPublishSheetReturnOnBackModule (upval), OnCloseFunction (copy), NavigateToSubPageFunction (copy), Screens (upval), UseMemoResult (copy)
		if not FFlagBuildPublishSheetReturnOnBackModule then
			OnCloseFunction()
		end
		NavigateToSubPageFunction(Screens.BuildMediaSelection, UseMemoResult)
	end, {
		OnCloseFunction,
		NavigateToSubPageFunction,
		UseMemoResult
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: Number (copy), FFlagBuildPublishSheetReturnOnBackModule (upval), OnCloseFunction (copy), NavigateToSubPageFunction (copy), Screens (upval), UseMemoResult (copy)
		if Number == nil then return end
		if not FFlagBuildPublishSheetReturnOnBackModule then
			OnCloseFunction()
		end
		NavigateToSubPageFunction(Screens.BuildVersionTitleDescription, UseMemoResult)
	end, {
		OnCloseFunction,
		NavigateToSubPageFunction,
		Number,
		UseMemoResult
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: Number (copy), FFlagBuildPublishSheetReturnOnBackModule (upval), OnCloseFunction (copy), UseStateResult2 (copy)
		if Number == nil then return end
		if not FFlagBuildPublishSheetReturnOnBackModule then
			OnCloseFunction()
		end
		UseStateResult2(true)
	end, { OnCloseFunction, Number })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local NoUseStateResult = if FFlagBuildPublishSheetReturnOnBackModule then p1.isOpen and (not p1.isCovered and not UseStateResult) else p1.isOpen
	local UsePublishConfirmationModuleResult = if FFlagBuildPublishSheetDismissOnPublishModule then UsePublishConfirmationModule({
		target = UseMemoResult,
		isOpen = p1.isOpen,
		onClose = OnCloseFunction
	}) else nil
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		PublishSheet = if if FFlagBuildPublishSheetDismissOnPublishModule then NoUseStateResult or UsePublishConfirmationModuleResult ~= nil and (UsePublishConfirmationModuleResult.isDismissed and (not p1.isCovered and not UseStateResult)) else NoUseStateResult then ReactModule.createElement(PublishBottomSheetContainerModule, {
			isOpen = not FFlagBuildPublishSheetDismissOnPublishModule or p1.isOpen,
			target = UseMemoResult,
			gameInfo = UseGameInfoResult,
			onClose = OnCloseFunction,
			onOpenTitleDescriptionPage = UseResult,
			onOpenMediaSelectionPage = UseResult1,
			onOpenVersionTitleDescriptionPage = UseResult2,
			onOpenVersionHistory = UseResult3,
			showPreviewButton = p1.showPreviewButton,
			onPublished = if FFlagBuildPublishSheetDismissOnPublishModule and UsePublishConfirmationModuleResult ~= nil then UsePublishConfirmationModuleResult.onPublished else nil
		}) else nil,
		VersionHistory = if UseStateResult and Number ~= nil then ReactModule.createElement(VersionHistoryContainerModule, {
			isOpen = true,
			testId = "build-publish-version-history",
			universeId = Target.universeId,
			placeId = Number,
			sessionId = Target.sessionId,
			onClose = UseResult4,
			onOpenPublish = if FFlagBuildPublishSheetReturnOnBackModule then UseResult4 else nil
		}) else nil,
		PublishConfirmation = if FFlagBuildPublishSheetDismissOnPublishModule and UsePublishConfirmationModuleResult ~= nil then UsePublishConfirmationModuleResult.element else nil
	})
end