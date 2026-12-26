-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local TodoListModule = require(script.Parent.TodoList)
local MatchesSearchQueryModule = require(BuildExperience.utils.matchesSearchQuery)
local Chip = FoundationModule.Chip
local Menu = FoundationModule.Menu
local SearchInput = FoundationModule.SearchInput
local View = FoundationModule.View
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local SubagentTaskStatus = CreatorAgentChatModule.SubagentTaskStatus
local BuildAgentDetailsStatusMenuWidth = game:DefineFastInt("BuildAgentDetailsStatusMenuWidth", 172)

local function getStatusFilterText(List, Status)
	for _, Value in List do
		if Value.status == Status then
			return Value.text
		end
	end
	return Status or "All"
end

local function taskMatchesSearch(p1, SearchQuery) --[[ Line: 59 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: MatchesSearchQueryModule (copy)
	return MatchesSearchQueryModule(p1.text, SearchQuery) or MatchesSearchQueryModule(p1.description, SearchQuery)
end

local function taskMatchesStatus(p1, Status): boolean --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	return Status == nil or p1.status == Status
end

local function shouldIncludeTask(p1, p2)
	-- upvalues: MatchesSearchQueryModule (copy), taskMatchesSearch (copy)
	local SearchQuery = p2.searchQuery
	local TaskMatchesSearchResult = taskMatchesSearch(p1, SearchQuery)
	
	if TaskMatchesSearchResult then
		local Status = p2.status
		
		if Status == nil then
			return true
		end
		TaskMatchesSearchResult = p1.status == Status
	end
	return TaskMatchesSearchResult
end

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), UseScaledValueFunction (copy), BuildAgentDetailsStatusMenuWidth (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), SubagentTaskStatus (copy), MatchesSearchQueryModule (copy), View (copy), SearchInput (copy), Menu (copy), PopoverAlign (copy), PopoverSide (copy), InputSize (copy), Chip (copy), IconName (copy), ChipVariant (copy), ChipSize (copy), TodoListModule (copy), taskMatchesSearch (copy), taskMatchesStatus (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState("")
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseScaledValueResult = UseScaledValueFunction(BuildAgentDetailsStatusMenuWidth)
	local UseLocalizationResult = UseLocalizationFunction({
		all = LocalizationStringsModule.SUBAGENT_STATUS_ALL,
		deleted = LocalizationStringsModule.SUBAGENT_STATUS_DELETED,
		done = LocalizationStringsModule.SUBAGENT_STATUS_DONE,
		error = LocalizationStringsModule.SUBAGENT_STATUS_ERROR,
		inProgress = LocalizationStringsModule.SUBAGENT_STATUS_IN_PROGRESS,
		pending = LocalizationStringsModule.SUBAGENT_STATUS_PENDING,
		searchTasks = LocalizationStringsModule.SUBAGENT_STATUS_SEARCH_TASKS,
		version = LocalizationStringsModule.SUBAGENT_STATUS_VERSION
	})
	local SearchTasks = UseLocalizationResult.searchTasks
	local _ = UseLocalizationResult.version
	local List = {
		{
			id = "All",
			status = nil,
			text = UseLocalizationResult.all
		},
		{
			id = SubagentTaskStatus.InProgress,
			status = SubagentTaskStatus.InProgress,
			text = UseLocalizationResult.inProgress
		},
		{
			id = SubagentTaskStatus.Done,
			status = SubagentTaskStatus.Done,
			text = UseLocalizationResult.done
		},
		{
			id = SubagentTaskStatus.Pending,
			status = SubagentTaskStatus.Pending,
			text = UseLocalizationResult.pending
		},
		{
			id = SubagentTaskStatus.Error,
			status = SubagentTaskStatus.Error,
			text = UseLocalizationResult.error
		},
		{
			id = SubagentTaskStatus.Deleted,
			status = SubagentTaskStatus.Deleted,
			text = UseLocalizationResult.deleted
		}
	}
	local Data = { searchQuery = UseStateResult, status = UseStateResult1 }
	local Items = {}
	
	for i, Task in Frame.group.tasks do
		local SearchQuery = Data.searchQuery
		local TaskMatchesSearchResult = taskMatchesSearch(Task, SearchQuery)
		
		if TaskMatchesSearchResult then
			local Status = Data.status
			TaskMatchesSearchResult = taskMatchesStatus(Task, Status)
		end
		if TaskMatchesSearchResult then
			table.insert(Items, {
				title = Task.text,
				description = Task.description,
				status = Task.status,
				testId = `{Frame.testId or "build-agent-details-list"}-item-{i}`
			})
		end
	end
	local function buildStatusMenuItems()
		-- upvalues: List (copy), UseStateResult1 (copy)
		local List1 = {}
		
		for _, Value in List do
			table.insert(List1, {
				isDisabled = false,
				id = Value.id,
				text = Value.text,
				isChecked = UseStateResult1 == Value.status
			})
		end
		return List1
	end
	
	local Items1 = buildStatusMenuItems()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(function(p1): boolean
			return not p1
		end)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(false)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2_1 (copy), UseStateResult2_2 (copy)
		UseStateResult2_1(if p1 == "All" then nil else p1)
		UseStateResult2_2(false)
	end, {})
	local CreateElementFunction4 = ReactModule.createElement
	local Data1 = {
		tag = "col gap-xxlarge size-full-0 auto-y padding-y-small",
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId or "build-agent-details-list"
	}
	local T = {}
	local CreateElementFunction3 = ReactModule.createElement
	local Config = {
		LayoutOrder = 1,
		tag = "col gap-small size-full-0 auto-y"
	}
	local Data11 = {
		Search = ReactModule.createElement(SearchInput, {
			LayoutOrder = 1,
			text = UseStateResult,
			placeholder = SearchTasks,
			onChanged = UseStateResult2,
			width = UDim.new(1, 0),
			testId = `{Frame.testId or "build-agent-details-list"}-search-input`
		})
	}
	local CreateElementFunction2 = ReactModule.createElement
	local Config1 = {
		LayoutOrder = 2,
		tag = "row align-y-center gap-small size-full-0 auto-y"
	}
	local Config2 = { VersionChip = nil }
	local CreateElementFunction1 = ReactModule.createElement
	local Data2 = {
		LayoutOrder = 2,
		align = PopoverAlign.Start,
		isOpen = UseStateResult3,
		items = Items1,
		onActivated = UseResult2,
		onPressedOutside = UseResult1,
		side = PopoverSide.Bottom,
		size = InputSize.Medium,
		width = UDim.new(0, UseScaledValueResult)
	}
	local T1 = {}
	local CreateElementFunction = ReactModule.createElement
	local Config3 = { LayoutOrder = 1 }
	local Text = nil
	
	for _, Value in List do
		if Value.status == UseStateResult1 then
			Text = Value.text
			Config3.text = Text
			Config3.trailing = IconName.ChevronLargeDown
			Config3.variant = ChipVariant.Standard
			Config3.size = ChipSize.Medium
			Config3.onActivated = UseResult
			Config3.testId = `{Frame.testId or "build-agent-details-list"}-status-filter-chip`
			T1.StatusChip = CreateElementFunction(Chip, Config3)
			Config2.StatusMenu = CreateElementFunction1(Menu, Data2, T1)
			Data11.Chips = CreateElementFunction2(View, Config1, Config2)
			T.Filters = CreateElementFunction3(View, Config, Data11)
			T.List = ReactModule.createElement(TodoListModule, { layoutOrder = 2, items = Items })
			
			return CreateElementFunction4(View, Data1, T)
		end
	end
	Text = UseStateResult1 or "All"
	Config3.text = Text
	Config3.trailing = IconName.ChevronLargeDown
	Config3.variant = ChipVariant.Standard
	Config3.size = ChipSize.Medium
	Config3.onActivated = UseResult
	Config3.testId = `{Frame.testId or "build-agent-details-list"}-status-filter-chip`
	T1.StatusChip = CreateElementFunction(Chip, Config3)
	Config2.StatusMenu = CreateElementFunction1(Menu, Data2, T1)
	Data11.Chips = CreateElementFunction2(View, Config1, Config2)
	T.Filters = CreateElementFunction3(View, Config, Data11)
	T.List = ReactModule.createElement(TodoListModule, { layoutOrder = 2, items = Items })
	
	return CreateElementFunction4(View, Data1, T)
end)