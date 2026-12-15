local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Components.Chat.createComposerDictationTelemetry)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.Chat.getPasteOutcome)
local GetAttachmentEventParametersModule = require(script.Parent.getAttachmentEventParameters)
local SendBuildExperienceEventModule = require(script.Parent.sendBuildExperienceEvent)
local _ = require(BuildExperience.FilePicker.readTextFileAsync)
local _ = require(BuildExperience.FilePicker.startPickedImageUpload)

local function _(List, Capture)
	for _, value in List do
		if value.capture == Capture then
			return value
		end
	end
	return nil
end

local config = {
	sizeBytes = true,
	sizeUtf16 = true,
	encodedSizeBytes = true
}
local list = { "sizeBytes", "sizeUtf16", "encodedSizeBytes", "assetId" }

local _ = function(Id)
	-- upvalues: GetAttachmentEventParametersModule (copy)
	return GetAttachmentEventParametersModule.forImage({ id = Id })
end

local _ = function(p1: number): string
	return (tostring((math.max(0, (math.round(p1 * 1000))))))
end

local _ = function(p1, Key, p2: number)
	if p2 ~= nil then
		p1[Key] = tostring((math.max(0, (math.round(p2 * 1000)))))
	end
end

local _ = function(p1, Key, Value: number)
	if Value ~= nil then
		p1[Key] = tostring((math.round(Value)))
	end
end

local function setPickedImageDurations(p1, Durations)
	local LoadSeconds = Durations.loadSeconds
	local UploadSeconds = Durations.uploadSeconds
	local LoadSecondsDelta = if LoadSeconds == nil then nil else LoadSeconds - (Durations.compressSeconds or 0)
	
	if LoadSecondsDelta ~= nil then
		p1.loadMs = tostring((math.max(0, (math.round(LoadSecondsDelta * 1000)))))
	end
	local CompressSeconds: number = Durations.compressSeconds
	
	if CompressSeconds ~= nil then
		p1.compressMs = tostring((math.max(0, (math.round(CompressSeconds * 1000)))))
	end
	local ReadSeconds: number = Durations.readSeconds
	
	if ReadSeconds ~= nil then
		p1.readMs = tostring((math.max(0, (math.round(ReadSeconds * 1000)))))
	end
	local UploadSecondsDelta = if UploadSeconds == nil then nil else UploadSeconds - (Durations.readSeconds or 0)
	
	if UploadSecondsDelta ~= nil then
		p1.uploadMs = tostring((math.max(0, (math.round(UploadSecondsDelta * 1000)))))
	end
	local ModerationSeconds: number = Durations.moderationSeconds
	
	if ModerationSeconds ~= nil then
		p1.moderationMs = tostring((math.max(0, (math.round(ModerationSeconds * 1000)))))
	end
end

local _ = function(p1, p2)
	if p2 ~= nil then
		local SizeBytes: number = p2.sizeBytes
		
		if SizeBytes ~= nil then
			p1.sizeBytes = tostring((math.round(SizeBytes)))
		end
		local SizeUtf16: number = p2.sizeUtf16
		
		if SizeUtf16 ~= nil then
			p1.sizeUtf16 = tostring((math.round(SizeUtf16)))
		end
	end
end

local function setPickedImageDetails(p1, Details)
	if Details == nil then return end
	local SizeBytes: number = Details.sizeBytes
	
	if SizeBytes ~= nil then
		p1.sizeBytes = tostring((math.round(SizeBytes)))
	end
	local Encoding = Details.encoding
	
	if Encoding == nil then return end
	local MimeType = Encoding.mimeType
	
	if MimeType ~= nil then
		p1.encodedMimeType = MimeType
	end
	local SizeBytes1: number = Encoding.sizeBytes
	
	if SizeBytes1 ~= nil then
		p1.encodedSizeBytes = tostring((math.round(SizeBytes1)))
	end
	local Resolution = Encoding.resolution
	
	if Resolution ~= nil then
		local X: number = Resolution.X
		
		if X ~= nil then
			p1.encodedWidth = tostring((math.round(X)))
		end
		local Y: number = Resolution.Y
		
		if Y ~= nil then
			p1.encodedHeight = tostring((math.round(Y)))
		end
	end
	local Quality: number = Encoding.quality
	
	if Quality ~= nil then
		p1.encodeQuality = tostring((math.round(Quality)))
	end
	local Attempts: number = Encoding.attempts
	
	if Attempts ~= nil then
		p1.encodeAttempts = tostring((math.round(Attempts)))
	end
	p1.encodeBudgetUnreachable = tostring(Encoding.isBudgetUnreachable)
end

