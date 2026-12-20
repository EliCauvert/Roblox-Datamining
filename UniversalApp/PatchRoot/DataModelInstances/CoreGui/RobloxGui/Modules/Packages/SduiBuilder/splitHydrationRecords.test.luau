local JestGlobalsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect
local SplitHydrationRecordsModule = require(script.Parent.splitHydrationRecords)

local function home(Store, Field)
	return {
		store = Store,
		field = Field,
		needs = table.freeze({ Field })
	}
end

DescribeFunction("splitHydrationRecords.write", function()
	-- upvalues: ItFunction (copy), SplitHydrationRecordsModule (copy), home (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep a record only when it carries every declared whole field by name", function()
		-- upvalues: SplitHydrationRecordsModule (upval), home (upval), ExpectFunction (upval)
		local t = {}
		SplitHydrationRecordsModule.write({
			unassigned = 1,
			stores = {
				SplitHydrationRecordsModule.splitStore(function()
					return {
						updateMany = function() end,
						fillMany = function() end
					}
				end, false),
				(SplitHydrationRecordsModule.splitStore(function()
					-- upvalues: t (ref)
					return {
						updateMany = function(p1)
							-- upvalues: t (upval)
							t = p1
						end,
						fillMany = function() end
					}
				end, false, { "alpha", "beta", "gamma" }))
			},
			byField = {
				alpha = home(2, "alpha"),
				beta = home(2, "beta"),
				gamma = home(2, "gamma"),
				delta = home(2, "delta")
			}
		}, {
			short = { alpha = 1, beta = 2, delta = 4 },
			full = { alpha = 1, beta = 2, gamma = 3, delta = 4 }
		}, false)
		ExpectFunction(t).toEqual({ full = { alpha = 1, beta = 2, gamma = 3, delta = 4 } })
	end)
end)