-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Analytics = script:FindFirstAncestor("Analytics")
local Parent = Analytics.Parent
local UserInputService = game:GetService("UserInputService")
local GetPlatformTargetModule = nil
GetPlatformTargetModule = if require(Parent.SharedFlags).GetFFlagShareGetPlatformTargetImpl() then require(Analytics.getPlatformTarget) else function(): string
	-- upvalues: UserInputService (copy)
	local Str = "unknownLua"
	local None = Enum.Platform.None
	pcall(function()
		-- upvalues: None (ref), UserInputService (upval)
		None = UserInputService:GetPlatform()
	end)
	local IsNoneMatch: boolean = None == Enum.Platform.Windows or None == Enum.Platform.OSX
	local IsNoneMatch1: boolean = None == Enum.Platform.IOS or None == Enum.Platform.Android or None == Enum.Platform.UWP
	local IsNoneMatch2: boolean = None == Enum.Platform.XBox360 or None == Enum.Platform.XBoxOne or (None == Enum.Platform.PS3 or (None == Enum.Platform.PS4 or game:GetEngineFeature("PlatformEnumPS5") and None == Enum.Platform.PS5)) or None == Enum.Platform.WiiU
	
	return if IsNoneMatch then "client" elseif IsNoneMatch1 then "mobile" elseif IsNoneMatch2 then "console" else Str .. tostring(None)
end
local Module = {}
Module.__index = Module

function Module.new(_eventIngest)
	-- upvalues: Module (copy)
	local ValueType = type(_eventIngest)
	assert(ValueType == "table" or ValueType == "userdata", "Unexpected value for eventIngestService")
	local Data = { _eventIngest = _eventIngest }
	setmetatable(Data, Module)
	
	return Data
end

function Module:setRBXEvent(EventContext, EventName, p1)
	-- upvalues: GetPlatformTargetModule (ref)
	local PlatformTargetModule = GetPlatformTargetModule()
	local p2 = p1 or {}
	assert(type(EventContext) == "string", "Expected eventContext to be a string")
	assert(type(EventName) == "string", "Expected eventName to be a string")
	assert(type(p2) == "table", "Expected additionalArgs to be a table")
	self._eventIngest:SetRBXEvent(PlatformTargetModule, EventContext, EventName, p2)
end

function Module:setRBXEventStream(EventContext, EventName, p1)
	-- upvalues: GetPlatformTargetModule (ref)
	local PlatformTargetModule = GetPlatformTargetModule()
	local p2 = p1 or {}
	assert(type(EventContext) == "string", "Expected eventContext to be a string")
	assert(type(EventName) == "string", "Expected eventName to be a string")
	assert(type(p2) == "table", "Expected additionalArgs to be a table")
	self._eventIngest:SetRBXEventStream(PlatformTargetModule, EventContext, EventName, p2)
end

function Module:sendEventDeferred(EventContext, EventName, p1)
	-- upvalues: GetPlatformTargetModule (ref)
	local PlatformTargetModule = GetPlatformTargetModule()
	local p2 = p1 or {}
	assert(type(EventContext) == "string", "Expected eventContext to be a string")
	assert(type(EventName) == "string", "Expected eventName to be a string")
	assert(type(p2) == "table", "Expected additionalArgs to be a table")
	self._eventIngest:SendEventDeferred(PlatformTargetModule, EventContext, EventName, p2)
end

function Module:sendEventImmediately(EventContext, EventName, p1)
	-- upvalues: GetPlatformTargetModule (ref)
	local PlatformTargetModule = GetPlatformTargetModule()
	local p2 = p1 or {}
	assert(type(EventContext) == "string", "Expected eventContext to be a string")
	assert(type(EventName) == "string", "Expected eventName to be a string")
	assert(type(p2) == "table", "Expected additionalArgs to be a table")
	self._eventIngest:SendEventImmediately(PlatformTargetModule, EventContext, EventName, p2)
end

return Module