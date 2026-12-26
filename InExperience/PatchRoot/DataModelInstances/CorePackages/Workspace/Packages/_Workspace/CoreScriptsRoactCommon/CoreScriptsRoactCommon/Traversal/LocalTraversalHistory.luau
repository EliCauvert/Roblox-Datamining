-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local UseTeleportedPlacesBackHistory2EngineFeature = game:GetEngineFeature("UseTeleportedPlacesBackHistory2")
local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local FlagsModule = require(script.Parent.Flags)
local FFlagUseLocalTraversalHistory = FlagsModule.FFlagUseLocalTraversalHistory
local FFlagUseTeleportTraversalHistory = FlagsModule.FFlagUseTeleportTraversalHistory
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: SignalsModule (copy), Module (copy), MemStorageService (copy), HttpService (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Data = {
		_connections = {},
		_historyKey = "",
		_history = {},
		_historySignal = Signal,
		_setHistorySignal = Signal2
	}
	
	if p1 == nil or p1 == "" then
		return (setmetatable(Data, Module))
	else
		local function initLocalHistory()
			-- upvalues: Data (copy), p1 (copy), MemStorageService (upval), HttpService (upval)
			Data._historyKey = "TraversalHistory" .. p1
			local Item = MemStorageService:GetItem(Data._historyKey)
			
			if Item and Item ~= "" then
				local Data1 = HttpService:JSONDecode(Item)
				
				if typeof(Data1) == "table" then
					Data._history = Data1
				end
			end
			table.insert(Data._history, 1, {
				universeId = tostring(game.GameId),
				placeId = tostring(game.PlaceId)
			})
			MemStorageService:SetItem(Data._historyKey, HttpService:JSONEncode(Data._history))
			Data._setHistorySignal(Data._history)
		end
		
		table.insert(Data._connections, game.Loaded:Connect(function()
			-- upvalues: initLocalHistory (copy)
			initLocalHistory()
		end))
		
		return (setmetatable(Data, Module))
	end
end

function Module:addHistoryEntry(p1)
	table.insert(self._history, 1, p1)
	self._setHistorySignal(self._history)
end

function Module:addHistoryEntries(p1)
	-- upvalues: CryoModule (copy)
	self._history = CryoModule.List.join(p1, self._history)
	self._setHistorySignal(self._history)
end

local function getNMostRecent(History, p1) --[[ Line: 101 | Recovered 2 calls inlined by the compiler ]]
	if p1 == nil then
		return History
	end
	local List = {}
	
	for i = 1, p1 do
		table.insert(List, History[i])
	end
	return List
end

function Module:getHistory(p2)
	local History = self._history
	
	if p2 == nil then
		return History
	end
	local List = {}
	
	for i = 1, p2 do
		table.insert(List, History[i])
	end
	return List
end

function Module.getUniverseHistorySignal(p3, p4)
	-- upvalues: SignalsModule (copy), getNMostRecent (copy)
	return SignalsModule.createComputed(function(p5)
		-- upvalues: p3 (copy), p4 (copy), getNMostRecent (upval)
		local HistorySignalResult = p3._historySignal(p5)
		local NMostRecent = getNMostRecent(HistorySignalResult, p4)
		local UniverseIds = {}
		
		for _, Value in NMostRecent do
			table.insert(UniverseIds, Value.universeId)
		end
		return UniverseIds
	end)
end

function Module:getUniverseHistory(p5)
	-- upvalues: FFlagUseTeleportTraversalHistory (copy), UseTeleportedPlacesBackHistory2EngineFeature (copy), TeleportService (copy), CryoModule (copy), getNMostRecent (copy)
	local UniverseIds = {}
	
	if FFlagUseTeleportTraversalHistory and UseTeleportedPlacesBackHistory2EngineFeature then
		local MapResult = CryoModule.List.map(TeleportService:TeleportedUniversesBackHistory(), tostring)
		
		if p5 == nil then
			return MapResult
		end
		local List = {}
		
		for i = 1, p5 do
			table.insert(List, MapResult[i])
		end
		UniverseIds = List
		
		return UniverseIds
	else
		local History = self._history
		local NMostRecent = getNMostRecent(History, p5)
		for _, Value in NMostRecent do
			table.insert(UniverseIds, Value.universeId)
		end
		return UniverseIds
	end
end

function Module:writeHistory()
	-- upvalues: MemStorageService (copy), HttpService (copy)
	MemStorageService:SetItem(self._historyKey, HttpService:JSONEncode(self._history))
end

function Module:disconnect()
	for _, Connection in self._connections do
		Connection:Disconnect()
	end
	self._connections = {}
end

local function getDefaultId(): string --[[ Line: 154 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy)
	local UserId = Players.LocalPlayer and Players.LocalPlayer.UserId or nil
	
	return if UserId == nil or UserId <= 0 then "Local" else tostring(UserId)
end

if FFlagUseLocalTraversalHistory or FFlagUseTeleportTraversalHistory then
	Module.default = Module.new(getDefaultId())
	
	return Module
else
	Module.default = Module.new("")
	
	return Module
end