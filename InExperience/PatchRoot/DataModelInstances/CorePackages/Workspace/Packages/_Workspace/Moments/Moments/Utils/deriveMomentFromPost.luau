-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsAvatarLookTryOn = SharedFlagsModule.FFlagMomentsAvatarLookTryOn
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local TextXAlignmentInfo = {
	TEXT_X_ALIGNMENT_LEFT = Enum.TextXAlignment.Left,
	TEXT_X_ALIGNMENT_CENTER = Enum.TextXAlignment.Center,
	TEXT_X_ALIGNMENT_RIGHT = Enum.TextXAlignment.Right
}

local function toEnumFont(Text: string)
	if type(Text) ~= "string" then
		return nil
	end
	local Match: string? = string.match(Text, "^ENUMERATED_FONT_(.+)$")
	
	if Match == nil or Match == "INVALID" then
		return nil
	end
	local List = {}
	
	for Text1 in string.gmatch(Match, "[^_]+") do
		table.insert(List, string.upper((string.sub(Text1, 1, 1))) .. string.lower((string.sub(Text1, 2))))
	end
	local Success, Result = pcall(function()
		-- upvalues: List (copy)
		return Enum.Font[table.concat(List)]
	end)
	
	return if Success then Result else nil
end

local function durationSeconds(OffsetDuration) --[[ Line: 39 | Recovered 8 calls inlined by the compiler ]]
	return if OffsetDuration == nil then 0 else (OffsetDuration.seconds or 0) + (OffsetDuration.nanos or 0) / 1000000000
end

local function toTrim(p1)
	-- upvalues: durationSeconds (copy)
	if p1 == nil then
		return nil
	else
		local OffsetDuration = p1.offset_duration
		local DurationSecondsResult = durationSeconds(OffsetDuration)
		local Duration = p1.duration
		local DurationSecondsResult1 = durationSeconds(Duration)
		
		return if DurationSecondsResult1 <= 0 then nil else {
			startTime = DurationSecondsResult,
			endTime = DurationSecondsResult + DurationSecondsResult1
		}
	end
end

local function toTextOverlay(p1, p2, TextOverlayStyleFont)
	-- upvalues: toEnumFont (copy), TextXAlignmentInfo (copy)
	local Transform = p1.transform
	local _UDim2: UDim2 = if Transform == nil or Transform.position == nil then UDim2.fromScale(0.5, 0.5) else UDim2.fromScale(Transform.position.x, Transform.position.y)
	local FontSource = if p2.font == nil then nil else p2.font.font_source
	local EnumFont = if FontSource == nil or FontSource.type ~= "enumerated_font" then nil else toEnumFont(FontSource.value)
	local FontColor = p2.font_color
	
	return {
		position = _UDim2,
		rotation = if Transform == nil then 0 else Transform.rotation,
		scale = if Transform == nil or Transform.scale == 0 then 1 else Transform.scale,
		text = p2.text,
		textOverlayStyle = {
			font = EnumFont or (TextOverlayStyleFont or Enum.Font.BuilderSansMedium),
			fontColor = if FontColor == nil then Color3.new(0, 0, 0) else Color3.new(FontColor.r, FontColor.g, FontColor.b),
			fontSize = if p2.font_size > 0 then p2.font_size else 16,
			textXAlignment = TextXAlignmentInfo[p2.text_x_alignment] or Enum.TextXAlignment.Center
		},
		zIndex = if type(p1.z_index) == "number" and p1.z_index > 0 then p1.z_index else 1
	}
end

local function musicStartTime(p1, p2)
	-- upvalues: durationSeconds (copy)
	local TimeRange = if p2.source_trim == nil then p1.time_range else p2.source_trim
	
	if TimeRange == nil then
		return 0
	else
		local OffsetDuration = TimeRange.offset_duration
		
		return durationSeconds(OffsetDuration)
	end
end

local function getTtsAssetAccessContext(p1, AssetId)
	if p1 == nil or p1.ttsAudios == nil then
		return nil
	end
	for _, TtsAudio in p1.ttsAudios do
		if TtsAudio.assetId == AssetId then
			return TtsAudio.assetAccessContext
		end
	end
	return nil
end

local function applyPostMetadata(Metadata, Metadata1)
	-- upvalues: durationSeconds (copy)
	if Metadata1 == nil then return end
	if Metadata1.caption ~= nil and Metadata1.caption ~= "" then
		Metadata.description = Metadata1.caption
	end
	if Metadata1.total_duration ~= nil then
		local TotalDuration = Metadata1.total_duration
		Metadata.assetTotalDuration = durationSeconds(TotalDuration)
	end
	if Metadata1.origin ~= nil and Metadata1.origin ~= 0 and Metadata1.origin ~= "POST_ORIGIN_INVALID" then
		Metadata.hasAuthoritativePartnerUploadType = true
		Metadata.partnerUploadType = if Metadata1.origin == "POST_ORIGIN_INFLUENCER_UPLOAD" then "influencer" else nil
	end
end

