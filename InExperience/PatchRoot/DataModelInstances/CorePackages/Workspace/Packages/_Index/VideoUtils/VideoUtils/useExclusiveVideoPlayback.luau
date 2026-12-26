-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local ReactModule = require(script:FindFirstAncestor("VideoUtils").Parent.React)
local EdpVideoBlockingConfigModule = require(script.Parent.EdpVideoBlockingConfig)
local VideoPlaybackCoordinatorModule = require(script.Parent.VideoPlaybackCoordinator)
local UseCanDevicePlayVideoPreviewModule = require(script.Parent.useCanDevicePlayVideoPreview)
local IsEnableManufacturerDeny: boolean = EdpVideoBlockingConfigModule.enableManufacturerDeny == true or (EdpVideoBlockingConfigModule.enableDeviceDeny == true or (EdpVideoBlockingConfigModule.enableMaxMemoryDeny == true or EdpVideoBlockingConfigModule.enableAvailableRamDeny == true))

return function(p1, p2, p3, p4)
	-- upvalues: UseCanDevicePlayVideoPreviewModule (copy), EdpVideoBlockingConfigModule (copy), ReactModule (copy), IsEnableManufacturerDeny (copy), AppLifecycleObserverService (copy), VideoPlaybackCoordinatorModule (copy)
	local UseCanDevicePlayVideoPreviewModuleResult = UseCanDevicePlayVideoPreviewModule(EdpVideoBlockingConfigModule, "", p2)
	local UseMemoResult = ReactModule.useMemo(function(): boolean
		-- upvalues: IsEnableManufacturerDeny (upval), p3 (copy), p1 (copy), UseCanDevicePlayVideoPreviewModuleResult (copy)
		return if IsEnableManufacturerDeny and p3 and p1 then not UseCanDevicePlayVideoPreviewModuleResult() else false
	end, { p3, p1, UseCanDevicePlayVideoPreviewModuleResult })
	local UseStateResult, UseStateResult2 = ReactModule.useState(true)
	ReactModule.useEffect(function()
		-- upvalues: AppLifecycleObserverService (upval), UseStateResult2 (copy)
		local OnHideConnection = AppLifecycleObserverService.OnHide:Connect(function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(false)
		end)
		local OnUnhideConnection = AppLifecycleObserverService.OnUnhide:Connect(function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(true)
		end)
		
		return function()
			-- upvalues: OnHideConnection (copy), OnUnhideConnection (copy)
			OnHideConnection:Disconnect()
			OnUnhideConnection:Disconnect()
		end
	end, {})
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local NoUseMemoResult: boolean = p1 and not UseMemoResult
	ReactModule.useEffect(function()
		-- upvalues: NoUseMemoResult (copy), UseStateResult2_1 (copy), p4 (copy)
		if NoUseMemoResult then
			UseStateResult2_1(function(p5)
				-- upvalues: p4 (upval)
				return if p5 == p4 then p5 else nil
			end)
		else
			UseStateResult2_1(nil)
		end
	end, { NoUseMemoResult, p4 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), p4 (copy)
		UseStateResult2_1(p4)
	end, { p4 })
	local IsNotUseStateResultMatch: boolean = NoUseMemoResult and UseStateResult1 ~= p4
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: IsNotUseStateResultMatch (copy), UseStateResult2_2 (copy), VideoPlaybackCoordinatorModule (upval)
		if IsNotUseStateResultMatch then
			return VideoPlaybackCoordinatorModule.acquireExclusivePlayback("ExclusiveVideoPlayback", UseStateResult2_2)
		else
			UseStateResult2_2(false)
			
			return nil
		end
	end, { IsNotUseStateResultMatch })
	
	return IsNotUseStateResultMatch and (UseStateResult3 and UseStateResult), UseResult
end