local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local HostFlagsModule = require(TimeToInteractiveTracker.Parent.PlatformFlags.hostFlags)
local SendTTIStatModule = require(TimeToInteractiveTracker.Utilities.sendTTIStat)
local BuildTTIStatArgumentsModule = require(TimeToInteractiveTracker.Utilities.buildTTIStatArguments)
local FrameSignalModule = require(TimeToInteractiveTracker.Utilities.frameSignal)
local LogTTIDiscardModule = require(TimeToInteractiveTracker.Utilities.logTTIDiscard)

return function(p1, Callback, p2)
	-- upvalues: HostFlagsModule (copy), FrameSignalModule (copy), LogTTIDiscardModule (copy), BuildTTIStatArgumentsModule (copy), SendTTIStatModule (copy)
	local FIntTTIFirstFrameMaxWaitMsRatio = HostFlagsModule().FIntTTIFirstFrameMaxWaitMs / 1000
	local NowResult = p2.clock.now()
	local Callback1 = nil
	local OnceResult = FrameSignalModule.once(function()
		-- upvalues: p2 (copy), Callback1 (ref), NowResult (copy), FIntTTIFirstFrameMaxWaitMsRatio (copy), LogTTIDiscardModule (upval), p1 (copy), BuildTTIStatArgumentsModule (upval), Callback (copy), SendTTIStatModule (upval)
		local NowResult1 = p2.clock.now()
		
		if Callback1 then
			Callback1()
		end
		if FIntTTIFirstFrameMaxWaitMsRatio < NowResult1 - NowResult then
			LogTTIDiscardModule(p1.statName, "lateFrame")
			
			return
		end
		local TTIStatArgumentsModule = BuildTTIStatArgumentsModule(p1, NowResult1)
		
		if Callback then
			Callback(NowResult1, TTIStatArgumentsModule.deltaMs)
		end
		SendTTIStatModule(TTIStatArgumentsModule)
	end)
	local Flag = false
	Callback1 = p2.lifecycle.onHide(function()
		-- upvalues: Flag (ref), Callback1 (ref), OnceResult (copy), LogTTIDiscardModule (upval), p1 (copy)
		if Flag then return end
		Flag = true
		
		if Callback1 then
			Callback1()
		end
		OnceResult:Disconnect()
		LogTTIDiscardModule(p1.statName, "backgrounded")
	end)
end