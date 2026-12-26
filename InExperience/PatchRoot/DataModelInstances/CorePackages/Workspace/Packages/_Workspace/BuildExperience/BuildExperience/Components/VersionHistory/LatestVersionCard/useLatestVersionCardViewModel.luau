-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydrationModule = require(Parent.DataHydration)
local LocalizationModule = require(Parent.Localization)
local NavigationModule = require(Parent.Navigation)
local PlaceVersionHistoryModule = require(Parent.DataHydration.PlaceVersionHistory)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local LaunchPlaytestWithLoadingStateModule = require(Parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local GetPlaytestLoadingStoreModule = require(Parent.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local VersionHistoryUtilsModule = require(script.Parent.Parent.VersionHistoryUtils)
local _ = require(script.Parent.LatestVersionCardView)
local _ = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceClickEventIdsModule = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local FFlagBuildPublishSheetReturnOnBackModule = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local DataStatus = DataHydrationModule.DataStatus
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseNavigationFunction = NavigationModule.useNavigation

return function(p1)
	-- upvalues: PlaceVersionHistoryModule (copy), ReactModule (copy), SignalsReactModule (copy), GetPlaytestLoadingStoreModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseNavigationFunction (copy), SendBuildExperienceEventModule (copy), FFlagBuildExperienceClickEventIdsModule (copy), LaunchPlaytestWithLoadingStateModule (copy), FFlagBuildPublishSheetReturnOnBackModule (copy), VersionHistoryUtilsModule (copy), DataStatus (copy), FFlagBuildCheckGamePermissionsModule (copy)
	local PlaceVersionHistoryStore = PlaceVersionHistoryModule.getPlaceVersionHistoryStore()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PlaceVersionHistoryStore (copy), p1 (copy)
		return PlaceVersionHistoryStore.getLiveVersion(p1.placeId)
	end, { p1.placeId, PlaceVersionHistoryStore })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMemoResult.status)
	ReactModule.useEffect(function()
		-- upvalues: PlaceVersionHistoryStore (copy), p1 (copy)
		PlaceVersionHistoryStore.fetchLiveVersion(p1.placeId)
	end, { p1.placeId, PlaceVersionHistoryStore })
	local UseSignalStateResult2 = SignalsReactModule.useSignalState((ReactModule.useCallback(function(p2)
		-- upvalues: GetPlaytestLoadingStoreModule (upval), p1 (copy)
		return GetPlaytestLoadingStoreModule(p2).getIsPlaytestLoadingForPlaceId(p1.placeId)(p2)
	end, { p1.placeId })))
	local UseLocalizationResult = UseLocalizationFunction({
		playtest = LocalizationStringsModule.BUILD_MENU_PLAYTEST,
		publish = LocalizationStringsModule.BUILD_MENU_PUBLISH
	})
	local UseNavigationResult = UseNavigationFunction()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: SendBuildExperienceEventModule (upval), p1 (copy), FFlagBuildExperienceClickEventIdsModule (upval), LaunchPlaytestWithLoadingStateModule (upval)
		SendBuildExperienceEventModule("PLAYTEST_CLICK", {
			universeId = p1.universeId,
			placeId = p1.placeId,
			conversationId = if FFlagBuildExperienceClickEventIdsModule then p1.sessionId else nil
		}, { context = "LatestVersionCard" })
		LaunchPlaytestWithLoadingStateModule(p1.placeId, "LatestVersionCard", true)
	end, { p1.placeId, p1.universeId, p1.sessionId })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildPublishSheetReturnOnBackModule (upval), p1 (copy), SendBuildExperienceEventModule (upval), FFlagBuildExperienceClickEventIdsModule (upval), UseNavigationResult (copy)
		if FFlagBuildPublishSheetReturnOnBackModule and p1.onOpenPublish ~= nil then
			SendBuildExperienceEventModule("PUBLISH_CLICK", {
				universeId = p1.universeId,
				placeId = p1.placeId,
				conversationId = if FFlagBuildExperienceClickEventIdsModule then p1.sessionId else nil
			}, { context = "LatestVersionCard" })
			p1.onOpenPublish()
			
			return
		end
		if UseNavigationResult == nil then return end
		SendBuildExperienceEventModule("PUBLISH_CLICK", {
			universeId = p1.universeId,
			placeId = p1.placeId,
			conversationId = if FFlagBuildExperienceClickEventIdsModule then p1.sessionId else nil
		}, { context = "LatestVersionCard" })
		
		if p1.onClose then
			p1.onClose()
		end
		UseNavigationResult.navigate("BuildPublish", {
			target = UseNavigationResult.getParam("target") or { universeId = p1.universeId, placeId = p1.placeId }
		})
	end, {
		p1.placeId, p1.universeId, p1.sessionId, p1.onClose, UseNavigationResult,
		if FFlagBuildPublishSheetReturnOnBackModule then p1.onOpenPublish else nil
	})
	local Entry = p1.entry
	
	if Entry == nil then
		return nil
	else
		local PlaceVersion = if UseSignalStateResult then UseSignalStateResult.placeVersion else nil
		local VersionNumber = if PlaceVersion then VersionHistoryUtilsModule.getVersionNumber(PlaceVersion) else nil
		local IsUseSignalStateResultMatch = UseSignalStateResult1 == DataStatus.NotReady
		local NoFFlagBuildCheckGamePermissionsModule = not FFlagBuildCheckGamePermissionsModule or p1.permissions.canEdit
		local NoFFlagBuildCheckGamePermissionsModule1 = not FFlagBuildCheckGamePermissionsModule or p1.permissions.canPublish
		
		return {
			versionLabel = Entry.versionLabel,
			title = Entry.title,
			description = Entry.description,
			playtestText = UseLocalizationResult.playtest,
			publishText = UseLocalizationResult.publish,
			isPlaytestDisabled = UseSignalStateResult2 or not NoFFlagBuildCheckGamePermissionsModule,
			isPublishDisabled = IsUseSignalStateResultMatch or (VersionNumber == Entry.versionNumber or not NoFFlagBuildCheckGamePermissionsModule1),
			onPlaytestActivated = UseResult,
			onPublishActivated = UseResult1,
			layoutOrder = p1.layoutOrder,
			testId = p1.testId
		}
	end
end