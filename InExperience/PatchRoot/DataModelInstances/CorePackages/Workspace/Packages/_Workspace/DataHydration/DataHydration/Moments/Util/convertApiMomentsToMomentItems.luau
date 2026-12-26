-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local MomentsTypesModule = require(Parent.MomentsTypes)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsServeEDPVideos = SharedFlagsModule.FFlagMomentsServeEDPVideos
local GetFFlagMomentsRenderPostAssetsModule = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConvertApiMomentCommentsModule = require(DataHydration.Moments.Util.convertApiMomentComments)
local FFlagMomentsStickerOverlayNormalizationModule = require(DataHydration.Moments.FFlagMomentsStickerOverlayNormalization)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCommentsIxpEnabled = SharedFlagsModule.FFlagMomentsCommentsIxpEnabled
local FFlagProfileMomentSceneOutfitPoster = SharedFlagsModule.FFlagProfileMomentSceneOutfitPoster
local FFlagEnableMomentsCommentReporting = SharedFlagsModule.FFlagEnableMomentsCommentReporting
local FFlagMomentsRenderAvatarPostsInFeed = SharedFlagsModule.FFlagMomentsRenderAvatarPostsInFeed
local MomentStatus = MomentsTypesModule.Enums.MomentStatus
local BuilderSansMedium = Enum.Font.BuilderSansMedium
local _Color3 = Color3.new(0, 0, 0)
local Center = Enum.TextXAlignment.Center
local _UDim2 = UDim2.fromScale(0.5, 0.5)

local function toCaptureType(CaptureType) --[[ Line: 35 | Recovered 1 call inlined by the compiler ]]
	return if CaptureType == "Screenshot" then Enum.CaptureType.Screenshot else Enum.CaptureType.Video
end

local function toMomentStatus(Status) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: MomentStatus (copy)
	return if Status == MomentStatus.Deleted then MomentStatus.Deleted else MomentStatus.Public
end

