local JestGlobalsModule = require(script:FindFirstAncestor("Localization").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CheckAndFormatPossibleLinkModule = require(script.Parent.checkAndFormatPossibleLink)
DescribeFunction("checkAndFormatPossibleLink", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), CheckAndFormatPossibleLinkModule (copy)
	ItFunction("keeps text without both delimiters", function()
		-- upvalues: ExpectFunction (upval), CheckAndFormatPossibleLinkModule (upval)
		ExpectFunction({ CheckAndFormatPossibleLinkModule("Hello") }).toEqual({ false, "Hello" })
		ExpectFunction({ CheckAndFormatPossibleLinkModule("") }).toEqual({ false, "" })
		ExpectFunction((CheckAndFormatPossibleLinkModule(nil))).toBe(false)
	end)
	ItFunction("styles the link with the caller's tags when it passes them", function()
		-- upvalues: ExpectFunction (upval), CheckAndFormatPossibleLinkModule (upval)
		ExpectFunction({
			CheckAndFormatPossibleLinkModule("See {linkStart}all{linkEnd}", "<font color=\"#fff\">", "</font>")
		}).toEqual({ true, "See <font color=\"#fff\">all</font>" })
		ExpectFunction({
			CheckAndFormatPossibleLinkModule("See {linkStart}all{linkEnd}", nil, "</i>")
		}).toEqual({ true, "See <u><b>all</i>" })
	end)
	ItFunction("styles the link", function()
		-- upvalues: ExpectFunction (upval), CheckAndFormatPossibleLinkModule (upval)
		ExpectFunction({
			CheckAndFormatPossibleLinkModule("See {linkStart}all{linkEnd}")
		}).toEqual({ true, "See <u><b>all</b></u>" })
	end)
end)