local CorePackages = game:GetService("CorePackages")
local ReactModule = require(CorePackages.Packages.React)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local LeaderboardStoreModule = require(CorePackages.Workspace.Packages.LeaderboardStore)
local _ = require(CorePackages.Workspace.Packages.PlayerIconInfoStore)
local UseLeaderboardStoreFunction = PlayerListModule.Hooks.useLeaderboardStore
local TeamListViewModule = require(script.Parent.Parent.Parent.Components.PresentationCommon.TeamListView)
local FFlagAddNewPlayerListMobileFocusNav = PlayerListModule.Flags.FFlagAddNewPlayerListMobileFocusNav

return ReactModule.memo(RoactRoduxModule.connect(function(p1)
	return {
		isSmallTouchDevice = p1.displayOptions.isSmallTouchDevice,
		isDirectionalPreferred = p1.displayOptions.isTenFootInterface,
		playerIconInfo = p1.playerIconInfo,
		playerRelationship = p1.playerRelationship
	}
end)(function(p1)
	-- upvalues: UseLeaderboardStoreFunction (copy), SignalsReactModule (copy), ReactModule (copy), LeaderboardStoreModule (copy), FFlagAddNewPlayerListMobileFocusNav (copy), TeamListViewModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseLeaderboardStoreFunction().getTeamList().getCount)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(p1.teamData.players.getCount)
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(p1.teamData.order)
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: p1 (copy), LeaderboardStoreModule (upval), UseSignalStateResult (copy), UseSignalStateResult1 (copy)
		if p1.teamData.name(false) == LeaderboardStoreModule.SpecialNeutralTeamName then
			if UseSignalStateResult == 1 then
				return false
			elseif UseSignalStateResult1 == 0 then
				return false
			end
		end
		return true
	end, {
		UseSignalStateResult,
		UseSignalStateResult1,
		p1.teamData.name
	})
	local v1 = nil
	local v2 = nil
	
	if FFlagAddNewPlayerListMobileFocusNav then
		v1, v14 = ReactModule.useMemo(function()
			-- upvalues: p1 (copy)
			if p1.registerTeamInstance and p1.teamId then
				local RegisterTeamInstanceResult = p1.registerTeamInstance(p1.teamId, p1.teamData.order)
				
				return RegisterTeamInstanceResult.registerPlayerInstance, RegisterTeamInstanceResult.unregisterPlayerInstance
			else
				return nil, nil
			end
		end, { p1.registerTeamInstance, p1.teamId, p1.teamData })
	end
	if FFlagAddNewPlayerListMobileFocusNav then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy)
			return function()
				-- upvalues: p1 (upval)
				if p1.unregisterTeamInstance and p1.teamId then
					p1.unregisterTeamInstance(p1.teamId)
				end
			end
		end, { p1.unregisterTeamInstance, p1.teamId })
	end
	return ReactModule.createElement(TeamListViewModule, {
		layoutOrder = UseSignalBindingResult,
		showTeamEntry = UseMemoResult,
		teamPlayersCount = UseSignalStateResult1,
		entrySizeX = p1.entrySizeX,
		teamData = p1.teamData,
		playerIconInfos = p1.playerIconInfos,
		playerRelationships = p1.playerRelationships,
		setDropDownPlayerDimensionY = p1.setDropDownPlayerDimensionY,
		prevFocusedEntry = p1.prevFocusedEntry,
		destroyedFocusedPlayerId = p1.destroyedFocusedPlayerId,
		registerPlayerInstance = if FFlagAddNewPlayerListMobileFocusNav then v1 else nil,
		unregisterPlayerInstance = if FFlagAddNewPlayerListMobileFocusNav then v2 else nil,
		setSelectedPlayerId = if FFlagAddNewPlayerListMobileFocusNav then p1.setSelectedPlayerId else nil,
		isSmallTouchDevice = p1.isSmallTouchDevice,
		isDirectionalPreferred = p1.isDirectionalPreferred
	})
end))