-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.Constants)
local FailureReasonsAccumulatorModule = require(Parent.util.FailureReasonsAccumulator)
local GetFFlagUGCValidateVersionedContentIdsModule = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)

local function getRbxAssetId(Text: string): string --[[ Line: 19 | Recovered 2 calls inlined by the compiler ]]
	return (string.match(Text, "^rbxassetid://(%d+)$"))
end

local function getAssetUrlId(Text: string)
	local Match: string = string.match(Text, "^https?://www%.(.+)") or string.match(Text, "^https?://(.+)")
	
	if Match then
		local Match1: string = string.match(Match, "^sitetest%d%.robloxlabs(.+)") or string.match(Match, "^roblox(.+)")
		
		return if Match1 then string.match(Match1, "^%.com//?asset/%?id=(%d+)$") else nil
	else
		return nil
	end
end

local function getAssetDeliveryAssetUrlId(Text: string)
	local Match: string? = string.match(Text, "^https?://assetdelivery%.(.+)")
	
	if Match then
		local Match1: string = string.match(Match, "^sitetest%d%.robloxlabs(.+)") or string.match(Match, "^roblox(.+)")
		
		return if Match1 then string.match(Match1, "^%.com/v1/asset/%?id=(%d+)$") else nil
	else
		return nil
	end
end

local function splitVersionPin(Text: string)
	local Match, Match2, Match3 = string.match(Text, "^(.*)&(%a+)=(%d+)$")
	
	if Match == nil or string.lower(Match2) ~= "version" or #Match3 > 10 then
		return Text, nil
	end
	local Number: number? = tonumber(Match3)
	
	if Number == nil or Number < 1 then
		return Text, nil
	else
		return Match, Number
	end
end

local function tryParseVersionedContentId(Text: string)
	-- upvalues: getAssetUrlId (copy), getAssetDeliveryAssetUrlId (copy), getRbxAssetId (copy)
	local Match, Match2, Match3 = string.match(Text, "^(.*)&(%a+)=(%d+)$")
	local v1 = nil
	local Text1 = nil
	
	if Match == nil or string.lower(Match2) ~= "version" or #Match3 > 10 then
		Text1 = Text
		v1 = nil
	else
		local Number: number? = tonumber(Match3)
		
		if Number == nil or Number < 1 then
			Text1 = Text
			v1 = nil
		else
			Text1 = Match
			v1 = Number
		end
	end
	local Match1: string? = string.match(Text1, "^%d+$")
	
	if Match1 ~= nil and v1 ~= nil then
		return nil, nil
	end
	local Text2: string = Match1 or (getRbxAssetId(Text1) or (getAssetUrlId(Text1) or getAssetDeliveryAssetUrlId(Text1)))
	
	if Text2 == nil then
		return nil, nil
	else
		return string.gsub(Text2, "^0+(%d)", "%1"), v1
	end
end

local function tryGetAssetIdFromContentIdInternal(p1: string)
	-- upvalues: GetFFlagUGCValidateVersionedContentIdsModule (copy), tryParseVersionedContentId (copy), getAssetUrlId (copy), getAssetDeliveryAssetUrlId (copy), getRbxAssetId (copy)
	if GetFFlagUGCValidateVersionedContentIdsModule() then
		return (tryParseVersionedContentId(p1))
	end
	local Number: number? = tonumber(p1)
	
	if Number ~= nil then
		return Number
	end
	local RbxAssetId: string? = getRbxAssetId(p1)
	
	if RbxAssetId ~= nil then
		return RbxAssetId
	end
	local AssetUrlId = getAssetUrlId(p1)
	
	if AssetUrlId == nil then
		local AssetDeliveryAssetUrlId = getAssetDeliveryAssetUrlId(p1)
		
		return if AssetDeliveryAssetUrlId == nil then nil else AssetDeliveryAssetUrlId
	else
		return AssetUrlId
	end
end

local function hasInExpCreatedEditableInstance(p1, FieldName, p2): boolean --[[ Line: 116 | Recovered 1 call inlined by the compiler ]]
	if not p2 then
		return false
	elseif not p2.allowEditableInstances then
		return false
	else
		local EditableImage = p2.editableImages[p1]
		
		if EditableImage and EditableImage[FieldName] and EditableImage[FieldName].instance then
			return true
		else
			local EditableMesh = p2.editableMeshes[p1]
			
			return if EditableMesh and EditableMesh[FieldName] and EditableMesh[FieldName].instance then true else false
		end
	end
end

