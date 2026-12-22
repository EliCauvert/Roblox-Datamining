local Parent = script:FindFirstAncestor("MockProgressivePromotion").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MockProgressivePromotionViewModelModule = require(script.Parent.MockProgressivePromotionViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("MockProgressivePromotion ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), MockProgressivePromotionViewModelModule (copy), ExpectFunction (copy)
	ItFunction("expands with a navigate to the declared promotesTo Screen", function()
		-- upvalues: Callback (upval), MockProgressivePromotionViewModelModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		MockProgressivePromotionViewModelModule({}).onExpand()
		ExpectFunction(CallbackResult.recorded.navigations).toEqual({ { method = "navigate", route = "MockPromotedScreen" } })
	end)
end)