-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 13.6ms ]]

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local Parent = script.Parent.Parent
local SignalsModule = require(Parent.Signals)
local CoreScriptsRoactCommonModule = require(Parent.CoreScriptsRoactCommon)
local CreateSignalMapFunction = CoreScriptsRoactCommonModule.Utilities.createSignalMap
local SortTableByValueFunction = CoreScriptsRoactCommonModule.Utilities.sortTableByValue
local CreatePlayerStoreModule = require(script.Parent.createPlayerStore)
local CreateTeamStoreModule = require(script.Parent.createTeamStore)
local _ = require(script.Parent.LeaderboardStoreTypes)
local Module = {}
Module.__index = Module

function Module.new(_teamsService, _playersService)
	-- upvalues: Module (copy), SignalsModule (copy), CreateSignalMapFunction (copy), CreateTeamStoreModule (copy)
	local Meta = setmetatable({ _leaderboardConnections = {} }, Module)
	Meta._teamStores = {}
	Meta._playerStores = {}
	Meta._teamsService = _teamsService
	Meta._playersService = _playersService
	Meta._getServerAddOrder, Meta._setServerAddOrder = SignalsModule.createSignal({})
	Meta._serverAddOrderConnection = {}
	Meta._serverInstanceAddedConnection = nil
	Meta._serverAddOrderEffectCleanup = nil
	Meta._gameStatMetadata = {}
	Meta._topGameStatsOrder = CreateSignalMapFunction()
	Meta._topGameStatsOrderSetter = {}
	Meta._topGameStatSortOrder = {}
	Meta._gameStatsUsage = {}
	Meta._virtualTeamList = CreateSignalMapFunction()
	Meta._teamStores.Neutral = CreateTeamStoreModule("Neutral", _teamsService)
	local Neutral = Meta._teamStores.Neutral
	Meta._virtualTeamList.setData("Neutral", {
		name = Neutral.getName,
		color = Neutral.getColor,
		order = Neutral.getOrder,
		stats = Neutral.getStats,
		players = Neutral.getPlayers
	}, false)
	Meta:_connectPlayers()
	Meta:_connectTeams()
	Meta:_updateServerAddOrder()
	
	return Meta
end

function Module:destroy()
	for _, Connection in pairs(self._serverAddOrderConnection) do
		if Connection.Disconnect then
			Connection:Disconnect()
		end
	end
	self._serverAddOrderConnection = {}
	
	if self._serverAddOrderEffectCleanup then
		self._serverAddOrderEffectCleanup()
	end
	if self._serverInstanceAddedConnection then
		self._serverInstanceAddedConnection:Disconnect()
	end
	self._serverInstanceAddedConnection = nil
	
	for _, LeaderboardConnection in pairs(self._leaderboardConnections) do
		if LeaderboardConnection.Disconnect then
			LeaderboardConnection:Disconnect()
		end
	end
	self._leaderboardConnections = {}
	
	for _, TeamStore in pairs(self._teamStores) do
		TeamStore.destroy()
	end
	self._teamStores = {}
	
	for _, PlayerStore in pairs(self._playerStores) do
		PlayerStore.destroy()
	end
	self._playerStores = {}
end

function Module:getGameStatsList()
	return self._topGameStatsOrder
end

function Module:getTeamList()
	return self._virtualTeamList
end

function Module:getTeamPlayerList(p1, _)
	-- upvalues: CreateSignalMapFunction (copy)
	local TeamStore = self._teamStores[p1]
	
	if TeamStore then
		return TeamStore.getPlayers
	else
		return CreateSignalMapFunction()
	end
end

function Module:getPlayerEntry(p1, _)
	local PlayerStore = self._playerStores[p1]
	
	if PlayerStore then
		return PlayerStore.getPlayerEntry()
	else
		return nil
	end
end

function Module:_updateTeamStats(p1, p2)
	local TeamStore = self._teamStores[p1]
	
	if TeamStore then
		TeamStore.updateStat(p2, function(p3, p4, p5)
			-- upvalues: self (copy)
			local PlayerStore = self._playerStores[p3]
			
			if PlayerStore then
				return PlayerStore.getStatValue(p4, p5)
			else
				return nil
			end
		end)
	end
