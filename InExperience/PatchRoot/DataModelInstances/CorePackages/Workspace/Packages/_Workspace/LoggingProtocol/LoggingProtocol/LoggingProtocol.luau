-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local MessageBus = require(Parent1.MessageBus).MessageBus
local TModule = require(Parent1.t)
local ArgCheckModule = require(Parent1.ArgCheck)
local _ = require(Parent.LoggingProtocolTypes)
local AppCommonLibModule = require(Parent1.AppCommonLib)
local CallOnceFunction = AppCommonLibModule.callOnce
local CallOncePerDMModule = require(Parent.callOncePerDM)
local Signal = AppCommonLibModule.Signal
local TelemetryBackends = {
	UNSPECIFIED = "UNSPECIFIED",
	EventIngest = "EventIngest",
	Points = "Points",
	EphemeralCounter = "EphemeralCounter",
	EphemeralStat = "EphemeralStat",
	Counter = "RobloxTelemetryCounter",
	Stats = "RobloxTelemetryStat"
}
local Map = {
	[Enum.TelemetryStandardizedField.AddPlaceId] = "addPlaceId",
	[Enum.TelemetryStandardizedField.AddUniverseId] = "addUniverseId",
	[Enum.TelemetryStandardizedField.AddPlaceInstanceId] = "addPlaceInstanceId",
	[Enum.TelemetryStandardizedField.AddOsInfo] = "addOSInfo",
	[Enum.TelemetryStandardizedField.AddPlaySessionId] = "addPlaySessionId",
	[Enum.TelemetryStandardizedField.AddSessionInfo] = "addSessionInfo"
}

local function toWireNames(List)
	-- upvalues: Map (copy)
	if List == nil then
		return nil
	end
	local List1 = {}
	
	for _, Value in List do
		local Entry = if type(Value) == "string" then Value else Map[Value]
		
		if Entry then
			table.insert(List1, Entry)
		end
	end
	return List1
end

local Module = {
	TelemetryBackends = TelemetryBackends,
	StandardizedFields = {
		addPlaceId = Enum.TelemetryStandardizedField.AddPlaceId,
		addUniverseId = Enum.TelemetryStandardizedField.AddUniverseId,
		addPlaceInstanceId = Enum.TelemetryStandardizedField.AddPlaceInstanceId,
		addOsInfo = Enum.TelemetryStandardizedField.AddOsInfo,
		addPlaySessionId = Enum.TelemetryStandardizedField.AddPlaySessionId,
		addSessionInfo = Enum.TelemetryStandardizedField.AddSessionInfo
	},
	LOG_EVENT_WITH_TIMESTAMP_DESCRIPTOR = {
		fid = MessageBus.getMessageId("Telemetry", "logEventWithTimestamp"),
		validateParams = TModule.strictInterface({
			eventName = TModule.string,
			timestamp = TModule.optional(TModule.number),
			metadata = TModule.optional(TModule.keys(TModule.string))
		})
	},
	GET_TIMESTAMP_DESCRIPTOR = {
		fid = MessageBus.getMessageId("Telemetry", "getTimestamp"),
		validateParams = TModule.table
	},
	LOG_EVENT_FROM_LUA_DESCRIPTOR = {
		fid = MessageBus.getMessageId("Telemetry", "logEventFromLua"),
		validateParams = TModule.interface({
			eventType = TModule.string,
			config = TModule.optional(TModule.strictInterface({
				eventName = TModule.string,
				backends = TModule.array(TModule.valueOf(TelemetryBackends)),
				throttlingPercentage = TModule.optional(TModule.number),
				lastUpdated = TModule.optional(TModule.array(TModule.integer)),
				description = TModule.optional(TModule.string),
				links = TModule.optional(TModule.string)
			})),
			data = TModule.optional(TModule.table)
		})
	}
}
Module.__index = Module

function Module.new(p1)
	-- upvalues: MessageBus (copy), Signal (copy), Module (copy)
	local Data = {
		messageBus = p1 or MessageBus,
		durationLoggerSignal = Signal.new()
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:setDurationLoggerListener(p1)
	return self.durationLoggerSignal:connect(p1)
end

function Module:logEventWithTimestamp(EventName, Timestamp, Metadata)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(EventName, "string", "eventName")
	ArgCheckModule.isType(Timestamp, "number", "timestamp")
	self.messageBus.call(self.LOG_EVENT_WITH_TIMESTAMP_DESCRIPTOR, {
		eventName = EventName,
		timestamp = Timestamp,
		metadata = Metadata
	})
	self.durationLoggerSignal:fire(EventName)
end

function Module:logEvent(EventName, Metadata)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(EventName, "string", "eventName")
	self:logEventWithTimestamp(EventName, 0, Metadata)
end

function Module.logEventOnce(p1, p2, p3)
	-- upvalues: ArgCheckModule (copy), CallOncePerDMModule (copy), CallOnceFunction (copy)
	ArgCheckModule.isType(p2, "string", "eventName")
	
	if game:DefineFastFlag("LuaAppSendTTIEventsPerDM", false) then
		CallOncePerDMModule(string.format("logging_protocol_key-%s", p2), function()
			-- upvalues: p1 (copy), p2 (copy), p3 (copy)
			p1:logEvent(p2, p3)
		end)
	else
		CallOnceFunction(string.format("logging_protocol_key-%s", p2), function()
			-- upvalues: p1 (copy), p2 (copy), p3 (copy)
			p1:logEvent(p2, p3)
		end)
	end
end

function Module:getTimestamp()
	return self.messageBus.call(self.GET_TIMESTAMP_DESCRIPTOR, {})
end

function Module:logRobloxTelemetryCounter(Config, IncrementValue, CustomFields)
	self.messageBus.call(self.LOG_EVENT_FROM_LUA_DESCRIPTOR, {
		eventType = "RobloxTelemetryCounter",
		config = Config,
		data = if IncrementValue then {
			incrementValue = IncrementValue,
			customFields = CustomFields
		} elseif CustomFields then { customFields = CustomFields } else nil
	})
end

function Module:logRobloxTelemetryStat(Config, StatValue, CustomFields)
	self.messageBus.call(self.LOG_EVENT_FROM_LUA_DESCRIPTOR, {
		eventType = "RobloxTelemetryStat",
		config = Config,
		data = { statValue = StatValue, customFields = CustomFields }
	})
end

function Module:logRobloxTelemetryEvent(Config, p1, CustomFields, EventContext)
	-- upvalues: toWireNames (copy)
	self.messageBus.call(self.LOG_EVENT_FROM_LUA_DESCRIPTOR, {
		eventType = "RobloxTelemetry",
		config = Config,
		data = {
			standardizedFields = toWireNames(p1),
			customFields = CustomFields,
			eventContext = EventContext
		}
	})
end

function Module:logEphemeralCounterEvent(Config, IncrementValue)
	self.messageBus.call(self.LOG_EVENT_FROM_LUA_DESCRIPTOR, {
		eventType = "EphemeralCounter",
		config = Config,
		data = if IncrementValue then { incrementValue = IncrementValue } else nil
	})
end

function Module:logEphemeralStatEvent(Config, StatValue)
	self.messageBus.call(self.LOG_EVENT_FROM_LUA_DESCRIPTOR, {
		eventType = "EphemeralStat",
		config = Config,
		data = { statValue = StatValue }
	})
end

Module.default = Module.new()

return Module