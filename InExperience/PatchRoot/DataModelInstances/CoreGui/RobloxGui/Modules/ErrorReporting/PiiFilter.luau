-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Players = game:GetService("Players")
local _ = game:GetService("RunService")
local TModule = require(game:GetService("CorePackages").Packages.t)
local StrictInterfaceResult = TModule.strictInterface({
	eraseTimeout = TModule.number,
	testHarness = TModule.optional(TModule.strictInterface({
		players = TModule.union(TModule.instanceOf("Players"), TModule.interface({
			GetPlayers = TModule.callback,
			GetPlayerByUserId = TModule.callback,
			PlayerAdded = TModule.RBXScriptSignal,
			PlayerRemoving = TModule.RBXScriptSignal
		})),
		wait = TModule.callback
	}))
})
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: StrictInterfaceResult (copy), Players (copy), Module (copy)
	assert(StrictInterfaceResult(p1))
	
	return (setmetatable({
		_playerCounter = 1,
		_eraseTimeout = p1.eraseTimeout,
		_trackedPii = {},
		_disambiguationIdentifiers = {},
		_waitFn = if p1.testHarness == nil then wait else p1.testHarness.wait,
		_players = if p1.testHarness == nil then Players else p1.testHarness.players
	}, Module))
end

function Module:_addPlayerToEraseMap(Player: Player)
	local DisambiguationIdentifier = self._disambiguationIdentifiers[Player.UserId]
	
	if DisambiguationIdentifier == nil then
		DisambiguationIdentifier = self._playerCounter
		self._disambiguationIdentifiers[Player.UserId] = self._playerCounter
		self._playerCounter += 1
	end
	self._trackedPii[tostring(Player.UserId)] = string.format("UserId(%d)", DisambiguationIdentifier)
	self._trackedPii[tostring(Player.Name)] = string.format("UserName(%d)", DisambiguationIdentifier)
	self._trackedPii[tostring(Player.DisplayName)] = string.format("DisplayName(%d)", DisambiguationIdentifier)
end

function Module:_removePlayerFromEraseMap(Player: Player)
	self._trackedPii[tostring(Player.UserId)] = nil
	self._trackedPii[tostring(Player.Name)] = nil
	self._trackedPii[tostring(Player.DisplayName)] = nil
end

function Module:startTracking()
	for _, Player in ipairs(self._players:GetPlayers()) do
		self:_addPlayerToEraseMap(Player)
	end
	self._playerAddedConnection = self._players.PlayerAdded:Connect(function(Player)
		-- upvalues: self (copy)
		self:_addPlayerToEraseMap(Player)
	end)
	self._playerRemovingConnection = self._players.PlayerRemoving:Connect(function(Player: Player)
		-- upvalues: self (copy)
		self._waitFn(self._eraseTimeout)
		
		if self._players:GetPlayerByUserId(Player.UserId) == nil then
			self:_removePlayerFromEraseMap(Player)
		end
	end)
end

function Module:stopTracking()
	self._playerAddedConnection:Disconnect()
	self._playerRemovingConnection:Disconnect()
end

function Module.cleanPii(p1, Text: string): string
	for i, Value in pairs(p1._trackedPii) do
		Text = string.gsub(Text, i, Value)
	end
	return Text
end

return Module