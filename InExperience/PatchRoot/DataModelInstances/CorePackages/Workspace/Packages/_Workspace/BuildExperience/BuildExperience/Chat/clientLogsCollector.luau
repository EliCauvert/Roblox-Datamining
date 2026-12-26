-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local LogService = game:GetService("LogService")
local MemStorageService = game:GetService("MemStorageService")
local Players = game:GetService("Players")
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceAskForLogsSeverityRetentionModule = require(BuildExperience.Flags.FFlagBuildExperienceAskForLogsSeverityRetention)
local StudioClientLogsTool = CreatorAgentChatModule.StudioClientLogsTool
game:DefineFastInt("MyStatsExperienceAskForLogsMaxEntries", 100)

local function getDefaultMaxEntriesPerSource(): number --[[ Line: 44 | Recovered 6 calls inlined by the compiler ]]
	return (math.max(0, game:GetFastInt("MyStatsExperienceAskForLogsMaxEntries")))
end

local Map = {
	[Enum.MessageType.MessageOutput.Value] = "Output",
	[Enum.MessageType.MessageInfo.Value] = "Information",
	[Enum.MessageType.MessageWarning.Value] = "Warning",
	[Enum.MessageType.MessageError.Value] = "Error"
}
local Map1 = {
	[Enum.MessageType.MessageOutput.Value] = 0,
	[Enum.MessageType.MessageInfo.Value] = 1,
	[Enum.MessageType.MessageWarning.Value] = 2,
	[Enum.MessageType.MessageError.Value] = 3
}

local function getMessageTypeValue(p1) --[[ Line: 64 | Recovered 3 calls inlined by the compiler ]]
	return if typeof(p1) == "EnumItem" then p1.Value elseif typeof(p1) == "number" then p1 else nil
end

local function getMessageTypeLabel(p1) --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map (copy), getMessageTypeValue (copy)
	local MessageTypeValue = getMessageTypeValue(p1)
	
	return if MessageTypeValue == nil then if typeof(p1) == "EnumItem" then p1.Name elseif typeof(p1) == "string" and p1 ~= "" then p1 else nil else Map[MessageTypeValue] or tostring(MessageTypeValue)
end

local function encodeContext(Input)
	-- upvalues: HttpService (copy)
	if typeof(Input) == "table" and next(Input) ~= nil then
		return HttpService:JSONEncode(Input)
	else
		return nil
	end
end