local function createAttachmentTelemetry(p1)
	-- upvalues: SendBuildExperienceEventModule (copy), list (copy), GetAttachmentEventParametersModule (copy), setPickedImageDetails (copy), setPickedImageDurations (copy), ChatTypesModule (copy), config (copy)
	local Callback = p1 or os.clock
	local t = {}
	local List = {}
	
	local function _(Value)
		-- upvalues: t (copy), List (copy)
		t[Value] = nil
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex ~= nil then
			table.remove(List, FoundIndex)
		end
	end
	
	local _ = function(Value, p2)
		-- upvalues: t (copy), List (copy)
		t[Value] = nil
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex ~= nil then
			table.remove(List, FoundIndex)
		end
		t[Value] = p2
		table.insert(List, Value)
		
		if #List > 64 then
			t[table.remove(List, 1)] = nil
		end
	end
	
	local function getParameters(Tbl)
		-- upvalues: t (copy)
		local Copy = table.clone(Tbl)
		local AttachmentId = Tbl.attachmentId
		local Entry = if AttachmentId == nil then nil else t[AttachmentId]
		
		if Entry ~= nil then
			for i, parameter in Entry.parameters do
				if Copy[i] == nil then
					Copy[i] = parameter
				end
			end
		end
		return Copy
	end
	
	local function logAdded(p2, Tbl, Surface, p3)
		-- upvalues: Callback (copy), t (copy), List (copy), SendBuildExperienceEventModule (upval)
		local AttachmentId = Tbl.attachmentId
		
		if AttachmentId ~= nil then
			local config = {
				attempt = 1,
				parameters = table.clone(Tbl),
				loadingSince = if p3 then Callback() else nil
			}
			t[AttachmentId] = nil
			local FoundIndex: number? = table.find(List, AttachmentId)
			
			if FoundIndex ~= nil then
				table.remove(List, FoundIndex)
			end
			t[AttachmentId] = config
			table.insert(List, AttachmentId)
			
			if #List > 64 then
				t[table.remove(List, 1)] = nil
			end
		end
		local Copy = table.clone(Tbl)
		Copy.surface = Surface
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_ADDED", p2, Copy)
	end
	
	local _ = function(p2)
		-- upvalues: t (copy)
		local AttachmentId = p2.attachmentId
		
		return if AttachmentId == nil then nil else t[AttachmentId]
	end
	
	local _ = function(p2, p3)
		-- upvalues: t (copy), list (upval)
		local AttachmentId = p2.attachmentId
		local Entry = if AttachmentId == nil then nil else t[AttachmentId]
		
		if Entry == nil then return end
		for _, value in list do
			Entry.parameters[value] = p3[value] or Entry.parameters[value]
		end
	end
	
	local function getAttemptParameters(ForImageResult)
		-- upvalues: t (copy)
		local AttachmentId = ForImageResult.attachmentId
		local Entry = if AttachmentId == nil then nil else t[AttachmentId]
		
		return if Entry == nil then {} else { attempt = tostring(Entry.attempt) }
	end
	
	local function logLoaded(p4, ForImageResult, List)
		-- upvalues: getParameters (copy), t (copy), list (upval), SendBuildExperienceEventModule (upval)
		local Parameters = getParameters(ForImageResult)
		
		for i, value in List do
			Parameters[i] = value
		end
		local AttachmentId = ForImageResult.attachmentId
		local Entry = if AttachmentId == nil then nil else t[AttachmentId]
		
		if Entry ~= nil then
			for _, value1 in list do
				Entry.parameters[value1] = List[value1] or Entry.parameters[value1]
			end
		end
		local AttachmentId1 = ForImageResult.attachmentId
		local Entry1 = if AttachmentId1 == nil then nil else t[AttachmentId1]
		
		if Entry1 ~= nil then
			Entry1.loadingSince = nil
			Entry1.getLoadingStep = nil
		end
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_LOADED", p4, Parameters)
	end
	
	local function logLoadFailed(p5, ForImageResult, Error, IsRetryablePickedImageError, List)
		-- upvalues: getParameters (copy), t (copy), SendBuildExperienceEventModule (upval)
		local Parameters = getParameters(ForImageResult)
		
		if List ~= nil then
			for i, value in List do
				Parameters[i] = value
			end
		end
		Parameters.error = Error
		Parameters.retryable = tostring(IsRetryablePickedImageError)
		local AttachmentId = ForImageResult.attachmentId
		local Entry = if AttachmentId == nil then nil else t[AttachmentId]
		
		if Entry ~= nil then
			Entry.loadingSince = nil
		end
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_LOAD_FAILED", p5, Parameters)
	end
	
	return {
		logAdded = logAdded,
		logResourceAdded = function(p6, p7, p8, p9)
			-- upvalues: GetAttachmentEventParametersModule (upval), logAdded (copy)
			local ForResourceResult = GetAttachmentEventParametersModule.forResource(p7)
			
			if p9 ~= nil then
				ForResourceResult = GetAttachmentEventParametersModule.withPickedFile(ForResourceResult, p9)
			end
			logAdded(p6, ForResourceResult, p8 or "other", p9 ~= nil)
		end,
		logImageAdded = function(p6, p7, p8, p9)
			-- upvalues: GetAttachmentEventParametersModule (upval), logAdded (copy)
			local ForImageResult = GetAttachmentEventParametersModule.forImage(p7)
			
			if p9 ~= nil then
				ForImageResult = GetAttachmentEventParametersModule.withPickedFile(ForImageResult, p9)
			end
			logAdded(p6, ForImageResult, p8 or "other", true)
		end,
		logRemoved = function(p6, p7, State)
			-- upvalues: getParameters (copy), t (copy), Callback (copy), List (copy), SendBuildExperienceEventModule (upval)
			local Parameters = getParameters(p7)
			
			if State ~= nil then
				Parameters.state = State
			end
			local AttachmentId = p7.attachmentId
			local Entry = if AttachmentId == nil then nil else t[AttachmentId]
			local LoadingSince = if Entry == nil then nil else Entry.loadingSince
			
			if State == "Loading" and LoadingSince ~= nil then
				Parameters.loadingMs = tostring((math.max(0, (math.round((Callback() - LoadingSince) * 1000)))))
			end
			local GetLoadingStep = if Entry == nil then nil else Entry.getLoadingStep
			local LoadingStep = if State == "Loading" and GetLoadingStep ~= nil then GetLoadingStep() else nil
			
			if LoadingStep ~= nil then
				Parameters.step = LoadingStep
			end
			if AttachmentId ~= nil then
				t[AttachmentId] = nil
				local FoundIndex: number? = table.find(List, AttachmentId)
				
				if FoundIndex ~= nil then
					table.remove(List, FoundIndex)
				end
			end
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_REMOVED", p6, Parameters)
		end,
		logRetryClick = function(p6, p7)
			-- upvalues: t (copy), Callback (copy), SendBuildExperienceEventModule (upval), getParameters (copy)
			local AttachmentId = p7.attachmentId
			local Entry = if AttachmentId == nil then nil else t[AttachmentId]
			
			if Entry ~= nil then
				Entry.loadingSince = Callback()
				Entry.attempt += 1
			end
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_RETRY_CLICK", p6, (getParameters(p7)))
		end,
		logPickedImageUpdate = function(p6, Id, p7)
			-- upvalues: GetAttachmentEventParametersModule (upval), setPickedImageDetails (upval), t (copy), list (upval), setPickedImageDurations (upval), logLoaded (copy), logLoadFailed (copy), ChatTypesModule (upval)
			local ForImageResult = GetAttachmentEventParametersModule.forImage({ id = Id })
			
			if p7.status == "Loaded" then
				local t1 = {}
				setPickedImageDetails(t1, p7.details)
				local AttachmentId = ForImageResult.attachmentId
				local Entry = if AttachmentId == nil then nil else t[AttachmentId]
				
				if Entry == nil then return end
				for _, value in list do
					Entry.parameters[value] = t1[value] or Entry.parameters[value]
				end
				return
			else
				if p7.status == "Approved" then
					local config = { assetId = p7.assetId, attempt = tostring(p7.attempt) }
					setPickedImageDetails(config, p7.details)
					setPickedImageDurations(config, p7.durations)
					logLoaded(p6, ForImageResult, config)
					
					return
				end
				if p7.status == "Failed" then
					local config = { assetId = p7.assetId, attempt = tostring(p7.attempt) }
					setPickedImageDurations(config, p7.durations)
					setPickedImageDetails(config, p7.details)
					local AttachmentId = ForImageResult.attachmentId
					local Entry = if AttachmentId == nil then nil else t[AttachmentId]
					
					if Entry ~= nil then
						for _, value1 in list do
							Entry.parameters[value1] = config[value1] or Entry.parameters[value1]
						end
					end
					logLoadFailed(p6, ForImageResult, p7.error, ChatTypesModule.isRetryablePickedImageError(p7.error), config)
				end
			end
		end,
		watchPickedImageUpload = function(Id, GetLoadingStep)
			-- upvalues: GetAttachmentEventParametersModule (upval), t (copy)
			local AttachmentId = GetAttachmentEventParametersModule.forImage({ id = Id }).attachmentId
			local Entry = if AttachmentId == nil then nil else t[AttachmentId]
			
			if Entry ~= nil then
				Entry.getLoadingStep = GetLoadingStep
			end
		end,
		logTextFileSettled = function(p8, p9, p10, p11: number)
			-- upvalues: GetAttachmentEventParametersModule (upval), logLoaded (copy), t (copy), list (upval), logLoadFailed (copy)
			local ForResourceResult = GetAttachmentEventParametersModule.forResource(p9)
			local LoadError = if p9.type == "resource" then p9.loadError else nil
			local config = { attempt = "1" }
			
			if p11 ~= nil then
				config.loadMs = tostring((math.max(0, (math.round(p11 * 1000)))))
			end
			if p10 ~= nil then
				local SizeBytes: number = p10.sizeBytes
				
				if SizeBytes ~= nil then
					config.sizeBytes = tostring((math.round(SizeBytes)))
				end
				local SizeUtf16: number = p10.sizeUtf16
				
				if SizeUtf16 ~= nil then
					config.sizeUtf16 = tostring((math.round(SizeUtf16)))
				end
			end
			if LoadError == nil then
				logLoaded(p8, ForResourceResult, config)
				
				return
			end
			local AttachmentId = ForResourceResult.attachmentId
			local Entry = if AttachmentId == nil then nil else t[AttachmentId]
			
			if Entry ~= nil then
				for _, value in list do
					Entry.parameters[value] = config[value] or Entry.parameters[value]
				end
			end
			logLoadFailed(p8, ForResourceResult, LoadError, false, config)
		end,
		logSent = function(p12, p13)
			-- upvalues: SendBuildExperienceEventModule (upval), getParameters (copy), GetAttachmentEventParametersModule (upval)
			local Images = p13.images or {}
			local ResourceAttachments = p13.resourceAttachments or {}
			for _, image in Images do
				SendBuildExperienceEventModule("CHAT_ATTACHMENT_SENT", p12, (getParameters(GetAttachmentEventParametersModule.forImage(image))))
			end
			for _, resourceAttachment in ResourceAttachments do
				SendBuildExperienceEventModule("CHAT_ATTACHMENT_SENT", p12, (getParameters(GetAttachmentEventParametersModule.forResource(resourceAttachment))))
			end
		end,
		logPreviewOpen = function(p14, List, PreviewFrom)
			-- upvalues: getParameters (copy), config (upval), SendBuildExperienceEventModule (upval)
			local t = {}
			
			if PreviewFrom == "Composer" then
				t = getParameters(List)
			else
				local IsPhoto: boolean = List.kind == "Photo" or List.kind == "Capture"
				for i, value in List do
					if not config[i] and (not IsPhoto or i ~= "attachmentId") then
						t[i] = value
					end
				end
			end
			t.previewFrom = PreviewFrom
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_PREVIEW_OPEN", p14, t)
		end,
		logPasteDetected = function(p15, p16, Outcome, p17, p18)
			-- upvalues: SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("CHAT_PASTE_DETECTED", p15, {
				surface = p18 or "other",
				characterCount = tostring(p16),
				outcome = Outcome,
				atMaxAttachments = tostring(p17)
			})
		end,
		logCaptureUploaded = function(p15, List, Capture, AssetId, p16: number)
			-- upvalues: GetAttachmentEventParametersModule (upval), getAttemptParameters (copy), logLoaded (copy)
			local v1 = nil
			
			for _, value in List do
				if value.capture == Capture then
					v1 = value
					break
				end
			end
			if v1 == nil then return end
			local ForImageResult = GetAttachmentEventParametersModule.forImage(v1)
			local AttemptParameters = getAttemptParameters(ForImageResult)
			
			if p16 ~= nil then
				AttemptParameters.uploadMs = tostring((math.max(0, (math.round(p16 * 1000)))))
			end
			AttemptParameters.assetId = AssetId
			logLoaded(p15, ForImageResult, AttemptParameters)
		end,
		logCaptureUploadFailed = function(p17, List, Capture, p18, p19: number)
			-- upvalues: GetAttachmentEventParametersModule (upval), getAttemptParameters (copy), logLoadFailed (copy)
			local v2 = nil
			
			for _, value in List do
				if value.capture == Capture then
					v2 = value
					break
				end
			end
			if v2 == nil then return end
			local ForImageResult = GetAttachmentEventParametersModule.forImage(v2)
			local AttemptParameters = getAttemptParameters(ForImageResult)
			
			if p19 ~= nil then
				AttemptParameters.uploadMs = tostring((math.max(0, (math.round(p19 * 1000)))))
			end
			logLoadFailed(p17, ForImageResult, if p18 == "Upload timed out" then "UploadTimedOut" else "UploadFailed", true, AttemptParameters)
		end
	}
end

local v2 = nil

return {
	create = createAttachmentTelemetry,
	get = function()
		-- upvalues: v2 (ref), createAttachmentTelemetry (copy)
		local v3 = v2
		
		if v3 == nil then
			local AttachmentTelemetry = createAttachmentTelemetry()
			v2 = AttachmentTelemetry
			
			return AttachmentTelemetry
		else
			return v3
		end
	end
}