local function parseContentId(List1, p1, List, Object, FieldName, p2, p3)
	-- upvalues: tryGetAssetIdFromContentIdInternal (copy), hasInExpCreatedEditableInstance (copy)
	local Entry = Object[FieldName]
	
	if Entry == "" then
		local HasInExpCreatedEditableInstance: boolean = hasInExpCreatedEditableInstance(Object, FieldName, p3)
		if HasInExpCreatedEditableInstance then
			if List then
				table.insert(List, { fieldName = FieldName, instance = Object })
			end
		elseif p2 then
			return false, {
				string.format("%s.%s cannot be empty", Object:GetFullName(), FieldName)
			}
		end
		return true
	else
		local TryGetAssetIdFromContentIdInternalResult = tryGetAssetIdFromContentIdInternal(Entry)
		
		if TryGetAssetIdFromContentIdInternalResult == nil then
			return false, {
				string.format("Could not parse ContentId %s in %s.%s. Please make sure you are using a valid URL with a valid ID.", Entry, Object:GetFullName(), FieldName)
			}
		end
		if p1[TryGetAssetIdFromContentIdInternalResult] == nil then
			p1[TryGetAssetIdFromContentIdInternalResult] = { fieldName = FieldName, instance = Object }
			table.insert(List1, TryGetAssetIdFromContentIdInternalResult)
		end
		if List then
			table.insert(List, {
				fieldName = FieldName,
				instance = Object,
				id = TryGetAssetIdFromContentIdInternalResult
			})
		end
		return true
	end
end

local function parseWithErrorCheckInternal(p1, p2, p3, Object, p4, p5, p6)
	-- upvalues: ConstantsModule (copy), FailureReasonsAccumulatorModule (copy), parseContentId (copy)
	local p7 = p4 or ConstantsModule.CONTENT_ID_FIELDS
	local NewFailureReasonsAccumulator = FailureReasonsAccumulatorModule.new()
	local Descendants = Object:GetDescendants()
	table.insert(Descendants, Object)
	
	for _, Descendant in pairs(Descendants) do
		local Entry = p7[Descendant.ClassName]
		
		if Entry then
			local v1 = p5 and p5[Descendant.ClassName]
			
			for _, Value in ipairs(Entry) do
				NewFailureReasonsAccumulator:updateReasons(parseContentId(p1, p2, p3, Descendant, Value, v1 and v1[Value], p6))
			end
		end
	end
	return NewFailureReasonsAccumulator:getFinalResults()
end

local Module = {
	tryGetAssetIdFromContentId = function(p8)
		-- upvalues: tryGetAssetIdFromContentIdInternal (copy)
		return (tryGetAssetIdFromContentIdInternal(p8))
	end,
	tryParseContentId = function(p8)
		-- upvalues: GetFFlagUGCValidateVersionedContentIdsModule (copy), tryParseVersionedContentId (copy), tryGetAssetIdFromContentIdInternal (copy)
		if GetFFlagUGCValidateVersionedContentIdsModule() then
			return tryParseVersionedContentId(p8)
		else
			return tryGetAssetIdFromContentIdInternal(p8), nil
		end
	end,
	getReferenceKey = function(AssetId, Version)
		if Version == nil then
			return AssetId
		else
			return string.format("%s&version=%d", AssetId, Version)
		end
	end
}

function Module.toAssetUri(AssetId, Version): string
	-- upvalues: Module (copy)
	return "rbxassetid://" .. Module.getReferenceKey(AssetId, Version)
end

function Module.getDistinctReferences(List)
	-- upvalues: Module (copy)
	local List1 = {}
	local T = {}
	
	for AssetId, Value in List do
		for _, Entry in Value do
			local ReferenceKey = Module.getReferenceKey(AssetId, Entry.version)
			
			if not T[ReferenceKey] then
				T[ReferenceKey] = true
				table.insert(List1, {
					key = ReferenceKey,
					uri = Module.toAssetUri(AssetId, Entry.version),
					assetId = AssetId,
					entry = Entry
				})
			end
		end
	end
	return List1
end

function Module.parseWithErrorCheck(p8, p9, p10, p11, p12, p13)
	-- upvalues: parseWithErrorCheckInternal (copy)
	return parseWithErrorCheckInternal(p8, p9, nil, p10, p11, p12, p13)
end

function Module.parse(p8, p9, p10)
	-- upvalues: parseWithErrorCheckInternal (copy)
	local T = {}
	assert((parseWithErrorCheckInternal({}, {}, T, p8, p9, nil, p10)))
	
	return T
end

return Module