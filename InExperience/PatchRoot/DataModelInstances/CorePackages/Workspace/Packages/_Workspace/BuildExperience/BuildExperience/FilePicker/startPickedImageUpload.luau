-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local AssetUserAuthModule = require(BuildExperience.Parent.DataHydration.AssetUserAuth)
local _ = require(BuildExperience.Chat.chatTypes)
local FIntBuildChatPhotoPollIntervalMillisecondsModule = require(BuildExperience.Flags.FIntBuildChatPhotoPollIntervalMilliseconds)
local FIntBuildChatPhotoPollTimeoutSecondsModule = require(BuildExperience.Flags.FIntBuildChatPhotoPollTimeoutSeconds)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local CreateImageAttachmentAssetAsyncModule = require(script.Parent.createImageAttachmentAssetAsync)
local _ = require(script.Parent.getPhotoAttachmentFlow)
local LoadPickedImageAsyncModule = require(script.Parent.loadPickedImageAsync)
local ReadImageContentAsyncModule = require(script.Parent.readImageContentAsync)
local Config = { status = "Cancelled" }

local function getOperationId(p1): string --[[ Line: 90 | Recovered 1 call inlined by the compiler ]]
	return string.match(p1.path, "operations/(.+)$") or p1.path
end

return function(Object, p1, Callback)
	-- upvalues: AssetUserAuthModule (copy), FIntBuildChatPhotoPollIntervalMillisecondsModule (copy), FIntBuildChatPhotoPollTimeoutSecondsModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), Config (copy), ReadImageContentAsyncModule (copy), CreateImageAttachmentAssetAsyncModule (copy), LoadPickedImageAsyncModule (copy), getOperationId (copy)
	local AssetUserAuthStore = AssetUserAuthModule.getAssetUserAuthStore()
	local Data = {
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
	local v2 = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
	local v3 = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
	local Count = 0
	local Flag2 = false
	
	local function fail(Status, Details)
		-- upvalues: Flag2 (ref), IsUploadFailed (ref), Callback (copy), Tbl (ref), FFlagBuildChatAttachmentTelemetryModule (upval), AssetId (ref), Count (ref)
		Flag2 = true
		IsUploadFailed = Status == "UploadFailed" or Status == "ModerationTimedOut"
		Callback({
			status = "Failed",
			error = Status,
			durations = table.clone(Tbl),
			assetId = if FFlagBuildChatAttachmentTelemetryModule then AssetId else nil,
			attempt = if FFlagBuildChatAttachmentTelemetryModule then Count else nil,
			details = if FFlagBuildChatAttachmentTelemetryModule then Details else nil
		})
	end
	
	local function createAssetAsync(p2)
		-- upvalues: Flag1 (ref), v1 (ref), AssetUserAuthStore (copy), Flag (ref), Config (upval), FFlagBuildChatAttachmentTelemetryModule (upval), v3 (ref), ReadImageContentAsyncModule (upval), Tbl (ref), CreateImageAttachmentAssetAsyncModule (upval), MimeType (ref), Data (copy), getOperationId (upval)
		local v4 = if Flag1 then v1 else nil
		
		if v4 ~= nil then
			local v5, v6 = AssetUserAuthStore.refreshOperation(getOperationId(v4)):await()
			
			if Flag then
				return Config
			end
			if not v5 or v6 == nil then
				return { status = "Failed", error = "UploadFailed" }
			end
			if v6.done and v6.error ~= nil then
				v1 = nil
			end
		end
		local v7 = v1
		local v8 = nil
		
		if v7 == nil then
			local ClockTime = if FFlagBuildChatAttachmentTelemetryModule then os.clock() else nil
			
			if FFlagBuildChatAttachmentTelemetryModule then
				v3 = "Read"
			end
			local ImageContentAsyncModule = ReadImageContentAsyncModule(p2)
			
			if FFlagBuildChatAttachmentTelemetryModule then
				Tbl.readSeconds = (Tbl.readSeconds or 0) + os.clock() - ClockTime
				v3 = "Upload"
			end
			if Flag then
				return Config
			end
			if ImageContentAsyncModule == nil then
				return { status = "Failed", error = "LoadFailed" }
			end
			local v9, v10 = CreateImageAttachmentAssetAsyncModule(ImageContentAsyncModule, MimeType):await()
			
			if Flag then
				return Config
			end
			if not v9 then
				return { status = "Failed", error = "UploadFailed" }
			end
			v8 = v10
			v1 = v10
		else
			v8 = v7
		end
		Flag1 = false
		local v11, v12 = AssetUserAuthStore.pollUntilDone(v8, Data):await()
		
		if Flag then
			return Config
		elseif not v11 then
			Flag1 = true
			
			return { status = "Failed", error = "UploadFailed" }
		elseif v12.status ~= "done" then
			return { status = "Failed", error = "UploadFailed" }
		else
			local Response = v12.operation.response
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
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), v3 (ref), LoadPickedImageAsyncModule (upval), Object (copy), p1 (copy), Tbl (ref), Flag (ref), fail (copy), Content (ref), MimeType (ref), v2 (ref), Callback (copy)
		local ClockTime = os.clock()
		local Details = if FFlagBuildChatAttachmentTelemetryModule then nil else nil
		local PickedImageAsyncModule = nil
		
		if FFlagBuildChatAttachmentTelemetryModule then
			v3 = "Load"
			PickedImageAsyncModule, Details = LoadPickedImageAsyncModule(Object, p1, function()
				-- upvalues: v3 (upval)
				v3 = "Compress"
			end)
		else
			PickedImageAsyncModule = LoadPickedImageAsyncModule(Object, p1)
		end
		Object:Destroy()
		Tbl.loadSeconds = os.clock() - ClockTime
		
		if Flag then
			return nil
		end
		if FFlagBuildChatAttachmentTelemetryModule and Details ~= nil then
			Tbl.compressSeconds = Details.compressSeconds
		end
		if PickedImageAsyncModule.status == "Success" then
			Content = PickedImageAsyncModule.content
			MimeType = PickedImageAsyncModule.mimeType
			
			if FFlagBuildChatAttachmentTelemetryModule then
				v2 = Details
				Callback({
					status = "Loaded",
					content = PickedImageAsyncModule.content,
					aspectRatio = PickedImageAsyncModule.aspectRatio,
					details = Details
				})
			else
				Callback({
					status = "Loaded",
					content = PickedImageAsyncModule.content,
					aspectRatio = PickedImageAsyncModule.aspectRatio
				})
			end
			return PickedImageAsyncModule.content
		else
			if FFlagBuildChatAttachmentTelemetryModule then
				fail(PickedImageAsyncModule.status, Details)
			else
				fail(PickedImageAsyncModule.status)
			end
			return nil
		end
	end
	
	local function uploadAsync(p2)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), v3 (ref), createAssetAsync (copy), Tbl (ref), fail (copy), AssetId (ref)
		local ClockTime = os.clock()
		
		if FFlagBuildChatAttachmentTelemetryModule then
			v3 = "Upload"
		end
		local AssetAsync = createAssetAsync(p2)
		Tbl.uploadSeconds = (Tbl.uploadSeconds or 0) + os.clock() - ClockTime
		
		if AssetAsync.status == "Cancelled" then
			return nil
		elseif AssetAsync.status == "Failed" then
			fail(AssetAsync.error)
			
			return nil
		else
			AssetId = AssetAsync.assetId
			
			return AssetAsync.assetId
		end
	end
	
	local function pollModerationAsync(AssetId)
		-- upvalues: FFlagBuildChatAttachmentTelemetryModule (upval), v3 (ref), AssetUserAuthStore (copy), Data (copy), Callback1 (ref), Tbl (ref), Flag (ref), fail (copy), Flag2 (ref), Callback (copy), v2 (ref), Count (ref)
		local ClockTime = os.clock()
		
		if FFlagBuildChatAttachmentTelemetryModule then
			v3 = "Moderation"
		end
		local PollModerationResult = AssetUserAuthStore.pollModeration(AssetId, Data)
		
		Callback1 = function()
			-- upvalues: PollModerationResult (copy)
			PollModerationResult:cancel()
		end
		
		local v4, v5 = PollModerationResult:await()
		Callback1 = nil
		Tbl.moderationSeconds = (Tbl.moderationSeconds or 0) + os.clock() - ClockTime
		
		if Flag then return end
		if not v4 or v5.status == "timed_out" then
			fail("ModerationTimedOut")
			
			return
		end
		if v5.status == "rejected" then
			fail("Rejected")
			
			return
		end
		if v5.status == "failed" then
			fail("UploadFailed")
		else
			Flag2 = true
			Callback({
				status = "Approved",
				assetId = AssetId,
				durations = table.clone(Tbl),
				details = if FFlagBuildChatAttachmentTelemetryModule then v2 else nil,
				attempt = if FFlagBuildChatAttachmentTelemetryModule then Count else nil
			})
		end
	end
	
	local function run()
		-- upvalues: Content (ref), loadAsync (copy), AssetId (ref), uploadAsync (copy), pollModerationAsync (copy)
		local Content1 = Content or loadAsync()
		
		if Content1 == nil then return end
		local AssetId1 = AssetId or uploadAsync(Content1)
		
		if AssetId1 ~= nil then
			pollModerationAsync(AssetId1)
		end
	end
	
	local function runProtected()
		-- upvalues: Count (ref), Flag2 (ref), FFlagBuildChatAttachmentTelemetryModule (upval), Tbl (ref), Content (ref), loadAsync (copy), AssetId (ref), uploadAsync (copy), pollModerationAsync (copy), Flag (ref), Object (copy), fail (copy)
		Count += 1
		local Count1: number = Count
		Flag2 = false
		
		if FFlagBuildChatAttachmentTelemetryModule then
			Tbl = {}
		end
		local Success, Result = pcall(function()
			-- upvalues: Content (upval), loadAsync (upval), AssetId (upval), uploadAsync (upval), pollModerationAsync (upval)
			local Content1 = Content or loadAsync()
			
			if Content1 == nil then return end
			local AssetId1 = AssetId or uploadAsync(Content1)
			
			if AssetId1 ~= nil then
				pollModerationAsync(AssetId1)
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
			fail("LoadFailed")
		else
			fail("UploadFailed")
		end
	end
	
	task.spawn(runProtected)
	
	return {
		retry = function()
			-- upvalues: Flag (ref), IsUploadFailed (ref), runProtected (copy)
			if not Flag and IsUploadFailed then
				IsUploadFailed = false
				task.spawn(runProtected)
			end
		end,
		cancel = function()
			-- upvalues: Flag (ref), IsUploadFailed (ref), Callback1 (ref)
			Flag = true
			IsUploadFailed = false
			
			if Callback1 ~= nil then
				Callback1()
			end
		end,
		getStep = if FFlagBuildChatAttachmentTelemetryModule then function()
			-- upvalues: v3 (ref)
			return v3
		end else nil
	}
end