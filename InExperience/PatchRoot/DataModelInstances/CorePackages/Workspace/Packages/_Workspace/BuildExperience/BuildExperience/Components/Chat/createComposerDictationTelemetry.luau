local SendBuildExperienceEventModule = require(script:FindFirstAncestor("BuildExperience").Telemetry.sendBuildExperienceEvent)
local DictationDraftStateModule = require(script.Parent.dictationDraftState)

return function(p1)
	-- upvalues: DictationDraftStateModule (copy), SendBuildExperienceEventModule (copy)
	local Clock = p1.clock or os.clock
	local Draft = p1.draft or DictationDraftStateModule.create()
	local Entry_point = "composer"
	local v1 = nil
	local Floored = 0
	local Config = nil
	
	local function _(p2, p3)
		-- upvalues: p1 (copy), Entry_point (ref), SendBuildExperienceEventModule (upval)
		p3.surface = p1.surface
		p3.entry_point = Entry_point
		SendBuildExperienceEventModule(p2, if p1.getGranularity == nil then {} else p1.getGranularity(), p3)
	end
	
	return {
		logMicTap = function(p2)
			-- upvalues: Entry_point (ref), v1 (ref), p1 (copy), SendBuildExperienceEventModule (upval)
			Entry_point = p2
			v1 = nil
			SendBuildExperienceEventModule("DICTATION_MIC_CLICK", if p1.getGranularity == nil then {} else p1.getGranularity(), { surface = p1.surface, entry_point = Entry_point })
		end,
		logPermission = function(Status)
			-- upvalues: p1 (copy), Entry_point (ref), SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("DICTATION_PERMISSION", if p1.getGranularity == nil then {} else p1.getGranularity(), {
				status = Status,
				surface = p1.surface,
				entry_point = Entry_point
			})
		end,
		logRecordingStart = function()
			-- upvalues: Floored (ref), p1 (copy), Entry_point (ref), SendBuildExperienceEventModule (upval)
			Floored = 0
			SendBuildExperienceEventModule("DICTATION_RECORDING_START", if p1.getGranularity == nil then {} else p1.getGranularity(), {
				mode = "standard",
				surface = p1.surface,
				entry_point = Entry_point
			})
		end,
		logRecordingStop = function(Trigger, p2: number)
			-- upvalues: v1 (ref), Clock (copy), Floored (ref), p1 (copy), Entry_point (ref), SendBuildExperienceEventModule (upval)
			v1 = Clock()
			Floored = math.floor(p2 * 1000)
			SendBuildExperienceEventModule("DICTATION_RECORDING_STOP", if p1.getGranularity == nil then {} else p1.getGranularity(), {
				mode = "standard",
				trigger = Trigger,
				duration_ms = tostring((math.floor(p2 * 1000))),
				surface = p1.surface,
				entry_point = Entry_point
			})
		end,
		logTranscription = function(Outcome, p2)
			-- upvalues: v1 (ref), Clock (copy), Config (ref), p1 (copy), Entry_point (ref), SendBuildExperienceEventModule (upval)
			local config = {
				mode = "standard",
				outcome = Outcome,
				char_count = tostring(p2)
			}
			
			if v1 ~= nil and Outcome ~= "no_speech" then
				config.latency_ms = tostring((math.floor((Clock() - v1) * 1000)))
			end
			v1 = nil
			local Config1 = Config
			Config = nil
			
			if Outcome == "inserted" and Config1 ~= nil then
				config.had_existing_text = tostring(Config1.existingChars > 0)
				config.existing_chars = tostring(Config1.existingChars)
				config.dictation_index = tostring(Config1.index)
			end
			config.surface = p1.surface
			config.entry_point = Entry_point
			SendBuildExperienceEventModule("DICTATION_TRANSCRIPTION", if p1.getGranularity == nil then {} else p1.getGranularity(), config)
		end,
		logError = function(Reason)
			-- upvalues: v1 (ref), p1 (copy), Entry_point (ref), SendBuildExperienceEventModule (upval)
			v1 = nil
			SendBuildExperienceEventModule("DICTATION_ERROR", if p1.getGranularity == nil then {} else p1.getGranularity(), {
				mode = "standard",
				reason = Reason,
				surface = p1.surface,
				entry_point = Entry_point
			})
		end,
		markDictatedText = function(DictatedText, p2, ExistingChars)
			-- upvalues: Draft (copy), Floored (ref), Config (ref)
			if ExistingChars == 0 then
				Draft.dictatedText = nil
				Draft.dictationCount = 0
				Draft.dictatedMs = 0
			end
			Draft.dictatedCharCount = if Draft.dictatedText == nil then p2 else Draft.dictatedCharCount + p2
			Draft.dictatedText = DictatedText
			Draft.dictationCount += 1
			Draft.dictatedMs += Floored
			Floored = 0
			Config = {
				existingChars = ExistingChars,
				index = Draft.dictationCount
			}
		end,
		logSend = function(DictatedText)
			-- upvalues: Draft (copy), p1 (copy), Entry_point (ref), SendBuildExperienceEventModule (upval)
			local DictatedText1 = Draft.dictatedText
			
			if DictatedText1 ~= nil then
				Draft.dictatedText = nil
				Draft.dictationCount = 0
				Draft.dictatedMs = 0
				SendBuildExperienceEventModule("DICTATION_SEND", if p1.getGranularity == nil then {} else p1.getGranularity(), {
					was_edited = tostring(DictatedText ~= DictatedText1),
					dictated_chars = tostring(Draft.dictatedCharCount),
					sent_chars = tostring(#DictatedText),
					dictation_count = tostring(Draft.dictationCount),
					dictated_ms = tostring(Draft.dictatedMs),
					surface = p1.surface,
					entry_point = Entry_point
				})
				
				return
			end
		end
	}
end