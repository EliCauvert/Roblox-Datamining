local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local IsEngineFeatureEnabledFunction = require(Parent.EngineSignals.engineMembers).isEngineFeatureEnabled
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local GetAppVersionModule = require(Parent.TelemetryFields.getAppVersion)
local GetPlatformEnumNameModule = require(Parent.TelemetryFields.getPlatformEnumName)
local GetSessionIdModule = require(Parent.TelemetryFields.getSessionId)
local ErrorRecoveryAnalyticsModule = require(script.Parent.ErrorRecoveryAnalytics)
local ErrorRecoveryErrorsModule = require(script.Parent.Generated.ErrorRecoveryErrors)

local function _()
	-- upvalues: IsEngineFeatureEnabledFunction (copy)
	return IsEngineFeatureEnabledFunction("LuaAppRootUnmountRecordStorageKey")
end

local _ = function(p1)
	return if type(p1) == "string" then p1 else nil
end

local function recordFromFields(ReadResult)
	local UnmountMs = ReadResult.unmountMs
	local LastAliveMs = ReadResult.lastAliveMs
	local HiddenMs = ReadResult.hiddenMs
	
	if type(UnmountMs) ~= "number" or type(LastAliveMs) ~= "number" then
		return nil
	elseif HiddenMs == nil or type(HiddenMs) == "number" then
		local SessionId = ReadResult.sessionId
		local SessionId1 = if type(SessionId) == "string" then SessionId else nil
		local AppVersion = ReadResult.appVersion
		local Trigger = ReadResult.trigger
		local Trigger1 = if type(Trigger) == "string" then Trigger else nil
		local Restart = ReadResult.restart
		
		return {
			unmountMs = UnmountMs,
			lastAliveMs = LastAliveMs,
			hiddenMs = if type(HiddenMs) == "number" then HiddenMs else nil,
			heartbeatCapped = ReadResult.heartbeatCapped == true,
			sessionId = SessionId1 or "",
			appVersion = (if type(AppVersion) == "string" then AppVersion else nil) or "",
			trigger = Trigger1,
			restart = if type(Restart) == "string" then Restart else nil
		}
	else
		return nil
	end
end

local Codec = {
	decode = function(p1)
		-- upvalues: TryJsonDecodeFunction (copy), recordFromFields (copy)
		local TryJsonDecodeResult = TryJsonDecodeFunction(p1)
		
		return if type(TryJsonDecodeResult) == "table" and recordFromFields(TryJsonDecodeResult) ~= nil then TryJsonDecodeResult else nil
	end,
	encode = function(p1)
		-- upvalues: EncodeJsonModule (copy)
		return EncodeJsonModule(p1)
	end
}

local function createStoredRecord(p1)
	-- upvalues: CreatePersistedValueModule (copy), Codec (copy), ErrorRecoveryErrorsModule (copy), recordFromFields (copy)
	local Flag = false
	local Flag1 = false
	local PersistedValueModule = CreatePersistedValueModule(p1, {
		key = "LuaAppRootUnmountRecord",
		backend = "appStorage",
		format = "codec",
		identity = "keep",
		codec = Codec,
		onError = function(p2, p3)
			-- upvalues: Flag (ref), Flag1 (ref), ErrorRecoveryErrorsModule (upval)
			Flag = Flag or p2 == "read"
			Flag1 = Flag1 or p2 == "write"
			ErrorRecoveryErrorsModule.report("storage", p3, { source = `ErrorRecovery.unmountRecord.{p2}` })
		end
	})
	
	return {
		didReadFail = function()
			-- upvalues: Flag (ref)
			return Flag
		end,
		read = function()
			-- upvalues: Flag (ref), PersistedValueModule (copy), recordFromFields (upval)
			Flag = false
			local ReadResult = PersistedValueModule.read()
			
			return if type(ReadResult) == "table" then recordFromFields(ReadResult) else nil
		end,
		write = function(p2)
			-- upvalues: PersistedValueModule (copy)
			PersistedValueModule.write(p2)
		end,
		clear = function(): boolean
			-- upvalues: Flag1 (ref), PersistedValueModule (copy)
			Flag1 = false
			PersistedValueModule.clear()
			
			return not Flag1
		end,
		dispose = PersistedValueModule.dispose
	}
end

local _ = function(p1, UnmountMs)
	local ReadResult = p1.read()
	
	return if ReadResult == nil or ReadResult.unmountMs ~= UnmountMs then nil else ReadResult
end

