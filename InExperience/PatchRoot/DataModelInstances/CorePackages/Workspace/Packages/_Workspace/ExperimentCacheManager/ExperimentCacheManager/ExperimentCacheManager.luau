-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local AppStorageService = game:GetService("AppStorageService")
local IXPService = game:GetService("IXPService")
local HttpService = game:GetService("HttpService")
local EventIngestService = game:GetService("EventIngestService")
local Parent = script:FindFirstAncestor("ExperimentCacheManager").Parent
local EventIngest = require(Parent.Analytics).AnalyticsReporters.EventIngest
local MemoizeFunction = require(Parent.AppCommonLib).memoize
local AppStorageJsonCacheUtils = require(Parent.AppCommonLib).Utils.AppStorageJsonCacheUtils
local MutedErrorFunction = require(Parent.Loggers).mutedError
local LocalStorageKey = require(Parent.LocalStorage).Enums.LocalStorageKey
local GetExperimentCacheLayersModule = require(script.Parent.GetExperimentCacheLayers)
local EnableAppStorageJsonDecodeCache = game:DefineFastFlag("EnableAppStorageJsonDecodeCache", false)
local Module = {}
Module.__index = Module

function Module.new(EventIngestService1, p1, p2)
	-- upvalues: IXPService (copy), EventIngest (copy), EventIngestService (copy), GetExperimentCacheLayersModule (copy), Module (copy)
	local Data = {
		_loadingStatusChanged = nil,
		_hasLoggedMissingLayerError = nil,
		_ixpService = EventIngestService1 or IXPService,
		_eventIngest = p1 or EventIngest.new(EventIngestService),
		_cache = {},
		_layersToCache = p2 or GetExperimentCacheLayersModule(),
		_exposureLoggingTable = {}
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:_getCachedVariables()
	-- upvalues: EnableAppStorageJsonDecodeCache (copy), AppStorageJsonCacheUtils (copy), LocalStorageKey (copy), AppStorageService (copy), HttpService (copy)
	if EnableAppStorageJsonDecodeCache then
		local CachedJsonForKey = AppStorageJsonCacheUtils.default:getCachedJsonForKey(LocalStorageKey.ExperimentCache, true)
		
		return if CachedJsonForKey == nil then {} else CachedJsonForKey
	end
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService (upval), LocalStorageKey (upval)
		return AppStorageService:GetItem(LocalStorageKey.ExperimentCache)
	end)
	
	if Success then
		local Success1, Result1 = pcall(function()
			-- upvalues: HttpService (upval), Result (copy)
			return HttpService:JSONDecode(Result)
		end)
		
		if Success1 then
			return Result1
		end
	end
	return {}
end

function Module:_flushToCache(Input)
	-- upvalues: HttpService (copy), AppStorageService (copy), LocalStorageKey (copy)
	assert(type(Input) == "table", "expected table type for cache to persist")
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Input (copy)
		return HttpService:JSONEncode(Input)
	end)
	
	if Success then
		local Success1, Result1 = pcall(function()
			-- upvalues: AppStorageService (upval), LocalStorageKey (upval), Result (copy)
			AppStorageService:SetItem(LocalStorageKey.ExperimentCache, Result)
			AppStorageService:Flush()
		end)
		
		if not Success1 then
			warn(Result1)
		end
	end
end

function Module:_onIXPInitialized()
	local UserLayerLoadingStatus = self._ixpService:GetUserLayerLoadingStatus()
	
	if UserLayerLoadingStatus ~= Enum.IXPLoadingStatus.Pending and self._loadingStatusChanged then
		self._loadingStatusChanged:disconnect()
		self._loadingStatusChanged = nil
	end
	if UserLayerLoadingStatus == Enum.IXPLoadingStatus.Initialized then
		local T = {}
		
		for _, Value in ipairs(self._layersToCache) do
			local UserLayerVariables = nil
			pcall(function()
				-- upvalues: UserLayerVariables (ref), self (copy), Value (copy)
				UserLayerVariables = self._ixpService:GetUserLayerVariables(Value)
			end)
			T[Value] = UserLayerVariables
		end
		self:_flushToCache(T)
	end
end

function Module:_logCustomExposure(LayerName)
	assert(type(LayerName) == "string", "expected layerName to be a string")
	self._eventIngest:setRBXEventStream("experimentCacheManager", "exposureLog", { layerName = LayerName })
end

function Module._containsLayer(p1, p2)
	-- upvalues: MemoizeFunction (copy)
	return MemoizeFunction(function(p3): boolean
		-- upvalues: p1 (copy)
		for _, Value in ipairs(p1._layersToCache) do
			if Value == p3 then
				return true
			end
		end
		return false
	end)(p2)
end

function Module:initialize()
	self._cache = self:_getCachedVariables()
	
	if self._ixpService:GetUserLayerLoadingStatus() == Enum.IXPLoadingStatus.Initialized then
		self:_onIXPInitialized()
	else
		self._loadingStatusChanged = self._ixpService.OnUserLayerLoadingStatusChanged:Connect(function(Status)
			-- upvalues: self (copy)
			if Status == Enum.IXPLoadingStatus.Initialized then
				self:_onIXPInitialized()
			end
		end)
	end
end

function Module:getLayerVariables(Text, _)
	-- upvalues: MutedErrorFunction (copy)
	assert(type(Text) == "string", "expected layerName to be a string")
	
	if not self:_containsLayer(Text) and not self._hasLoggedMissingLayerError then
		self._hasLoggedMissingLayerError = true
		MutedErrorFunction("Layer " .. Text .. " has not been configured to be cached, please add layer to `GetExperimentCacheLayers`")
	end
	return self._cache[Text] or nil
end

function Module:clearCache()
	-- upvalues: AppStorageService (copy), LocalStorageKey (copy)
	self._cache = {}
	self._exposureLoggingTable = {}
	pcall(function()
		-- upvalues: AppStorageService (upval), LocalStorageKey (upval)
		AppStorageService:SetItem(LocalStorageKey.ExperimentCache, "")
		AppStorageService:Flush()
	end)
end

function Module:sendCustomExposureLog(LayerName)
	if self._exposureLoggingTable[LayerName] == nil then
		self:_logCustomExposure(LayerName)
		self._exposureLoggingTable[LayerName] = true
	end
end

function Module:logLayerExposure(LayerName)
	self._ixpService:LogUserLayerExposure(LayerName)
end

Module.default = Module.new()

return Module