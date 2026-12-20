local JestGlobalsModule = require(script:FindFirstAncestor("RobloxAppHost").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local LogAllowlistedResponseModule = require(script.Parent.logAllowlistedResponse)

local function _(p1, p2)
	-- upvalues: LogAllowlistedResponseModule (copy)
	local List = {}
	LogAllowlistedResponseModule.log(p1, "{\"a\":1}", p2, function(p3)
		-- upvalues: List (copy)
		table.insert(List, p3)
	end)
	
	return List
end

DescribeFunction("logAllowlistedResponse", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), LogAllowlistedResponseModule (copy)
	ItFunction("logs the body of an allowlisted path under the prefix", function()
		-- upvalues: ExpectFunction (upval), LogAllowlistedResponseModule (upval)
		local List = {}
		LogAllowlistedResponseModule.log("/group-up/v1/active-status", "{\"a\":1}", "/group-up/v1/active-status,/platform-chat-api/v1/metadata", function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		ExpectFunction(List).toEqual({
			`{LogAllowlistedResponseModule.PREFIX} /group-up/v1/active-status \{"a":1}`
		})
	end)
	ItFunction("logs nothing for a path outside the allowlist", function()
		-- upvalues: ExpectFunction (upval), LogAllowlistedResponseModule (upval)
		local List = {}
		LogAllowlistedResponseModule.log("/other/v1", "{\"a\":1}", "/group-up/v1/active-status,/platform-chat-api/v1/metadata", function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("logs nothing with the switch off", function()
		-- upvalues: ExpectFunction (upval), LogAllowlistedResponseModule (upval)
		local List = {}
		LogAllowlistedResponseModule.log("/group-up/v1/active-status", "{\"a\":1}", "", function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		ExpectFunction(List).toEqual({})
	end)
end)