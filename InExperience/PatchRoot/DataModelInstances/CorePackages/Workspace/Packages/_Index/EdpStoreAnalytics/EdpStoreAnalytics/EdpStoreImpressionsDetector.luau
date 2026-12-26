-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local EdpStoreAnalytics = script:FindFirstAncestor("EdpStoreAnalytics")
local Parent = EdpStoreAnalytics.Parent
local ReactModule = require(Parent.React)
local AppCommonLibModule = require(Parent.AppCommonLib)
local ConstantsModule = require(EdpStoreAnalytics.Constants)
local EdpStoreAnalyticsLoggerModule = require(EdpStoreAnalytics.EdpStoreAnalyticsLogger)
local Signal = AppCommonLibModule.Signal
local ScreenSizeImpressionsDetector = require(Parent.Impressions).ScreenSizeImpressionsDetector

return function(p1)
	-- upvalues: ReactModule (copy), Signal (copy), ConstantsModule (copy), EdpStoreAnalyticsLoggerModule (copy), ScreenSizeImpressionsDetector (copy)
	local UseRefResult = ReactModule.useRef(Signal.new())
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult (copy)
		if p1.scrollViewPositionChangedSignal.current then
			p1.scrollViewPositionChangedSignal.current:connect(function()
				-- upvalues: UseRefResult (upval)
				UseRefResult.current:fire()
			end)
		end
	end, { p1.scrollViewPositionChangedSignal })
	
	return ReactModule.createElement(ScreenSizeImpressionsDetector, {
		parentRef = p1.parentRef,
		onRequestImpressionsSignal = UseRefResult.current,
		onImpressionsDetected = ReactModule.useCallback(function(Entry)
			-- upvalues: UseRefResult1 (copy), p1 (copy), ConstantsModule (upval), EdpStoreAnalyticsLoggerModule (upval)
			if #Entry == 0 or UseRefResult1.current then return end
			if p1.parameters ~= nil then
				UseRefResult1.current = true
				EdpStoreAnalyticsLoggerModule.logImpression({
					universeId = tonumber(p1.parameters.universeId),
					productType = p1.parameters.productType,
					actionType = ConstantsModule.StoreEnums.ActionType.Impression,
					locationType = p1.parameters.locationType,
					layoutOrder = tonumber(Entry[1])
				})
				EdpStoreAnalyticsLoggerModule.logExperienceStoreExposure()
			end
		end, { p1.parameters }),
		impressionsTag = p1.impressionsTag
	})
end