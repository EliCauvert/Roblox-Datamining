-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorGroupsModule = require(Parent.DataHydration.CreatorGroups)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseSignalStateFunction = SignalsReactModule.useSignalState
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceFiltersSaveLabelModule = require(BuildExperience.Flags.FFlagBuildExperienceFiltersSaveLabel)
local FFlagBuildExperiencePreviewsTabModule = require(BuildExperience.Flags.FFlagBuildExperiencePreviewsTab)
local GamesFilterModule = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local GetMyCreationsFilterStoreModule = require(BuildExperience.Stores.GetMyCreationsFilterStore)
local MatchesSearchQueryModule = require(BuildExperience.utils.matchesSearchQuery)
local UseClosableFocusRootModule = require(BuildExperience.utils.useClosableFocusRoot)
local _ = require(script.Parent.MyCreationsFilterView)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local Config = { games = "MyGames" }
local List = { "All", "MyGames", "GroupGames", "SharedGames" }

local function getGroupIcon(p1): string
	return string.format("rbxthumb://type=GroupIcon&id=%d&w=150&h=150", p1)
end

return function(Frame)
	-- upvalues: GetMyCreationsFilterStoreModule (copy), CreatorGroupsModule (copy), ReactModule (copy), UseSignalStateFunction (copy), Config (copy), List (copy), FFlagBuildExperiencePreviewsTabModule (copy), LocalizationStringsModule (copy), FFlagBuildExperienceFiltersSaveLabelModule (copy), UseLocalizationFunction (copy), UseClosableFocusRootModule (copy), FocusNavigableSurfaceIdentifierEnum (copy), GamesFilterModule (copy), MatchesSearchQueryModule (copy)
	local FilterStore = Frame.filterStore or GetMyCreationsFilterStoreModule()
	local UseFilterResult = FilterStore.useFilter()
	local CreatorGroupsStore = Frame.creatorGroupsStore or CreatorGroupsModule.getCreatorGroupsStore()
	local UseSignalStateResult = UseSignalStateFunction(ReactModule.useMemo(function()
		-- upvalues: CreatorGroupsStore (copy)
		return (CreatorGroupsStore.getAndFetchGroups("Build"))
	end, { CreatorGroupsStore }).data)
	local Groups = if UseSignalStateResult == nil then nil else UseSignalStateResult.groups
	local DefaultFilter = Config
	local List1 = List
	
	if FFlagBuildExperiencePreviewsTabModule then
		Groups = Frame.groups or Groups
		DefaultFilter = Frame.defaultFilter or DefaultFilter
		List1 = Frame.options or List1
	end
	local UseLocalizationResult = UseLocalizationFunction({
		all = LocalizationStringsModule.MY_CREATIONS_FILTER_ALL,
		allGames = LocalizationStringsModule.MY_CREATIONS_FILTER_ALL_GAMES,
		apply = if FFlagBuildExperienceFiltersSaveLabelModule then LocalizationStringsModule.MY_CREATIONS_FILTER_SAVE else LocalizationStringsModule.MY_CREATIONS_FILTER_APPLY,
		games = LocalizationStringsModule.MY_CREATIONS_FILTER_GAMES,
		groupGames = LocalizationStringsModule.MY_CREATIONS_FILTER_GROUP_GAMES,
		groups = LocalizationStringsModule.MY_CREATIONS_FILTER_GROUPS,
		myGames = LocalizationStringsModule.MY_CREATIONS_FILTER_MY_GAMES,
		reset = LocalizationStringsModule.MY_CREATIONS_FILTER_RESET,
		searchGroups = LocalizationStringsModule.MY_CREATIONS_FILTER_SEARCH_GROUPS,
		sharedGames = LocalizationStringsModule.MY_CREATIONS_FILTER_SHARED_GAMES,
		title = LocalizationStringsModule.MY_CREATIONS_FILTER_TITLE
	})
	local All = UseLocalizationResult.all
	local AllGames = UseLocalizationResult.allGames
	local GroupGames = UseLocalizationResult.groupGames
	local MyGames = UseLocalizationResult.myGames
	local SharedGames = UseLocalizationResult.sharedGames
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseFilterResult)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState("")
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), FilterStore (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy)
		UseStateResult2(FilterStore.getFilter())
		UseStateResult2_1("")
		UseStateResult2_2(true)
	end, { FilterStore })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(false)
	end, {})
	local UseClosableFocusRootModuleResult = UseClosableFocusRootModule({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isOpen = UseStateResult3,
		onClose = UseResult1
	})
	local UseResult2 = ReactModule.useCallback(function(Value)
		-- upvalues: List1 (ref), UseStateResult2 (copy)
		if table.find(List1, Value) then
			UseStateResult2(function(p1)
				-- upvalues: Value (copy)
				return {
					games = Value,
					groupId = if Value == "GroupGames" then p1.groupId else nil
				}
			end)
		end
	end, { List1 })
	local UseResult3 = ReactModule.useCallback(function(GroupId)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p1)
			-- upvalues: GroupId (copy)
			return {
				games = "GroupGames",
				groupId = if p1.groupId == GroupId then nil else GroupId
			}
		end)
	end, {})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: FilterStore (copy), UseStateResult (copy), UseStateResult2_2 (copy)
		FilterStore.setFilter(UseStateResult)
		UseStateResult2_2(false)
	end, { UseStateResult, FilterStore })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), DefaultFilter (ref), UseStateResult2_1 (copy)
		UseStateResult2(DefaultFilter)
		UseStateResult2_1("")
	end, { DefaultFilter })
	local NoGroups: boolean = Groups == nil or #Groups == 0
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagBuildExperiencePreviewsTabModule (upval), GamesFilterModule (upval), All (copy), MyGames (copy), GroupGames (copy), SharedGames (copy), List1 (ref), NoGroups (copy)
		if FFlagBuildExperiencePreviewsTabModule then
			local Map = {
				[GamesFilterModule.All] = All,
				[GamesFilterModule.MyGames] = MyGames,
				[GamesFilterModule.GroupGames] = GroupGames,
				[GamesFilterModule.SharedGames] = SharedGames
			}
			local List = {}
			
			for _, Value in List1 do
				if not NoGroups or Value ~= GamesFilterModule.GroupGames then
					table.insert(List, { value = Value, label = Map[Value] })
				end
			end
			return List
		else
			local List2 = {
				{ value = "All", label = All },
				{ value = "MyGames", label = MyGames }
			}
			
			if not NoGroups then
				table.insert(List2, { value = "GroupGames", label = GroupGames })
			end
			table.insert(List2, { value = "SharedGames", label = SharedGames })
			
			return List2
		end
	end, {
		All, GroupGames, NoGroups, MyGames, SharedGames, List1
	})
	local GroupId = UseStateResult.groupId
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Groups (ref), MatchesSearchQueryModule (upval), UseStateResult1 (copy), GroupId (copy), UseResult3 (copy)
		local List = {}
		
		if Groups == nil then
			return List
		end
		for _, Group in Groups do
			if MatchesSearchQueryModule(Group.name, UseStateResult1) then
				table.insert(List, {
					id = Group.id,
					name = Group.name,
					icon = string.format("rbxthumb://type=GroupIcon&id=%d&w=150&h=150", Group.id),
					isSelected = Group.id == GroupId,
					onActivated = function()
						-- upvalues: UseResult3 (upval), Group (copy)
						UseResult3(Group.id)
					end
				})
			end
		end
		return List
	end, { UseStateResult1, Groups, UseResult3, GroupId })
	local Name = nil
	
	if UseFilterResult.games == "GroupGames" and UseFilterResult.groupId ~= nil and Groups ~= nil then
		for _, Group in Groups do
			if Group.id == UseFilterResult.groupId then
				Name = Group.name
				break
			end
		end
	end
	return {
		LayoutOrder = Frame.LayoutOrder,
		label = if Name == nil then if UseFilterResult.games == "MyGames" then MyGames elseif UseFilterResult.games == "GroupGames" then GroupGames elseif UseFilterResult.games == "SharedGames" then SharedGames else AllGames else Name,
		onOpenSheet = UseResult,
		isSheetOpen = UseStateResult3,
		onSheetClosed = UseResult1,
		focusRootRef = UseClosableFocusRootModuleResult,
		titleText = UseLocalizationResult.title,
		gamesLegend = UseLocalizationResult.games,
		gamesOptions = UseMemoResult,
		selectedGames = UseStateResult.games,
		onGamesChanged = UseResult2,
		isGroupsVisible = UseStateResult.games == "GroupGames" and (Groups ~= nil and #Groups > 0),
		groupsLegend = UseLocalizationResult.groups,
		groupSearchText = UseStateResult1,
		groupSearchPlaceholder = UseLocalizationResult.searchGroups,
		onGroupSearchTextChanged = UseStateResult2_1,
		groups = UseMemoResult1,
		applyText = UseLocalizationResult.apply,
		resetText = UseLocalizationResult.reset,
		onApply = UseResult4,
		onReset = UseResult5,
		testId = Frame.testId
	}
end