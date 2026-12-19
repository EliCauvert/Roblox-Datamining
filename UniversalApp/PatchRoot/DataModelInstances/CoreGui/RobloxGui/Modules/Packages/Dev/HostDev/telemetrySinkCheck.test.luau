local JestGlobalsModule = require(script:FindFirstAncestor("HostDev").Parent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateFunction = require(script.Parent.telemetrySinkCheck).create
local config = {
	Shown = {
		trigger = "mount",
		fields = { page = "string", count = "number?" }
	},
	Picked = { trigger = "change", fields = { sortId = "string" } },
	Tapped = { trigger = "tap", fields = { id = "number|string" } },
	Plain = { fields = { sortId = "string", count = "number?" } },
	LuaAppPage_Entered = { fields = { route = "string" } },
	["*LogStat:latencyStat"] = {
		eventName = "latencyStat",
		anyName = "LogStat",
		fields = { page = "string" }
	},
	["*LogStat:intervalStat"] = {
		eventName = "intervalStat",
		anyName = "LogStat",
		fields = { intervalName = "string", duration = "number" }
	},
	Retry = { fields = { attempt = "number", reason = "string?" } }
}

local function make()
	-- upvalues: CreateFunction (copy), config (copy)
	local List = {}
	local CreateResult = CreateFunction(config, function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
	end)
	
	return CreateResult, function(EventName, CustomFields)
		-- upvalues: CreateResult (copy)
		CreateResult.sent("LogEvent", { eventName = EventName }, if CustomFields then { customFields = CustomFields } else nil)
	end, List
end

DescribeFunction("telemetrySinkCheck", function()
	-- upvalues: ItFunction (copy), make (copy), ExpectFunction (copy), CreateFunction (copy), config (copy)
	ItFunction("SHOULD accept an event whose fields match its declaration", function()
		-- upvalues: make (upval), ExpectFunction (upval)
		local _, MakeResult2, MakeResult3 = make()
		MakeResult2("Plain", { sortId = "Charts" })
		MakeResult2("Plain", nil)
		ExpectFunction(#MakeResult3).toBe(1)
	end)
	ItFunction("SHOULD judge an event named by a host flag under the name the flag holds", function()
		-- upvalues: CreateFunction (upval), ExpectFunction (upval)
		local List = {}
		local config = {
			Delay = {
				nameFlag = "FStringDelayName",
				eventName = "Delay",
				fields = { ms = "number" }
			},
			Plain = { eventName = "Plain", fields = { sortId = "string" } }
		}
		local CreateResult = CreateFunction(config, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end, true, function(p1)
			return if p1 == "FStringDelayName" then "RenamedDelay" else nil
		end)
		CreateResult.sent("LogStat", { eventName = "RenamedDelay" }, { customFields = { ms = 4, extra = 1 } })
		CreateResult.sent("LogStat", { eventName = "Plain" }, { customFields = { sortId = "x" } })
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toContain("extra")
		CreateFunction(config, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end, true, function(_)
			return nil
		end).sent("LogStat", { eventName = "Delay" }, { customFields = { ms = "slow" } })
		ExpectFunction(#List).toBe(2)
	end)
	ItFunction("SHOULD NOT let a flag-named stat's empty declaration loosen the event that holds the flag's default name", function()
		-- upvalues: CreateFunction (upval), ExpectFunction (upval)
		local List = {}
		local CreateResult = CreateFunction({
			Delay = {
				eventName = "Delay",
				fields = { deviceMs = "number", sessionMs = "number" }
			},
			DelayStat = {
				eventName = "DelayStat",
				nameFlag = "FStringDelayName",
				fields = {}
			}
		}, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end, true, function(_): string
			return "Delay"
		end)
		CreateResult.sent("LogEvent", { eventName = "Delay" }, { customFields = { deviceMs = 1, sessionMs = 2 } })
		CreateResult.sent("LogStat", { eventName = "Delay" }, nil)
		ExpectFunction(#List).toBe(0)
		CreateResult.sent("LogEvent", { eventName = "Delay" }, { customFields = { deviceMs = 1 } })
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toContain("sessionMs")
		CreateResult.sent("LogEvent", { eventName = "Delay" }, nil)
		ExpectFunction(#List).toBe(3)
		ExpectFunction(List[2] .. List[3]).toContain("deviceMs")
		ExpectFunction(List[2] .. List[3]).toContain("sessionMs")
	end)
	ItFunction("SHOULD judge a send of an open-named kind under a name nobody declares by that kind's declaration", function()
		-- upvalues: CreateFunction (upval), config (upval), ExpectFunction (upval)
		local List = {}
		local CreateResult = CreateFunction(config, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		CreateResult.sent("LogStat", { eventName = "AX_TTI_Home" }, { customFields = { page = "home" } })
		CreateResult.sent("LogStat", { eventName = "AX_TTI_Home_Milestone" }, { customFields = { page = "home", extra = 1 } })
		CreateResult.sent("LogCounter", { eventName = "AX_TTI_Home" }, { customFields = { extra = 1 } })
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toContain("extra")
		ExpectFunction(List[1]).toContain("AX_TTI_Home_Milestone")
	end)
	ItFunction("SHOULD keep each domain's open-named declaration apart, so a field one requires is not made optional by another", function()
		-- upvalues: CreateFunction (upval), config (upval), ExpectFunction (upval)
		local List = {}
		local CreateResult = CreateFunction(config, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		CreateResult.sent("LogStat", { eventName = "Anything" }, { customFields = { page = "home" } })
		CreateResult.sent("LogStat", { eventName = "Anything" }, { customFields = { intervalName = "scroll", duration = 3 } })
		ExpectFunction(#List).toBe(0)
		CreateResult.sent("LogStat", { eventName = "Anything" }, { customFields = { page = "home", duration = 3 } })
		CreateResult.sent("LogStat", { eventName = "Anything" }, { customFields = { duration = 3 } })
		ExpectFunction(#List).toBe(2)
	end)
	ItFunction("SHOULD require a numeric field of a stat or counter like any other field", function()
		-- upvalues: CreateFunction (upval), config (upval), ExpectFunction (upval)
		local List = {}
		local CreateResult = CreateFunction(config, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end)
		CreateResult.sent("LogCounter", { eventName = "Retry" }, { customFields = { reason = "x" } })
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toContain("attempt")
		CreateResult.sent("LogCounter", { eventName = "Retry" }, { customFields = { attempt = 2 } })
		ExpectFunction(#List).toBe(1)
		CreateResult.sent("LogCounter", { eventName = "Retry" }, { customFields = {} })
		ExpectFunction(#List).toBe(2)
		CreateResult.sent("LogStat", { eventName = "Retry" }, {})
		ExpectFunction(#List).toBe(3)
	end)
	ItFunction("SHOULD count nothing when it is made without counting (a Studio preview no test drains)", function()
		-- upvalues: CreateFunction (upval), config (upval), ExpectFunction (upval)
		local List = {}
		local CreateResult = CreateFunction(config, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end, false)
		CreateResult.sent("LogEvent", { eventName = "Shown" }, { customFields = { page = "a" } })
		CreateResult.sent("LogEvent", { eventName = "Shown" }, { customFields = { page = "a" } })
		CreateResult.sent("LogEvent", { eventName = "Picked" }, { customFields = { sortId = "a" } })
		ExpectFunction(#List).toBe(0)
		CreateResult.sent("LogEvent", { eventName = "Picked" }, { customFields = { sortId = 1 } })
		ExpectFunction(#List).toBe(1)
	end)
	ItFunction("SHOULD report an undeclared field, a missing field and a value of the wrong kind", function()
		-- upvalues: make (upval), ExpectFunction (upval)
		local _, MakeResult2, MakeResult3 = make()
		MakeResult2("Plain", { sortId = "a", extra = 1 })
		MakeResult2("Plain", {})
		MakeResult2("Plain", { sortId = 3 })
		ExpectFunction(#MakeResult3).toBe(3)
		ExpectFunction(MakeResult3[1]).toContain("extra")
		ExpectFunction(MakeResult3[2]).toContain("sortId")
		ExpectFunction(MakeResult3[3]).toContain("number")
	end)
	ItFunction("SHOULD report a mount event sent twice in a visit, and count again after the next page is entered", function()
		-- upvalues: make (upval), ExpectFunction (upval)
		local _, MakeResult2, MakeResult3 = make()
		MakeResult2("Shown", { page = "a" })
		MakeResult2("Shown", { page = "a" })
		ExpectFunction(#MakeResult3).toBe(1)
		MakeResult2("LuaAppPage_Entered", { route = "b" })
		MakeResult2("Shown", { page = "b" })
		ExpectFunction(#MakeResult3).toBe(1)
	end)
	ItFunction("SHOULD report a tap or change event with no test input, and one sent twice for one input", function()
		-- upvalues: make (upval), ExpectFunction (upval)
		local MakeResult, MakeResult2, MakeResult3 = make()
		MakeResult2("Picked", { sortId = "a" })
		ExpectFunction(#MakeResult3).toBe(1)
		MakeResult.markInput()
		MakeResult2("Picked", { sortId = "a" })
		ExpectFunction(#MakeResult3).toBe(1)
		MakeResult2("Picked", { sortId = "b" })
		ExpectFunction(#MakeResult3).toBe(2)
		MakeResult.markInput()
		MakeResult2("Picked", { sortId = "b" })
		MakeResult2("Tapped", { id = 1 })
		ExpectFunction(#MakeResult3).toBe(2)
	end)
	ItFunction("SHOULD let an open declaration take other fields, and stop judging an allowed event with its reason", function()
		-- upvalues: make (upval), config (upval), ExpectFunction (upval)
		local MakeResult, MakeResult2, MakeResult3 = make()
		config.Open = { open = true, fields = { sortId = "string" } }
		MakeResult2("Open", { sortId = "a", other = 1 })
		ExpectFunction(#MakeResult3).toBe(0)
		MakeResult.allow("Plain", "the test sends an invalid event on purpose")
		MakeResult2("Plain", { extra = 1 })
		ExpectFunction(#MakeResult3).toBe(0)
		ExpectFunction(function()
			-- upvalues: MakeResult (copy)
			MakeResult.allow("Plain", "")
		end).toThrow()
	end)
	ItFunction("SHOULD count a stat or counter under an event's name apart from its LogEvent", function()
		-- upvalues: make (upval), config (upval), ExpectFunction (upval)
		local MakeResult, _, MakeResult3 = make()
		config.Pair = { trigger = "mount", fields = { page = "string" } }
		MakeResult.sent("LogEvent", { eventName = "Pair" }, { customFields = { page = "a" } })
		MakeResult.sent("LogStat", { eventName = "Pair" }, { customFields = { page = "a" } })
		ExpectFunction(#MakeResult3).toBe(0)
		MakeResult.sent("LogStat", { eventName = "Pair" }, { customFields = { page = "a" } })
		ExpectFunction(#MakeResult3).toBe(1)
	end)
	ItFunction("SHOULD not judge an event no declaration names", function()
		-- upvalues: make (upval), ExpectFunction (upval)
		local _, MakeResult2, MakeResult3 = make()
		MakeResult2("Unknown", { anything = true })
		ExpectFunction(#MakeResult3).toBe(0)
	end)
end)