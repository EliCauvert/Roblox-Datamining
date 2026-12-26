-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local SocialStopwatch = script:FindFirstAncestor("SocialStopwatch")
local Parent = SocialStopwatch.Parent
local HttpService = game:GetService("HttpService")
local TimersFunction = require(Parent.SocialLuaAnalytics).Analytics.Timing.Timers
local _ = require(SocialStopwatch.Events)
local EventModesModule = require(SocialStopwatch.EventModes)
local EventRegisterModule = require(SocialStopwatch.EventRegister)
local LoggingProtocolModule = require(Parent.LoggingProtocol)
local StopwatchTelemetryConfigModule = require(SocialStopwatch.StopwatchTelemetryConfig)
local _ = require(script.Parent.Types)

return function()
	-- upvalues: TimersFunction (copy), LoggingProtocolModule (copy), EventRegisterModule (copy), StopwatchTelemetryConfigModule (copy), EventModesModule (copy), HttpService (copy)
	local StartResults = {}
	local TimersResult = TimersFunction()
	local Default = LoggingProtocolModule.default
	
	local function _(Text)
		-- upvalues: EventRegisterModule (upval)
		local EventRegisterModuleEntry = EventRegisterModule[Text]
		
		if not EventRegisterModuleEntry then
			error("Event not registered: " .. Text)
		end
		return EventRegisterModuleEntry
	end
	
	local _ = function(p1)
		-- upvalues: EventRegisterModule (upval), StartResults (ref), Default (copy), StopwatchTelemetryConfigModule (upval), EventModesModule (upval), TimersResult (copy)
		return function(Key)
			-- upvalues: EventRegisterModule (upval), StartResults (upval), Default (upval), StopwatchTelemetryConfigModule (upval), p1 (copy), EventModesModule (upval), TimersResult (upval)
			local EventRegisterModuleEntry = EventRegisterModule[Key]
			
			if not EventRegisterModuleEntry then
				error("Event not registered: " .. Key)
			end
			local StartResult = StartResults[Key]
			
			if not StartResult then
				Default:logRobloxTelemetryEvent(StopwatchTelemetryConfigModule, { Enum.TelemetryStandardizedField.AddOsInfo }, { count = 1, eventName = `FailedOn{p1}{Key}` })
				
				if EventRegisterModuleEntry.mode == EventModesModule.Strict then
					error(`Cannot {p1} an event that has not been started: {Key}`)
				end
			end
			return if StartResult and TimersResult.getStartTimestamp(StartResult) then {
				startTime = TimersResult.getStartTimestamp(StartResult),
				id = StartResult,
				timeElapsed = TimersResult.getTime(StartResult)
			} else nil
		end
	end
	
	local Str = "Get"
	
	local function Get(Key)
		-- upvalues: EventRegisterModule (upval), StartResults (ref), Default (copy), StopwatchTelemetryConfigModule (upval), Str (copy), EventModesModule (upval), TimersResult (copy)
		local EventRegisterModuleEntry = EventRegisterModule[Key]
		
		if not EventRegisterModuleEntry then
			error("Event not registered: " .. Key)
		end
		local StartResult = StartResults[Key]
		
		if not StartResult then
			Default:logRobloxTelemetryEvent(StopwatchTelemetryConfigModule, { Enum.TelemetryStandardizedField.AddOsInfo }, { count = 1, eventName = `FailedOn{Str}{Key}` })
			
			if EventRegisterModuleEntry.mode == EventModesModule.Strict then
				error(`Cannot {Str} an event that has not been started: {Key}`)
			end
		end
		return if StartResult and TimersResult.getStartTimestamp(StartResult) then {
			startTime = TimersResult.getStartTimestamp(StartResult),
			id = StartResult,
			timeElapsed = TimersResult.getTime(StartResult)
		} else nil
	end
	
	local Str1 = "Stop"
	
	local function v17(Key)
		-- upvalues: EventRegisterModule (upval), StartResults (ref), Default (copy), StopwatchTelemetryConfigModule (upval), Str1 (copy), EventModesModule (upval), TimersResult (copy)
		local EventRegisterModuleEntry = EventRegisterModule[Key]
		
		if not EventRegisterModuleEntry then
			error("Event not registered: " .. Key)
		end
		local StartResult = StartResults[Key]
		
		if not StartResult then
			Default:logRobloxTelemetryEvent(StopwatchTelemetryConfigModule, { Enum.TelemetryStandardizedField.AddOsInfo }, { count = 1, eventName = `FailedOn{Str1}{Key}` })
			
			if EventRegisterModuleEntry.mode == EventModesModule.Strict then
				error(`Cannot {Str1} an event that has not been started: {Key}`)
			end
		end
		return if StartResult and TimersResult.getStartTimestamp(StartResult) then {
			startTime = TimersResult.getStartTimestamp(StartResult),
			id = StartResult,
			timeElapsed = TimersResult.getTime(StartResult)
		} else nil
	end
	
	return {
		start = function(Text, p1)
			-- upvalues: EventRegisterModule (upval), TimersResult (copy), HttpService (upval), StartResults (ref), Default (copy), StopwatchTelemetryConfigModule (upval), EventModesModule (upval)
			local EventRegisterModuleEntry = EventRegisterModule[Text]
			
			if not EventRegisterModuleEntry then
				error("Event not registered: " .. Text)
			end
			local StartResult = TimersResult.start(HttpService:GenerateGUID(false), p1)
			
			if StartResults[Text] then
				Default:logRobloxTelemetryEvent(StopwatchTelemetryConfigModule, { Enum.TelemetryStandardizedField.AddOsInfo }, { count = 1, eventName = `FailedOnStart{Text}` })
				
				if EventRegisterModuleEntry.mode == EventModesModule.Strict then
					error("Cannot start event twice: " .. Text)
				end
			end
			StartResults[Text] = StartResult
			
			return {
				startTime = TimersResult.getStartTimestamp(StartResult),
				id = StartResult
			}
		end,
		get = Get,
		stop = function(Key)
			-- upvalues: v17 (copy), StartResults (ref)
			StartResults[Key] = nil
			
			return (v17(Key))
		end,
		_unsafeClearEventLog = function()
			-- upvalues: StartResults (ref)
			StartResults = {}
		end
	}
end