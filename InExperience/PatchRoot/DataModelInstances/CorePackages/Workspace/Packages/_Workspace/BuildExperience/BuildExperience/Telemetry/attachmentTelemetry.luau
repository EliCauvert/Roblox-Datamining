-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Components.Chat.createComposerDictationTelemetry)
local ChatTypesModule = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.Chat.getPasteOutcome)
local GetAttachmentEventParametersModule = require(script.Parent.getAttachmentEventParameters)
local SendBuildExperienceEventModule = require(script.Parent.sendBuildExperienceEvent)
local _ = require(BuildExperience.FilePicker.readTextFileAsync)
local _ = require(BuildExperience.FilePicker.startPickedImageUpload)

local function findCaptureImage(List, Capture)
	for _, Value in List do
		if Value.capture == Capture then
			return Value
		end
	end
	return nil
end

local Set = {
	sizeBytes = true,
	sizeUtf16 = true,
	encodedSizeBytes = true
}
local List = { "sizeBytes", "sizeUtf16", "encodedSizeBytes", "assetId" }

local function getPickedImageParameters(Id) --[[ Line: 126 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetAttachmentEventParametersModule (copy)
	return GetAttachmentEventParametersModule.forImage({ id = Id })
end

local function getMilliseconds(Scale: number): string --[[ Line: 130 | Recovered 10 calls inlined by the compiler ]]
	return (tostring((math.max(0, (math.round(Scale * 1000))))))
end

local function setMilliseconds(p1, Key, CompressSeconds: number) --[[ Line: 134 | Recovered 8 calls inlined by the compiler ]]
	-- upvalues: getMilliseconds (copy)
	if CompressSeconds ~= nil then
		p1[Key] = getMilliseconds(CompressSeconds)
	end
end

local function setNumber(p1, Key, Value: number) --[[ Line: 140 | Recovered 10 calls inlined by the compiler ]]
	if Value ~= nil then
		p1[Key] = tostring((math.round(Value)))
	end
end

local function setPickedImageDurations(p1, Durations)
	-- upvalues: getMilliseconds (copy), setMilliseconds (copy)
	local LoadSeconds = Durations.loadSeconds
	local UploadSeconds = Durations.uploadSeconds
	local LoadSecondsDelta = if LoadSeconds == nil then nil else LoadSeconds - (Durations.compressSeconds or 0)
	setMilliseconds(p1, "loadMs", LoadSecondsDelta)
	local CompressSeconds: number = Durations.compressSeconds
	setMilliseconds(p1, "compressMs", CompressSeconds)
	local ReadSeconds: number = Durations.readSeconds
	setMilliseconds(p1, "readMs", ReadSeconds)
	local UploadSecondsDelta = if UploadSeconds == nil then nil else UploadSeconds - (Durations.readSeconds or 0)
	setMilliseconds(p1, "uploadMs", UploadSecondsDelta)
	local ModerationSeconds: number = Durations.moderationSeconds
	setMilliseconds(p1, "moderationMs", ModerationSeconds)
end

local function setTextFileSize(p1, p2)
	-- upvalues: setNumber (copy)
	if p2 ~= nil then
		local SizeBytes: number = p2.sizeBytes
		setNumber(p1, "sizeBytes", SizeBytes)
		local SizeUtf16: number = p2.sizeUtf16
		setNumber(p1, "sizeUtf16", SizeUtf16)
	end
end

local function setPickedImageDetails(p1, Details)
	-- upvalues: setNumber (copy)
	if Details == nil then return end
	local SizeBytes: number = Details.sizeBytes
	setNumber(p1, "sizeBytes", SizeBytes)
	local Encoding = Details.encoding
	
	if Encoding == nil then return end
	local MimeType = Encoding.mimeType
	
	if MimeType ~= nil then
		p1.encodedMimeType = MimeType
	end
	local SizeBytes1: number = Encoding.sizeBytes
	setNumber(p1, "encodedSizeBytes", SizeBytes1)
	local Resolution = Encoding.resolution
	
	if Resolution ~= nil then
		local X: number = Resolution.X
		setNumber(p1, "encodedWidth", X)
		local Y: number = Resolution.Y
		setNumber(p1, "encodedHeight", Y)
	end
	local Quality: number = Encoding.quality
	setNumber(p1, "encodeQuality", Quality)
	local Attempts: number = Encoding.attempts
	setNumber(p1, "encodeAttempts", Attempts)
	p1.encodeBudgetUnreachable = tostring(Encoding.isBudgetUnreachable)
end

local function createAttachmentTelemetry(p1)
	-- upvalues: SendBuildExperienceEventModule (copy), List (copy), GetAttachmentEventParametersModule (copy), setPickedImageDetails (copy), setPickedImageDurations (copy), ChatTypesModule (copy), Set (copy), getMilliseconds (copy), getPickedImageParameters (copy), setNumber (copy), setMilliseconds (copy)
	local Callback = p1 or os.clock
	local T = {}
	local List1 = {}
	
	local function forgetRecord(Value) --[[ Line: 203 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: T (copy), List1 (copy)
		T[Value] = nil
		local FoundIndex: number? = table.find(List1, Value)
		
		if FoundIndex ~= nil then
			table.remove(List1, FoundIndex)
		end
	end
	
	local function keepRecord(AttachmentId, p2) --[[ Line: 211 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T (copy), List1 (copy), forgetRecord (copy)
		forgetRecord(AttachmentId)
		T[AttachmentId] = p2
		table.insert(List1, AttachmentId)
		
		if #List1 > 64 then
			T[table.remove(List1, 1)] = nil
		end
	end
	
	local function getParameters(Tbl)
		-- upvalues: T (copy)
		local Copy = table.clone(Tbl)
		local AttachmentId = Tbl.attachmentId
		local Entry = if AttachmentId == nil then nil else T[AttachmentId]
		
		if Entry ~= nil then
			for i, Parameter in Entry.parameters do
				if Copy[i] == nil then
					Copy[i] = Parameter
				end
			end
		end
		return Copy
	end
	
	local function logAdded(p2, Tbl, Surface, p3)
		-- upvalues: Callback (copy), T (copy), List1 (copy), SendBuildExperienceEventModule (upval), forgetRecord (copy), keepRecord (copy)
		local AttachmentId = Tbl.attachmentId
		
		if AttachmentId ~= nil then
			local Data = {
				attempt = 1,
				parameters = table.clone(Tbl),
				loadingSince = if p3 then Callback() else nil
			}
			keepRecord(AttachmentId, Data)
		end
		local Copy = table.clone(Tbl)
		Copy.surface = Surface
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_ADDED", p2, Copy)
	end
	
	local function getRecord(ForImageResult) --[[ Line: 249 | Recovered 10 calls inlined by the compiler ]]
		-- upvalues: T (copy)
		local AttachmentId = ForImageResult.attachmentId
		
		return if AttachmentId == nil then nil else T[AttachmentId]
	end
	
	local function keepKnownParameters(ForImageResult, p2) --[[ Line: 255 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: T (copy), List (upval), getRecord (copy)
		local Record = getRecord(ForImageResult)
		
		if Record == nil then return end
		for _, Value in List do
			Record.parameters[Value] = p2[Value] or Record.parameters[Value]
		end
	end
	
	local function getAttemptParameters(ForImageResult)
		-- upvalues: T (copy), getRecord (copy)
		local Record = getRecord(ForImageResult)
		
		return if Record == nil then {} else { attempt = tostring(Record.attempt) }
	end
	
	local function logLoaded(p3, ForImageResult, List1)
		-- upvalues: getParameters (copy), T (copy), List (upval), SendBuildExperienceEventModule (upval), getRecord (copy), keepKnownParameters (copy)
		local Parameters = getParameters(ForImageResult)
		
		for i, Value in List1 do
			Parameters[i] = Value
		end
		keepKnownParameters(ForImageResult, List1)
		local Record = getRecord(ForImageResult)
		
		if Record ~= nil then
			Record.loadingSince = nil
			Record.getLoadingStep = nil
		end
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_LOADED", p3, Parameters)
	end
	
	local function logLoadFailed(p4, ForImageResult, Error, IsRetryablePickedImageError, List)
		-- upvalues: getParameters (copy), T (copy), SendBuildExperienceEventModule (upval), getRecord (copy)
		local Parameters = getParameters(ForImageResult)
		
		if List ~= nil then
			for i, Value in List do
				Parameters[i] = Value
			end
		end
		Parameters.error = Error
		Parameters.retryable = tostring(IsRetryablePickedImageError)
		local Record = getRecord(ForImageResult)
		
		if Record ~= nil then
			Record.loadingSince = nil
		end
		SendBuildExperienceEventModule("CHAT_ATTACHMENT_LOAD_FAILED", p4, Parameters)
	end
	
	return {
		logAdded = logAdded,
		logResourceAdded = function(p5, p6, p7, p8)
			-- upvalues: GetAttachmentEventParametersModule (upval), logAdded (copy)
			local ForResourceResult = GetAttachmentEventParametersModule.forResource(p6)
			
			if p8 ~= nil then
				ForResourceResult = GetAttachmentEventParametersModule.withPickedFile(ForResourceResult, p8)
			end
			logAdded(p5, ForResourceResult, p7 or "other", p8 ~= nil)
		end,
		logImageAdded = function(p5, p6, p7, p8)
			-- upvalues: GetAttachmentEventParametersModule (upval), logAdded (copy)
			local ForImageResult = GetAttachmentEventParametersModule.forImage(p6)
			
			if p8 ~= nil then
				ForImageResult = GetAttachmentEventParametersModule.withPickedFile(ForImageResult, p8)
			end
			logAdded(p5, ForImageResult, p7 or "other", true)
		end,
		logRemoved = function(p5, p6, State)
			-- upvalues: getParameters (copy), T (copy), Callback (copy), List1 (copy), SendBuildExperienceEventModule (upval), forgetRecord (copy), getMilliseconds (upval)
			local Parameters = getParameters(p6)
			
			if State ~= nil then
				Parameters.state = State
			end
			local AttachmentId = p6.attachmentId
			local Entry = if AttachmentId == nil then nil else T[AttachmentId]
			local LoadingSince = if Entry == nil then nil else Entry.loadingSince
			
			if State == "Loading" and LoadingSince ~= nil then
				Parameters.loadingMs = getMilliseconds(Callback() - LoadingSince)
			end
			local GetLoadingStep = if Entry == nil then nil else Entry.getLoadingStep
			local LoadingStep = if State == "Loading" and GetLoadingStep ~= nil then GetLoadingStep() else nil
			
			if LoadingStep ~= nil then
				Parameters.step = LoadingStep
			end
			if AttachmentId ~= nil then
				forgetRecord(AttachmentId)
			end
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_REMOVED", p5, Parameters)
		end,
		logRetryClick = function(p5, p6)
			-- upvalues: T (copy), Callback (copy), SendBuildExperienceEventModule (upval), getParameters (copy), getRecord (copy)
			local Record = getRecord(p6)
			
			if Record ~= nil then
				Record.loadingSince = Callback()
				Record.attempt += 1
			end
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_RETRY_CLICK", p5, (getParameters(p6)))
		end,
		logPickedImageUpdate = function(p5, Id, p6)
			-- upvalues: GetAttachmentEventParametersModule (upval), setPickedImageDetails (upval), T (copy), List (upval), setPickedImageDurations (upval), logLoaded (copy), logLoadFailed (copy), ChatTypesModule (upval), getRecord (copy), keepKnownParameters (copy)
			local ForImageResult = GetAttachmentEventParametersModule.forImage({ id = Id })
			
			if p6.status == "Loaded" then
				local T1 = {}
				setPickedImageDetails(T1, p6.details)
				local Record = getRecord(ForImageResult)
				
				if Record == nil then return end
				for _, Value in List do
					Record.parameters[Value] = T1[Value] or Record.parameters[Value]
				end
			else
				if p6.status == "Approved" then
					local Data = { assetId = p6.assetId, attempt = tostring(p6.attempt) }
					setPickedImageDetails(Data, p6.details)
					setPickedImageDurations(Data, p6.durations)
					logLoaded(p5, ForImageResult, Data)
					
					return
				end
				if p6.status == "Failed" then
					local Data = { assetId = p6.assetId, attempt = tostring(p6.attempt) }
					setPickedImageDurations(Data, p6.durations)
					setPickedImageDetails(Data, p6.details)
					keepKnownParameters(ForImageResult, Data)
					logLoadFailed(p5, ForImageResult, p6.error, ChatTypesModule.isRetryablePickedImageError(p6.error), Data)
				end
			end
		end,
		watchPickedImageUpload = function(Id, GetLoadingStep)
			-- upvalues: GetAttachmentEventParametersModule (upval), T (copy), getRecord (copy), getPickedImageParameters (upval)
			local Record = getRecord(getPickedImageParameters(Id))
			
			if Record ~= nil then
				Record.getLoadingStep = GetLoadingStep
			end
		end,
		logTextFileSettled = function(p7, p8, p9, p10: number)
			-- upvalues: GetAttachmentEventParametersModule (upval), logLoaded (copy), T (copy), List (upval), logLoadFailed (copy), getRecord (copy), keepKnownParameters (copy), setNumber (upval), getMilliseconds (upval), setMilliseconds (upval)
			local ForResourceResult = GetAttachmentEventParametersModule.forResource(p8)
			local LoadError = if p8.type == "resource" then p8.loadError else nil
			local Config = { attempt = "1" }
			setMilliseconds(Config, "loadMs", p10)
			if p9 ~= nil then
				local SizeBytes: number = p9.sizeBytes
				setNumber(Config, "sizeBytes", SizeBytes)
				local SizeUtf16: number = p9.sizeUtf16
				setNumber(Config, "sizeUtf16", SizeUtf16)
			end
			if LoadError == nil then
				logLoaded(p7, ForResourceResult, Config)
				
				return
			end
			keepKnownParameters(ForResourceResult, Config)
			logLoadFailed(p7, ForResourceResult, LoadError, false, Config)
		end,
		logSent = function(p7, p8)
			-- upvalues: SendBuildExperienceEventModule (upval), getParameters (copy), GetAttachmentEventParametersModule (upval)
			local ResourceAttachments = p8.resourceAttachments or {}
			
			for _, Value in p8.images or {} do
				SendBuildExperienceEventModule("CHAT_ATTACHMENT_SENT", p7, (getParameters(GetAttachmentEventParametersModule.forImage(Value))))
			end
			for _, ResourceAttachment in ResourceAttachments do
				SendBuildExperienceEventModule("CHAT_ATTACHMENT_SENT", p7, (getParameters(GetAttachmentEventParametersModule.forResource(ResourceAttachment))))
			end
		end,
		logPreviewOpen = function(p9, List, PreviewFrom)
			-- upvalues: getParameters (copy), Set (upval), SendBuildExperienceEventModule (upval)
			local T = {}
			
			if PreviewFrom == "Composer" then
				T = getParameters(List)
			else
				local IsPhoto: boolean = List.kind == "Photo" or List.kind == "Capture"
				
				for i, Value in List do
					if not Set[i] and (not IsPhoto or i ~= "attachmentId") then
						T[i] = Value
					end
				end
			end
			T.previewFrom = PreviewFrom
			SendBuildExperienceEventModule("CHAT_ATTACHMENT_PREVIEW_OPEN", p9, T)
		end,
		logPasteDetected = function(p10, p11, Outcome, p12, p13)
			-- upvalues: SendBuildExperienceEventModule (upval)
			SendBuildExperienceEventModule("CHAT_PASTE_DETECTED", p10, {
				surface = p13 or "other",
				characterCount = tostring(p11),
				outcome = Outcome,
				atMaxAttachments = tostring(p12)
			})
		end,
		logCaptureUploaded = function(p10, List, Capture, AssetId, p11: number)
			-- upvalues: GetAttachmentEventParametersModule (upval), getAttemptParameters (copy), logLoaded (copy), getMilliseconds (upval), setMilliseconds (upval)
			local v1 = nil
			
			for _, Value in List do
				if Value.capture == Capture then
					v1 = Value
					break
				end
			end
			if v1 == nil then return end
			local ForImageResult = GetAttachmentEventParametersModule.forImage(v1)
			local AttemptParameters = getAttemptParameters(ForImageResult)
			setMilliseconds(AttemptParameters, "uploadMs", p11)
			AttemptParameters.assetId = AssetId
			logLoaded(p10, ForImageResult, AttemptParameters)
		end,
		logCaptureUploadFailed = function(p12, List, Capture, p13, p14: number)
			-- upvalues: GetAttachmentEventParametersModule (upval), getAttemptParameters (copy), logLoadFailed (copy), getMilliseconds (upval), setMilliseconds (upval)
			local v2 = nil
			
			for _, Value in List do
				if Value.capture == Capture then
					v2 = Value
					break
				end
			end
			if v2 == nil then return end
			local ForImageResult = GetAttachmentEventParametersModule.forImage(v2)
			local AttemptParameters = getAttemptParameters(ForImageResult)
			setMilliseconds(AttemptParameters, "uploadMs", p14)
			logLoadFailed(p12, ForImageResult, if p13 == "Upload timed out" then "UploadTimedOut" else "UploadFailed", true, AttemptParameters)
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