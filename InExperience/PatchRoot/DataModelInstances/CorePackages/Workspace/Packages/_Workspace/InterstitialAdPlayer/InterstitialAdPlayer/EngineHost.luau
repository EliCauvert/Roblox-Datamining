local Parent = script.Parent
local AdFulfillmentModule = require(Parent.AdFulfillment)
local AdSessionModule = require(Parent.AdSession)
local _ = require(Parent.types)
local FFlagLuaAppInterstitialAdFulfillmentJsonModule = require(Parent.Flags.FFlagLuaAppInterstitialAdFulfillmentJson)

local function _(p1)
	-- upvalues: AdFulfillmentModule (copy)
	local AdConfigResult, AdConfigResult2 = AdFulfillmentModule.adConfig(p1)
	AdFulfillmentModule.count(game:GetService("TelemetryService"), AdConfigResult2)
	
	return AdConfigResult
end

return {
	createEngineHost = function(p1)
		-- upvalues: FFlagLuaAppInterstitialAdFulfillmentJsonModule (copy), AdFulfillmentModule (copy), AdSessionModule (copy)
		local v1 = nil
		local v2 = true
		local Callback = nil
		p1.visibilityChanged.Event:Connect(function(p2)
			-- upvalues: v2 (ref), Callback (ref)
			v2 = p2
			
			if Callback then
				Callback(p2)
			end
		end)
		local t = {}
		local Ad = nil
		
		if FFlagLuaAppInterstitialAdFulfillmentJsonModule then
			local AdConfigResult, AdConfigResult2 = AdFulfillmentModule.adConfig(p1.ad)
			AdFulfillmentModule.count(game:GetService("TelemetryService"), AdConfigResult2)
			Ad = AdConfigResult
		else
			Ad = p1.ad
		end
		t.config = Ad
		t.userId = p1.userId
		t.experience = p1.experience
		
		function t.reportResult(Cancelled)
			-- upvalues: v1 (ref), AdSessionModule (upval), p1 (copy)
			v1 = Cancelled
			
			if Cancelled == AdSessionModule.Result.Cancelled then
				p1.finished:Fire(Cancelled)
			end
		end
		
		function t.reportReadyToEnter()
			-- upvalues: p1 (copy), v1 (ref)
			p1.finished:Fire(v1)
		end
		
		function t.requestScreenOrientation(p2)
			-- upvalues: p1 (copy)
			if p1.screenOrientationRequested then
				p1.screenOrientationRequested:Fire(p2)
			end
		end
		
		function t.subscribeVisibility(Callback1: (any) -> ())
			-- upvalues: Callback (ref), v2 (ref)
			Callback = Callback1
			
			if not v2 then
				Callback1(false)
			end
			return function()
				-- upvalues: Callback (upval), Callback1 (copy)
				if Callback == Callback1 then
					Callback = nil
				end
			end
		end
		
		return t
	end
}