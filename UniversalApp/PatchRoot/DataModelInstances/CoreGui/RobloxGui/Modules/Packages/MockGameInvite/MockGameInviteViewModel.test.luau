local Parent = script:FindFirstAncestor("MockGameInvite").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MockGameInviteViewModelModule = require(script.Parent.MockGameInviteViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("MockGameInvite ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), MockGameInviteViewModelModule (copy), ExpectFunction (copy)
	ItFunction("Close goes back", function()
		-- upvalues: Callback (upval), MockGameInviteViewModelModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		MockGameInviteViewModelModule({}).onClose()
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.method == "goBack" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
end)