-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.2ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local _ = require(MomentsCreation.Parent.MomentsTypes)
local FFlagMomentsTTSDraftRestoreModule = require(MomentsCreation.Flags.FFlagMomentsTTSDraftRestore)

local function encodeUDim2(Vector)
	return {
		xScale = Vector.X.Scale,
		xOffset = Vector.X.Offset,
		yScale = Vector.Y.Scale,
		yOffset = Vector.Y.Offset
	}
end

local function encodeColor3(p1)
	return { r = p1.R, g = p1.G, b = p1.B }
end

local function encodeTextOverlay(p1)
	local TextOverlayStyle = p1.textOverlayStyle
	local Position = p1.position
	local FontColor = TextOverlayStyle.fontColor
	
	return {
		position = {
			xScale = Position.X.Scale,
			xOffset = Position.X.Offset,
			yScale = Position.Y.Scale,
			yOffset = Position.Y.Offset
		},
		rotation = p1.rotation,
		scale = p1.scale,
		text = p1.text,
		zIndex = p1.zIndex,
		textOverlayStyle = {
			font = TextOverlayStyle.font.Name,
			fontColor = { r = FontColor.R, g = FontColor.G, b = FontColor.B },
			fontSize = TextOverlayStyle.fontSize,
			textXAlignment = TextOverlayStyle.textXAlignment.Name
		}
	}
end

local function encodeStickerOverlay(p1) --[[ Line: 121 | Recovered 1 call inlined by the compiler ]]
	local Position = p1.position
	
	return {
		stickerURI = p1.stickerURI,
		position = {
			xScale = Position.X.Scale,
			xOffset = Position.X.Offset,
			yScale = Position.Y.Scale,
			yOffset = Position.Y.Offset
		},
		stickerSize = p1.stickerSize,
		rotation = p1.rotation,
		scale = p1.scale,
		zIndex = p1.zIndex
	}
end

local function encodeVoice(Voice)
	return {
		text = Voice.text,
		voiceId = Voice.voiceId,
		startTime = Voice.startTime
	}
end

local function decodeUDim2(Position): UDim2?
	if type(Position) ~= "table" then
		return nil
	elseif type(Position.xScale) == "number" and type(Position.xOffset) == "number" and type(Position.yScale) == "number" and type(Position.yOffset) == "number" then
		return UDim2.new(Position.xScale, Position.xOffset, Position.yScale, Position.yOffset)
	else
		return nil
	end
end

local function decodeColor3(p1): Color3?
	if type(p1) ~= "table" then
		return nil
	elseif type(p1.r) == "number" and type(p1.g) == "number" and type(p1.b) == "number" then
		return Color3.new(p1.r, p1.g, p1.b)
	else
		return nil
	end
end

local function safeDecodeEnum(CaptureType, CaptureType1) --[[ Line: 213 | Recovered 3 calls inlined by the compiler ]]
	if type(CaptureType1) == "string" then
		local Success, Result = pcall(function()
			-- upvalues: CaptureType (copy), CaptureType1 (copy)
			return CaptureType[CaptureType1]
		end)
		
		return if Success then Result else nil
	else
		return nil
	end
end

local function decodeTextOverlay(p1)
	-- upvalues: decodeUDim2 (copy), safeDecodeEnum (copy)
	if type(p1) ~= "table" or type(p1.textOverlayStyle) ~= "table" then
		return nil
	end
	local TextOverlayStyle = p1.textOverlayStyle
	local DecodeUDimResult = decodeUDim2(p1.position)
	local _Font = Enum.Font
	local TextOverlayStyleFont = TextOverlayStyle.font
	local SafeDecodeEnumResult = safeDecodeEnum(_Font, TextOverlayStyleFont)
	local FontColor = TextOverlayStyle.fontColor
	local _Color3 = if type(FontColor) == "table" and (type(FontColor.r) == "number" and type(FontColor.g) == "number" and type(FontColor.b) == "number") then Color3.new(FontColor.r, FontColor.g, FontColor.b) else nil
	local TextXAlignment = Enum.TextXAlignment
	local TextXAlignment1 = TextOverlayStyle.textXAlignment
	local SafeDecodeEnumResult1 = safeDecodeEnum(TextXAlignment, TextXAlignment1)
	return if DecodeUDimResult == nil or SafeDecodeEnumResult == nil or _Color3 == nil or SafeDecodeEnumResult1 == nil then nil elseif type(p1.rotation) == "number" and type(p1.scale) == "number" and type(p1.text) == "string" and type(p1.zIndex) == "number" and type(TextOverlayStyle.fontSize) == "number" then {
		position = DecodeUDimResult,
		rotation = p1.rotation,
		scale = p1.scale,
		text = p1.text,
		zIndex = p1.zIndex,
		textOverlayStyle = {
			font = SafeDecodeEnumResult,
			fontColor = _Color3,
			fontSize = TextOverlayStyle.fontSize,
			textXAlignment = SafeDecodeEnumResult1
		}
	} else nil
end

local function decodeStickerOverlay(p1)
	-- upvalues: decodeUDim2 (copy)
	if type(p1) == "table" then
		local DecodeUDimResult = decodeUDim2(p1.position)
		
		return if DecodeUDimResult == nil then nil elseif (p1.stickerURI == nil or type(p1.stickerURI) == "string") and (type(p1.stickerSize) == "number" and type(p1.rotation) == "number" and type(p1.scale) == "number" and type(p1.zIndex) == "number") then {
			stickerURI = p1.stickerURI,
			position = DecodeUDimResult,
			stickerSize = p1.stickerSize,
			rotation = p1.rotation,
			scale = p1.scale,
			zIndex = p1.zIndex
		} else nil
	else
		return nil
	end
