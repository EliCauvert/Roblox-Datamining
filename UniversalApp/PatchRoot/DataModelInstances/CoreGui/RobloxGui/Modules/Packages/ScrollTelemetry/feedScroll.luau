local ExpectTypeFunction = require(script:FindFirstAncestor("ScrollTelemetry").Parent.ArgCheck.argCheck).expectType
local FeedScrollAnalyticsModule = require(script.Parent.FeedScrollAnalytics)
local ScrollTelemetryErrorsModule = require(script.Parent.Generated.ScrollTelemetryErrors)

local function _(p1)
	-- upvalues: ScrollTelemetryErrorsModule (copy)
	ScrollTelemetryErrorsModule.report("mutedError", p1 or "mutedError", { muted = true })
end

return function(p1, ScrollingDirection, p2)
	-- upvalues: ExpectTypeFunction (copy), FeedScrollAnalyticsModule (copy), ScrollTelemetryErrorsModule (copy)
	local _ = ExpectTypeFunction(p1, "string", "eventContext")
	local Direction = "unknown"
	local HorizontalFunction = nil
	
	if ScrollingDirection == Enum.ScrollingDirection.Y then
		Direction = "vertical"
		HorizontalFunction = FeedScrollAnalyticsModule.feedScrollValidators.Vertical
	elseif ScrollingDirection == Enum.ScrollingDirection.X then
		Direction = "horizontal"
		HorizontalFunction = FeedScrollAnalyticsModule.feedScrollValidators.Horizontal
	elseif ScrollingDirection == Enum.ScrollingDirection.XY then
		ScrollTelemetryErrorsModule.report("mutedError", `Direction {ScrollingDirection.Name} is an unsupported option for feedScroll event` or "mutedError", { muted = true })
	end
	if HorizontalFunction then
		local HorizontalResult, HorizontalResult2 = HorizontalFunction(p2)
		
		if not HorizontalResult then
			ScrollTelemetryErrorsModule.report("mutedError", HorizontalResult2 or "mutedError", { muted = true })
		end
	else
		ScrollTelemetryErrorsModule.report("mutedError", `Missing interface for unknown direction {ScrollingDirection.Name} to type check feedScroll event parameters` or "mutedError", { muted = true })
	end
	FeedScrollAnalyticsModule.sendFeedScroll(p1, {
		direction = Direction,
		distance = p2.distance,
		screenSizeX = p2.screenSizeX,
		screenSizeY = p2.screenSizeY,
		scrollAreaSize = p2.scrollAreaSize,
		scrollDepth = p2.scrollDepth,
		startDepth = p2.startDepth,
		startPos = p2.startPos,
		scrollDuration = p2.scrollDuration,
		sortPos = p2.sortPos,
		gameSetTypeId = p2.gameSetTypeId,
		gameSetTargetId = p2.gameSetTargetId
	})
end