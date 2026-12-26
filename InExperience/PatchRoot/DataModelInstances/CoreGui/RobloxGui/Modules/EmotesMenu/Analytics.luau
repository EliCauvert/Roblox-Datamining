-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Players = game:GetService("Players")
local StatsService = game:GetService("Stats")
local Module = {}
Module.__index = Module
Module.EventName = {
	MenuOpened = "emoteMenuOpened",
	EmotePlayed = "emoteTriggered",
	EmoteFailed = "emoteTriggerFailed"
}

function Module.new()
	-- upvalues: Module (copy)
	local Config = { eventStreamImpl = nil }
	setmetatable(Config, Module)
	
	return Config
end

function Module:withEventStream(EventStreamImpl)
	self.eventStreamImpl = EventStreamImpl
	
	return self
end

function Module:onMenuOpened()
	-- upvalues: Players (copy), StatsService (copy)
	self:_getEventStream():setRBXEventStream("emoteMenu", self.EventName.MenuOpened, {
		pid = tostring(game.PlaceId),
		uid = tostring(Players.LocalPlayer.UserId),
		btid = StatsService:GetBrowserTrackerId()
	})
end

function Module:onEmotePlayed(SlotNumber, AssetID)
	-- upvalues: Players (copy), StatsService (copy)
	self:_getEventStream():setRBXEventStream("emoteMenu", self.EventName.EmotePlayed, {
		pid = tostring(game.PlaceId),
		uid = tostring(Players.LocalPlayer.UserId),
		btid = StatsService:GetBrowserTrackerId(),
		slotNumber = SlotNumber,
		assetID = AssetID
	})
end

function Module:onEmoteFailed(SlotNumber, AssetID, ErrorType)
	-- upvalues: Players (copy), StatsService (copy)
	self:_getEventStream():setRBXEventStream("emoteMenu", self.EventName.EmoteFailed, {
		invokedByCoreGui = true,
		pid = tostring(game.PlaceId),
		uid = tostring(Players.LocalPlayer.UserId),
		btid = StatsService:GetBrowserTrackerId(),
		slotNumber = SlotNumber,
		assetID = AssetID,
		errorType = ErrorType
	})
end

function Module:_getEventStream()
	assert(self.eventStreamImpl, "EventStream implementation not found. Did you forget to construct withEventStream?")
	
	return self.eventStreamImpl
end

return Module