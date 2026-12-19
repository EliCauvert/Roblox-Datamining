local NumberLocalizationModule = require(script.Parent.NumberLocalization)
local JestGlobalsModule = require(script:FindFirstAncestor("Localization").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local RoundingBehaviourModule = require(script.Parent.RoundingBehaviour)

local function checkLocale(p1, List)
	-- upvalues: ExpectFunction (copy), NumberLocalizationModule (copy)
	for i, value in pairs(List) do
		ExpectFunction(NumberLocalizationModule.localize(i, p1)).toBe(value)
	end
end

local function _(p2)
	-- upvalues: checkLocale (copy)
	checkLocale(p2, {
		[0] = "0",
		[1] = "1",
		[25] = "25",
		[364] = "364",
		[4120] = "4,120",
		[57860] = "57,860",
		[624390] = "624,390",
		[7857000] = "7,857,000",
		[-12345678] = "-12,345,678",
		[23987.45678] = "23,987.45678",
		[-12.3456] = "-12.3456",
		[-23987.45678] = "-23,987.45678"
	})
end

DescribeFunction("NumberLocalization.localize", function()
	-- upvalues: ItFunction (copy), checkLocale (copy)
	ItFunction("should default to en-us when locale is not recognized", function()
		-- upvalues: checkLocale (upval)
		checkLocale("bad_locale", {
			[0] = "0",
			[1] = "1",
			[25] = "25",
			[364] = "364",
			[4120] = "4,120",
			[57860] = "57,860",
			[624390] = "624,390",
			[7857000] = "7,857,000",
			[-12345678] = "-12,345,678",
			[23987.45678] = "23,987.45678",
			[-12.3456] = "-12.3456",
			[-23987.45678] = "-23,987.45678"
		})
	end)
	ItFunction("should localize correctly. (en-us)", function()
		-- upvalues: checkLocale (upval)
		checkLocale("en-us", {
			[0] = "0",
			[1] = "1",
			[25] = "25",
			[364] = "364",
			[4120] = "4,120",
			[57860] = "57,860",
			[624390] = "624,390",
			[7857000] = "7,857,000",
			[-12345678] = "-12,345,678",
			[23987.45678] = "23,987.45678",
			[-12.3456] = "-12.3456",
			[-23987.45678] = "-23,987.45678"
		})
	end)
	ItFunction("should localize correctly. (zh-cn)", function()
		-- upvalues: checkLocale (upval)
		checkLocale("zh-cn", {
			[0] = "0",
			[1] = "1",
			[25] = "25",
			[364] = "364",
			[4120] = "4,120",
			[57860] = "57,860",
			[624390] = "624,390",
			[7857000] = "7,857,000",
			[-12345678] = "-12,345,678",
			[23987.45678] = "23,987.45678",
			[-12.3456] = "-12.3456",
			[-23987.45678] = "-23,987.45678"
		})
	end)
end)
DescribeFunction("NumberLocalization.abbreviate", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), NumberLocalizationModule (copy), RoundingBehaviourModule (copy)
	ItFunction("should round towards zero when using RoundingBehaviour.Truncate", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval), RoundingBehaviourModule (upval)
		for i, value in pairs({
			[0] = "0",
			[1] = "1",
			[25] = "25",
			[364] = "364",
			[4120] = "4.1K",
			[57860] = "57.8K",
			[624390] = "624K",
			[999999] = "999K",
			[7857000] = "7.8M",
			[80000000] = "80M",
			[900000000] = "900M",
			[1000000000] = "1B",
			[1000000000000] = "1,000B",
			[-0] = "0",
			[-1] = "-1",
			[-25] = "-25",
			[-364] = "-364",
			[-4120] = "-4.1K",
			[-57860] = "-57.8K",
			[-624390] = "-624K",
			[-999999] = "-999K",
			[-7857000] = "-7.8M",
			[-80000000] = "-80M",
			[-900000000] = "-900M",
			[-1000000000] = "-1B",
			[-1000000000000] = "-1,000B",
			[1.1] = "1.1",
			[1499.99] = "1.4K",
			[-1.1] = "-1.1",
			[-1499.99] = "-1.4K"
		}) do
			ExpectFunction(NumberLocalizationModule.abbreviate(i, "en-us", RoundingBehaviourModule.Truncate)).toBe(value)
		end
	end)
end)
DescribeFunction("NumberLocalization.abbreviateDecimal", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), NumberLocalizationModule (copy)
	ItFunction("preserves two decimal places without a significant-figure limit", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval)
		ExpectFunction(NumberLocalizationModule.abbreviateDecimal(1234, "en-us", 2)).toBe("1.23K")
		ExpectFunction(NumberLocalizationModule.abbreviateDecimal(123456, "en-us", 2)).toBe("123.46K")
		ExpectFunction(NumberLocalizationModule.abbreviateDecimal(1234567, "en-us", 2)).toBe("1.23M")
	end)
	ItFunction("uses locale-specific decimal separators and denominations", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval)
		ExpectFunction(NumberLocalizationModule.abbreviateDecimal(1234, "fr-fr", 2)).toBe("1,23 k")
		ExpectFunction(NumberLocalizationModule.abbreviateDecimal(12345, "zh-cn", 2)).toBe("1.23万")
	end)
end)
DescribeFunction("NumberLocalization.localizeDecimal", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), NumberLocalizationModule (copy)
	ItFunction("groups the integer part and localizes the decimal separator (en-us)", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval)
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1234, "en-us")).toBe("1,234")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1234.5, "en-us")).toBe("1,234.5")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1234567, "en-us")).toBe("1,234,567")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1.5, "en-us")).toBe("1.5")
	end)
	ItFunction("uses the locale decimal + group separators (fr-fr)", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval)
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1234, "fr-fr")).toBe("1 234")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1234.5, "fr-fr")).toBe("1 234,5")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1.5, "fr-fr")).toBe("1,5")
	end)
	ItFunction("rounds to the requested precision and strips trailing zeros", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval)
		ExpectFunction(NumberLocalizationModule.localizeDecimal(20.5666, "en-us", 1)).toBe("20.6")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1.5, "en-us", 2)).toBe("1.5")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(1.996, "en-us", 2)).toBe("2")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(0.24, "en-us", 2)).toBe("0.24")
	end)
	ItFunction("handles negatives and zero", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval)
		ExpectFunction(NumberLocalizationModule.localizeDecimal(0, "fr-fr")).toBe("0")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(-1234.5, "fr-fr")).toBe("-1 234,5")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(-1234.5, "en-us")).toBe("-1,234.5")
	end)
	ItFunction("does not emit a negative sign for values that round to zero", function()
		-- upvalues: ExpectFunction (upval), NumberLocalizationModule (upval)
		ExpectFunction(NumberLocalizationModule.localizeDecimal(-0.004, "en-us", 2)).toBe("0")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(-0.004, "fr-fr", 2)).toBe("0")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(-0.04, "en-us", 1)).toBe("0")
		ExpectFunction(NumberLocalizationModule.localizeDecimal(-0.006, "en-us", 2)).toBe("-0.01")
	end)
end)