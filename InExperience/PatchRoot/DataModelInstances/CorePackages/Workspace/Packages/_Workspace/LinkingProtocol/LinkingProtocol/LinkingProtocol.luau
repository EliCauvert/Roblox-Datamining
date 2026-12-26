-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Parent = script.Parent.Parent
local MessageBusService = game:GetService("MessageBusService")
local _ = require(Parent.MessageBus)
local PromiseModule = require(Parent.Promise)
local GetFFlagEnableToSwitchToSettingsAppWithRouteLuaModule = require(script.Parent.Flags.getFFlagEnableToSwitchToSettingsAppWithRouteLua)
local _ = require(script.Parent.LinkingProtocolTypes)
local _ = require(script.Parent.Enums.SettingsRoute)
local LinkingService = require(Parent.MockableProxyServices).LinkingService
local Module = {}
Module.__index = Module
Module.DeepLinkSource = require(script.Parent.Enums.DeepLinkSource)

local function getEngineFeature(Name)
	return game:GetEngineFeature(Name)
end

function Module.new(p1)
	-- upvalues: getEngineFeature (copy), Module (copy)
	return (setmetatable({
		isListeningForURLs = false,
		urlConnection = nil,
		_getEngineFeature = p1 or getEngineFeature
	}, Module))
end

function Module:registerURL(Url, p1)
	-- upvalues: LinkingService (copy)
	local EngineHandlingPolicy = if p1 then p1.engineHandlingPolicy else nil
	
	if EngineHandlingPolicy and self._getEngineFeature("ExternalOriginOnlyUrlRegistration") then
		LinkingService:RegisterLuaUrlWithPolicy(Url, EngineHandlingPolicy)
	else
		LinkingService:RegisterLuaUrl(Url)
	end
end

function Module:getUID()
	-- upvalues: PromiseModule (copy), MessageBusService (copy)
	if game:GetEngineFeature("EnableAppflyerUIDReporting") then
		return PromiseModule.new(function(Callback, _)
			-- upvalues: MessageBusService (upval)
			MessageBusService:MakeRequest("Linking", "getUID", {}, function(p1)
				-- upvalues: Callback (copy)
				Callback(p1.uid)
			end, {})
		end)
	else
		return PromiseModule.resolve("")
	end
end

function Module:detectURL(Url)
	-- upvalues: LinkingService (copy)
	LinkingService:DetectUrl(Url)
end

function Module:isInternalDlicEnabled()
	return self._getEngineFeature("EnableDLICInternalIngressSeeding")
end

function Module:createInternalDlic(p1, p2)
	-- upvalues: LinkingService (copy)
	return LinkingService:CreateInternalDlic(p1, p2)
end

function Module:detectDeeplinkIntent(p1)
	-- upvalues: LinkingService (copy)
	LinkingService:DetectDlic(p1)
end

function Module:adConsentResolved(p1)
	-- upvalues: MessageBusService (copy)
	MessageBusService:Publish("Linking.adConsentResolved", p1)
end

function Module:getLastLuaURL()
	-- upvalues: LinkingService (copy)
	return LinkingService:GetLastLuaUrl()
end

function Module:listenForLuaURLs(Callback: (any, any) -> (), _)
	-- upvalues: LinkingService (copy)
	self:stopListeningForLuaURLs()
	self.urlConnection = LinkingService.OnLuaUrl:Connect(function(Url, _, AttributionUrl)
		-- upvalues: Callback (copy)
		Callback(Url, AttributionUrl)
	end)
	self.isListeningForURLs = true
	local StartLuaUrlDeliveryResult = LinkingService:StartLuaUrlDelivery()
	
	if StartLuaUrlDeliveryResult and StartLuaUrlDeliveryResult.url then
		Callback(StartLuaUrlDeliveryResult.url, StartLuaUrlDeliveryResult.attributionUrl)
	end
end

function Module:stopListeningForLuaURLs()
	-- upvalues: LinkingService (copy)
	if self.isListeningForURLs then
		self.urlConnection:Disconnect()
		LinkingService:StopLuaUrlDelivery()
		self.isListeningForURLs = false
	end
end

function Module:openURL(Url)
	-- upvalues: PromiseModule (copy), LinkingService (copy)
	return PromiseModule.new(function(Callback: (any) -> (), _)
		-- upvalues: LinkingService (upval), Url (copy)
		Callback(LinkingService:OpenUrl(Url))
	end)
end

function Module:isURLRegistered(Url)
	-- upvalues: PromiseModule (copy), LinkingService (copy)
	return PromiseModule.new(function(Callback: (any) -> (), _)
		-- upvalues: LinkingService (upval), Url (copy)
		Callback(LinkingService:IsUrlRegistered(Url))
	end)
end

function Module:getAndClearLastPendingURL()
	-- upvalues: PromiseModule (copy), LinkingService (copy)
	if game:GetEngineFeature("LinkingProtocolGetLastPendingUrlEnabled") then
		return PromiseModule.new(function(Callback: (any) -> (), _)
			-- upvalues: LinkingService (upval)
			Callback(LinkingService:GetAndClearLastPendingUrl())
		end)
	else
		return PromiseModule.resolve({ hasPendingUrl = false })
	end
end

function Module:switchToSettingsApp(p1)
	-- upvalues: GetFFlagEnableToSwitchToSettingsAppWithRouteLuaModule (copy), PromiseModule (copy), LinkingService (copy)
	local Route = if GetFFlagEnableToSwitchToSettingsAppWithRouteLuaModule() then p1 else nil
	
	return PromiseModule.new(function(Callback: (any) -> (), _)
		-- upvalues: LinkingService (upval), Route (copy)
		Callback(LinkingService:SwitchToSettingsApp(Route))
	end)
end

function Module:supportsSwitchToSettingsApp(_)
	-- upvalues: PromiseModule (copy), LinkingService (copy)
	return PromiseModule.new(function(Callback: (any) -> (), _)
		-- upvalues: LinkingService (upval)
		Callback(LinkingService:SupportsSwitchToSettingsApp())
	end)
end

Module.default = Module.new()

return Module