local function toMomentEntityType(EntityType) --[[ Line: 51 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagMomentsServeEDPVideos (copy)
	return if EntityType == "experience" or EntityType == "ad" then EntityType elseif FFlagMomentsServeEDPVideos and EntityType == "edpVideo" then EntityType else nil
end

local function toEnumItem(TextXAlignment, Text: string, BuilderSansMedium)
	if typeof(Text) == "EnumItem" then
		return Text
	elseif type(Text) == "string" then
		local Match: string = string.match(Text, "([^%.]+)$") or Text
		local Success, Result = pcall(function()
			-- upvalues: TextXAlignment (copy), Match (copy)
			return TextXAlignment[Match]
		end)
		
		return if Success and Result ~= nil then Result else BuilderSansMedium
	else
		return BuilderSansMedium
	end
end

local function toColor3(Entry)
	-- upvalues: _Color3 (copy)
	if typeof(Entry) == "Color3" then
		return Entry
	elseif type(Entry) ~= "table" then
		return _Color3
	else
		local R = Entry.R or (Entry.r or (Entry.Red or (Entry.red or Entry[1])))
		local G = Entry.G or (Entry.g or (Entry.Green or (Entry.green or Entry[2])))
		local B = Entry.B or (Entry.b or (Entry.Blue or (Entry.blue or Entry[3])))
		
		if type(R) ~= "number" or type(G) ~= "number" or type(B) ~= "number" then
			return _Color3
		elseif R > 1 or G > 1 or B > 1 then
			return Color3.fromRGB(R, G, B)
		else
			return Color3.new(R, G, B)
		end
	end
end

local function toUDim2(Entry)
	-- upvalues: _UDim2 (copy)
	if typeof(Entry) == "UDim2" then
		return Entry
	elseif type(Entry) ~= "table" then
		return _UDim2
	elseif type(Entry[1]) == "number" and type(Entry[2]) == "number" then
		return UDim2.fromScale(Entry[1], Entry[2])
	else
		local X = Entry.X or Entry.x
		local Y = Entry.Y or Entry.y
		
		if type(X) == "table" and type(Y) == "table" then
			return UDim2.new(X.Scale or (X.scale or 0), X.Offset or (X.offset or 0), Y.Scale or (Y.scale or 0), Y.Offset or (Y.offset or 0))
		else
			return UDim2.new(Entry.XScale or (Entry.xScale or (Entry.scaleX or (Entry[1] or 0.5))), Entry.XOffset or (Entry.xOffset or (Entry.offsetX or (Entry[2] or 0))), Entry.YScale or (Entry.yScale or (Entry.scaleY or (Entry[3] or 0.5))), Entry.YOffset or (Entry.yOffset or (Entry.offsetY or (Entry[4] or 0))))
		end
	end
end

local function normalizeTextOverlayEdit(p1)
	-- upvalues: toUDim2 (copy), toEnumItem (copy), BuilderSansMedium (copy), toColor3 (copy), Center (copy)
	if type(p1) == "table" then
		local TextOverlayStyle = p1.textOverlayStyle or {}
		
		return {
			position = toUDim2(p1.position),
			rotation = if type(p1.rotation) == "number" then p1.rotation else 0,
			scale = if type(p1.scale) == "number" then p1.scale else 1,
			text = if type(p1.text) == "string" then p1.text else "",
			textOverlayStyle = {
				font = toEnumItem(Enum.Font, TextOverlayStyle.font, BuilderSansMedium),
				fontColor = toColor3(TextOverlayStyle.fontColor),
				fontSize = if type(TextOverlayStyle.fontSize) == "number" then TextOverlayStyle.fontSize else 16,
				textXAlignment = toEnumItem(Enum.TextXAlignment, TextOverlayStyle.textXAlignment, Center)
			},
			zIndex = if type(p1.zIndex) == "number" then p1.zIndex else 1
		}
	else
		return nil
	end
end

local function normalizeStickerOverlayEdit(p1)
	-- upvalues: toUDim2 (copy)
	return if type(p1) == "table" and (type(p1.stickerURI) == "string" and p1.stickerURI ~= "") then {
		position = toUDim2(p1.position),
		rotation = if type(p1.rotation) == "number" then p1.rotation else 0,
		scale = if type(p1.scale) == "number" then p1.scale else 1,
		stickerSize = if type(p1.stickerSize) == "number" then p1.stickerSize else 1,
		stickerURI = if type(p1.stickerURI) == "string" then p1.stickerURI else "",
		zIndex = if type(p1.zIndex) == "number" then p1.zIndex else 1
	} else nil
end

local function normalizeTtsEdit(p1)
	if type(p1) == "table" then
		local Number: number? = tonumber(p1.assetId)
		
		return if Number == nil or Number <= 0 then nil else {
			text = if type(p1.text) == "string" then p1.text else "",
			voiceId = if type(p1.voiceId) == "number" then p1.voiceId else 0,
			startTime = if type(p1.startTime) == "number" then p1.startTime else 0,
			assetId = Number,
			assetAccessContext = if type(p1.assetAccessContext) == "string" then p1.assetAccessContext else nil
		}
	else
		return nil
	end
end

local function normalizeCaptureEdits(ScreenshotCaptureEdits)
	-- upvalues: normalizeTextOverlayEdit (copy), FFlagMomentsStickerOverlayNormalizationModule (copy), normalizeStickerOverlayEdit (copy), normalizeTtsEdit (copy)
	if ScreenshotCaptureEdits == nil then
		return nil
	end
	local TextOverlays = nil
	
	if type(ScreenshotCaptureEdits.textOverlays) == "table" then
		local List = {}
		
		for _, TextOverlay in ScreenshotCaptureEdits.textOverlays do
			local NormalizeTextOverlayEditResult = normalizeTextOverlayEdit(TextOverlay)
			
			if NormalizeTextOverlayEditResult ~= nil then
				table.insert(List, NormalizeTextOverlayEditResult)
			end
		end
		if #List > 0 then
			TextOverlays = List
		end
	end
	local StickerOverlays = nil
	
	if FFlagMomentsStickerOverlayNormalizationModule() and type(ScreenshotCaptureEdits.stickerOverlays) == "table" then
		local List = {}
		
		for _, StickerOverlay in ScreenshotCaptureEdits.stickerOverlays do
			local NormalizeStickerOverlayEditResult = normalizeStickerOverlayEdit(StickerOverlay)
			
			if NormalizeStickerOverlayEditResult ~= nil then
				table.insert(List, NormalizeStickerOverlayEditResult)
			end
		end
		if #List > 0 then
			StickerOverlays = List
		end
	end
	local TtsAudios = nil
	
	if type(ScreenshotCaptureEdits.ttsAudios) == "table" then
		local List = {}
		
		for _, TtsAudio in ScreenshotCaptureEdits.ttsAudios do
			local NormalizeTtsEditResult = normalizeTtsEdit(TtsAudio)
			
			if NormalizeTtsEditResult ~= nil then
				table.insert(List, NormalizeTtsEditResult)
			end
		end
		if #List > 0 then
			TtsAudios = List
		end
	end
	return {
		trim = ScreenshotCaptureEdits.trim,
		music = ScreenshotCaptureEdits.music,
		ttsAudios = TtsAudios,
		textOverlays = TextOverlays,
		stickerOverlays = StickerOverlays
	}
end

local function reactionTotal(Reactions): number? --[[ Line: 248 | Recovered 1 call inlined by the compiler ]]
	if Reactions == nil or Reactions.counts == nil then
		return nil
	end
	local Total = 0
	
	for _, Count in Reactions.counts do
		Total += Count
	end
	return Total
end

local function convertApiMomentToMomentItem(p1)
	-- upvalues: FFlagMomentsRenderAvatarPostsInFeed (copy), FFlagMomentsServeEDPVideos (copy), normalizeCaptureEdits (copy), MomentStatus (copy), FFlagEnableMomentsCommentReporting (copy), GetFFlagMomentsRenderPostAssetsModule (copy), FFlagMomentsComments (copy), FFlagMomentsCommentsIxpEnabled (copy), ConvertApiMomentCommentsModule (copy), FFlagProfileMomentSceneOutfitPoster (copy), reactionTotal (copy), toMomentStatus (copy), toCaptureType (copy), toMomentEntityType (copy)
	local CaptionedAssetMoment = p1.captionedAssetMoment
	local PostAssetId = if FFlagMomentsRenderAvatarPostsInFeed then if p1.postAsset == nil then nil else p1.postAsset.postAssetId else nil
	local IsPostAssetIdAbove: boolean = FFlagMomentsRenderAvatarPostsInFeed and (if CaptionedAssetMoment == nil or CaptionedAssetMoment.captureType ~= "Avatar" then p1.entityType == "avatar" and (typeof(PostAssetId) == "number" and PostAssetId > 0) else typeof(PostAssetId) == "number" and PostAssetId > 0)
	
	if FFlagMomentsRenderAvatarPostsInFeed and CaptionedAssetMoment == nil and IsPostAssetIdAbove then
		CaptionedAssetMoment = { assetId = 0, captureType = "Avatar" }
	end
	local Owner = p1.owner
	local IsEdpVideo = if FFlagMomentsServeEDPVideos then p1.entityType == "edpVideo" else nil
	local Id = if FFlagMomentsServeEDPVideos and IsEdpVideo then p1.id or (if CaptionedAssetMoment == nil or CaptionedAssetMoment.assetId == nil then nil else tostring(CaptionedAssetMoment.assetId)) else p1.entityId or p1.id
	local FeedItemId = p1.feedItemId
	
	if CaptionedAssetMoment == nil or CaptionedAssetMoment.assetId == nil or (not FFlagMomentsServeEDPVideos or not IsEdpVideo) and (Owner == nil or Owner.id == nil) or (Id == nil or FeedItemId == nil or FeedItemId == "") then
		return nil
	end
	local ExperienceCta = if p1.primaryCta == nil then nil else p1.primaryCta.experienceCta
	local Number = if FFlagMomentsServeEDPVideos then if ExperienceCta == nil then if IsEdpVideo then tonumber(p1.entityId) else nil else ExperienceCta.experienceId else nil
	local NormalizeCaptureEditsResult = normalizeCaptureEdits(if CaptionedAssetMoment.captureType == "Screenshot" then CaptionedAssetMoment.screenshotCaptureEdits else CaptionedAssetMoment.videoCaptureEdits)
	local Status = CaptionedAssetMoment.status or p1.status
	local MomentStatus1 = toMomentStatus(Status)
	local Data = {
		assetId = CaptionedAssetMoment.assetId,
		channelId = if FFlagEnableMomentsCommentReporting and type(p1.channelId) == "string" and p1.channelId ~= "" then p1.channelId else nil,
		creatorId = if FFlagMomentsServeEDPVideos and (Owner == nil or Owner.id == nil) then 0 else Owner.id,
		isModerated = CaptionedAssetMoment.isModerated
	}
	local Metadata = {
		assetToken = CaptionedAssetMoment.assetToken,
		assetTotalDuration = CaptionedAssetMoment.assetTotalDuration,
		assetAccessContext = CaptionedAssetMoment.assetAccessContext,
		captureType = toCaptureType(CaptionedAssetMoment.captureType),
		description = CaptionedAssetMoment.caption,
		edits = NormalizeCaptureEditsResult,
		experienceName = if ExperienceCta == nil then nil else ExperienceCta.experienceName
	}
	local Reactions = p1.reactions
	local ReactionTotalResult: number? = reactionTotal(Reactions)
	Metadata.likeCount = ReactionTotalResult
	Metadata.partnerUploadType = CaptionedAssetMoment.partnerUploadType
	Metadata.placeId = if ExperienceCta == nil then nil else ExperienceCta.placeId
	Metadata.universeId = if FFlagMomentsServeEDPVideos then Number elseif ExperienceCta == nil then nil else ExperienceCta.experienceId
	Data.metadata = Metadata
	local MomentEntityType = nil
	
	if FFlagMomentsServeEDPVideos then
		local EntityType = p1.entityType
		MomentEntityType = toMomentEntityType(EntityType)
	else
		MomentEntityType = nil
	end
	Data.entityType = MomentEntityType
	Data.momentId = Id
	Data.postAsset = if FFlagMomentsRenderAvatarPostsInFeed and IsPostAssetIdAbove then { isAvatar = true, postAssetId = PostAssetId } elseif GetFFlagMomentsRenderPostAssetsModule() and p1.postAsset ~= nil and p1.postAsset.postAssetId ~= nil then { postAssetId = p1.postAsset.postAssetId } else nil
	Data.recommendationMetadata = { feedItemId = FeedItemId, tracingId = p1.feedSessionId }
	Data.status = MomentStatus1
	
	if type(p1.feedCreatedTime) == "string" and p1.feedCreatedTime ~= "" then
		Data.createdAt = p1.feedCreatedTime
	end
	if FFlagMomentsComments or FFlagMomentsCommentsIxpEnabled then
		local ConvertApiMomentCommentsModuleResult = ConvertApiMomentCommentsModule(p1.comments)
		
		if ConvertApiMomentCommentsModuleResult ~= nil then
			Data.comments = ConvertApiMomentCommentsModuleResult
		end
	end
	if FFlagProfileMomentSceneOutfitPoster and CaptionedAssetMoment.captureType == "Avatar" then
		Data.metadata.isMomentScene = true
		local PostAsset = p1.postAsset
		
		if Data.postAsset == nil and PostAsset ~= nil and PostAsset.postAssetId ~= nil then
			Data.postAsset = { postAssetId = PostAsset.postAssetId }
		end
	end
	return Data
end

return function(List)
	-- upvalues: convertApiMomentToMomentItem (copy)
	local List1 = {}
	
	if List == nil then
		return List1
	end
	for _, Value in ipairs(List) do
		local ConvertApiMomentToMomentItemResult = convertApiMomentToMomentItem(Value)
		
		if ConvertApiMomentToMomentItemResult ~= nil then
			table.insert(List1, ConvertApiMomentToMomentItemResult)
		end
	end
	return List1
end