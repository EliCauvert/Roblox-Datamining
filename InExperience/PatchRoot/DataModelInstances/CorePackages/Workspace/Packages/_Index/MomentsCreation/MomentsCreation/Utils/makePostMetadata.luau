-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local _ = require(Parent.MomentsTypes)
local GetFFlagMomentsTTSAudioOverlayModule = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local FFlagMomentsTextOverlayV2Redesign = require(Parent.MomentsCommon).Flags.FFlagMomentsTextOverlayV2Redesign
local FFlagMomentsCommentsCreatorControlModule = require(MomentsCreation.Flags.FFlagMomentsCommentsCreatorControl)
local FFlagMomentsCreationSessionIdModule = require(MomentsCreation.Flags.FFlagMomentsCreationSessionId)

local function enumName(CaptureType) --[[ Line: 19 | Recovered 4 calls inlined by the compiler ]]
	return if typeof(CaptureType) == "EnumItem" then CaptureType.Name else CaptureType
end

local function convertTextOverlayStyle(TextOverlayStyle)
	-- upvalues: FFlagMomentsTextOverlayV2Redesign (copy), enumName (copy)
	local T = {}
	local EnumNameResult = nil
	
	if FFlagMomentsTextOverlayV2Redesign then
		local TextOverlayStyleFont = TextOverlayStyle.font
		EnumNameResult = enumName(TextOverlayStyleFont)
	else
		EnumNameResult = TextOverlayStyle.font.Name
	end
	T.font = EnumNameResult
	T.fontColor = {
		TextOverlayStyle.fontColor.R,
		TextOverlayStyle.fontColor.G,
		TextOverlayStyle.fontColor.B
	}
	T.fontSize = TextOverlayStyle.fontSize
	local EnumNameResult1 = nil
	
	if FFlagMomentsTextOverlayV2Redesign then
		local TextXAlignment = TextOverlayStyle.textXAlignment
		EnumNameResult1 = enumName(TextXAlignment)
	else
		EnumNameResult1 = TextOverlayStyle.textXAlignment.Name
	end
	T.textXAlignment = EnumNameResult1
	
	return T
end

local function convertTextOverlay(p1)
	-- upvalues: convertTextOverlayStyle (copy)
	return {
		text = p1.text,
		rotation = p1.rotation,
		scale = p1.scale,
		zIndex = p1.zIndex,
		position = { p1.position.X.Scale, p1.position.Y.Scale },
		textOverlayStyle = convertTextOverlayStyle(p1.textOverlayStyle)
	}
end

return function(p1, Capture, CreationSessionId)
	-- upvalues: FFlagMomentsCreationSessionIdModule (copy), FFlagMomentsCommentsCreatorControlModule (copy), convertTextOverlay (copy), GetFFlagMomentsTTSAudioOverlayModule (copy), FFlagMomentsTextOverlayV2Redesign (copy), enumName (copy)
	local Data = { caption = p1.description }
	
	if FFlagMomentsCreationSessionIdModule and CreationSessionId ~= nil and CreationSessionId ~= "" then
		Data.creationSessionId = CreationSessionId
	end
	if FFlagMomentsCommentsCreatorControlModule and p1.commentsEnabled == false then
		Data.commentsEnabled = false
	end
	local CaptureType = p1.captureType
	
	if enumName(CaptureType) == Enum.CaptureType.Screenshot.Name then
		Data.widthPixels = p1.widthPixels
		Data.heightPixels = p1.heightPixels
	end
	if p1.edits then
		if p1.edits.music then
			Data.music = {
				assetId = p1.edits.music.assetId,
				startTime = p1.edits.music.startTime
			}
		end
		if p1.edits.trim then
			Data.trim = {
				startTime = p1.edits.trim.startTime,
				endTime = p1.edits.trim.endTime
			}
		end
		if p1.edits.textOverlays then
			local TextOverlays = {}
			
			for _, TextOverlay in p1.edits.textOverlays do
				table.insert(TextOverlays, (convertTextOverlay(TextOverlay)))
			end
			Data.textOverlays = TextOverlays
		end
		if GetFFlagMomentsTTSAudioOverlayModule and p1.edits.tts and p1.edits.tts.text ~= nil and p1.edits.tts.text ~= "" then
			local Tts = p1.edits.tts
			Data.textToSpeech = {
				{
					pitch = 0,
					speed = 1,
					text = Tts.text,
					voiceId = Tts.voiceId,
					startTime = Tts.startTime
				}
			}
		end
	end
	if not p1.universeIdOverride then
		local _ = p1.universeId
	end
	local UniverseId: number = p1.universeId
	local UniverseIdOverride = if UniverseId == nil or not (UniverseId > 0) then p1.universeIdOverride else UniverseId
	
	if UniverseIdOverride and p1.placeId then
		Data.primaryCta = { experienceId = UniverseIdOverride, placeId = p1.placeId }
	end
	local IsEnumNameResultMatch = nil
	if FFlagMomentsTextOverlayV2Redesign then
		local CaptureType1 = p1.captureType
		IsEnumNameResultMatch = enumName(CaptureType1) == Enum.CaptureType.Video.Name
	else
		IsEnumNameResultMatch = p1.captureType == Enum.CaptureType.Video
	end
	if IsEnumNameResultMatch then
		Data.durationSeconds = p1.assetTotalDuration
	end
	if Capture ~= nil then
		Data.media = {
			{
				capture = Capture,
				widthPixels = Data.widthPixels,
				heightPixels = Data.heightPixels,
				durationSeconds = Data.durationSeconds,
				trim = Data.trim
			}
		}
		Data.widthPixels = nil
		Data.heightPixels = nil
		Data.durationSeconds = nil
		Data.trim = nil
	end
	return Data
end