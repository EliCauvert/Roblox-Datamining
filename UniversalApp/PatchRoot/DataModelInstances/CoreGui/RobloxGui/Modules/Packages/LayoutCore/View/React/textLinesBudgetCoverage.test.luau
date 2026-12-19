local Parent = script:FindFirstAncestor("LayoutCore").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local TextLinesHeightModule = require(Parent.LayoutCore.textLinesHeight)
local TokensAtModule = require(Parent.DesignTokens.tokensAt)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local GetTextSizeOffsetFunction = FoundationModule.Utility.getTextSizeOffset

local function eachOffset(Callback: (any) -> ())
	-- upvalues: SetTestPreferredTextSizeModule (copy), GetTextSizeOffsetFunction (copy)
	for _, enumItem in Enum.PreferredTextSize:GetEnumItems() do
		local SetTestPreferredTextSizeModuleResult: () -> () = SetTestPreferredTextSizeModule(enumItem)
		local TextSizeOffset = GetTextSizeOffsetFunction() or 0
		SetTestPreferredTextSizeModuleResult()
		Callback(TextSizeOffset)
	end
end

local function _(p1, p2, p3)
	-- upvalues: TextLinesHeightModule (copy)
	return TextLinesHeightModule.height(p1, p2, p3) - TextLinesHeightModule.height(p1, p2, 0)
end

DescribeFunction("LayoutCore.textLinesHeight.budget", function()
	-- upvalues: TokensAtModule (copy), ItFunction (copy), eachOffset (copy), TextLinesHeightModule (copy), ExpectFunction (copy)
	local Typography = TokensAtModule({ name = "Default", colorMode = "Dark" }, "Desktop", 1).Typography
	ItFunction("SHOULD fit the Charts over-media tile's text in a 3-line slot", function()
		-- upvalues: eachOffset (upval), Typography (copy), TextLinesHeightModule (upval), ExpectFunction (upval)
		eachOffset(function(p1)
			-- upvalues: Typography (upval), TextLinesHeightModule (upval), ExpectFunction (upval)
			local TitleMedium = Typography.TitleMedium
			local BodySmall = Typography.BodySmall
			local NewHeightResult = TextLinesHeightModule.height(TitleMedium, 2, p1) - TextLinesHeightModule.height(TitleMedium, 2, 0) + (TextLinesHeightModule.height(BodySmall, 1, p1) - TextLinesHeightModule.height(BodySmall, 1, 0))
			local BudgetResult = TextLinesHeightModule.budget(p1, 3)
			ExpectFunction(NewHeightResult <= BudgetResult).toBe(true)
			ExpectFunction(BudgetResult - NewHeightResult <= 4).toBe(true)
		end)
	end)
	ItFunction("SHOULD cover a further line of every Foundation typography token", function()
		-- upvalues: Typography (copy), eachOffset (upval), ExpectFunction (upval), TextLinesHeightModule (upval)
		eachOffset(function(p1)
			-- upvalues: Typography (copy), ExpectFunction (upval), TextLinesHeightModule (upval)
			for _, value in Typography do
				ExpectFunction(TextLinesHeightModule.height(value, 2, p1) - TextLinesHeightModule.height(value, 2, 0) <= TextLinesHeightModule.budget(p1, 2)).toBe(true)
			end
		end)
	end)
end)