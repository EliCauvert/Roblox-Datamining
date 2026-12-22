local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountOwnNodesModule = require(Parent.Dev.PageRuntimeDev.countOwnNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local VirtualGameItemTextModule = require(Components.VirtualGameItemText)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function mount(p1)
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), CreateViewModelParentModule (copy), VirtualGameItemTextModule (copy)
	Callback({ viewport = Vector2.new(800, 600) })
	InstallTestEnvironmentModule()
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	
	return ViewModelParentModule.createChild(VirtualGameItemTextModule.definition, function()
		-- upvalues: p1 (copy)
		return p1
	end)(false), ViewModelParentModule2
end

DescribeFunction("VirtualGameItemText", function()
	-- upvalues: ItFunction (copy), mount (copy), ExpectFunction (copy), CountOwnNodesModule (copy), Callback (copy), InstallTestEnvironmentModule (copy), GetStoreModule (copy), GetRuntimeHostFunction (copy), CreateViewModelParentModule (copy), VirtualGameItemTextModule (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD show a title, price and owned count with their default tags and a separator after the price", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local Sword, Sword2 = mount({
			title = "Sword",
			priceText = "50",
			pendingReceiptsCountText = "5 Owned"
		})
		local ContentResult = Sword.content(false)
		ExpectFunction(ContentResult.title.text).toBe("Sword")
		ExpectFunction(ContentResult.title.height).toBeGreaterThan(0)
		ExpectFunction(ContentResult.price.text).toBe("50")
		ExpectFunction(ContentResult.price.iconSize).toBe("Small")
		ExpectFunction(ContentResult.basePrice).toBe(nil)
		ExpectFunction(ContentResult.ownedCount.text).toBe("5 Owned")
		ExpectFunction(ContentResult.ownedCount.separatorText).toBe("·")
		ExpectFunction(ContentResult.priceRowTag).toBe("row align-y-center gap-small auto-xy")
		Sword2()
	end)
	ItFunction("SHOULD show the owned count alone, without a separator, when there is no price", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult, MountResult2 = mount({ pendingReceiptsCountText = "5 Owned" })
		local ContentResult = MountResult.content(false)
		ExpectFunction(ContentResult.title).toBe(nil)
		ExpectFunction(ContentResult.price).toBe(nil)
		ExpectFunction(ContentResult.ownedCount.separatorText).toBe(nil)
		ExpectFunction(ContentResult.priceRowTag).never.toBe(nil)
		MountResult2()
	end)
	ItFunction("SHOULD show the crossed base price only with a price, showBasePriceCrossed and a base price text", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult, MountResult2 = mount({
			priceText = "50",
			basePriceText = "100",
			showBasePriceCrossed = true
		})
		ExpectFunction(MountResult.content(false).basePrice.text).toBe("100")
		ExpectFunction(MountResult.content(false).basePrice.iconSize).toBe("XSmall")
		MountResult2()
		local MountResult1, MountResult2_1 = mount({ priceText = "50", basePriceText = "100" })
		ExpectFunction(MountResult1.content(false).basePrice).toBe(nil)
		MountResult2_1()
	end)
	ItFunction("SHOULD leave out the Robux icon when hideRobuxIconInPrice is set and use a non-empty tag override", function()
		-- upvalues: mount (upval), ExpectFunction (upval)
		local MountResult, MountResult2 = mount({
			priceText = "Free Trial",
			hideRobuxIconInPrice = true,
			tag = "row"
		})
		local ContentResult = MountResult.content(false)
		ExpectFunction(ContentResult.price.iconSize).toBe(nil)
		ExpectFunction(ContentResult.tag).toBe("row")
		MountResult2()
	end)
	ItFunction("SHOULD hold no node of its own for an item, whatever its lines", function()
		-- upvalues: CountOwnNodesModule (upval), Callback (upval), InstallTestEnvironmentModule (upval), GetStoreModule (upval), GetRuntimeHostFunction (upval), CreateViewModelParentModule (upval), VirtualGameItemTextModule (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local List = {}
		local CountOwnNodesModuleResult = CountOwnNodesModule(function(p1)
			-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), GetStoreModule (upval), GetRuntimeHostFunction (upval), CreateViewModelParentModule (upval), List (copy), VirtualGameItemTextModule (upval)
			Callback({ viewport = Vector2.new(800, 600) })
			InstallTestEnvironmentModule()
			GetStoreModule()
			GetRuntimeHostFunction().getDisplayStore()
			local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
			table.insert(List, ViewModelParentModule2)
			local Copy = table.clone(VirtualGameItemTextModule.definition)
			
			if p1 then
				function Copy.viewModel()
					return {}
				end
			end
			return function()
				-- upvalues: ViewModelParentModule (copy), Copy (copy), p1 (copy)
				local v1 = ViewModelParentModule.createChild(Copy, function()
					return {
						title = "Sword",
						priceText = "50",
						pendingReceiptsCountText = "5 Owned"
					}
				end)(false)
				
				if not p1 then
					v1.content(false)
					v1.ownedCountTooltip(false)
				end
			end
		end)
		
		for _, value in List do
			value()
		end
		AssertWithinCostModule(ParityCostsModule["experience-store-sdui:modules/economy/experience-store/server-driven-ui/src/Components/SduiVirtualGameItemText.lua"].mount, {
			signals = CountOwnNodesModuleResult.signals,
			computeds = CountOwnNodesModuleResult.computeds,
			effects = CountOwnNodesModuleResult.effects
		})
	end)
end)