-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local SignalsModule = require(Parent1.Signals)
local SignalsReactModule = require(Parent1.SignalsReact)
local UseTokensFunction = require(Parent1.Foundation).Hooks.useTokens
local _ = require(Parent1.LeaderboardStore)
local StatCellModule = require(Parent.Components.Presentation.StatCell)
local LeaderboardRowShellModule = require(Parent.Components.Presentation.LeaderboardRowShell)
local PeopleCellModule = require(Parent.Components.Presentation.PeopleCell)
local ResolveDisplayNameModule = require(Parent.Common.resolveDisplayName)
local ConstantsModule = require(Parent.Common.Constants)
local _ = require(Parent.Common.computeStatColumns)
local FFlagPlayerListContrastingTeamTextModule = require(Parent.Flags.FFlagPlayerListContrastingTeamText)
local TeamLayoutMultiplier = ConstantsModule.TEAM_LAYOUT_MULTIPLIER
local Signal = SignalsModule.createSignal({})
local Flags = { Selectable = true }

local function buildEntryViewElement(p1, p2, LayoutOrder, OnActivated, RowRef, Selection, p3)
	-- upvalues: ReactModule (copy), PeopleCellModule (copy), ResolveDisplayNameModule (copy), StatCellModule (copy), FFlagPlayerListContrastingTeamTextModule (copy), LeaderboardRowShellModule (copy)
	local RowHeight = p1.rowHeight
	local StatColumns = p1.statColumns or {}
	local Data = {
		PeopleCell = ReactModule.createElement(PeopleCellModule, {
			layoutOrder = 1,
			truncate = true,
			displayName = ResolveDisplayNameModule(p1.player),
			player = p1.player
		})
	}
	
	for i, StatColumn in ipairs(StatColumns) do
		Data[`Stat_{StatColumn.name}`] = ReactModule.createElement(StatCellModule, {
			statName = StatColumn.name,
			playerStat = if p2 then p2.stats.getData(StatColumn.name, false) else nil,
			statWidth = p1.statWidth,
			rowHeight = RowHeight,
			layoutOrder = i + 1,
			fontStyle = if FFlagPlayerListContrastingTeamTextModule then p3.Typography.BodySmall else nil,
			textStyle = if FFlagPlayerListContrastingTeamTextModule then p3.Color.Content.Default else nil
		})
	end
	return ReactModule.createElement(LeaderboardRowShellModule, {
		showDivider = true,
		rowHeight = RowHeight,
		layoutOrder = LayoutOrder,
		isHighlighted = p1.isCurrentUser == true,
		onActivated = OnActivated,
		rowRef = RowRef,
		selection = Selection
	}, Data)
end

local function useEntryViewCore(p4)
	-- upvalues: ReactModule (copy), SignalsReactModule (copy), Signal (copy), SignalsModule (copy), TeamLayoutMultiplier (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p4 (copy), UseRefResult (copy)
		if p4.onActivated then
			p4.onActivated(p4.player, if UseRefResult.current then UseRefResult.current.AbsolutePosition else nil, UseRefResult.current)
		end
	end, { p4.player, p4.onActivated })
	local PlayerEntry = p4.leaderboardStore.getPlayerEntry(p4.player, false)
	SignalsReactModule.useSignalState(if PlayerEntry then PlayerEntry.stats.getAllData else Signal)
	
	return UseRefResult, PlayerEntry, SignalsReactModule.useSignalBinding((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), PlayerEntry (copy), p4 (copy), TeamLayoutMultiplier (upval)
		return SignalsModule.createComputed(function(p5)
			-- upvalues: PlayerEntry (upval), p4 (upval), TeamLayoutMultiplier (upval)
			return if PlayerEntry and p4.teamOrder ~= nil then p4.teamOrder * TeamLayoutMultiplier + PlayerEntry.order(p5) else p4.layoutOrder or 0
		end)
	end, { PlayerEntry, p4.teamOrder, p4.layoutOrder }))), UseResult
end

return ReactModule.memo(function(p4)
	-- upvalues: useEntryViewCore (copy), FFlagPlayerListContrastingTeamTextModule (copy), UseTokensFunction (copy), ReactModule (copy), buildEntryViewElement (copy), Flags (copy)
	local UseEntryViewCoreResult, UseEntryViewCoreResult2, UseEntryViewCoreResult3, UseEntryViewCoreResult4 = useEntryViewCore(p4)
	local UseTokensResult = if FFlagPlayerListContrastingTeamTextModule then UseTokensFunction() else nil
	local RowRefForwardFunction = p4.rowRefForward
	
	return buildEntryViewElement(p4, UseEntryViewCoreResult2, UseEntryViewCoreResult3, UseEntryViewCoreResult4, ReactModule.useCallback(function(Current)
		-- upvalues: UseEntryViewCoreResult (copy), RowRefForwardFunction (copy)
		UseEntryViewCoreResult.current = Current
		
		if RowRefForwardFunction then
			if typeof(RowRefForwardFunction) == "function" then
				RowRefForwardFunction(Current)
				
				return
			end
			RowRefForwardFunction.current = Current
		end
	end, { UseEntryViewCoreResult, RowRefForwardFunction }), Flags, UseTokensResult)
end)