return function(Tbl, p2)
	-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (copy), toTextOverlay (copy), FFlagMomentsAvatarLookTryOn (copy), applyPostMetadata (copy), durationSeconds (copy)
	local Copy = table.clone(Tbl.metadata)
	local Edits = Copy.edits
	local Edits1 = {
		stickerOverlays = if Edits == nil then nil else Edits.stickerOverlays
	}
	local TextOverlays = {}
	local TtsAudios = {}
	local AssetId = nil
	local Screenshot = nil
	local Flag = false
	local AssetAccessContext = nil
	
	for _, Value in p2.tracks or {} do
		for _, Value1 in Value.slots or {} do
			local Content = Value1.content
			
			if Content ~= nil then
				if Content.type == "visual" then
					local Value2 = Content.value
					local Content1 = Value2.content
					
					if Content1 ~= nil then
						if Content1.type == "video" and AssetId == nil and Content1.value.asset_id > 0 then
							AssetId = Content1.value.asset_id
							Screenshot = Enum.CaptureType.Video
							local Trim = Content1.value.trim
							local Trim1 = nil
							
							if Trim == nil then
								Trim1 = nil
							else
								local OffsetDuration = Trim.offset_duration
								local DurationSecondsResult = durationSeconds(OffsetDuration)
								local Duration = Trim.duration
								local DurationSecondsResult1 = durationSeconds(Duration)
								Trim1 = if DurationSecondsResult1 <= 0 then nil else {
									startTime = DurationSecondsResult,
									endTime = DurationSecondsResult + DurationSecondsResult1
								}
							end
							Edits1.trim = Trim1
						elseif Content1.type == "image" and AssetId == nil and Content1.value.asset_id > 0 then
							AssetId = Content1.value.asset_id
							Screenshot = Enum.CaptureType.Screenshot
						elseif FFlagMomentsRenderAvatarPostsInFeed and Content1.type == "scene" then
							Flag = true
						elseif Content1.type == "text_label" then
							local A = #TextOverlays + 1
							local TextOverlay = if Edits == nil or Edits.textOverlays == nil then nil else Edits.textOverlays[A]
							table.insert(TextOverlays, (toTextOverlay(Value2, Content1.value, if TextOverlay == nil then nil else TextOverlay.textOverlayStyle.font)))
						end
					end
				elseif Content.type == "audio" then
					local Value3 = Content.value
					
					if Value3.audio_type == "AUDIO_TYPE_MUSIC" and Edits1.music == nil and Value3.asset_id > 0 then
						local Music = { assetId = Value3.asset_id }
						local TimeRange = if Value3.source_trim == nil then Value1.time_range else Value3.source_trim
						local DurationSecondsResult = nil
						
						if TimeRange == nil then
							DurationSecondsResult = 0
						else
							local OffsetDuration = TimeRange.offset_duration
							DurationSecondsResult = durationSeconds(OffsetDuration)
						end
						Music.startTime = DurationSecondsResult
						Edits1.music = Music
					elseif Value3.audio_type == "AUDIO_TYPE_TTS" and Value3.context ~= nil and Value3.context.type == "tts" and Value3.asset_id > 0 then
						local Value4 = Value3.context.value
						local Data = { text = Value4.text, voiceId = Value4.voice_id }
						local StartTime = nil
						
						if Value1.time_range == nil then
							StartTime = 0
						else
							local OffsetDuration = Value1.time_range.offset_duration
							StartTime = durationSeconds(OffsetDuration)
						end
						Data.startTime = StartTime
						Data.assetId = Value3.asset_id
						local AssetId1 = Value3.asset_id
						
						if Edits == nil or Edits.ttsAudios == nil then
							AssetAccessContext = nil
						else
							AssetAccessContext = nil
							
							for _, TtsAudio in Edits.ttsAudios do
								if TtsAudio.assetId == AssetId1 then
									AssetAccessContext = TtsAudio.assetAccessContext
									break
								end
							end
						end
						Data.assetAccessContext = AssetAccessContext
						table.insert(TtsAudios, Data)
					end
				elseif Content.type == "experience_annotation" then
					if Content.value.universe_id > 0 then
						Copy.universeId = Content.value.universe_id
					end
					if Content.value.place_id > 0 then
						Copy.placeId = Content.value.place_id
					end
				elseif FFlagMomentsAvatarLookTryOn and Content.type == "avatar_annotation" and Content.value.outfit_id > 0 then
					Copy.outfitId = Content.value.outfit_id
				end
			end
		end
	end
	if (AssetId == nil or Screenshot == nil) and (not FFlagMomentsRenderAvatarPostsInFeed or not Flag) then
		return nil
	end
	if #TextOverlays > 0 then
		Edits1.textOverlays = TextOverlays
	end
	if #TtsAudios > 0 then
		Edits1.ttsAudios = TtsAudios
	end
	applyPostMetadata(Copy, p2.metadata)
	Copy.captureType = if FFlagMomentsRenderAvatarPostsInFeed and Screenshot == nil then Copy.captureType else Screenshot
	Copy.edits = Edits1
	local Copy1 = table.clone(Tbl)
	Copy1.assetId = if FFlagMomentsRenderAvatarPostsInFeed and AssetId == nil then Tbl.assetId else AssetId
	Copy1.metadata = Copy
	
	return Copy1
end