-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("SponsoredAdViewability").Parent
local ReactModule = require(Parent.React)
local UseViewportBoundsFunction = require(Parent.ViewportUtils).useViewportBounds
local SponsoredAdViewabilityDetectorModule = require(script.Parent.SponsoredAdViewabilityDetector)
local SponsoredAdViewabilityTelemetryModule = require(script.Parent.sponsoredAdViewabilityTelemetry)

return function(p1, Current, AppLifecycleObserverService)
	-- upvalues: UseViewportBoundsFunction (copy), ReactModule (copy), SponsoredAdViewabilityDetectorModule (copy), SponsoredAdViewabilityTelemetryModule (copy)
	local UseViewportBoundsResult = UseViewportBoundsFunction()
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = SponsoredAdViewabilityDetectorModule.new({
			onSessionStart = SponsoredAdViewabilityTelemetryModule.logSponsoredAdLoad,
			onMilestone = SponsoredAdViewabilityTelemetryModule.logSponsoredAdViewableImpression,
			onVideoProgress = SponsoredAdViewabilityTelemetryModule.logSponsoredAdVideoProgress,
			onUnload = SponsoredAdViewabilityTelemetryModule.logSponsoredAdUnload
		})
	end
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseViewportBoundsResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current:setViewportBounds(UseViewportBoundsResult)
		end
	end, { UseViewportBoundsResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), p1 (copy)
		local Current = UseRefResult.current
		
		if Current == nil then return end
		Current:setSurfaceScope(p1)
		
		if p1 == nil then return end
		Current:start()
		
		return function()
			-- upvalues: Current (copy)
			Current:reset()
		end
	end, { p1 })
	ReactModule.useEffect(function()
		-- upvalues: AppLifecycleObserverService (copy), UseRefResult (copy)
		if AppLifecycleObserverService == nil then return end
		local Current = UseRefResult.current
		
		if Current == nil then return end
		local Connections = {
			AppLifecycleObserverService.OnHide:Connect(function()
				-- upvalues: Current (copy)
				Current:pause()
			end),
			AppLifecycleObserverService.OnUnhide:Connect(function()
				-- upvalues: Current (copy)
				Current:resume()
			end)
		}
		
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, { AppLifecycleObserverService })
	local UseRefResult1 = ReactModule.useRef(Current)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), Current (copy)
		local Current1 = UseRefResult.current
		local Current2 = UseRefResult1.current
		UseRefResult1.current = Current
		
		if Current1 ~= nil and Current2 ~= nil and Current2 ~= Current then
			Current1:onFeedRefresh()
		end
	end, { Current })
end