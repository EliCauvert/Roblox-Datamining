-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local CapturesCommonNetworking = require(Parent.Networking).CapturesCommonNetworking
local ReactModule = require(Parent1.React)
local RoactUtilsModule = require(Parent1.RoactUtils)
local AssetTypeModule = require(Parent.Enums.AssetType)
local ThumbnailStateModule = require(Parent.Enums.ThumbnailState)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseEffectFunction = ReactModule.useEffect
local UseStateFunction = ReactModule.useState
local ContentPostsThumbnailsInitialDelayTimeMs = game:DefineFastInt("ContentPostsThumbnailsInitialDelayTimeMs", 100)
local ContentPostsThumbnailsMaxRetries = game:DefineFastInt("ContentPostsThumbnailsMaxRetries", 10)

local function makeThumbnailRequest(Callback, AssetId, Size)
	-- upvalues: CapturesCommonNetworking (copy), AssetTypeModule (copy), ThumbnailStateModule (copy)
	return Callback(CapturesCommonNetworking.GetThumbnailByAssetId.API({
		assetId = AssetId,
		assetType = AssetTypeModule.Screenshot,
		size = Size
	})):andThen(function(Result)
		-- upvalues: ThumbnailStateModule (upval)
		local Entry = Result.responseBody.data[1]
		
		return if Entry.imageUrl and Entry.imageUrl ~= "" and Entry.state == ThumbnailStateModule.Completed then Entry.imageUrl else nil
	end):catch(function(_)
		return nil
	end):await()
end

return function(AssetId, p1, p2)
	-- upvalues: UseDispatchFunction (copy), UseStateFunction (copy), UseEffectFunction (copy), ContentPostsThumbnailsInitialDelayTimeMs (copy), ContentPostsThumbnailsMaxRetries (copy), makeThumbnailRequest (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseStateResult, UseStateResult2 = UseStateFunction("")
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(false)
	local Text = tostring(p1) .. "x" .. tostring(p2)
	UseEffectFunction(function()
		-- upvalues: ContentPostsThumbnailsInitialDelayTimeMs (upval), ContentPostsThumbnailsMaxRetries (upval), UseStateResult2_1 (copy), UseStateResult2 (copy), AssetId (copy), makeThumbnailRequest (upval), UseDispatchResult (copy), Text (copy)
		local Flag = false
		local ContentPostsThumbnailsInitialDelayTimeMs1 = ContentPostsThumbnailsInitialDelayTimeMs
		local ContentPostsThumbnailsMaxRetries1 = ContentPostsThumbnailsMaxRetries
		UseStateResult2_1(false)
		UseStateResult2("")
		
		if not AssetId then return end
		task.spawn(function()
			-- upvalues: Flag (ref), ContentPostsThumbnailsMaxRetries1 (ref), makeThumbnailRequest (upval), UseDispatchResult (upval), AssetId (upval), Text (upval), UseStateResult2 (upval), UseStateResult2_1 (upval), ContentPostsThumbnailsInitialDelayTimeMs1 (ref)
			local ThumbnailRequest2 = nil
			while not Flag and ContentPostsThumbnailsMaxRetries1 > 0 do
				local ThumbnailRequest
				ThumbnailRequest, ThumbnailRequest2 = makeThumbnailRequest(UseDispatchResult, AssetId, Text)
				
				if Flag then break end
				if ThumbnailRequest and ThumbnailRequest2 then
					UseStateResult2(ThumbnailRequest2)
					UseStateResult2_1(true)
					break
				end
				task.wait(ContentPostsThumbnailsInitialDelayTimeMs1 / 1000)
				ContentPostsThumbnailsInitialDelayTimeMs1 *= 2
				ContentPostsThumbnailsMaxRetries1 -= 1
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { AssetId, Text })
	
	return UseStateResult, UseStateResult1
end