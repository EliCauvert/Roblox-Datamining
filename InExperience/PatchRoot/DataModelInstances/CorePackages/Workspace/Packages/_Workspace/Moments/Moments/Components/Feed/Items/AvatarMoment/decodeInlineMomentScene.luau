-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Moments.Components.Feed.FeedTypes)
local DecodeMomentSceneProtoModule = require(script.Parent.decodeMomentSceneProto)

local function defaultDeserializeInstancesAsync(Buffer1)
	return game:GetService("SerializationService"):DeserializeInstancesAsync(Buffer1)
end

local function defaultBase64Decode(Input)
	return game:GetService("EncodingService"):Base64Decode(Input)
end

local function defaultDecodeMomentScene(p1)
	-- upvalues: DecodeMomentSceneProtoModule (copy)
	return DecodeMomentSceneProtoModule(p1)
end

local function defaultDestroyInstance(Object)
	Object:Destroy()
end

local function destroyRoots(List, Callback)
	for _, Value in List do
		pcall(function()
			-- upvalues: Callback (copy), Value (copy)
			Callback(Value)
		end)
	end
end

local function findRecipeValue(List)
	local MomentSceneData = nil
	for _, Value in List do
		local MomentScene = if Value.Name == "MomentScene" then Value else Value:FindFirstChild("MomentScene", true)
		
		if MomentScene ~= nil then
			MomentSceneData = MomentScene:FindFirstChild("MomentSceneData")
			
			if MomentSceneData ~= nil and MomentSceneData:IsA("StringValue") then
				return MomentSceneData
			end
		end
	end
	return nil
end

local function optionalPositiveNumber(OutfitId: number) --[[ Line: 58 | Recovered 4 calls inlined by the compiler ]]
	return if typeof(OutfitId) == "number" and OutfitId > 0 then OutfitId else nil
end

local function parseMomentScenesAsset(List, OutfitId)
	-- upvalues: Parent (copy), optionalPositiveNumber (copy)
	local ParseSceneAssetFunction = require(Parent.MomentScenes).parseSceneAsset
	local ParseSceneAssetResult = nil
	
	for _, Value in List do
		ParseSceneAssetResult = ParseSceneAssetFunction(Value)
		
		if ParseSceneAssetResult.type ~= nil or next(ParseSceneAssetResult.args) ~= nil then
			local Type = ParseSceneAssetResult.type or "AvatarMoment"
			
			if Type ~= "AvatarMoment" then
				error(`Inline MomentScene type {Type} is not AvatarMoment`)
			end
			local OutfitId1: number = ParseSceneAssetResult.args.outfitId
			local OptionalPositiveNumberResult = optionalPositiveNumber(OutfitId1)
			
			if OptionalPositiveNumberResult == nil then
				error("Inline MomentScene has no valid outfit id")
			end
			if OptionalPositiveNumberResult ~= OutfitId then
				error(`MomentScene outfit {OptionalPositiveNumberResult} does not match Post annotation {OutfitId}`)
			end
			return { type = "AvatarMoment", args = ParseSceneAssetResult.args }
		end
	end
	error("Inline MomentScene RBXM has neither MomentScene/MomentSceneData nor a MomentScenes Type/Args folder")
end

local function optionalUtf8String(Buf)
	local Text = if typeof(Buf) == "buffer" then buffer.tostring(Buf) elseif typeof(Buf) == "string" then Buf else ""
	
	if Text == "" then
		return nil
	end
	if utf8.len(Text) == nil then
		error("MomentScene emote_name is not valid UTF-8")
	end
	return Text
end

return function(Buf, OutfitId: number, p1)
	-- upvalues: defaultDeserializeInstancesAsync (copy), defaultBase64Decode (copy), defaultDecodeMomentScene (copy), defaultDestroyInstance (copy), findRecipeValue (copy), parseMomentScenesAsset (copy), optionalUtf8String (copy), destroyRoots (copy), optionalPositiveNumber (copy)
	if buffer.len(Buf) == 0 then
		error("Inline MomentScene RBXM is empty")
	end
	if OutfitId <= 0 then
		error("Avatar annotation has no valid outfit id")
	end
	local p2 = p1 or {}
	local DeserializeInstancesAsync = p2.deserializeInstancesAsync or defaultDeserializeInstancesAsync
	local Base64Decode = p2.base64Decode or defaultBase64Decode
	local DecodeMomentScene = p2.decodeMomentScene or defaultDecodeMomentScene
	local DestroyInstance = p2.destroyInstance or defaultDestroyInstance
	local T = {}
	local Success, Result = pcall(function()
		-- upvalues: T (ref), DeserializeInstancesAsync (copy), Buf (copy), findRecipeValue (upval), parseMomentScenesAsset (upval), OutfitId (copy), Base64Decode (copy), DecodeMomentScene (copy), optionalUtf8String (upval), optionalPositiveNumber (upval)
		T = DeserializeInstancesAsync(Buf)
		local RecipeValue = findRecipeValue(T)
		
		if RecipeValue == nil then
			return parseMomentScenesAsset(T, OutfitId)
		end
		local Value = RecipeValue.Value
		
		if Value == "" then
			error("MomentSceneData is empty")
		end
		local DecodeMomentSceneResult = DecodeMomentScene((Base64Decode(buffer.fromstring(Value))))
		local OutfitId1: number = DecodeMomentSceneResult.outfit_id
		local OptionalPositiveNumberResult = optionalPositiveNumber(OutfitId1)
		
		if OptionalPositiveNumberResult == nil then
			error("MomentScene recipe has no valid outfit id")
		end
		if OptionalPositiveNumberResult ~= OutfitId then
			error(`MomentScene outfit {OptionalPositiveNumberResult} does not match Post annotation {OutfitId}`)
		end
		local EmoteAssetId: number = DecodeMomentSceneResult.emote_asset_id
		local OptionalPositiveNumberResult1 = optionalPositiveNumber(EmoteAssetId)
		local BackgroundAssetId: number = DecodeMomentSceneResult.background_asset_id
		
		return {
			type = "AvatarMoment",
			args = {
				outfitId = OptionalPositiveNumberResult,
				emoteId = OptionalPositiveNumberResult1,
				backgroundAssetId = optionalPositiveNumber(BackgroundAssetId),
				emote = optionalUtf8String(DecodeMomentSceneResult.emote_name)
			}
		}
	end)
	destroyRoots(T, DestroyInstance)
	
	if not Success then
		error(Result)
	end
	return Result
end