end

function Module:_removeTeamStats(p1, p2)
	local TeamStore = self._teamStores[p1]
	
	if TeamStore then
		TeamStore.removeStat(p2)
	end
end

function Module:_updateAllTeamStats(Name)
	for i, _ in pairs(self._teamStores) do
		self:_updateTeamStats(i, Name)
	end
end

function Module:_removeAllTeamStats(p1)
	for i, _ in pairs(self._teamStores) do
		self:_removeTeamStats(i, p1)
	end
end

function Module:_shouldSortPlayers(_, TopGameStatSortOrderEntry): boolean
	if not TopGameStatSortOrderEntry then
		return true
	elseif TopGameStatSortOrderEntry == self._topGameStatSortOrder[1] and self._gameStatMetadata[TopGameStatSortOrderEntry] and self._gameStatMetadata[TopGameStatSortOrderEntry].isNumber then
		return true
	elseif self._gameStatMetadata[TopGameStatSortOrderEntry] and self._gameStatMetadata[TopGameStatSortOrderEntry].priority == math.huge then
		return true
	elseif self._topGameStatSortOrder[1] or not self._gameStatMetadata[TopGameStatSortOrderEntry] or not self._gameStatMetadata[TopGameStatSortOrderEntry].isNumber then
		return false
	else
		return true
	end
end

function Module:_sortPlayers(Team, p2)
	-- upvalues: SortTableByValueFunction (copy)
	if not self:_shouldSortPlayers(Team, p2) then return end
	local TeamStore = self._teamStores[Team]
	
	if not TeamStore then return end
	for i, Value in ipairs((SortTableByValueFunction(TeamStore.getPlayers.getAllData(false), self:_compareStatsValue(self._topGameStatSortOrder)))) do
		local PlayerStore = self._playerStores[Value.key]
		
		if PlayerStore then
			PlayerStore.setOrder(i)
		end
	end
end

function Module._compareStatsValue(p3, Entry)
	return function(p4, p5)
		-- upvalues: Entry (copy), p3 (copy)
		local Entry1 = Entry[1]
		
		if Entry1 then
			local PlayerStore = p3._playerStores[p4.key]
			local PlayerStore1 = p3._playerStores[p5.key]
			
			if not PlayerStore then
				return false
			end
			if not PlayerStore1 then
				return true
			end
			local Data = PlayerStore.getPlayerEntry().stats.getData(Entry1, false)
			
			if Data == nil then
				return false
			end
			local Data1 = PlayerStore1.getPlayerEntry().stats.getData(Entry1, false)
			
			if Data1 == nil then
				return true
			end
			local DataResult = Data(false)
			local DataResult1 = Data1(false)
			
			if typeof(DataResult) == typeof(DataResult1) and DataResult ~= DataResult1 then
				return p3:_compareRawStatsValue(DataResult, DataResult1)
			end
		end
		return p4.key.DisplayName:lower() < p5.key.DisplayName:lower()
	end
end

function Module:_compareRawStatsValue(p3, p4): boolean
	return if p3 == nil or p4 == nil then p4 ~= nil else p4 < p3
end

local function isGameStatValidNumber(Object) --[[ Line: 303 | Recovered 1 call inlined by the compiler ]]
	return Object:IsA("NumberValue") or (Object:IsA("IntValue") or (Object:IsA("DoubleConstrainedValue") or Object:IsA("IntConstrainedValue")))
end

local function compareGameStats(p3, p4): boolean
	return p3.value.priority == nil and p4.value.priority == nil or (if p3.value.priority == nil then p4.value.priority < 0 elseif p4.value.priority == nil then p3.value.priority > 0 else p4.value.priority < p3.value.priority)
end

