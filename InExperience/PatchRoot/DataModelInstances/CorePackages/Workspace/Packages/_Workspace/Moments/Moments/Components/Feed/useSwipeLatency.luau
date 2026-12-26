-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(script.Parent.FeedTypes)
local SwipeLatencyMachineModule = require(script.Parent.swipeLatencyMachine)
local Analytics = MomentsCommonModule.Analytics
local Config = {
	video = "video",
	screenshot = "screenshot",
	unknown = "unknown"
}
local MomentsSwipeLatencyCapMs = game:DefineFastInt("MomentsSwipeLatencyCapMs", 15000)

local function fireSwipeLatency(p1, p2, p3)
	-- upvalues: Analytics (copy), Config (copy)
	Analytics.fireAnalyticsEvent(Analytics.EventNames.MomentsSwipeLatency, {
		mediaWaitMs = tostring(p1),
		totalLatencyMs = tostring(p2),
		captureType = Config[p3.captureType] or "unknown"
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), fireSwipeLatency (copy), SwipeLatencyMachineModule (copy), MomentsSwipeLatencyCapMs (copy), SignalsModule (copy)
	local GetIsSettledFunction = p1.getIsSettled
	local GetHasPresentedFrameFunction = p1.getHasPresentedFrame
	local GetTargetHasPresentedFrameFunction = p1.getTargetHasPresentedFrame
	local GetCaptureTypeFunction = p1.getCaptureType
	local UseRefResult = ReactModule.useRef(p1.onMeasurement or fireSwipeLatency)
	UseRefResult.current = p1.onMeasurement or fireSwipeLatency
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), SwipeLatencyMachineModule (upval), MomentsSwipeLatencyCapMs (upval), UseRefResult (copy)
		return SwipeLatencyMachineModule({
			now = p1.now or function(): number
				return os.clock() * 1000
			end,
			capMs = p1.capMs or MomentsSwipeLatencyCapMs,
			onMeasurement = function(p2, p3, p4)
				-- upvalues: UseRefResult (upval)
				UseRefResult.current(p2, p3, p4)
			end
		})
	end, {})
	local UseResult = ReactModule.useCallback(function(_, _, p2)
		-- upvalues: UseMemoResult (copy), GetIsSettledFunction (copy), GetTargetHasPresentedFrameFunction (copy), GetCaptureTypeFunction (copy)
		UseMemoResult.start(GetIsSettledFunction(false), GetTargetHasPresentedFrameFunction(p2), { captureType = GetCaptureTypeFunction(p2) })
	end, {
		UseMemoResult,
		GetIsSettledFunction,
		GetTargetHasPresentedFrameFunction,
		GetCaptureTypeFunction
	})
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy), GetIsSettledFunction (copy), GetHasPresentedFrameFunction (copy)
		return (SignalsModule.createEffect(function(p2)
			-- upvalues: UseMemoResult (upval), GetIsSettledFunction (upval), GetHasPresentedFrameFunction (upval)
			UseMemoResult.update(GetIsSettledFunction(p2), GetHasPresentedFrameFunction(p2))
		end))
	end, {
		GetIsSettledFunction,
		GetHasPresentedFrameFunction,
		UseMemoResult
	})
	
	return UseResult
end