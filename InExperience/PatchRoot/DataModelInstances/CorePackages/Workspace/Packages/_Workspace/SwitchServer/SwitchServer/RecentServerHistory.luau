-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local SwitchServer = script:FindFirstAncestor("SwitchServer")
local FFlagUseMultipleServerIdsForSwitchServerModule = require(SwitchServer.Flags.FFlagUseMultipleServerIdsForSwitchServer)
local FIntSwitchServerMaxRecentServersModule = require(SwitchServer.Flags.FIntSwitchServerMaxRecentServers)
local FIntSwitchServerRecentServerWindowSecondsModule = require(SwitchServer.Flags.FIntSwitchServerRecentServerWindowSeconds)
local Module = {}
Module.__index = Module

local function isFresh(p1, Timestamp): boolean --[[ Line: 50 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FIntSwitchServerRecentServerWindowSecondsModule (copy)
	return Timestamp - p1.joinedAt <= FIntSwitchServerRecentServerWindowSecondsModule
end

function Module.new(_historyKey)
	-- upvalues: Module (copy), MemStorageService (copy), HttpService (copy)
	local Config = { _connections = {}, _historyKey = "", _history = {} }
	
	if _historyKey == nil or _historyKey == "" then
		return (setmetatable(Config, Module))
	end
	Config._historyKey = _historyKey
	local Meta = setmetatable(Config, Module)
	
	local function initHistory()
		-- upvalues: MemStorageService (upval), Config (copy), HttpService (upval), Meta (copy)
		local Item = MemStorageService:GetItem(Config._historyKey)
		
		if Item and Item ~= "" then
			local Data = HttpService:JSONDecode(Item)
			
			if typeof(Data) == "table" then
				Config._history = Data
			end
		end
		Meta:recordServer(tostring(game.PlaceId), (tostring(game.JobId)))
		Meta:writeHistory()
	end
	
	if game:IsLoaded() then
		initHistory()
		
		return Meta
	else
		table.insert(Config._connections, game.Loaded:Connect(function()
			-- upvalues: initHistory (copy)
			initHistory()
		end))
		
		return Meta
	end
end

function Module:recordServer(PlaceId, ServerId)
	-- upvalues: FIntSwitchServerMaxRecentServersModule (copy), FIntSwitchServerRecentServerWindowSecondsModule (copy), isFresh (copy)
	local Timestamp = os.time()
	local List = {}
	local Data = { serverId = ServerId, joinedAt = Timestamp }
	
	if self._history.placeId ~= PlaceId then
		self._history = { placeId = PlaceId, serverEntries = { Data } }
		
		return
	end
	table.insert(List, Data)
	
	for _, ServerEntry in self._history.serverEntries do
		if FIntSwitchServerMaxRecentServersModule <= #List then break end
		if isFresh(ServerEntry, Timestamp) then
			table.insert(List, ServerEntry)
		end
	end
	self._history.serverEntries = List
end

function Module:getRecentServerIds()
	-- upvalues: FIntSwitchServerRecentServerWindowSecondsModule (copy), isFresh (copy)
	local Timestamp = os.time()
	local List = {}
	
	if self._history.serverEntries then
		for _, ServerEntry in self._history.serverEntries do
			if isFresh(ServerEntry, Timestamp) then
				table.insert(List, ServerEntry.serverId)
			end
		end
	end
	local Text = tostring(game.JobId)
	
	if Text ~= "" and table.find(List, Text) == nil then
		table.insert(List, 1, Text)
	end
	return List
end

function Module:writeHistory()
	-- upvalues: MemStorageService (copy), HttpService (copy)
	if self._historyKey ~= "" then
		MemStorageService:SetItem(self._historyKey, HttpService:JSONEncode(self._history))
	end
end

function Module:disconnect()
	for _, Connection in self._connections do
		Connection:Disconnect()
	end
	self._connections = {}
end

if FFlagUseMultipleServerIdsForSwitchServerModule then
	Module.default = Module.new("RecentServerHistory")
	
	return Module
else
	Module.default = Module.new("")
	
	return Module
end