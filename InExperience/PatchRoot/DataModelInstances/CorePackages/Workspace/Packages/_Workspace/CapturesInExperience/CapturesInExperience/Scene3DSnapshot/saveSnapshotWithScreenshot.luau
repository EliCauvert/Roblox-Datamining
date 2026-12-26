-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local Parent = script.Parent.Parent
local _ = require(script.Parent.captureSnapshotTree)
local CaptureTypeModule = require(Parent.Enums.CaptureType)
local FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule = require(Parent.Flags.FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds)
local GetCaptureObjectModule = require(Parent.Utils.getCaptureObject)
local StoreFaceExpressionsFunction = require(script.Parent.storeFaceExpressions).storeFaceExpressions
local TriggerSourceTypeModule = require(Parent.Enums.TriggerSourceType)
local _ = require(Parent.Types)
local CaptureServiceModule = require(Parent.Services.CaptureService)
local T = {}
local CaptureSavedInternalConnection = nil

local function stopListeningIfIdle() --[[ Line: 56 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: T (copy), CaptureSavedInternalConnection (ref)
	if next(T) == nil and CaptureSavedInternalConnection ~= nil then
		CaptureSavedInternalConnection:Disconnect()
		CaptureSavedInternalConnection = nil
	end
end

local function isScreenshotSave(p1, p2): boolean --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CaptureTypeModule (copy)
	return if p2 == nil then p1.type == CaptureTypeModule.Screenshot else p2.CaptureType == Enum.CaptureType.Screenshot
end

local function getSaveCaptureId(p1) --[[ Line: 72 | Recovered 1 call inlined by the compiler ]]
	if typeof(p1) == "table" then
		local CaptureId = p1.captureId
		
		return if typeof(CaptureId) == "number" then CaptureId else nil
	else
		return nil
	end
end

local function onCaptureSaved(CaptureInfo, TriggerSource)
	-- upvalues: TriggerSourceTypeModule (copy), T (copy), GetCaptureObjectModule (copy), CaptureTypeModule (copy), CaptureSavedInternalConnection (ref), stopListeningIfIdle (copy), getSaveCaptureId (copy), isScreenshotSave (copy)
	if TriggerSource ~= TriggerSourceTypeModule.UserSave then return end
	local SaveCaptureId = getSaveCaptureId(CaptureInfo)
	if SaveCaptureId == nil then return end
	local Entry: (any) -> () = T[SaveCaptureId]
	
	if Entry == nil then return end
	local CaptureObjectModule = GetCaptureObjectModule(CaptureInfo)
	
	if not isScreenshotSave(CaptureInfo, CaptureObjectModule) then return end
	T[SaveCaptureId] = nil
	stopListeningIfIdle()
	Entry(CaptureObjectModule)
end

local function waitForScreenshot(Key, SettleScreenshot) --[[ Line: 102 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), CaptureSavedInternalConnection (ref), CaptureServiceModule (copy), onCaptureSaved (copy)
	T[Key] = SettleScreenshot
	
	if CaptureSavedInternalConnection == nil then
		CaptureSavedInternalConnection = CaptureServiceModule.CaptureSavedInternal:Connect(onCaptureSaved)
	end
end

local function stopWaitingForScreenshot(Key, SettleScreenshot): boolean --[[ Line: 110 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), CaptureSavedInternalConnection (ref), stopListeningIfIdle (copy)
	if T[Key] ~= SettleScreenshot then
		return false
	end
	T[Key] = nil
	stopListeningIfIdle()
	return true
end

local function destroyRoots(p1) --[[ Line: 119 | Recovered 5 calls inlined by the compiler ]]
	for _, Root in p1:GetRoots() do
		Root:Destroy()
	end
end

local function attachToScreenshot(p2, p3)
	-- upvalues: StoreFaceExpressionsFunction (copy), CaptureServiceModule (copy), destroyRoots (copy)
	local Success, Result = pcall(function()
		-- upvalues: p2 (copy), StoreFaceExpressionsFunction (upval), CaptureServiceModule (upval), p3 (copy)
		for _, Root in p2:GetRoots() do
			StoreFaceExpressionsFunction(Root)
		end
		CaptureServiceModule:AttachSnapshotAsync(p3, p2, {})
	end)
	
	if not Success then
		warn("AttachSnapshotAsync failed with error:", Result)
	end
	destroyRoots(p2)
end

return {
	listen = function(p4)
		-- upvalues: attachToScreenshot (copy), T (copy), CaptureSavedInternalConnection (ref), CaptureServiceModule (copy), onCaptureSaved (copy), FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule (copy), waitForScreenshot (copy), destroyRoots (copy), stopListeningIfIdle (copy), stopWaitingForScreenshot (copy)
		local Flag = false
		local v1 = nil
		local Flag1 = false
		local v2 = nil
		
		local function saveWhenReady()
			-- upvalues: v2 (ref), Flag (ref), Flag1 (ref), v1 (ref), attachToScreenshot (upval), destroyRoots (upval)
			local v3 = v2
			
			if not Flag or not Flag1 or v3 == nil then return end
			v2 = nil
			local v4 = v1
			
			if v4 ~= nil then
				task.spawn(attachToScreenshot, v3, v4)
				
				return
			end
			destroyRoots(v3)
		end
		
		local function settleScreenshot(p5)
			-- upvalues: Flag (ref), v1 (ref), v2 (ref), Flag1 (ref), attachToScreenshot (upval), destroyRoots (upval)
			if Flag then return end
			Flag = true
			v1 = p5
			local v3 = v2
			
			if Flag and Flag1 then
				if v3 == nil then return end
				v2 = nil
				local v4 = v1
				
				if v4 == nil then
					destroyRoots(v3)
				else
					task.spawn(attachToScreenshot, v3, v4)
				end
			end
		end
		
		
		
		waitForScreenshot(p4, settleScreenshot)
		task.delay(FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule, function()
			-- upvalues: p4 (copy), settleScreenshot (copy), T (upval), CaptureSavedInternalConnection (upval), v2 (ref), Flag1 (ref), FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule (upval), Flag (ref), v1 (ref), attachToScreenshot (upval), stopListeningIfIdle (upval), destroyRoots (upval), stopWaitingForScreenshot (upval)
			local StopWaitingForScreenshotResult: boolean = stopWaitingForScreenshot(p4, settleScreenshot)
			if StopWaitingForScreenshotResult then
				if v2 ~= nil or not Flag1 then
					warn(`Screenshot was not saved within {FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule}s; dropping its 3D snapshot`)
				end
				if Flag then return end
				Flag = true
				v1 = nil
				local v3 = v2
				
				if Flag and Flag1 then
					if v3 == nil then return end
					v2 = nil
					local v4 = v1
					
					if v4 == nil then
						destroyRoots(v3)
					else
						task.spawn(attachToScreenshot, v3, v4)
					end
				end
			end
		end)
		
		return {
			attach = function(p5)
				-- upvalues: Flag1 (ref), p4 (copy), settleScreenshot (copy), T (upval), CaptureSavedInternalConnection (upval), v2 (ref), Flag (ref), v1 (ref), attachToScreenshot (upval), stopListeningIfIdle (upval), destroyRoots (upval)
				if Flag1 then return end
				Flag1 = true
				
				if p5 ~= nil then
					v2 = p5
					local v3 = v2
					
					if Flag and Flag1 then
						if v3 == nil then return end
						v2 = nil
						local v4 = v1
						
						if v4 == nil then
							destroyRoots(v3)
							return
						else
							task.spawn(attachToScreenshot, v3, v4)
						end
					end
					return
				elseif T[p4] ~= settleScreenshot then
					return
				end
				T[p4] = nil
				stopListeningIfIdle()
			end
		}
	end,
	SCREENSHOT_SAVE_TIMEOUT_SECONDS = FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule
}