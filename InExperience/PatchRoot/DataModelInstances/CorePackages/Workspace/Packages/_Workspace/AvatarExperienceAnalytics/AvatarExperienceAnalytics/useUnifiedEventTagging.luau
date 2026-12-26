-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local AddUnifiedEventLoggingModule = require(script.Parent.addUnifiedEventLogging)
local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)
local _ = require(script.Parent.Generated.UnifiedEventTypes)
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local Data = {
	hasDeferredActions = true,
	sessionTagName = UnifiedEventLogConstantsModule.L2_SESSION_TAG_NAME
}

return function(p1)
	-- upvalues: ReactModule (copy), FFlagAXUnifiedEventStrictPayloads (copy), Data (copy), CryoModule (copy), UnifiedEventLogConstantsModule (copy), AddUnifiedEventLoggingModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagAXUnifiedEventStrictPayloads (upval), p1 (copy), Data (upval), CryoModule (upval), UnifiedEventLogConstantsModule (upval)
		if FFlagAXUnifiedEventStrictPayloads then
			local Options = p1.options
			
			return if Options == nil then Data else {
				hasDeferredActions = if Options.hasDeferredActions == nil then Data.hasDeferredActions else Options.hasDeferredActions,
				sessionTagName = if Options.sessionTagName == nil then Data.sessionTagName else Options.sessionTagName,
				isSelected = Options.isSelected,
				skipImpressionDetection = Options.skipImpressionDetection,
				skipTapDetection = Options.skipTapDetection
			}
		else
			return CryoModule.Dictionary.join({
				hasDeferredActions = true,
				sessionTagName = UnifiedEventLogConstantsModule.L2_SESSION_TAG_NAME
			}, p1.options or {})
		end
	end, { p1.options })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), AddUnifiedEventLoggingModule (upval), UseMemoResult (copy)
		if p1.isReady ~= false then
			AddUnifiedEventLoggingModule(p1.ref, p1.payload, UseMemoResult)
		end
	end, { p1.ref, p1.payload, p1.isReady, UseMemoResult })
end