end

local function decodeTrim(Trim)
	return if type(Trim) == "table" and (type(Trim.startTime) == "number" and type(Trim.endTime) == "number") then { startTime = Trim.startTime, endTime = Trim.endTime } else nil
end

local function decodeMusic(Music)
	return if type(Music) == "table" and (type(Music.assetId) == "number" and type(Music.startTime) == "number") then { assetId = Music.assetId, startTime = Music.startTime } else nil
end

local function decodeVoice(Voice)
	return if type(Voice) == "table" and (type(Voice.text) == "string" and Voice.text ~= "" and type(Voice.voiceId) == "number" and type(Voice.startTime) == "number") then {
		text = Voice.text,
		voiceId = Voice.voiceId,
		startTime = Voice.startTime
	} else nil
end

return {
	serialize = function(p1)
		-- upvalues: encodeTextOverlay (copy), FFlagMomentsTTSDraftRestoreModule (copy), encodeStickerOverlay (copy)
		local Edits = p1.edits
		local Edits1 = { trim = Edits.trim, music = Edits.music }
		
		if Edits.text then
			local Text = {}
			
			for _, Value in Edits.text do
				table.insert(Text, (encodeTextOverlay(Value)))
			end
			Edits1.text = Text
		end
		if Edits.sticker then
			local Sticker = {}
			
			for _, Value1 in Edits.sticker do
				table.insert(Sticker, encodeStickerOverlay(Value1))
			end
			Edits1.sticker = Sticker
		end
		if FFlagMomentsTTSDraftRestoreModule and Edits.voice then
			local Voice = Edits.voice
			Edits1.voice = {
				text = Voice.text,
				voiceId = Voice.voiceId,
				startTime = Voice.startTime
			}
		end
		return {
			userId = p1.userId,
			captureRef = {
				localId = p1.captureRef.localId,
				captureType = p1.captureRef.captureType.Name
			},
			description = p1.description,
			commentsEnabled = p1.commentsEnabled,
			edits = Edits1,
			lastSaveTime = p1.lastSaveTime
		}
	end,
	deserialize = function(p2)
		-- upvalues: decodeTrim (copy), decodeMusic (copy), decodeTextOverlay (copy), decodeStickerOverlay (copy), FFlagMomentsTTSDraftRestoreModule (copy), decodeVoice (copy), safeDecodeEnum (copy)
		if type(p2) ~= "table" then
			return nil
		end
		local CaptureRef = p2.captureRef
		
		if type(CaptureRef) ~= "table" or type(CaptureRef.localId) ~= "string" or CaptureRef.localId == "" then
			return nil
		end
		local CaptureType = Enum.CaptureType
		local CaptureType1 = CaptureRef.captureType
		local SafeDecodeEnumResult = safeDecodeEnum(CaptureType, CaptureType1)
		if SafeDecodeEnumResult == nil then
			return nil
		end
		local Edits = p2.edits
		
		if type(Edits) ~= "table" then
			return nil
		end
		local Edits1 = {}
		
		if Edits.trim ~= nil then
			local DecodeTrimResult = decodeTrim(Edits.trim)
			
			if DecodeTrimResult == nil then
				return nil
			end
			Edits1.trim = DecodeTrimResult
		end
		if Edits.music ~= nil then
			local DecodeMusicResult = decodeMusic(Edits.music)
			
			if DecodeMusicResult == nil then
				return nil
			end
			Edits1.music = DecodeMusicResult
		end
		if Edits.text ~= nil then
			if type(Edits.text) ~= "table" then
				return nil
			end
			local Text = {}
			
			for _, Value in Edits.text do
				local DecodeTextOverlayResult = decodeTextOverlay(Value)
				
				if DecodeTextOverlayResult == nil then
					return nil
				end
				table.insert(Text, DecodeTextOverlayResult)
			end
			Edits1.text = Text
		end
		if Edits.sticker ~= nil then
			if type(Edits.sticker) ~= "table" then
				return nil
			end
			local Sticker = {}
			
			for _, Value1 in Edits.sticker do
				local DecodeStickerOverlayResult = decodeStickerOverlay(Value1)
				
				if DecodeStickerOverlayResult == nil then
					return nil
				end
				table.insert(Sticker, DecodeStickerOverlayResult)
			end
			Edits1.sticker = Sticker
		end
		if FFlagMomentsTTSDraftRestoreModule and Edits.voice ~= nil then
			Edits1.voice = decodeVoice(Edits.voice)
		end
		return if type(p2.userId) == "string" and ((p2.description == nil or type(p2.description) == "string") and ((p2.commentsEnabled == nil or type(p2.commentsEnabled) == "boolean") and type(p2.lastSaveTime) == "number")) then {
			userId = p2.userId,
			captureRef = {
				localId = CaptureRef.localId,
				captureType = SafeDecodeEnumResult
			},
			description = p2.description,
			commentsEnabled = p2.commentsEnabled,
			edits = Edits1,
			lastSaveTime = p2.lastSaveTime
		} else nil
	end
}