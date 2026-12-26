-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local GameDetailModule = require(Parent.GameDetail)
local LocalizationModule = require(Parent.Localization)
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local UseStoreFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local _ = require(Parent.DataHydration.CreatorAgentChat)
local DescriptionWithGroupIconModule = require(BuildExperience.utils.descriptionWithGroupIcon)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildExperienceUnreadDotPolishModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadServiceModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildUpdatedSearchUXForGAModule = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local GetGameDetailsNavigationModule = require(BuildExperience.utils.getGameDetailsNavigation)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local _ = require(script.Parent.PreviewsTabView)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local _ = require(script.Parent.usePreviewResults)
local OpenGameDetailsFunction = GameDetailModule.OpenGameDetails
local GetRootNavigationFunction = NavigationModule.getRootNavigation
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseNavigationFunction = NavigationModule.useNavigation

local function acknowledgePlaytestOpen(UnreadStore, UniverseId) --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceSuggestedContentRatingModule (copy)
	UnreadStore.acknowledge({
		kind = "playtest",
		trigger = "RowTap",
		event = if FFlagBuildExperienceSuggestedContentRatingModule then "launchPlaytest" else nil,
		universeId = tostring(UniverseId)
	})
end

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseStoreFunction (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildUpdatedSearchUXForGAModule (copy), ReactModule (copy), SendBuildExperienceEventModule (copy), OpenGameDetailsFunction (copy), GetGameDetailsNavigationModule (copy), GetRootNavigationFunction (copy), FFlagBuildExperienceUnreadServiceModule (copy), FFlagBuildExperienceUnreadDotPolishModule (copy), DescriptionWithGroupIconModule (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), acknowledgePlaytestOpen (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseStoreResult = UseStoreFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		loadError = LocalizationStringsModule.MY_CREATIONS_LOAD_ERROR,
		noGames = LocalizationStringsModule.MY_CREATIONS_NO_GAMES,
		noSearchResults = if FFlagBuildUpdatedSearchUXForGAModule then LocalizationStringsModule.LIBRARY_SEARCH_EMPTY else nil
	})
	local Results = p1.results
	local LoadMoreFunction = Results.loadMore
	local UseResult = ReactModule.useCallback(function(UniverseId)
		-- upvalues: SendBuildExperienceEventModule (upval), OpenGameDetailsFunction (upval), GetGameDetailsNavigationModule (upval), GetRootNavigationFunction (upval), UseNavigationResult (copy), UseStoreResult (copy)
		SendBuildExperienceEventModule("PREVIEW_CLICK", { universeId = UniverseId }, { context = "BuildPreviews" })
		OpenGameDetailsFunction(tostring(UniverseId), GetGameDetailsNavigationModule(GetRootNavigationFunction(UseNavigationResult)), { source = "BuildPreviews" })(UseStoreResult)
	end, { UseNavigationResult, UseStoreResult })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagBuildExperienceUnreadServiceModule (upval), p1 (copy), Results (copy), DescriptionWithGroupIconModule (upval), FFlagBuildExperienceUnreadDotPolishModule (upval), FFlagBuildExperienceSuggestedContentRatingModule (upval), UseResult (copy), acknowledgePlaytestOpen (upval)
		local v1 = nil
		
		if FFlagBuildExperienceUnreadServiceModule and p1.unreadEntries ~= nil then
			local T = {}
			
			for _, UnreadEntry in p1.unreadEntries do
				T[UnreadEntry.universeId] = true
			end
			v1 = T
		end
		local Buffer = table.create(#Results.items)
		
		for _, Item in Results.items do
			local HasUnseenAttention = if v1 == nil then nil else v1[tostring(Item.universeId)] == true
			table.insert(Buffer, {
				universeId = Item.universeId,
				title = Item.experienceName,
				description = if Item.isGroupGame then DescriptionWithGroupIconModule(nil, true, Item.creatorName) else Item.creatorName,
				gameIcon = Item.gameIcon,
				hasUnseenAttention = HasUnseenAttention,
				onActivated = function()
					-- upvalues: FFlagBuildExperienceUnreadDotPolishModule (upval), HasUnseenAttention (copy), p1 (upval), Item (copy), FFlagBuildExperienceSuggestedContentRatingModule (upval), UseResult (upval), acknowledgePlaytestOpen (upval)
					if FFlagBuildExperienceUnreadDotPolishModule and HasUnseenAttention == true then
						acknowledgePlaytestOpen(p1.unreadStore, Item.universeId)
					end
					UseResult(Item.universeId)
				end
			})
		end
		return Buffer
	end, {
		UseResult,
		Results.items,
		if FFlagBuildExperienceUnreadServiceModule then p1.unreadEntries or false else nil,
		if FFlagBuildExperienceUnreadDotPolishModule then p1.unreadStore else nil
	})
	local UseResult1 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: LoadMoreFunction (copy)
		local Y: number = ScrollFrame.AbsoluteCanvasSize.Y
		
		if ScrollFrame.CanvasPosition.Y <= 0 or Y <= 0 or ScrollFrame.AbsoluteWindowSize.Y <= 0 then return end
		if math.max(0, Y - ScrollFrame.AbsoluteWindowSize.Y - 250) < ScrollFrame.CanvasPosition.Y then
			LoadMoreFunction()
		end
	end, { LoadMoreFunction })
	local Refresh = Results.refresh
	
	if FFlagBuildExperienceUnreadServiceModule then
		local RefreshUnreadFunction = p1.refreshUnread
		Refresh = ReactModule.useCallback(function()
			-- upvalues: RefreshUnreadFunction (copy), Results (copy)
			if RefreshUnreadFunction ~= nil then
				RefreshUnreadFunction()
			end
			return Results.refresh()
		end, { Results.refresh, RefreshUnreadFunction or false })
	end
	return {
		rows = UseMemoResult,
		listStatus = Results.status,
		loadError = UseLocalizationResult.loadError,
		isLoadingMore = Results.isLoadingMore,
		failedLoadMore = Results.failedLoadMore,
		refresh = Refresh,
		loadMoreIfNeeded = UseResult1,
		retryLoadMore = LoadMoreFunction,
		emptyText = if FFlagBuildUpdatedSearchUXForGAModule and Results.query ~= "" then UseLocalizationResult.noSearchResults else UseLocalizationResult.noGames
	}
end