return function(p1)
	-- upvalues: createStoredRecord (copy), IsEngineFeatureEnabledFunction (copy), GetSessionIdModule (copy), GetAppVersionModule (copy), HostFlagsModule (copy), ErrorRecoveryAnalyticsModule (copy), GetPlatformEnumNameModule (copy)
	local List = {}
	local StoredRecord = createStoredRecord(p1)
	table.insert(List, StoredRecord.dispose)
	
	return {
		recordUnmount = function(p2)
			-- upvalues: IsEngineFeatureEnabledFunction (upval), GetSessionIdModule (upval), StoredRecord (copy), List (copy), p1 (copy), GetAppVersionModule (upval), HostFlagsModule (upval)
			if not IsEngineFeatureEnabledFunction("LuaAppRootUnmountRecordStorageKey") then return end
			local SessionIdModule = GetSessionIdModule()
			
			if p2.trigger == "root_unmount" then
				local ReadResult = StoredRecord.read()
				
				if ReadResult and ReadResult.trigger == "boundary" and ReadResult.sessionId == SessionIdModule then return end
			end
			for _, value in List do
				value()
			end
			table.clear(List)
			local WallTimeMillisResult = p1.clock.wallTimeMillis()
			StoredRecord.write({
				unmountMs = WallTimeMillisResult,
				lastAliveMs = WallTimeMillisResult,
				sessionId = SessionIdModule,
				appVersion = GetAppVersionModule(),
				trigger = p2.trigger,
				restart = p2.restart
			})
			local Callback = nil
			Callback = p1.lifecycle.onHide(function()
				-- upvalues: Callback (ref), StoredRecord (upval), WallTimeMillisResult (copy), p1 (upval)
				if Callback then
					Callback()
				end
				local ReadResult = StoredRecord.read()
				local ReadResult1 = if ReadResult == nil or ReadResult.unmountMs ~= WallTimeMillisResult then nil else ReadResult
				
				if ReadResult1 ~= nil and ReadResult1.hiddenMs == nil then
					ReadResult1.hiddenMs = p1.clock.wallTimeMillis()
					StoredRecord.write(ReadResult1)
					
					return
				end
			end)
			table.insert(List, Callback)
			local HostFlagsModuleResult = HostFlagsModule()
			local ScaledFIntLuaAppRootUnmountHeartbeatMaxSeconds = HostFlagsModuleResult.FIntLuaAppRootUnmountHeartbeatMaxSeconds * 1000
			local ScaledFIntLuaAppRootUnmountHeartbeatFastWindowSeconds = HostFlagsModuleResult.FIntLuaAppRootUnmountHeartbeatFastWindowSeconds * 1000
			local DelayResult = nil
			
			local function beat()
				-- upvalues: StoredRecord (upval), WallTimeMillisResult (copy), p1 (upval), ScaledFIntLuaAppRootUnmountHeartbeatMaxSeconds (copy), DelayResult (ref), ScaledFIntLuaAppRootUnmountHeartbeatFastWindowSeconds (copy), HostFlagsModuleResult (copy), beat (copy)
				local ReadResult = StoredRecord.read()
				local ReadResult1 = if ReadResult == nil or ReadResult.unmountMs ~= WallTimeMillisResult then nil else ReadResult
				
				if ReadResult1 == nil and not StoredRecord.didReadFail() then return end
				local WallTimeMillisResult1 = p1.clock.wallTimeMillis()
				
				if ScaledFIntLuaAppRootUnmountHeartbeatMaxSeconds > WallTimeMillisResult1 - WallTimeMillisResult then
					if ReadResult1 ~= nil then
						ReadResult1.lastAliveMs = WallTimeMillisResult1
						StoredRecord.write(ReadResult1)
					end
					DelayResult = p1.clock.delay(if WallTimeMillisResult1 - WallTimeMillisResult < ScaledFIntLuaAppRootUnmountHeartbeatFastWindowSeconds then HostFlagsModuleResult.FIntLuaAppRootUnmountHeartbeatIntervalSeconds else HostFlagsModuleResult.FIntLuaAppRootUnmountHeartbeatSlowIntervalSeconds, beat)
					
					return
				elseif ReadResult1 ~= nil then
					ReadResult1.lastAliveMs = WallTimeMillisResult + ScaledFIntLuaAppRootUnmountHeartbeatMaxSeconds
					ReadResult1.heartbeatCapped = true
					StoredRecord.write(ReadResult1)
				end
			end
			
			DelayResult = p1.clock.delay(HostFlagsModuleResult.FIntLuaAppRootUnmountHeartbeatIntervalSeconds, beat)
			table.insert(List, function()
				-- upvalues: DelayResult (ref)
				if DelayResult then
					DelayResult()
				end
			end)
		end,
		reportPreviousUnmount = function()
			-- upvalues: IsEngineFeatureEnabledFunction (upval), StoredRecord (copy), ErrorRecoveryAnalyticsModule (upval), p1 (copy), GetSessionIdModule (upval), GetPlatformEnumNameModule (upval)
			if not IsEngineFeatureEnabledFunction("LuaAppRootUnmountRecordStorageKey") then return end
			local ReadResult = StoredRecord.read()
			
			if ReadResult == nil then return end
			if StoredRecord.clear() then
				local HiddenMs = ReadResult.hiddenMs
				ErrorRecoveryAnalyticsModule.sendLuaAppRootUnmountQuitTiming({
					msUnmountToLastAlive = ReadResult.lastAliveMs - ReadResult.unmountMs,
					msUnmountToHidden = if HiddenMs then HiddenMs - ReadResult.unmountMs else nil,
					msUnmountToRelaunch = p1.clock.wallTimeMillis() - ReadResult.unmountMs,
					wasHidden = if HiddenMs == nil then 0 else 1,
					heartbeatCapped = if ReadResult.heartbeatCapped == true then 1 else 0,
					isSameSession = if ReadResult.sessionId == GetSessionIdModule() then 1 else 0,
					previousSessionId = ReadResult.sessionId,
					previousAppVersion = ReadResult.appVersion,
					platform = GetPlatformEnumNameModule(),
					trigger = ReadResult.trigger or "root_unmount",
					restart = ReadResult.restart
				})
				
				return
			end
		end,
		stop = function()
			-- upvalues: List (copy)
			for _, value in List do
				value()
			end
			table.clear(List)
		end
	}
end