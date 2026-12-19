local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local GameTileActiveFriendsFooterModule = require(Components.GameTileActiveFriendsFooter)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function textIconGap(FFlagSduiActiveFriendsFooterTreatment)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), CreateViewModelParentModule (copy), GameTileActiveFriendsFooterModule (copy), SignalsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagSduiActiveFriendsFooterTreatment = FFlagSduiActiveFriendsFooterTreatment
	Callback({ viewport = Vector2.new(800, 600) }, { flags = DefaultHostFlagsModuleResult })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
	local TextIconGap = ViewModelParentModule.createChild(GameTileActiveFriendsFooterModule.definition, (SignalsModule.createSignal({ universeId = "1", textIconGap = 12 })))(false).footerState(false).footer.textIconGap
	ViewModelParentModule2()
	
	return TextIconGap
end

DescribeFunction("GameTileActiveFriendsFooter ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), GameTileActiveFriendsFooterModule (copy), SignalsModule (copy), CountNodesModule (copy), ExpectFunction (copy), textIconGap (copy)
	ItFunction("makes no computed, signal or effect of its own", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), GameTileActiveFriendsFooterModule (upval), SignalsModule (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		local v1 = ViewModelParentModule.createChild(GameTileActiveFriendsFooterModule.definition, (SignalsModule.createSignal({ universeId = "1" })))(false)
		v1.footerState(false)
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v1 (copy)
			v1.footerState(false)
		end)
		ViewModelParentModule2()
		ExpectFunction(CountNodesModuleResult.computeds).toBe(0)
		ExpectFunction(CountNodesModuleResult.effects).toBe(0)
		ExpectFunction(CountNodesModuleResult.signals).toBe(0)
	end)
	ItFunction("keeps the server's textIconGap only with FFlagSduiActiveFriendsFooterTreatment", function()
		-- upvalues: ExpectFunction (upval), textIconGap (upval)
		ExpectFunction((textIconGap(true))).toBe(12)
		ExpectFunction((textIconGap(false))).toBeNil()
	end)
end)