function Module:_updateGameStatsToShow()
	-- upvalues: SortTableByValueFunction (copy), compareGameStats (copy), SignalsModule (copy)
	local T = {}
	local SortTableByValueResult = SortTableByValueFunction(self._gameStatMetadata, compareGameStats)
	self._topGameStatSortOrder = {}
	local Count = 0
	
	for i, Value in ipairs(SortTableByValueResult) do
		if Count >= 4 then break end
		if self._gameStatMetadata[Value.key].isUsed then
			local Key = Value.key
			T[Key] = i
			
			if self._topGameStatsOrder.getData(Key, false) == nil then
				local Signal, Signal2 = SignalsModule.createSignal(i)
				self._topGameStatsOrder.setData(Key, { order = Signal }, false)
				self._topGameStatsOrderSetter[Key] = Signal2
			else
				self._topGameStatsOrderSetter[Key](i)
			end
			table.insert(self._topGameStatSortOrder, Key)
			Count += 1
		end
	end
	for i, _ in pairs(self._topGameStatsOrder.getAllData(false)) do
		if not T[i] then
			self._topGameStatsOrder.removeData(i, false)
			self._topGameStatsOrderSetter[i] = nil
		end
	end
end

function Module:_updateGameStatOrder(p3, p4)
	local GameStatMeta = self._gameStatMetadata[p3.Name]
	local p5 = p4 or 0
	
	if GameStatMeta then
		if p4 == nil then
			self._gameStatMetadata[p3.Name].hasPriority = false
		else
			self._gameStatMetadata[p3.Name].hasPriority = true
		end
	end
	if GameStatMeta.priority ~= p5 then
		self._gameStatMetadata[p3.Name].priority = p5
		self:_updateGameStatsToShow()
	end
end

function Module:_updateServerAddOrder()
	-- upvalues: RobloxReplicatedStorage (copy), SignalsModule (copy)
	local LeaderstatsOrderAttribute = {}
	LeaderstatsOrderAttribute = RobloxReplicatedStorage:GetAttribute("LeaderstatsOrder") or {}
	RobloxReplicatedStorage:GetAttributeChangedSignal("LeaderstatsOrder"):Connect(function()
		-- upvalues: LeaderstatsOrderAttribute (ref), RobloxReplicatedStorage (upval), self (copy)
		LeaderstatsOrderAttribute = RobloxReplicatedStorage:GetAttribute("LeaderstatsOrder") or {}
		self._setServerAddOrder(LeaderstatsOrderAttribute)
	end)
	local HttpService = game:GetService("HttpService")
	
	local function decodeJSON(Input)
		-- upvalues: HttpService (copy)
		return HttpService:JSONDecode(Input)
	end
	
	local function decodeAddOrder(p3)
		-- upvalues: decodeJSON (copy)
		local Success, Result = pcall(decodeJSON, p3)
		
		return Success and Result or {}
	end
	
	self._serverInstanceAddedConnection = nil
	
	local function childAdded(Child)
		-- upvalues: self (copy), LeaderstatsOrderAttribute (ref), decodeJSON (copy)
		if Child.Name ~= "LeaderstatsOrder" then return end
		if self._serverInstanceAddedConnection then
			self._serverInstanceAddedConnection:Disconnect()
		end
		local Success, Result = pcall(decodeJSON, Child.Value)
		LeaderstatsOrderAttribute = Success and Result or {}
		self._serverAddOrderConnection[Child] = Child.Changed:Connect(function(p3)
			-- upvalues: LeaderstatsOrderAttribute (upval), decodeJSON (upval), self (upval)
			local Success, Result = pcall(decodeJSON, p3)
			LeaderstatsOrderAttribute = Success and Result or {}
			self._setServerAddOrder(LeaderstatsOrderAttribute)
		end)
	end
	
	self._serverInstanceAddedConnection = RobloxReplicatedStorage.ChildAdded:Connect(childAdded)
	
	for _, Child in ipairs(RobloxReplicatedStorage:GetChildren()) do
		childAdded(Child)
	end
	self._serverAddOrderEffectCleanup = SignalsModule.createEffect(function(p3)
		-- upvalues: self (copy)
		local Flag = false
		
		for i, Value in pairs((self._getServerAddOrder(p3))) do
			if self._gameStatMetadata[i] and self._gameStatMetadata[i].hasPriority ~= true then
				self._gameStatMetadata[i].priority = Value * -1
				Flag = true
			end
		end
		if Flag then
			self:_updateGameStatsToShow()
		end
	end)
end

