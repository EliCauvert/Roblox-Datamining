-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local CreateScrollIntervalPerformanceTrackerFunction = require(Parent.IntervalPerformanceTracker).createScrollIntervalPerformanceTracker

local function getNativeScrollingFrame(p1) --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	local Current = p1.current
	
	if Current == nil then
		return nil
	else
		local NativeScrollRef = Current:getNativeScrollRef()
		
		return if NativeScrollRef == nil or NativeScrollRef._nativeRef == nil then nil else NativeScrollRef._nativeRef.current
	end
end

return function(p1, p2, p3)
	-- upvalues: ReactModule (copy), CreateScrollIntervalPerformanceTrackerFunction (copy), getNativeScrollingFrame (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), CreateScrollIntervalPerformanceTrackerFunction (upval), getNativeScrollingFrame (upval)
		if p1 == nil then return end
		local NativeScrollingFrame = getNativeScrollingFrame(p2)
		if NativeScrollingFrame == nil then return end
		local ScrollIntervalPerformanceTracker = CreateScrollIntervalPerformanceTrackerFunction(p1, NativeScrollingFrame)
		local Connection = NativeScrollingFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(ScrollIntervalPerformanceTracker.onScrollTick)
		
		return function()
			-- upvalues: Connection (copy), ScrollIntervalPerformanceTracker (copy)
			Connection:Disconnect()
			ScrollIntervalPerformanceTracker.cleanup()
		end
	end, { p1, p2, p3 })
end