local function getSeverityRank(p1) --[[ Line: 96 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Map1 (copy)
	local MessageTypeValue = p1.messageTypeValue
	
	return if MessageTypeValue == nil then 0 else Map1[MessageTypeValue] or 0
end

local function trimToCapBySeverity(Entry, p1)
	-- upvalues: Map1 (copy), getSeverityRank (copy)
	while p1 < #Entry do
		local Index = 1
		local SeverityRank = getSeverityRank(Entry[1])
		for i = 2, #Entry do
			local SeverityRank1 = getSeverityRank(Entry[i])
			
			if SeverityRank1 < SeverityRank then
				SeverityRank = SeverityRank1
				Index = i
			end
		end
		table.remove(Entry, Index)
	end
end

local function selectRetainedBySeverity(List, p2: number)
	-- upvalues: Map1 (copy), getSeverityRank (copy)
	local List1 = {}
	
	if p2 <= 0 then
		return List1
	end
	local CountList = #List
	
	if CountList <= p2 then
		table.move(List, 1, CountList, 1, List1)
		
		return List1
	end
	local T = {}
	
	for _, Value in List do
		local SeverityRank = getSeverityRank(Value)
		T[SeverityRank] = (T[SeverityRank] or 0) + 1
	end
	local A = 0
	local B: number = p2
	
	for i = 3, 0, -1 do
		local Entry = T[i] or 0
		
		if Entry < B then
			B -= Entry
			continue
		else
			A = i
			break
		end
	end
	local C = (T[A] or 0) - B
	
	for _, Value1 in List do
		local SeverityRank = getSeverityRank(Value1)
		
		if A < SeverityRank then
			table.insert(List1, Value1)
		elseif SeverityRank == A then
			if C > 0 then
				C -= 1
			else
				table.insert(List1, Value1)
			end
		end
	end
	return List1
end

local function pushCapped(List, p3, MaxEntriesPerSource: number) --[[ Line: 173 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceAskForLogsSeverityRetentionModule (copy), trimToCapBySeverity (copy)
	if MaxEntriesPerSource <= 0 then return end
	table.insert(List, p3)
	
	if MaxEntriesPerSource < #List then
		if FFlagBuildExperienceAskForLogsSeverityRetentionModule then
			trimToCapBySeverity(List, MaxEntriesPerSource)
			
			return
		end
		table.remove(List, 1)
	end
end

local function toLogEntry(Message, MessageType, Timestamp, Context)
	-- upvalues: Map (copy), HttpService (copy), getMessageTypeValue (copy), getMessageTypeLabel (copy)
	return {
		message = if typeof(Message) == "string" then Message else tostring(Message or ""),
		messageType = getMessageTypeLabel(MessageType),
		messageTypeValue = getMessageTypeValue(MessageType),
		timestamp = if typeof(Timestamp) == "number" then Timestamp else nil,
		contextJson = if typeof(Context) == "table" and next(Context) ~= nil then HttpService:JSONEncode(Context) else nil
	}
end

local List = {}
local ServerMessageOutConnection = nil
local ServerContextOutConnection = nil
local Flag = false
local DefaultMaxEntriesPerSource: number = getDefaultMaxEntriesPerSource()
local MessageOutConnection = nil
local PlayerRemovingConnection = nil
local Count = 0
local Flag1 = false
local Callback1 = nil
local Callback = nil

local function collectClientLogs(LogService1, MaxEntriesPerSource)
	-- upvalues: LogService (copy), toLogEntry (copy), FFlagBuildExperienceAskForLogsSeverityRetentionModule (copy), trimToCapBySeverity (copy), pushCapped (copy), getDefaultMaxEntriesPerSource (copy)
	local MaxEntriesPerSource1 = MaxEntriesPerSource or getDefaultMaxEntriesPerSource()
	local T = {}
	
	for _, LogEntry in (LogService1 or LogService):GetLogHistory() do
		if typeof(LogEntry) == "table" then
			local LogEntry1 = toLogEntry(LogEntry.message, LogEntry.messageType, LogEntry.timestamp, LogEntry.context)
			pushCapped(T, LogEntry1, MaxEntriesPerSource1)
		end
	end
	return T
end

local function trimServerLogs(MaxEntriesPerSource)
	-- upvalues: FFlagBuildExperienceAskForLogsSeverityRetentionModule (copy), trimToCapBySeverity (copy), List (ref)
	if FFlagBuildExperienceAskForLogsSeverityRetentionModule then
		trimToCapBySeverity(List, MaxEntriesPerSource)
		
		return
	end
	while MaxEntriesPerSource < #List do
		table.remove(List, 1)
	end
end

local function startServerLogCollection(p3): boolean
	-- upvalues: Flag (ref), LogService (copy), DefaultMaxEntriesPerSource (ref), trimServerLogs (copy), ServerMessageOutConnection (ref), List (ref), toLogEntry (copy), FFlagBuildExperienceAskForLogsSeverityRetentionModule (copy), trimToCapBySeverity (copy), Callback1 (ref), ServerContextOutConnection (ref), Callback (ref), getDefaultMaxEntriesPerSource (copy), pushCapped (copy)
	local p4 = p3 or {}
	
	if (p4.dataModel or game).GameId == 0 then
		return false
	end
	if Flag then
		return true
	end
	local LogService1 = p4.logService or LogService
	DefaultMaxEntriesPerSource = p4.maxEntriesPerSource or getDefaultMaxEntriesPerSource()
	trimServerLogs(DefaultMaxEntriesPerSource)
	ServerMessageOutConnection = LogService1.ServerMessageOut:Connect(function(Message, MessageType, Timestamp, p5)
		-- upvalues: List (upval), toLogEntry (upval), DefaultMaxEntriesPerSource (upval), FFlagBuildExperienceAskForLogsSeverityRetentionModule (upval), trimToCapBySeverity (upval), Callback1 (upval), pushCapped (upval)
		local List1 = List
		local LogEntry = toLogEntry(Message, MessageType, Timestamp, p5)
		local MaxEntriesPerSource: number = DefaultMaxEntriesPerSource
		pushCapped(List1, LogEntry, MaxEntriesPerSource)
		if Callback1 ~= nil then
			Callback1()
		end
	end)
	ServerContextOutConnection = LogService1.ServerContextOut:Connect(function(ContextData)
		-- upvalues: List (upval), toLogEntry (upval), DefaultMaxEntriesPerSource (upval), FFlagBuildExperienceAskForLogsSeverityRetentionModule (upval), trimToCapBySeverity (upval), Callback1 (upval), pushCapped (upval)
		if typeof(ContextData) ~= "table" or ContextData._structuredContext == nil then return end
		local List1 = List
		local LogEntry = toLogEntry(ContextData._message, ContextData._messageType, ContextData._timestamp, ContextData._structuredContext)
		local MaxEntriesPerSource: number = DefaultMaxEntriesPerSource
		pushCapped(List1, LogEntry, MaxEntriesPerSource)
		if Callback1 ~= nil then
			Callback1()
		end
	end)
	LogService1:RequestServerOutput()
	Flag = true
	
	if Callback ~= nil then
		Callback(p4)
	end
	return true
end

local function getCollectedServerLogs(MaxEntriesPerSource)
	-- upvalues: FFlagBuildExperienceAskForLogsSeverityRetentionModule (copy), selectRetainedBySeverity (copy), List (ref), getDefaultMaxEntriesPerSource (copy)
	local MaxEntriesPerSource1 = MaxEntriesPerSource or getDefaultMaxEntriesPerSource()
	
	if FFlagBuildExperienceAskForLogsSeverityRetentionModule then
		return (selectRetainedBySeverity(List, MaxEntriesPerSource1))
	end
	local List1 = {}
	
	for i = math.max(1, #List - MaxEntriesPerSource1 + 1), #List do
		table.insert(List1, List[i])
	end
	return List1
end

local function getLogSnapshotKey(GameId): string --[[ Line: 321 | Recovered 2 calls inlined by the compiler ]]
	return `BuildExperiencePlaytestLogs:{GameId}`
end

local function writeLogSnapshot(p3, p4, p5)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONEncode, HttpService, p5)
	
	if Success and typeof(Result) == "string" then
		pcall(p3.SetItem, p3, p4, Result)
	end
end

Callback = function(p3)
	-- upvalues: LogService (copy), MemStorageService (copy), Players (copy), Count (ref), Flag1 (ref), collectClientLogs (copy), getCollectedServerLogs (copy), HttpService (copy), Callback1 (ref), MessageOutConnection (ref), PlayerRemovingConnection (ref), getDefaultMaxEntriesPerSource (copy), getLogSnapshotKey (copy)
	local DataModel = p3.dataModel or game
	local GameId = DataModel.GameId
	local PlaceId = DataModel.PlaceId
	local PlaceVersion = DataModel.PlaceVersion
	
	if typeof(GameId) == "number" and GameId ~= 0 and typeof(PlaceId) == "number" and typeof(PlaceVersion) == "number" then
		local LogService1 = p3.logService or LogService
		local MemStorageService1 = p3.memStorageService or MemStorageService
		local PlayersService = p3.playersService or Players
		local MaxEntriesPerSource = p3.maxEntriesPerSource or getDefaultMaxEntriesPerSource()
		local LogSnapshotKey: string = getLogSnapshotKey(GameId)
		Count += 1
		local Count1: number = Count
		Flag1 = false
		pcall(MemStorageService1.SetItem, MemStorageService1, LogSnapshotKey, "")
		
		local function persistNow()
			-- upvalues: Count1 (copy), Count (upval), collectClientLogs (upval), LogService1 (copy), MaxEntriesPerSource (copy), MemStorageService1 (copy), LogSnapshotKey (copy), GameId (copy), PlaceId (copy), PlaceVersion (copy), getCollectedServerLogs (upval), HttpService (upval)
			if Count1 ~= Count then return end
			local Success, Result = pcall(collectClientLogs, LogService1, MaxEntriesPerSource)
			
			if not Success then return end
			local Success1, Result1 = pcall(HttpService.JSONEncode, HttpService, {
				schemaVersion = 1,
				universeId = GameId,
				placeId = PlaceId,
				placeVersion = PlaceVersion,
				clientLogs = Result,
				serverLogs = getCollectedServerLogs(MaxEntriesPerSource)
			})
			
			if Success1 then
				if typeof(Result1) ~= "string" then return end
				pcall(MemStorageService1.SetItem, MemStorageService1, LogSnapshotKey, Result1)
			end
		end
		
		local function scheduleWrite()
			-- upvalues: Count1 (copy), Count (upval), Flag1 (upval), persistNow (copy), p3 (copy)
			if Count1 ~= Count or Flag1 then return end
			Flag1 = true
			
			local function writeAfterDelay()
				-- upvalues: Count1 (upval), Count (upval), Flag1 (upval), persistNow (upval)
				if Count1 == Count then
					Flag1 = false
					persistNow()
				end
			end
			
			if p3.schedule == nil then
				task.delay(1, writeAfterDelay)
			else
				p3.schedule(1, writeAfterDelay)
			end
		end
		
		Callback1 = scheduleWrite
		MessageOutConnection = LogService1.MessageOut:Connect(scheduleWrite)
		local LocalPlayer = PlayersService.LocalPlayer
		PlayerRemovingConnection = PlayersService.PlayerRemoving:Connect(function(Player)
			-- upvalues: LocalPlayer (copy), persistNow (copy)
			if Player == LocalPlayer then
				persistNow()
			end
		end)
		scheduleWrite()
	end
end

local function readLogSnapshot(p3)
	-- upvalues: MemStorageService (copy), HttpService (copy), getLogSnapshotKey (copy)
	local UniverseId = p3.universeId
	local PlaceId = p3.placeId
	
	if typeof(UniverseId) ~= "number" or UniverseId == 0 or typeof(PlaceId) ~= "number" then
		return nil
	end
	local MemStorageService1 = p3.memStorageService or MemStorageService
	local Success, Result = pcall(MemStorageService1.GetItem, MemStorageService1, getLogSnapshotKey(UniverseId))
	
	if Success and typeof(Result) == "string" and Result ~= "" then
		local Success1, Result1 = pcall(HttpService.JSONDecode, HttpService, Result)
		
		return if Success1 and typeof(Result1) == "table" and (Result1.schemaVersion == 1 and Result1.universeId == UniverseId and Result1.placeId == PlaceId and typeof(Result1.placeVersion) == "number" and typeof(Result1.clientLogs) == "table" and typeof(Result1.serverLogs) == "table") then Result1 else nil
	else
		return nil
	end
end

local function logsAreStale(PlaceVersion, MinimumPlaceVersion): boolean --[[ Line: 437 | Recovered 2 calls inlined by the compiler ]]
	return MinimumPlaceVersion ~= nil and (typeof(PlaceVersion) ~= "number" or PlaceVersion < MinimumPlaceVersion)
end

return {
	startServerLogCollection = startServerLogCollection,
	stopServerLogCollection = function(Enabled)
		-- upvalues: ServerMessageOutConnection (ref), ServerContextOutConnection (ref), MessageOutConnection (ref), PlayerRemovingConnection (ref), Count (ref), Flag1 (ref), Callback1 (ref), Flag (ref), List (ref)
		if ServerMessageOutConnection ~= nil then
			ServerMessageOutConnection:Disconnect()
			ServerMessageOutConnection = nil
		end
		if ServerContextOutConnection ~= nil then
			ServerContextOutConnection:Disconnect()
			ServerContextOutConnection = nil
		end
		if MessageOutConnection ~= nil then
			MessageOutConnection:Disconnect()
			MessageOutConnection = nil
		end
		if PlayerRemovingConnection ~= nil then
			PlayerRemovingConnection:Disconnect()
			PlayerRemovingConnection = nil
		end
		Count += 1
		Flag1 = false
		Callback1 = nil
		Flag = false
		
		if Enabled == true then
			List = {}
		end
	end,
	collectToolResultContent = function(p3)
		-- upvalues: readLogSnapshot (copy), StudioClientLogsTool (copy), startServerLogCollection (copy), collectClientLogs (copy), getCollectedServerLogs (copy), logsAreStale (copy), getDefaultMaxEntriesPerSource (copy)
		local p4 = p3 or {}
		local DataModel = p4.dataModel or game
		
		if DataModel.GameId == 0 then
			local LogSnapshot = readLogSnapshot(p4)
			
			if LogSnapshot == nil then
				return StudioClientLogsTool.formatNotInGameContent()
			end
			local PlaceVersion = LogSnapshot.placeVersion
			local MinimumPlaceVersion = p4.minimumPlaceVersion
			
			if logsAreStale(PlaceVersion, MinimumPlaceVersion) then
				return StudioClientLogsTool.formatStaleLogsContent()
			else
				return StudioClientLogsTool.formatLogsContent(LogSnapshot.clientLogs, LogSnapshot.serverLogs)
			end
		else
			local PlaceVersion = DataModel.PlaceVersion
			local MinimumPlaceVersion = p4.minimumPlaceVersion
			
			if logsAreStale(PlaceVersion, MinimumPlaceVersion) then
				return StudioClientLogsTool.formatStaleLogsContent()
			else
				local MaxEntriesPerSource = p4.maxEntriesPerSource or getDefaultMaxEntriesPerSource()
				startServerLogCollection(p4)
				
				return StudioClientLogsTool.formatLogsContent(collectClientLogs(p4.logService, MaxEntriesPerSource), (getCollectedServerLogs(MaxEntriesPerSource)))
			end
		end
	end
}