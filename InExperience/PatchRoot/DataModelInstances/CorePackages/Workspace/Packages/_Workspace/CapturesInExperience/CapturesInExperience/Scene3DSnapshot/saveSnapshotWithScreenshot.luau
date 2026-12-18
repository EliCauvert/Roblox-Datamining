local Parent = script.Parent.Parent
local _ = require(script.Parent.captureSnapshotTree)
local CaptureTypeModule = require(Parent.Enums.CaptureType)
local FFlagCapturesGalleryScene3DSnapshotIndicatorModule = require(Parent.Flags.FFlagCapturesGalleryScene3DSnapshotIndicator)
local FFlagCapturesGalleryScene3DViewerModule = require(Parent.Flags.FFlagCapturesGalleryScene3DViewer)
local FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule = require(Parent.Flags.FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds)
local GetCaptureObjectModule = require(Parent.Utils.getCaptureObject)
local GetScene3DSnapshotStoreModule = require(Parent.Stores.GetScene3DSnapshotStore)
local StoreFaceExpressionsFunction = require(script.Parent.storeFaceExpressions).storeFaceExpressions
local TriggerSourceTypeModule = require(Parent.Enums.TriggerSourceType)
local _ = require(Parent.Types)
local CaptureServiceModule = require(Parent.Services.CaptureService)
local SettleScreenshots = {}
local CaptureSavedInternalConnection = nil

local function _()
	-- upvalues: SettleScreenshots (copy), CaptureSavedInternalConnection (ref)
	if next(SettleScreenshots) == nil and CaptureSavedInternalConnection ~= nil then
		CaptureSavedInternalConnection:Disconnect()
		CaptureSavedInternalConnection = nil
	end
end

local _ = function(p1, p2): boolean
	-- upvalues: CaptureTypeModule (copy)
	return if p2 == nil then p1.type == CaptureTypeModule.Screenshot else p2.CaptureType == Enum.CaptureType.Screenshot
end

local _ = function(p1)
	if typeof(p1) == "table" then
		local CaptureId = p1.captureId
		
		return if typeof(CaptureId) == "number" then CaptureId else nil
	else
		return nil
	end
end

local function onCaptureSaved(CaptureInfo, TriggerSource)
	-- upvalues: TriggerSourceTypeModule (copy), SettleScreenshots (copy), GetCaptureObjectModule (copy), CaptureTypeModule (copy), CaptureSavedInternalConnection (ref)
	if TriggerSource ~= TriggerSourceTypeModule.UserSave then return end
	local v1 = nil
	if typeof(CaptureInfo) == "table" then
		local CaptureId = CaptureInfo.captureId
		v1 = if typeof(CaptureId) == "number" then CaptureId else nil
	else
		v1 = nil
	end
	if v1 == nil then return end
	local SettleScreenshot: (any) -> () = SettleScreenshots[v1]
	
	if SettleScreenshot == nil then return end
	local CaptureObjectModule = GetCaptureObjectModule(CaptureInfo)
	
	if not (if CaptureObjectModule == nil then CaptureInfo.type == CaptureTypeModule.Screenshot else CaptureObjectModule.CaptureType == Enum.CaptureType.Screenshot) then return end
	SettleScreenshots[v1] = nil
	
	if next(SettleScreenshots) == nil and CaptureSavedInternalConnection ~= nil then
		CaptureSavedInternalConnection:Disconnect()
		CaptureSavedInternalConnection = nil
	end
	SettleScreenshot(CaptureObjectModule)
end

local _ = function(Key, p1)
	-- upvalues: SettleScreenshots (copy), CaptureSavedInternalConnection (ref), CaptureServiceModule (copy), onCaptureSaved (copy)
	SettleScreenshots[Key] = p1
	
	if CaptureSavedInternalConnection == nil then
		CaptureSavedInternalConnection = CaptureServiceModule.CaptureSavedInternal:Connect(onCaptureSaved)
	end
end

local _ = function(Key, p1): boolean
	-- upvalues: SettleScreenshots (copy), CaptureSavedInternalConnection (ref)
	if SettleScreenshots[Key] ~= p1 then
		return false
	end
	SettleScreenshots[Key] = nil
	
	if next(SettleScreenshots) == nil and CaptureSavedInternalConnection ~= nil then
		CaptureSavedInternalConnection:Disconnect()
		CaptureSavedInternalConnection = nil
	end
	return true
end

local _ = function(p1)
	for _, root in p1:GetRoots() do
		root:Destroy()
	end
end

