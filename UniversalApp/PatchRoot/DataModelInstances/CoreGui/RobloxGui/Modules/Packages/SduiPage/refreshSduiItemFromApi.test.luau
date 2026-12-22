local Parent = script:FindFirstAncestor("SduiPage").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local RefreshSduiItemFromApiModule = require(Parent.SduiPage.refreshSduiItemFromApi)
local PageResourcesModule = require(script.Parent.pageResources)
local Callback = FakeRuntimeHostsModule(AfterEach)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
DescribeFunction("refreshSduiItemFromApi", function()
	-- upvalues: ItFunction (copy), PageResourcesModule (copy), PromiseModule (copy), RefreshSduiItemFromApiModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD refresh the item of the page under the configKey on the action's timer and resolve its outcome", function()
		-- upvalues: PageResourcesModule (upval), PromiseModule (upval), RefreshSduiItemFromApiModule (upval), ExpectFunction (upval)
		local List = {}
		local Flag = true
		PageResourcesModule.register("ItemKey", {
			surfaceKey = "ItemSurface",
			entryKey = "Item-1",
			resource = {
				refreshItem = function(p1)
					-- upvalues: List (copy), PromiseModule (upval), Flag (ref)
					table.insert(List, p1)
					
					return PromiseModule.resolve(Flag)
				end
			}
		}, { onDispose = function() end })
		local Timer = {}
		local Input = { topicId = "topic-1" }
		local _, v1 = RefreshSduiItemFromApiModule({
			configKey = "ItemKey",
			key = "entry-1",
			isOmissionExpected = true,
			loadTimer = { timer = Timer },
			input = Input
		}):await()
		Flag = false
		local _, v2 = RefreshSduiItemFromApiModule({
			configKey = "ItemKey",
			key = "entry-2",
			loadTimer = { timer = Timer }
		}):await()
		ExpectFunction(List).toEqual({
			{
				key = "entry-1",
				isOmissionExpected = true,
				input = Input,
				timer = Timer
			},
			{ key = "entry-2", timer = Timer }
		})
		ExpectFunction(v1).toBe(true)
		ExpectFunction(v2).toBe(false)
	end)
	ItFunction("SHOULD resolve false and send nothing when no page has the configKey", function()
		-- upvalues: RefreshSduiItemFromApiModule (upval), ExpectFunction (upval)
		local _, v1 = RefreshSduiItemFromApiModule({ configKey = "Unknown", key = "entry-1", loadTimer = {} }):await()
		ExpectFunction(v1).toBe(false)
	end)
end)