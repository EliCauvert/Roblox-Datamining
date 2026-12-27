local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ScreenshotInFlightModule = require(script.Parent.screenshotInFlight)

local function hideAppUi(ScreenGui)
	-- upvalues: CoreGui (copy), UserInputService (copy)
	local List = {}
	
	local function _(p1)
		-- upvalues: List (copy)
		if p1.Enabled then
			p1.Enabled = false
			table.insert(List, p1)
		end
	end
	
	local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
	
	if LuaAppScreenGui ~= nil and LuaAppScreenGui:IsA("ScreenGui") and LuaAppScreenGui.Enabled then
		LuaAppScreenGui.Enabled = false
		table.insert(List, LuaAppScreenGui)
	end
	if ScreenGui ~= nil then
		for _, ScreenGui1 in CoreGui:GetChildren() do
			if ScreenGui1:IsA("ScreenGui") and ScreenGui1 ~= ScreenGui and ScreenGui.DisplayOrder <= ScreenGui1.DisplayOrder and ScreenGui1.Enabled then
				ScreenGui1.Enabled = false
				table.insert(List, ScreenGui1)
			end
		end
	end
	local MouseIconEnabled = UserInputService.MouseIconEnabled
	UserInputService.MouseIconEnabled = false
	
	return function()
		-- upvalues: List (copy), UserInputService (upval), MouseIconEnabled (copy)
		for _, value in List do
			if value.Parent ~= nil then
				value.Enabled = true
			end
		end
		UserInputService.MouseIconEnabled = MouseIconEnabled
	end
end

local function resumeOnce(Callback)
	local CurrentThread = coroutine.running()
	local Flag = false
	local Flag1 = false
	local Packed = nil
	
	local function settle(...)
		-- upvalues: Flag (ref), Flag1 (ref), CurrentThread (copy), Packed (ref)
		if Flag then return end
		Flag = true
		
		if Flag1 then
			task.defer(CurrentThread, ...)
			
			return
		else
			Packed = table.pack(...)
		end
	end
	
	local DelayedThread = task.delay(10, function()
		-- upvalues: Callback (copy), settle (copy)
		Callback()
		settle(nil, "Timed out waiting for the screenshot")
	end)
	
	return settle, function()
		-- upvalues: DelayedThread (copy)
		pcall(task.cancel, DelayedThread)
	end, function()
		-- upvalues: Packed (ref), Flag1 (ref)
		local Packed1 = Packed
		
		if Packed1 == nil then
			Flag1 = true
			
			return coroutine.yield()
		else
			return table.unpack(Packed1, 1, Packed1.n)
		end
	end
end

local function takeCoreGuiScreenshotAsync(Signal, KeepVisible, Callback2)
	-- upvalues: ScreenshotInFlightModule (copy), hideAppUi (copy), RunService (copy), resumeOnce (copy), CoreGui (copy)
	local Callback: () -> () = nil
	local Connection = nil
	local HeartbeatConnection = nil
	local Callback1: () -> () = nil
	local Flag = false
	local Flag1 = false
	
	local function finishNativeCapture()
		-- upvalues: Flag (ref), ScreenshotInFlightModule (upval), Callback (ref), Connection (ref)
		if not Flag then return end
		Flag = false
		ScreenshotInFlightModule.setInFlight(false)
		
		if Callback ~= nil then
			Callback()
		end
		if Connection ~= nil then
			Connection:Disconnect()
		end
	end
	
	local function _()
		-- upvalues: Callback2 (copy)
		if Callback2 ~= nil and Callback2() then
			error("The screenshot was cancelled")
		end
	end
	
	local Success, Result = pcall(function()
		-- upvalues: ScreenshotInFlightModule (upval), Callback2 (copy), Callback1 (ref), hideAppUi (upval), KeepVisible (copy), RunService (upval), resumeOnce (upval), finishNativeCapture (copy), Callback (ref), Connection (ref), Signal (copy), Flag (ref), CoreGui (upval), HeartbeatConnection (ref), Flag1 (ref)
		if ScreenshotInFlightModule.isInFlight() then
			error("A screenshot is already being saved")
		end
		if Callback2 ~= nil and Callback2() then
			error("The screenshot was cancelled")
		end
		Callback1 = hideAppUi(KeepVisible)
		RunService.RenderStepped:Wait()
		
		if Callback2 ~= nil and Callback2() then
			error("The screenshot was cancelled")
		end
		local ResumeOnceResult, ResumeOnceResult2, ResumeOnceResult3 = resumeOnce(finishNativeCapture)
		Callback = ResumeOnceResult2
		Connection = Signal:Connect(function(p1)
			-- upvalues: Flag (upval), ScreenshotInFlightModule (upval), Callback (upval), Connection (upval), ResumeOnceResult (copy)
			if Flag then
				Flag = false
				ScreenshotInFlightModule.setInFlight(false)
				
				if Callback ~= nil then
					Callback()
				end
				if Connection ~= nil then
					Connection:Disconnect()
				end
			end
			ResumeOnceResult(p1, nil)
		end)
		Flag = true
		ScreenshotInFlightModule.setInFlight(true)
		CoreGui:TakeScreenshot()
		
		if Callback2 ~= nil then
			HeartbeatConnection = RunService.Heartbeat:Connect(function()
				-- upvalues: Callback2 (upval), Flag1 (upval), ResumeOnceResult (copy)
				if Callback2() then
					Flag1 = true
					ResumeOnceResult(nil, "The screenshot was cancelled")
				end
			end)
		end
		local ResumeOnceResultResult, ResumeOnceResultResult2 = ResumeOnceResult3()
		
		if type(ResumeOnceResultResult) ~= "string" or ResumeOnceResultResult == "" then
			error((tostring(ResumeOnceResultResult2 or "Screenshot failed")))
		end
		return ResumeOnceResultResult
	end)
	
	if not Flag1 and Flag then
		Flag = false
		ScreenshotInFlightModule.setInFlight(false)
		
		if Callback ~= nil then
			Callback()
		end
		if Connection ~= nil then
			Connection:Disconnect()
		end
	end
	if HeartbeatConnection ~= nil then
		HeartbeatConnection:Disconnect()
	end
	if Callback1 ~= nil then
		Callback1()
	end
	if not Success then
		error(Result)
	end
	return Result
end

return function(p1)
	-- upvalues: takeCoreGuiScreenshotAsync (copy)
	return (takeCoreGuiScreenshotAsync(if p1 == nil or p1.screenshotReady == nil then game.ScreenshotReady else p1.screenshotReady, if p1 == nil then nil else p1.keepVisible, if p1 == nil then nil else p1.isCancelled))
end