local function attachToScreenshot(p2, p3)
	-- upvalues: StoreFaceExpressionsFunction (copy), CaptureServiceModule (copy), FFlagCapturesGalleryScene3DSnapshotIndicatorModule (copy), FFlagCapturesGalleryScene3DViewerModule (copy), GetScene3DSnapshotStoreModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: p2 (copy), StoreFaceExpressionsFunction (upval), CaptureServiceModule (upval), p3 (copy)
		for _, root in p2:GetRoots() do
			StoreFaceExpressionsFunction(root)
		end
		return CaptureServiceModule:AttachSnapshotAsync(p3, p2, {})
	end)
	
	if not Success then
		warn("AttachSnapshotAsync failed with error:", Result)
	end
	for _, root in p2:GetRoots() do
		root:Destroy()
	end
	if (FFlagCapturesGalleryScene3DSnapshotIndicatorModule or FFlagCapturesGalleryScene3DViewerModule) and Success and Result == true then
		GetScene3DSnapshotStoreModule(false).snapshotAttached()
	end
end

return {
	listen = function(Key)
		-- upvalues: attachToScreenshot (copy), SettleScreenshots (copy), CaptureSavedInternalConnection (ref), CaptureServiceModule (copy), onCaptureSaved (copy), FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule (copy)
		local Flag = false
		local v1 = nil
		local Flag1 = false
		local v2 = nil
		
		local function _()
			-- upvalues: v2 (ref), Flag (ref), Flag1 (ref), v1 (ref), attachToScreenshot (upval)
			local v3 = v2
			
			if not Flag or not Flag1 or v3 == nil then return end
			v2 = nil
			local v4 = v1
			
			if v4 ~= nil then
				task.spawn(attachToScreenshot, v3, v4)
				
				return
			end
			for _, root in v3:GetRoots() do
				root:Destroy()
			end
		end
		
		local function settleScreenshot(p4)
			-- upvalues: Flag (ref), v1 (ref), v2 (ref), Flag1 (ref), attachToScreenshot (upval)
			if Flag then return end
			Flag = true
			v1 = p4
			local v5 = v2
			
			if Flag and Flag1 then
				if v5 == nil then return end
				v2 = nil
				local v6 = v1
				
				if v6 == nil then
					for _, root in v5:GetRoots() do
						root:Destroy()
					end
					return
				else
					task.spawn(attachToScreenshot, v5, v6)
				end
			end
		end
		
		SettleScreenshots[Key] = settleScreenshot
		
		if CaptureSavedInternalConnection == nil then
			CaptureSavedInternalConnection = CaptureServiceModule.CaptureSavedInternal:Connect(onCaptureSaved)
		end
		task.delay(FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule, function()
			-- upvalues: Key (copy), settleScreenshot (copy), SettleScreenshots (upval), CaptureSavedInternalConnection (upval), v2 (ref), Flag1 (ref), FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule (upval), Flag (ref), v1 (ref), attachToScreenshot (upval)
			local Flag2 = nil
			if SettleScreenshots[Key] == settleScreenshot then
				SettleScreenshots[Key] = nil
				
				if next(SettleScreenshots) == nil and CaptureSavedInternalConnection ~= nil then
					CaptureSavedInternalConnection:Disconnect()
					CaptureSavedInternalConnection = nil
				end
				Flag2 = true
			else
				Flag2 = false
			end
			if Flag2 then
				if v2 ~= nil or not Flag1 then
					warn(`Screenshot was not saved within {FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule}s; dropping its 3D snapshot`)
				end
				if Flag then return end
				Flag = true
				v1 = nil
				local v7 = v2
				
				if Flag and Flag1 then
					if v7 == nil then return end
					v2 = nil
					local v8 = v1
					
					if v8 == nil then
						for _, root in v7:GetRoots() do
							root:Destroy()
						end
						return
					else
						task.spawn(attachToScreenshot, v7, v8)
					end
				end
			end
		end)
		
		return {
			attach = function(p5)
				-- upvalues: Flag1 (ref), Key (copy), settleScreenshot (copy), SettleScreenshots (upval), CaptureSavedInternalConnection (upval), v2 (ref), Flag (ref), v1 (ref), attachToScreenshot (upval)
				if Flag1 then return end
				Flag1 = true
				
				if p5 ~= nil then
					v2 = p5
					local v9 = v2
					
					if Flag and Flag1 then
						if v9 == nil then return end
						v2 = nil
						local v10 = v1
						
						if v10 == nil then
							for _, root in v9:GetRoots() do
								root:Destroy()
							end
							return
						else
							task.spawn(attachToScreenshot, v9, v10)
						end
					end
					return
				elseif SettleScreenshots[Key] ~= settleScreenshot then return end
				SettleScreenshots[Key] = nil
				
				if next(SettleScreenshots) == nil and CaptureSavedInternalConnection ~= nil then
					CaptureSavedInternalConnection:Disconnect()
					CaptureSavedInternalConnection = nil
				end
			end
		}
	end,
	SCREENSHOT_SAVE_TIMEOUT_SECONDS = FIntCapturesInExpScene3DSnapshotSaveTimeoutSecondsModule
}