local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local SpotlightCardWidthModule = require(script.Parent.spotlightCardWidth)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local config = { Size = { Size_350 = 14, Size_600 = 24, Size_1200 = 48 } }
DescribeFunction("spotlightCardWidth", function()
	-- upvalues: SpotlightCardWidthModule (copy), config (copy), ItFunction (copy), ExpectFunction (copy)
	local ShadowPaddingResult = SpotlightCardWidthModule.shadowPadding(config)
	ItFunction("is the window's fraction less the shadow padding in a wide window", function()
		-- upvalues: ExpectFunction (upval), SpotlightCardWidthModule (upval), config (upval), ShadowPaddingResult (copy)
		ExpectFunction(SpotlightCardWidthModule.of(1440, 1, config)).toBe(1440 * SpotlightCardWidthModule.windowFraction - ShadowPaddingResult)
	end)
	ItFunction("is at least the minimum, at most the maximum, and the window less its margin when narrower than the minimum", function()
		-- upvalues: ExpectFunction (upval), SpotlightCardWidthModule (upval), config (upval), ShadowPaddingResult (copy)
		ExpectFunction(SpotlightCardWidthModule.of(900, 1, config)).toBe(SpotlightCardWidthModule.minWidth - ShadowPaddingResult)
		ExpectFunction(SpotlightCardWidthModule.of(600, 1, config)).toBe(600 - SpotlightCardWidthModule.windowMargin(config) - ShadowPaddingResult)
		ExpectFunction(SpotlightCardWidthModule.of(4000, 1, config)).toBe(SpotlightCardWidthModule.maxWidth - ShadowPaddingResult)
	end)
end)