function Module:_updateGameStatPriority(Object)
	local v1 = nil
	local Priority = Object:FindFirstChild("Priority")
	
	if Priority and (Priority:IsA("IntValue") or Priority:IsA("NumberValue")) then
		v1 = Priority.Value
	end
	local IsPrimary = Object:FindFirstChild("IsPrimary")
	
	if IsPrimary then
		if IsPrimary:IsA("BoolValue") then
			if IsPrimary.Value then
				v1 = math.huge
			end
		else
			v1 = math.huge
		end
	end
	self:_updateGameStatOrder(Object, v1)
end

function Module:_addGameStat(p3)
	-- upvalues: isGameStatValidNumber (copy)
	if self._gameStatMetadata[p3.Name] == nil then
		self._gameStatMetadata[p3.Name] = {}
	end
	self._gameStatMetadata[p3.Name].isNumber = isGameStatValidNumber(p3)
	self:_updateGameStatPriority(p3)
	
	if not self._gameStatMetadata[p3.Name].isUsed then
		self._gameStatMetadata[p3.Name].isUsed = true
		self:_updateGameStatsToShow()
	end
	self._gameStatsUsage[p3.Name] = if self._gameStatsUsage[p3.Name] then self._gameStatsUsage[p3.Name] + 1 else 1
	self:_updateAllTeamStats(p3.Name)
end

function Module:_removeGameStat(p3)
	self._gameStatsUsage[p3.Name] = if self._gameStatsUsage[p3.Name] then self._gameStatsUsage[p3.Name] - 1 else 0
	
	if self._gameStatsUsage[p3.Name] <= 0 then
		self._gameStatsUsage[p3.Name] = nil
		self._topGameStatsOrder.removeData(p3.Name, false)
		self._topGameStatsOrderSetter[p3.Name] = nil
		self._gameStatMetadata[p3.Name] = nil
		self:_updateGameStatsToShow()
		self:_updateAllTeamStats(p3.Name)
	else
		self:_updateGameStatPriority(p3)
	end
end

function Module:_checkGameStatsExist()
	local T = {}
	
	for i, _ in self._gameStatMetadata do
		T[i] = false
	end
	for i1, _ in self._playerStores do
		local Leaderstats = i1:FindFirstChild("leaderstats")
		
		if Leaderstats then
			for ChildName, _ in T do
				if Leaderstats:FindFirstChild(ChildName) then
					T[ChildName] = true
				end
			end
		end
	end
	for i2, Value in T do
		if not Value then
			self._gameStatsUsage[i2] = nil
			self._topGameStatsOrder.removeData(i2, false)
			self._topGameStatsOrderSetter[i2] = nil
			self._gameStatMetadata[i2] = nil
			self:_updateGameStatsToShow()
			self:_updateAllTeamStats(i2)
		end
	end
end

function Module._createPlayerStore(p3, Player)
	-- upvalues: CreatePlayerStoreModule (copy)
	return CreatePlayerStoreModule(Player, function(p4)
		-- upvalues: p3 (copy)
		p3:_addGameStat(p4)
	end, function(p4)
		-- upvalues: p3 (copy)
		p3:_removeGameStat(p4)
	end, function(p4, p5)
		-- upvalues: p3 (copy)
		p3:_updateTeamStats(p4, p5)
	end, function(p4, p5)
		-- upvalues: p3 (copy)
		p3:_sortPlayers(p4, p5)
	end, function()
		-- upvalues: p3 (copy)
		p3:_checkGameStatsExist()
	end)
end

function Module:_createTeamStore(p3)
	-- upvalues: CreateTeamStoreModule (copy)
	return CreateTeamStoreModule(p3, self._teamsService)
end

function Module:_getOrCreateTeamStore(Team)
	local TeamStore = self._teamStores[Team]
	
	if not TeamStore then
		TeamStore = self:_createTeamStore(Team)
		self._teamStores[Team] = TeamStore
		
		if Team ~= "Neutral" then
			self._virtualTeamList.setData(Team, {
				name = TeamStore.getName,
				color = TeamStore.getColor,
				order = TeamStore.getOrder,
				stats = TeamStore.getStats,
				players = TeamStore.getPlayers
			}, false)
		end
	end
	return TeamStore
end

