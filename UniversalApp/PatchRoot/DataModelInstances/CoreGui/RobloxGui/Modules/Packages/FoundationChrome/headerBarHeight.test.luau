local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HeaderBarHeightModule = require(script.Parent.headerBarHeight)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)

local function foundationTokens(p1)
	-- upvalues: TokensAtModule (copy)
	return TokensAtModule({ name = "Default", colorMode = "Dark" }, "Desktop", p1)
end

DescribeFunction("headerBarHeight", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), HeaderBarHeightModule (copy), foundationTokens (copy), TokenScaleAtPreferenceModule (copy)
	ItFunction("is Foundation HeaderBar's height at its breakpoint widths, x token scale", function()
		-- upvalues: ExpectFunction (upval), HeaderBarHeightModule (upval), foundationTokens (upval), TokenScaleAtPreferenceModule (upval)
		for _, value in { { 600, 56 }, { 601, 64 }, { 1520, 64 }, { 1521, 72 } } do
			ExpectFunction(HeaderBarHeightModule(value[1], foundationTokens(1))).toBe(value[2])
			ExpectFunction(HeaderBarHeightModule(value[1], foundationTokens(1.5))).toBe(value[2] * TokenScaleAtPreferenceModule(1.5))
		end
		ExpectFunction(HeaderBarHeightModule(2560, foundationTokens(1.5))).toBe(72 * TokenScaleAtPreferenceModule(1.5))
	end)
end)