-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local ReactModule = require(Parent.React)
local GameJoinCardTTIModule = require(GameJoinCard.Telemetry.GameJoinCardTTI)
local UseGameJoinCardAnalyticsModule = require(script.Parent.useGameJoinCardAnalytics)
local FFlagGameJoinCardOptionalActions = require(Parent.SharedFlags).FFlagGameJoinCardOptionalActions
local FFlagGameJoinCardContent = require(Parent.SharedFlags).FFlagGameJoinCardContent

return function(p1)
	-- upvalues: ReactModule (copy), FFlagGameJoinCardOptionalActions (copy), FFlagGameJoinCardContent (copy), GameJoinCardTTIModule (copy), UseGameJoinCardAnalyticsModule (copy)
	local UseRefResult = ReactModule.useRef(tick())
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseRefResult3 = ReactModule.useRef(false)
	local UseRefResult4 = ReactModule.useRef(p1.ctaType)
	UseRefResult4.current = p1.ctaType
	local UseRefResult5 = ReactModule.useRef(p1.wasCached)
	UseRefResult5.current = p1.wasCached
	ReactModule.useEffect(function()
		-- upvalues: FFlagGameJoinCardOptionalActions (upval), FFlagGameJoinCardContent (upval), p1 (copy), UseRefResult2 (copy), UseRefResult1 (copy), GameJoinCardTTIModule (upval), UseRefResult3 (copy), UseRefResult (copy), UseGameJoinCardAnalyticsModule (upval), UseRefResult4 (copy), UseRefResult5 (copy)
		if (FFlagGameJoinCardOptionalActions or FFlagGameJoinCardContent) and p1.isDisabled then return end
		if not UseRefResult2.current then
			UseRefResult2.current = true
			UseRefResult1.current = GameJoinCardTTIModule.consumeMobileCardClickStartMs()
		end
		if not UseRefResult3.current and not p1.isLoading then
			UseRefResult3.current = true
			UseGameJoinCardAnalyticsModule.logJoinCardCtaLoadTime({
				durationMs = tick() * 1000 - (UseRefResult1.current or UseRefResult.current * 1000),
				ctaType = UseRefResult4.current,
				wasCached = UseRefResult5.current == true
			})
		end
	end, {
		p1.isLoading,
		if FFlagGameJoinCardOptionalActions or FFlagGameJoinCardContent then p1.isDisabled else nil
	})
end