function Module:_addPlayerStore(Player: Player)
	if not self._playerStores[Player] then
		local Team = if Player.Team then Player.Team else "Neutral"
		self:_getOrCreateTeamStore(Team).addPlayer(Player)
		self._playerStores[Player] = self:_createPlayerStore(Player)
		self:_connectPlayerTeamChange(Player)
		self:_sortPlayers(Team)
	end
end

function Module:_removePlayerStore(p3)
	local PlayerStore = self._playerStores[p3]
	
	if not PlayerStore then return end
	local Team = PlayerStore.getTeam()
	local TeamStore = self._teamStores[Team]
	
	if TeamStore then
		TeamStore.removePlayer(p3)
	end
	local Text = "PlayerTeamChanged_" .. p3.Name
	local LeaderboardConnection = self._leaderboardConnections[Text]
	
	if LeaderboardConnection and LeaderboardConnection.Disconnect then
		LeaderboardConnection:Disconnect()
		self._leaderboardConnections[Text] = nil
	end
	PlayerStore.destroy()
	self._playerStores[p3] = nil
	self:_sortPlayers(Team)
end

function Module:_connectPlayerTeamChange(Player: Player)
	self._leaderboardConnections["PlayerTeamChanged_" .. Player.Name] = Player.Changed:Connect(function(p3)
		-- upvalues: self (copy), Player (copy)
		if p3 == "Team" then
			local PlayerStore = self._playerStores[Player]
			
			if not PlayerStore then return end
			local Team = PlayerStore.getTeam()
			local Team1 = if Player.Team then Player.Team else "Neutral"
			local TeamStore = self._teamStores[Team]
			
			if TeamStore then
				TeamStore.removePlayer(Player)
			end
			self:_getOrCreateTeamStore(Team1).addPlayer(Player)
			PlayerStore.setTeam(Team1)
			self:_sortPlayers(Team)
			self:_sortPlayers(Team1)
		end
	end)
end

function Module:_addTeamStore(Team)
	if not self._teamStores[Team] then
		local TeamStore = self:_createTeamStore(Team)
		self._teamStores[Team] = TeamStore
		self._virtualTeamList.setData(Team, {
			name = TeamStore.getName,
			color = TeamStore.getColor,
			order = TeamStore.getOrder,
			stats = TeamStore.getStats,
			players = TeamStore.getPlayers
		}, false)
	end
end

function Module:_removeTeamStore(Team)
	local TeamStore = self._teamStores[Team]
	
	if not TeamStore then return end
	local Neutral = self:_getOrCreateTeamStore("Neutral")
	
	for i, _ in pairs((TeamStore.getPlayers.getAllData(false))) do
		TeamStore.removePlayer(i)
		Neutral.addPlayer(i)
		local PlayerStore = self._playerStores[i]
		
		if PlayerStore then
			PlayerStore.setTeam("Neutral")
		end
	end
	TeamStore.destroy()
	self._teamStores[Team] = nil
	self._virtualTeamList.removeData(Team, false)
end

function Module:_connectTeams()
	self._leaderboardConnections.TeamAdded = self._teamsService.ChildAdded:Connect(function(Child)
		-- upvalues: self (copy)
		if Child:IsA("Team") then
			self:_addTeamStore(Child)
		end
	end)
	self._leaderboardConnections.TeamRemoved = self._teamsService.ChildRemoved:Connect(function(Child)
		-- upvalues: self (copy)
		if Child:IsA("Team") then
			self:_removeTeamStore(Child)
		end
	end)
	
	for _, Team in pairs(self._teamsService:GetTeams()) do
		self:_addTeamStore(Team)
	end
end

function Module:_connectPlayers()
	self._leaderboardConnections.PlayerAdded = self._playersService.PlayerAdded:Connect(function(Player)
		-- upvalues: self (copy)
		self:_addPlayerStore(Player)
	end)
	self._leaderboardConnections.PlayerRemoving = self._playersService.PlayerRemoving:Connect(function(Player)
		-- upvalues: self (copy)
		self:_removePlayerStore(Player)
	end)
	
	for _, Player in pairs(self._playersService:GetPlayers()) do
		self:_addPlayerStore(Player)
	end
end

return Module