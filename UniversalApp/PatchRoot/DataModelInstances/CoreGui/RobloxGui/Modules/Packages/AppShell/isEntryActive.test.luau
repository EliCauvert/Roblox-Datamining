local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local IsEntryActiveModule = require(script.Parent.isEntryActive)

local function _(Key)
	return { key = Key, name = Key }
end

local _ = function(Key)
	return { entry = { key = Key, name = Key } }
end

local function split(p1)
	return {
		openDrawer = nil,
		appCompanion = nil,
		active = {
			context = { companion = nil, transients = {}, subtabStates = {} },
			activePage = p1.activePage,
			regions = { content = p1.content, support = p1.support },
			transient = p1.transient
		},
		appLayer = {}
	}
end

DescribeFunction("isEntryActive", function()
	-- upvalues: ItFunction (copy), split (copy), ExpectFunction (copy), IsEntryActiveModule (copy)
	local Content = { key = "charts", name = "charts" }
	local Support = { key = "details", name = "details" }
	local ActivePage = { key = "peek", name = "peek" }
	local Transient = { key = "dialog", name = "dialog" }
	ItFunction("keeps both pane tops active, wherever input focus is", function()
		-- upvalues: Content (copy), Support (copy), split (upval), ExpectFunction (upval), IsEntryActiveModule (upval)
		for _, ActivePage in { Content, Support } do
			local SplitResult = split({
				content = Content,
				support = Support,
				activePage = ActivePage
			})
			ExpectFunction(IsEntryActiveModule(SplitResult, "charts")).toBe(true)
			ExpectFunction(IsEntryActiveModule(SplitResult, "details")).toBe(true)
		end
	end)
	ItFunction("deactivates only the page a peek covers, and reactivates it when the peek closes", function()
		-- upvalues: split (upval), ActivePage (copy), Support (copy), ExpectFunction (upval), IsEntryActiveModule (upval), Content (copy)
		local SplitResult = split({
			content = ActivePage,
			support = Support,
			activePage = ActivePage
		})
		ExpectFunction(IsEntryActiveModule(SplitResult, "charts")).toBe(false)
		ExpectFunction(IsEntryActiveModule(SplitResult, "peek")).toBe(true)
		ExpectFunction(IsEntryActiveModule(SplitResult, "details")).toBe(true)
		ExpectFunction(IsEntryActiveModule(split({
			content = Content,
			support = Support,
			activePage = Support
		}), "charts")).toBe(true)
	end)
	ItFunction("deactivates both panes under a modal transient or the open drawer, and only them", function()
		-- upvalues: split (upval), Content (copy), Support (copy), Transient (copy), ExpectFunction (upval), IsEntryActiveModule (upval)
		local SplitResult = split({
			content = Content,
			support = Support,
			activePage = Support,
			transient = Transient
		})
		ExpectFunction(IsEntryActiveModule(SplitResult, "charts")).toBe(false)
		ExpectFunction(IsEntryActiveModule(SplitResult, "details")).toBe(false)
		ExpectFunction(IsEntryActiveModule(SplitResult, "dialog")).toBe(true)
		local SplitResult1 = split({
			content = Content,
			support = Support,
			activePage = Content
		})
		SplitResult1.openDrawer = { entry = { key = "drawer", name = "drawer" } }
		ExpectFunction(IsEntryActiveModule(SplitResult1, "charts")).toBe(false)
		ExpectFunction(IsEntryActiveModule(SplitResult1, "drawer")).toBe(true)
		SplitResult1.openDrawer = nil
		ExpectFunction(IsEntryActiveModule(SplitResult1, "charts")).toBe(true)
		ExpectFunction(IsEntryActiveModule(SplitResult1, "details")).toBe(true)
	end)
	ItFunction("keeps a showing companion active without covering the pages", function()
		-- upvalues: split (upval), Content (copy), Support (copy), ExpectFunction (upval), IsEntryActiveModule (upval)
		local SplitResult = split({
			content = Content,
			support = Support,
			activePage = Content
		})
		SplitResult.appCompanion = { entry = { key = "call", name = "call" } }
		ExpectFunction(IsEntryActiveModule(SplitResult, "call")).toBe(true)
		ExpectFunction(IsEntryActiveModule(SplitResult, "charts")).toBe(true)
		ExpectFunction(IsEntryActiveModule(SplitResult, "details")).toBe(true)
	end)
end)