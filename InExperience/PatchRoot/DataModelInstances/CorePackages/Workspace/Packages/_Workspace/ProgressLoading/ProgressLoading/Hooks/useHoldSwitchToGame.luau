-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local PregameSwitchBlockersModule = require(ProgressLoading.Stores.PregameSwitchBlockers)
local PregameSwitchHoldTelemetryModule = require(ProgressLoading.PregameSwitchHoldTelemetry)

return function(p1, p2)
	-- upvalues: SignalsReactModule (copy), PregameSwitchBlockersModule (copy), ReactModule (copy), PregameSwitchHoldTelemetryModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(PregameSwitchBlockersModule.getIsBlocked)
	local UseRefResult = ReactModule.useRef(false)
	UseRefResult.current = not p1 or UseSignalStateResult
	local Enabled: boolean = p1 and (UseSignalStateResult and p2 ~= nil)
	ReactModule.useEffect(function()
		-- upvalues: Enabled (copy), p2 (copy), PregameSwitchHoldTelemetryModule (upval), UseRefResult (copy)
		if not Enabled then return end
		p2:SetSwitchToGameHeld(true)
		local ClockTime = os.clock()
		PregameSwitchHoldTelemetryModule.logHoldStarted()
		
		return function()
			-- upvalues: p2 (copy), PregameSwitchHoldTelemetryModule (upval), UseRefResult (upval), ClockTime (copy)
			p2:SetSwitchToGameHeld(false)
			PregameSwitchHoldTelemetryModule.logHoldEnded(if UseRefResult.current then "screen_hidden" else "released", (math.floor((os.clock() - ClockTime) * 1000)))
		end
	end, { Enabled, p2 })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), PregameSwitchBlockersModule (upval)
		if not p1 then return end
		return PregameSwitchBlockersModule.clear
	end, { p1 })
end