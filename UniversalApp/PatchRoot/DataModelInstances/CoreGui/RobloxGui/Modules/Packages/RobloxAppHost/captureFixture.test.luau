local JestGlobalsModule = require(script:FindFirstAncestor("RobloxAppHost").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CaptureFixtureModule = require(script.Parent.captureFixture)
local config = {
	userId = 4242,
	name = "SeededUser",
	displayName = "Seeded Display"
}
DescribeFunction("captureFixture", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), ExpectFunction (copy), CaptureFixtureModule (copy), config (copy)
	DescribeFunction("refusalForRequest", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), CaptureFixtureModule (upval)
		ItFunction("accepts PLATFORM_APP by name and by number", function()
			-- upvalues: ExpectFunction (upval), CaptureFixtureModule (upval)
			ExpectFunction(CaptureFixtureModule.refusalForRequest("PLATFORM_APP")).toBeNil()
			ExpectFunction(CaptureFixtureModule.refusalForRequest(2)).toBeNil()
		end)
		ItFunction("refuses web, invalid and a request with no platform", function()
			-- upvalues: ExpectFunction (upval), CaptureFixtureModule (upval)
			ExpectFunction(CaptureFixtureModule.refusalForRequest("PLATFORM_WEB")).toContain("PLATFORM_APP")
			ExpectFunction(CaptureFixtureModule.refusalForRequest(0)).toContain("PLATFORM_APP")
			ExpectFunction(CaptureFixtureModule.refusalForRequest(nil)).toContain("none")
		end)
	end)
	DescribeFunction("stripUserData", function()
		-- upvalues: ItFunction (upval), CaptureFixtureModule (upval), ExpectFunction (upval)
		ItFunction("removes user data outside the templates and counts it, leaving the templates as served", function()
			-- upvalues: CaptureFixtureModule (upval), ExpectFunction (upval)
			local config = {
				session_id = "s",
				templates = {
					feed = { session_id = "kept", template = { friends = "design" } }
				},
				pageEntries = {
					{
						userId = 1,
						displayName = "x",
						title = "Top",
						friend_ids = { 1 }
					}
				},
				presenceList = {}
			}
			local StripUserDataResult = CaptureFixtureModule.stripUserData(config)
			ExpectFunction(config.session_id).toBeNil()
			ExpectFunction(config.presenceList).toBeNil()
			ExpectFunction(config.pageEntries[1]).toEqual({ title = "Top" })
			ExpectFunction(config.templates.feed.session_id).toBe("kept")
			ExpectFunction(config.templates.feed.template.friends).toBe("design")
			ExpectFunction(StripUserDataResult).toEqual({
				session_id = 1,
				userId = 1,
				displayName = 1,
				friend_ids = 1,
				presenceList = 1
			})
		end)
	end)
	DescribeFunction("findUser", function()
		-- upvalues: ItFunction (upval), ExpectFunction (upval), CaptureFixtureModule (upval), config (upval)
		ItFunction("finds the user's id as a whole number, the name and the display name as whole words", function()
			-- upvalues: ExpectFunction (upval), CaptureFixtureModule (upval), config (upval)
			ExpectFunction(CaptureFixtureModule.findUser({ entry = { id = 4242 } }, config)).toContain("id")
			ExpectFunction(CaptureFixtureModule.findUser({ entry = "4242" }, config)).toContain("id")
			ExpectFunction(CaptureFixtureModule.findUser({ entry = "hi SeededUser!" }, config)).toContain("name")
			ExpectFunction(CaptureFixtureModule.findUser({ entry = "Seeded Display" }, config)).toContain("display name")
		end)
		ItFunction("does not match inside a longer number or word", function()
			-- upvalues: ExpectFunction (upval), CaptureFixtureModule (upval), config (upval)
			ExpectFunction(CaptureFixtureModule.findUser({ longer = 142420, word = "SeededUsers", number = "42420" }, config)).toBeNil()
		end)
	end)
	DescribeFunction("templateIds", function()
		-- upvalues: ItFunction (upval), CaptureFixtureModule (upval), ExpectFunction (upval)
		ItFunction("lists the template ids sorted and flags the -web ones", function()
			-- upvalues: CaptureFixtureModule (upval), ExpectFunction (upval)
			local TemplateIdsResult = CaptureFixtureModule.templateIds({
				templates = { ["b-web-x"] = {}, ["a-feed"] = {}, ["web-c"] = {} }
			})
			ExpectFunction(TemplateIdsResult).toEqual({ "a-feed", "b-web-x", "web-c" })
			ExpectFunction(CaptureFixtureModule.webTemplateIds(TemplateIdsResult)).toEqual({ "b-web-x", "web-c" })
			ExpectFunction(CaptureFixtureModule.webTemplateIds({ "charts-website-x", "charts-feed-1" })).toEqual({})
		end)
	end)
end)