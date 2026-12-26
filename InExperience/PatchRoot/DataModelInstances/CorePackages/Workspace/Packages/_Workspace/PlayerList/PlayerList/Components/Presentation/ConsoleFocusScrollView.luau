-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent1.React)
local CoreGuiCommonModule = require(Parent1.CoreGuiCommon)
local SignalsReactModule = require(Parent1.SignalsReact)
local FoundationModule = require(Parent1.Foundation)
local _ = require(Parent1.LeaderboardStore)
local ScrollView = FoundationModule.ScrollView
local PlayerListVisibilityStoreModule = require(Parent.Common.PlayerListVisibilityStore)
local PlayerContextualMenuStoreModule = require(Parent.Common.PlayerContextualMenuStore)
local TeamListViewModule = require(Parent.Components.Presentation.TeamListView)
local UseGamepadStickScrollFunction = CoreGuiCommonModule.Hooks.useGamepadStickScroll
local FFlagFixLeaderboardFocusErrorModule = require(Parent.Flags.FFlagFixLeaderboardFocusError)

local function isGamepad(): boolean --[[ Line: 31 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	return UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil
end

return function(p1)
	-- upvalues: ReactModule (copy), SignalsReactModule (copy), PlayerListVisibilityStoreModule (copy), PlayerContextualMenuStoreModule (copy), UserInputService (copy), UseGamepadStickScrollFunction (copy), FFlagFixLeaderboardFocusErrorModule (copy), GuiService (copy), ContextActionService (copy), TeamListViewModule (copy), ScrollView (copy), isGamepad (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseSignalStateResult = SignalsReactModule.useSignalState(PlayerListVisibilityStoreModule.getEffectiveVisible)
	local HasUseSignalStateResult = SignalsReactModule.useSignalState(PlayerContextualMenuStoreModule.getMenuData) ~= nil
	local NoHasUseSignalStateResult: boolean = UseSignalStateResult and not HasUseSignalStateResult
	local AllTeams = p1.allTeams
	local IsGamepad = if p1.isGamepadOverride == nil then isGamepad() else p1.isGamepadOverride
	local ScrollingFrameRefFunction = p1.scrollViewProps.scrollingFrameRef
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult2 (copy), ScrollingFrameRefFunction (copy)
		UseRefResult2.current = Current
		
		if typeof(ScrollingFrameRefFunction) == "function" then
			ScrollingFrameRefFunction(Current)
			
			return
		end
		if ScrollingFrameRefFunction ~= nil then
			ScrollingFrameRefFunction.current = Current
		end
	end, { UseRefResult2, ScrollingFrameRefFunction })
	UseGamepadStickScrollFunction({
		actionName = "RbxPlayerListReskinGamepadStickScroll",
		scrollingFrameRef = if FFlagFixLeaderboardFocusErrorModule then UseRefResult2 else UseRefResult1,
		enabled = NoHasUseSignalStateResult,
		contextActionServiceOverride = p1.contextActionServiceOverride,
		runServiceOverride = p1.runServiceOverride
	})
	local UseRefResult3 = ReactModule.useRef(Enum.OverrideMouseIconBehavior.None)
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef(false)
	local UseRefResult6 = ReactModule.useRef(false)
	
	local function restoreHud() --[[ Line: 95 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseRefResult6 (copy), UserInputService (upval), UseRefResult3 (copy), GuiService (upval), UseRefResult1 (copy), UseRefResult4 (copy), UseRefResult5 (copy)
		if not UseRefResult6.current then return end
		UserInputService.OverrideMouseIconBehavior = UseRefResult3.current
		UseRefResult3.current = Enum.OverrideMouseIconBehavior.None
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject and UseRefResult1.current and SelectedCoreObject:IsDescendantOf(UseRefResult1.current) then
			GuiService.SelectedCoreObject = UseRefResult4.current
		end
		UseRefResult4.current = nil
		UseRefResult6.current = false
		UseRefResult5.current = false
	end
	
	local function releaseRosterSelection() --[[ Line: 110 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: GuiService (upval), UseRefResult1 (copy), UseRefResult5 (copy)
		local SelectedCoreObject = GuiService.SelectedCoreObject
		
		if SelectedCoreObject and UseRefResult1.current and SelectedCoreObject:IsDescendantOf(UseRefResult1.current) then
			GuiService.SelectedCoreObject = nil
		end
		UseRefResult5.current = false
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), UseRefResult6 (copy), UserInputService (upval), UseRefResult3 (copy), GuiService (upval), UseRefResult1 (copy), UseRefResult4 (copy), UseRefResult5 (copy), HasUseSignalStateResult (copy), IsGamepad (copy), UseRefResult (copy), PlayerListVisibilityStoreModule (upval), PlayerContextualMenuStoreModule (upval), restoreHud (copy), releaseRosterSelection (copy)
		if UseSignalStateResult then
			if HasUseSignalStateResult then
				releaseRosterSelection()
				return function() end
			else
				if not UseRefResult5.current and IsGamepad and UseRefResult.current then
					if not UseRefResult6.current then
						UseRefResult4.current = GuiService.SelectedCoreObject
						UseRefResult3.current = UserInputService.OverrideMouseIconBehavior
						UseRefResult6.current = true
					end
					GuiService.SelectedCoreObject = UseRefResult.current
					UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
					UseRefResult5.current = true
				end
				return function()
					-- upvalues: PlayerListVisibilityStoreModule (upval), UseRefResult6 (upval), UserInputService (upval), UseRefResult3 (upval), GuiService (upval), UseRefResult1 (upval), UseRefResult4 (upval), UseRefResult5 (upval), PlayerContextualMenuStoreModule (upval), releaseRosterSelection (upval)
					if PlayerListVisibilityStoreModule.getEffectiveVisible(false) then
						if PlayerContextualMenuStoreModule.getMenuData(false) ~= nil then
							releaseRosterSelection()
						end
					else
						if not UseRefResult6.current then return end
						UserInputService.OverrideMouseIconBehavior = UseRefResult3.current
						UseRefResult3.current = Enum.OverrideMouseIconBehavior.None
						local SelectedCoreObject = GuiService.SelectedCoreObject
						
						if SelectedCoreObject and UseRefResult1.current and SelectedCoreObject:IsDescendantOf(UseRefResult1.current) then
							GuiService.SelectedCoreObject = UseRefResult4.current
						end
						UseRefResult4.current = nil
						UseRefResult6.current = false
						UseRefResult5.current = false
					end
				end
			end
		else
			restoreHud()
			return function() end
		end
	end, { UseSignalStateResult, HasUseSignalStateResult, IsGamepad })
	ReactModule.useEffect(function()
		-- upvalues: NoHasUseSignalStateResult (copy), IsGamepad (copy), UseRefResult (copy), UseRefResult5 (copy), UseRefResult6 (copy), UseRefResult4 (copy), GuiService (upval), UseRefResult3 (copy), UserInputService (upval)
		if not NoHasUseSignalStateResult or not IsGamepad or not UseRefResult.current then return end
		if UseRefResult5.current then
			GuiService.SelectedCoreObject = UseRefResult.current
			
			return
		end
		if not UseRefResult6.current then
			UseRefResult4.current = GuiService.SelectedCoreObject
			UseRefResult3.current = UserInputService.OverrideMouseIconBehavior
			UseRefResult6.current = true
		end
		GuiService.SelectedCoreObject = UseRefResult.current
		UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
		UseRefResult5.current = true
	end, { NoHasUseSignalStateResult, AllTeams, IsGamepad })
	ReactModule.useEffect(function()
		-- upvalues: NoHasUseSignalStateResult (copy), ContextActionService (upval), PlayerContextualMenuStoreModule (upval), PlayerListVisibilityStoreModule (upval)
		if NoHasUseSignalStateResult then
			ContextActionService:BindCoreAction("RbxPlayerListReskinGamepadClose", function(_, UserInputState, _)
				-- upvalues: PlayerContextualMenuStoreModule (upval), PlayerListVisibilityStoreModule (upval)
				if UserInputState == Enum.UserInputState.Begin then
					PlayerContextualMenuStoreModule.closeContextMenu()
					PlayerListVisibilityStoreModule.setVisible(false)
					
					return Enum.ContextActionResult.Sink
				else
					return Enum.ContextActionResult.Pass
				end
			end, false, Enum.KeyCode.ButtonB)
			
			return function()
				-- upvalues: ContextActionService (upval)
				ContextActionService:UnbindCoreAction("RbxPlayerListReskinGamepadClose")
			end
		else
			return function() end
		end
	end, { NoHasUseSignalStateResult })
	local LeaderboardStore = p1.leaderboardStore
	local StatColumns = p1.statColumns
	local StatWidth = p1.statWidth
	local RowHeight = p1.rowHeight
	local ColumnHeaderHeight = p1.columnHeaderHeight
	local HasNonNeutralTeams = p1.hasNonNeutralTeams
	local LocalPlayer = p1.localPlayer
	local OnActivated = p1.onActivated
	local List = {}
	
	for i, AllTeam in pairs(AllTeams) do
		if AllTeam then
			table.insert(List, i)
		end
	end
	table.sort(List, function(A, B): boolean
		-- upvalues: AllTeams (copy)
		if A == "Neutral" and B ~= "Neutral" then
			return false
		elseif B == "Neutral" and A ~= "Neutral" then
			return true
		else
			local AllTeam = AllTeams[A]
			local AllTeam1 = AllTeams[B]
			local OrderResult = if AllTeam and AllTeam.order then AllTeam.order(false) else 0
			local OrderResult1 = if AllTeam1 and AllTeam1.order then AllTeam1.order(false) else 0
			
			return if OrderResult == OrderResult1 then tostring(A) < tostring(B) else OrderResult < OrderResult1
		end
	end)
	local Flag = false
	local Elements = {}
	
	for _, Value in ipairs(List) do
		local AllTeam = AllTeams[Value]
		local HasNextEntry: boolean = AllTeam and (AllTeam.players and next(AllTeam.players.getAllData(false)) ~= nil)
		local FirstRowRefForward = nil
		
		if not Flag and HasNextEntry then
			FirstRowRefForward = UseRefResult
			Flag = true
		end
		Elements[`Team_{tostring(Value)}`] = ReactModule.createElement(TeamListViewModule, {
			teamEntry = AllTeam,
			isNeutral = Value == "Neutral",
			hasNonNeutralTeams = HasNonNeutralTeams,
			leaderboardStore = LeaderboardStore,
			statColumns = StatColumns,
			statWidth = StatWidth,
			rowHeight = RowHeight,
			columnHeaderHeight = ColumnHeaderHeight,
			onActivated = OnActivated,
			localPlayer = LocalPlayer,
			firstRowRefForward = FirstRowRefForward
		})
	end
	local Copy = table.clone(p1.scrollViewProps)
	Copy.ref = UseRefResult1
	
	if FFlagFixLeaderboardFocusErrorModule then
		Copy.scrollingFrameRef = UseResult
	end
	return ReactModule.createElement(ScrollView, Copy, Elements)
end