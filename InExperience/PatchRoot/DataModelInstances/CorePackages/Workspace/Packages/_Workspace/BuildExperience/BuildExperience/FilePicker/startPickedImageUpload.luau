local BuildExperience = script:FindFirstAncestor("BuildExperience")
local AssetUserAuthModule = require(BuildExperience.Parent.DataHydration.AssetUserAuth)
local _ = require(BuildExperience.Chat.chatTypes)
local FIntBuildChatPhotoPollIntervalMillisecondsModule = require(BuildExperience.Flags.FIntBuildChatPhotoPollIntervalMilliseconds)
local FIntBuildChatPhotoPollTimeoutSecondsModule = require(BuildExperience.Flags.FIntBuildChatPhotoPollTimeoutSeconds)
local CreateImageAttachmentAssetAsyncModule = require(script.Parent.createImageAttachmentAssetAsync)
local _ = require(script.Parent.getPhotoAttachmentFlow)
local LoadPickedImageAsyncModule = require(script.Parent.loadPickedImageAsync)
local ReadImageContentAsyncModule = require(script.Parent.readImageContentAsync)
local config = { status = "Cancelled" }

local function _(p1): string
	return string.match(p1.path, "operations/(.+)$") or p1.path
end

return function(Object, p1, Callback)
	-- upvalues: AssetUserAuthModule (copy), FIntBuildChatPhotoPollIntervalMillisecondsModule (copy), FIntBuildChatPhotoPollTimeoutSecondsModule (copy), config (copy), ReadImageContentAsyncModule (copy), CreateImageAttachmentAssetAsyncModule (copy), LoadPickedImageAsyncModule (copy)
	local AssetUserAuthStore = AssetUserAuthModule.getAssetUserAuthStore()
	local config1 = {
		intervalSeconds = FIntBuildChatPhotoPollIntervalMillisecondsModule / 1000,
		timeoutSeconds = FIntBuildChatPhotoPollTimeoutSecondsModule
	}
	local Flag = false
	local IsUploadFailed = false
	local Tbl = {}
	local Content = nil
	local MimeType = ""
	local v1 = nil
	local Flag1 = false
	local AssetId = nil
	local Callback1 = nil
	local Flag2 = false
	
	local function _(p2)
		-- upvalues: Flag2 (ref), IsUploadFailed (ref), Callback (copy), Tbl (copy)
		Flag2 = true
		IsUploadFailed = p2 == "UploadFailed" or p2 == "ModerationTimedOut"
		Callback({
			status = "Failed",
			error = p2,
			durations = table.clone(Tbl)
		})
	end
	
	local function createAssetAsync(p2)
		-- upvalues: Flag1 (ref), v1 (ref), AssetUserAuthStore (copy), Flag (ref), config (upval), ReadImageContentAsyncModule (upval), CreateImageAttachmentAssetAsyncModule (upval), MimeType (ref), config1 (copy)
		local v2 = if Flag1 then v1 else nil
		
		if v2 ~= nil then
			local v3, v4 = AssetUserAuthStore.refreshOperation(string.match(v2.path, "operations/(.+)$") or v2.path):await()
			
			if Flag then
				return config
			end
			if not v3 or v4 == nil then
				return { status = "Failed", error = "UploadFailed" }
			end
			if v4.done and v4.error ~= nil then
				v1 = nil
			end
		end
		local v5 = v1
		local v6 = nil
		
		if v5 == nil then
			local ImageContentAsyncModule = ReadImageContentAsyncModule(p2)
			
			if Flag then
				return config
			end
			if ImageContentAsyncModule == nil then
				return { status = "Failed", error = "LoadFailed" }
			end
			local v7, v8 = CreateImageAttachmentAssetAsyncModule(ImageContentAsyncModule, MimeType):await()
			
			if Flag then
				return config
			end
			if not v7 then
				return { status = "Failed", error = "UploadFailed" }
			end
			v6 = v8
			v1 = v8
		else
			v6 = v5
		end
		Flag1 = false
		local v9, v10 = AssetUserAuthStore.pollUntilDone(v6, config1):await()
		
		if Flag then
			return config
		elseif not v9 then
			Flag1 = true
			
			return { status = "Failed", error = "UploadFailed" }
		elseif v10.status ~= "done" then
			return { status = "Failed", error = "UploadFailed" }
		else
			local Response = v10.operation.response
			local AssetId = if Response == nil then nil else Response.assetId
			
			if AssetId == nil then
				v1 = nil
				
				return { status = "Failed", error = "UploadFailed" }
			else
				return { status = "Created", assetId = tostring(AssetId) }
			end
		end
	end
	
	local function loadAsync()
		-- upvalues: LoadPickedImageAsyncModule (upval), Object (copy), p1 (copy), Tbl (copy), Flag (ref), Flag2 (ref), IsUploadFailed (ref), Callback (copy), Content (ref), MimeType (ref)
		local ClockTime = os.clock()
		local PickedImageAsyncModule = LoadPickedImageAsyncModule(Object, p1)
		Object:Destroy()
		Tbl.loadSeconds = os.clock() - ClockTime
		
		if Flag then
			return nil
		elseif PickedImageAsyncModule.status == "Success" then
			Content = PickedImageAsyncModule.content
			MimeType = PickedImageAsyncModule.mimeType
			Callback({
				status = "Loaded",
				content = PickedImageAsyncModule.content,
				aspectRatio = PickedImageAsyncModule.aspectRatio
			})
			
			return PickedImageAsyncModule.content
		else
			local Status = PickedImageAsyncModule.status
			Flag2 = true
			IsUploadFailed = Status == "UploadFailed" or Status == "ModerationTimedOut"
			Callback({
				status = "Failed",
				error = Status,
				durations = table.clone(Tbl)
			})
			
			return nil
		end
	end
	
	local function uploadAsync(p2)
		-- upvalues: createAssetAsync (copy), Tbl (copy), Flag2 (ref), IsUploadFailed (ref), Callback (copy), AssetId (ref)
		local AssetAsync = createAssetAsync(p2)
		Tbl.uploadSeconds = (Tbl.uploadSeconds or 0) + os.clock() - os.clock()
		
		if AssetAsync.status == "Cancelled" then
			return nil
		elseif AssetAsync.status == "Failed" then
			local Error = AssetAsync.error
			Flag2 = true
			IsUploadFailed = Error == "UploadFailed" or Error == "ModerationTimedOut"
			Callback({
				status = "Failed",
				error = Error,
				durations = table.clone(Tbl)
			})
			
			return nil
		else
			AssetId = AssetAsync.assetId
			
			return AssetAsync.assetId
		end
	end
	
	local function pollModerationAsync(AssetId)
		-- upvalues: AssetUserAuthStore (copy), config1 (copy), Callback1 (ref), Tbl (copy), Flag (ref), Flag2 (ref), IsUploadFailed (ref), Callback (copy)
		local ClockTime = os.clock()
		local PollModerationResult = AssetUserAuthStore.pollModeration(AssetId, config1)
		
		Callback1 = function()
			-- upvalues: PollModerationResult (copy)
			PollModerationResult:cancel()
		end
		
		local v2, v3 = PollModerationResult:await()
		Callback1 = nil
		Tbl.moderationSeconds = (Tbl.moderationSeconds or 0) + os.clock() - ClockTime
		
		if Flag then return end
		if not v2 or v3.status == "timed_out" then
			Flag2 = true
			IsUploadFailed = true
			Callback({
				status = "Failed",
				error = "ModerationTimedOut",
				durations = table.clone(Tbl)
			})
			
			return
		end
		if v3.status == "rejected" then
			Flag2 = true
			IsUploadFailed = false
			Callback({
				status = "Failed",
				error = "Rejected",
				durations = table.clone(Tbl)
			})
			
			return
		end
		if v3.status == "failed" then
			Flag2 = true
			IsUploadFailed = true
			Callback({
				status = "Failed",
				error = "UploadFailed",
				durations = table.clone(Tbl)
			})
			
			return
		else
			Flag2 = true
			Callback({
				status = "Approved",
				assetId = AssetId,
				durations = table.clone(Tbl)
			})
		end
	end
	
	local _ = function()
		-- upvalues: Content (ref), loadAsync (copy), AssetId (ref), uploadAsync (copy), pollModerationAsync (copy)
		local Content1 = Content or loadAsync()
		
		if Content1 == nil then return end
		local AssetId1 = AssetId or uploadAsync(Content1)
		
		if AssetId1 ~= nil then
			pollModerationAsync(AssetId1)
			
			return
		end
	end
	
	local Count = 0
	
	local function runProtected()
		-- upvalues: Count (ref), Flag2 (ref), Content (ref), loadAsync (copy), AssetId (ref), uploadAsync (copy), pollModerationAsync (copy), Flag (ref), Object (copy), IsUploadFailed (ref), Callback (copy), Tbl (copy)
		Count += 1
		local Count1: number = Count
		Flag2 = false
		local Success, Result = pcall(function()
			-- upvalues: Content (upval), loadAsync (upval), AssetId (upval), uploadAsync (upval), pollModerationAsync (upval)
			local Content1 = Content or loadAsync()
			
			if Content1 == nil then return end
			local AssetId1 = AssetId or uploadAsync(Content1)
			
			if AssetId1 ~= nil then
				pollModerationAsync(AssetId1)
				
				return
			end
		end)
		
		if Success then return end
		warn(`[BuildExperience] Picked image upload threw: {tostring(Result)}`)
		
		if Flag or Flag2 or Count1 ~= Count then return end
		if Content == nil then
			pcall(function()
				-- upvalues: Object (upval)
				Object:Destroy()
			end)
			Flag2 = true
			IsUploadFailed = false
			Callback({
				status = "Failed",
				error = "LoadFailed",
				durations = table.clone(Tbl)
			})
			
			return
		else
			Flag2 = true
			IsUploadFailed = true
			Callback({
				status = "Failed",
				error = "UploadFailed",
				durations = table.clone(Tbl)
			})
		end
	end
	
	task.spawn(runProtected)
	
	return {
		retry = function()
			-- upvalues: Flag (ref), IsUploadFailed (ref), runProtected (copy)
			if not Flag and IsUploadFailed then
				IsUploadFailed = false
				task.spawn(runProtected)
				
				return
			end
		end,
		cancel = function()
			-- upvalues: Flag (ref), IsUploadFailed (ref), Callback1 (ref)
			Flag = true
			IsUploadFailed = false
			
			if Callback1 ~= nil then
				Callback1()
			end
		end
	}
end