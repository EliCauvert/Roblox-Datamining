local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Dev.JestGlobals)
local CreatePageRegistrationsModule = require(script.Parent.createPageRegistrations)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("createPageRegistrations", function()
	-- upvalues: ItFunction (copy), CreatePageRegistrationsModule (copy), ExpectFunction (copy)
	ItFunction("keeps the newer sticky registration when the replaced one unregisters", function()
		-- upvalues: CreatePageRegistrationsModule (upval), ExpectFunction (upval)
		local PageRegistrationsModule = CreatePageRegistrationsModule()
		local config = { content = "second" }
		local RegisterStickyResult: () -> () = PageRegistrationsModule.registerSticky(config)
		PageRegistrationsModule.registerSticky({ content = "first" })()
		ExpectFunction(PageRegistrationsModule.getSticky(false)).toBe(config)
		RegisterStickyResult()
		ExpectFunction(PageRegistrationsModule.getSticky(false)).toBeNil()
	end)
	ItFunction("holds the refresh handler in a record, cleared only by its own unregister", function()
		-- upvalues: CreatePageRegistrationsModule (upval), ExpectFunction (upval)
		local PageRegistrationsModule = CreatePageRegistrationsModule()
		
		local function second() end
		
		local RegisterRefreshResult: () -> () = PageRegistrationsModule.registerRefresh(second)
		PageRegistrationsModule.registerRefresh(function() end)()
		local Refresh = PageRegistrationsModule.getRefresh(false)
		ExpectFunction(Refresh and Refresh.handler).toBe(second)
		RegisterRefreshResult()
		ExpectFunction(PageRegistrationsModule.getRefresh(false)).toBeNil()
	end)
	ItFunction("holds the scroll tracker in a record, cleared only by its own unregister", function()
		-- upvalues: CreatePageRegistrationsModule (upval), ExpectFunction (upval)
		local PageRegistrationsModule = CreatePageRegistrationsModule()
		
		local function second() end
		
		local RegisterScrollTrackerResult: () -> () = PageRegistrationsModule.registerScrollTracker(second)
		PageRegistrationsModule.registerScrollTracker(function() end)()
		local ScrollTracker = PageRegistrationsModule.getScrollTracker(false)
		ExpectFunction(ScrollTracker and ScrollTracker.start).toBe(second)
		RegisterScrollTrackerResult()
		ExpectFunction(PageRegistrationsModule.getScrollTracker(false)).toBeNil()
	end)
end)