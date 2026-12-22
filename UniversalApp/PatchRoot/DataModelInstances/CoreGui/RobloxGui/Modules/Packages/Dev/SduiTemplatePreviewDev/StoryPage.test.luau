local Parent = script:FindFirstAncestor("SduiTemplatePreviewDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local StoryPageModule = require(script.Parent.StoryPage)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: SetRuntimeHostFunction (copy)
	SetRuntimeHostFunction(nil)
end)
local config = {
	now = function(): number
		return 0
	end,
	delay = function(_, _)
		return function() end
	end
}
DescribeFunction("StoryPage", function()
	-- upvalues: ItFunction (copy), SetRuntimeHostFunction (copy), CreateTestRobloxAppHostModule (copy), SignalsModule (copy), StoryPageModule (copy), config (copy), ExpectFunction (copy), GetMainCollectionLayoutStoreModule (copy)
	ItFunction("SHOULD lay its content and collections out in the canvas width as it changes", function()
		-- upvalues: SetRuntimeHostFunction (upval), CreateTestRobloxAppHostModule (upval), SignalsModule (upval), StoryPageModule (upval), config (upval), ExpectFunction (upval)
		SetRuntimeHostFunction(CreateTestRobloxAppHostModule({}))
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local StoryPageModuleResult = StoryPageModule(Signal, config)
		Signal2(320)
		ExpectFunction(StoryPageModuleResult.contentWidth(false)).toBe(320)
		ExpectFunction(StoryPageModuleResult.layoutStore.getContainerWidth(false)).toBe(320)
		Signal2(480)
		ExpectFunction(StoryPageModuleResult.contentWidth(false)).toBe(480)
		ExpectFunction(StoryPageModuleResult.layoutStore.getContainerWidth(false)).toBe(480)
	end)
	ItFunction("SHOULD lay collections out on the main store again once the canvas width is cleared", function()
		-- upvalues: SetRuntimeHostFunction (upval), CreateTestRobloxAppHostModule (upval), SignalsModule (upval), StoryPageModule (upval), config (upval), GetMainCollectionLayoutStoreModule (upval), ExpectFunction (upval)
		SetRuntimeHostFunction(CreateTestRobloxAppHostModule({}))
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local StoryPageModuleResult = StoryPageModule(Signal, config)
		local ContainerWidth = GetMainCollectionLayoutStoreModule().getContainerWidth(false)
		Signal2(320)
		ExpectFunction(StoryPageModuleResult.layoutStore.getContainerWidth(false)).toBe(320)
		Signal2(0)
		ExpectFunction(StoryPageModuleResult.contentWidth(false)).toBe(0)
		ExpectFunction(StoryPageModuleResult.layoutStore.getContainerWidth(false)).toBe(ContainerWidth)
	end)
end)