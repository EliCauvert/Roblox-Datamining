local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local ReactModule = require(Parent.React)
local FFlagDictationTranscriptionFinished = require(Parent.SharedFlags).FFlagDictationTranscriptionFinished
local DictationAnalyticsModule = require(script.Parent.DictationAnalytics)
local DictationModeModule = require(DictationCore.Dictation.DictationMode)
local Events = DictationAnalyticsModule.Events
local Properties = DictationAnalyticsModule.Properties

return function(p1)
	-- upvalues: ReactModule (copy), Properties (copy), Events (copy), DictationAnalyticsModule (copy), DictationModeModule (copy), FFlagDictationTranscriptionFinished (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), Properties (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.MicClick, { [Properties.SttMode] = p2, [Properties.EntryPoint] = p3 })
			p1.reportStartedCounter(p2, p3)
			
			return
		end
	end, { p1 })
	local UseResult1 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), Properties (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.PermissionPrompt, { [Properties.SttMode] = p2, [Properties.Status] = p3 })
			p1.reportPermissionCounter(p2, p3)
			
			return
		end
	end, { p1 })
	local UseResult2 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), Properties (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.RecordingStart, { [Properties.SttMode] = p2, [Properties.TriggerType] = p3 })
			
			return
		end
	end, { p1 })
	local UseResult3 = ReactModule.useCallback(function(p2, AutoChunk, p3, p4)
		-- upvalues: p1 (copy), Properties (upval), Events (upval), DictationAnalyticsModule (upval)
		if p1 == nil then return end
		p1.fire(Events.RecordingStop, {
			[Properties.SttMode] = p2,
			[Properties.TriggerType] = AutoChunk,
			[Properties.DurationSeconds] = p3,
			[Properties.CharCount] = p4
		})
		
		if AutoChunk ~= DictationAnalyticsModule.TriggerTypes.AutoChunk then
			p1.reportEndedCounter(p2, AutoChunk)
		end
	end, { p1 })
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseRefResult (copy), Properties (upval), DictationModeModule (upval), DictationAnalyticsModule (upval), Events (upval)
		if p1 ~= nil then
			UseRefResult.current = os.clock()
			p1.fire(Events.RecordingStart, {
				[Properties.SttMode] = DictationModeModule.Continuous,
				[Properties.TriggerType] = DictationAnalyticsModule.TriggerTypes.AutoChunk
			})
			
			return
		end
	end, { p1 })
	local UseResult5 = ReactModule.useCallback(function(p2, Continuous, p3)
		-- upvalues: p1 (copy), DictationModeModule (upval), UseRefResult (copy), Properties (upval), DictationAnalyticsModule (upval), Events (upval)
		if p1 == nil then return end
		local CountP11 = #p2
		
		if Continuous == DictationModeModule.Continuous then
			local Current = UseRefResult.current
			p1.fire(Events.RecordingStop, {
				[Properties.SttMode] = DictationModeModule.Continuous,
				[Properties.TriggerType] = DictationAnalyticsModule.TriggerTypes.AutoChunk,
				[Properties.CharCount] = CountP11,
				[Properties.DurationSeconds] = if Current then os.clock() - Current else nil
			})
			UseRefResult.current = nil
		end
		p1.fire(Events.TranscriptionDone, {
			[Properties.SttMode] = Continuous,
			[Properties.Success] = p3,
			[Properties.CharCount] = CountP11
		})
		p1.reportTranscriptionCounter(Continuous, p3)
	end, { p1 })
	local UseResult6 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), Properties (upval), FFlagDictationTranscriptionFinished (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.TranscriptionDone, {
				[Properties.SttMode] = p2,
				[Properties.Success] = false,
				[Properties.ErrorReason] = if FFlagDictationTranscriptionFinished then p3 else nil
			})
			p1.reportTranscriptionCounter(p2, false)
			
			return
		end
	end, { p1 })
	local UseResult7 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), Properties (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.MicToastShown, {
				[Properties.SttMode] = p2,
				[Properties.CanDeepLink] = p3
			})
			
			return
		end
	end, { p1 })
	local UseResult8 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), Properties (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.MicToastActivated, {
				[Properties.SttMode] = p2,
				[Properties.CanDeepLink] = p3
			})
			
			return
		end
	end, { p1 })
	local UseResult9 = ReactModule.useCallback(function(p2, p3)
		-- upvalues: p1 (copy), Properties (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.MicToastDismiss, {
				[Properties.SttMode] = p2,
				[Properties.DismissReason] = p3
			})
			
			return
		end
	end, { p1 })
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), Properties (upval), DictationModeModule (upval), Events (upval)
		if p1 ~= nil then
			p1.fire(Events.SafetyReminderTriggered, { [Properties.SttMode] = DictationModeModule.Continuous })
			p1.reportSafetyReminderCounter()
			
			return
		end
	end, { p1 })
	
	return ReactModule.useMemo(function()
		-- upvalues: UseResult (copy), UseResult1 (copy), UseResult2 (copy), UseResult3 (copy), UseResult4 (copy), UseResult5 (copy), UseResult6 (copy), UseResult7 (copy), UseResult8 (copy), UseResult9 (copy), UseResult10 (copy)
		return {
			logMicClick = UseResult,
			logPermissionResolved = UseResult1,
			logRecordingStart = UseResult2,
			logRecordingStop = UseResult3,
			logSpeechStarted = UseResult4,
			logTranscription = UseResult5,
			logTranscriptionFailed = UseResult6,
			logMicToastShown = UseResult7,
			logMicToastActivated = UseResult8,
			logMicToastDismissed = UseResult9,
			logSafetyReminderTriggered = UseResult10
		}
	end, {
		UseResult, UseResult1, UseResult2, UseResult3, UseResult4, UseResult5,
		UseResult6, UseResult7, UseResult8, UseResult9, UseResult10
	})
end