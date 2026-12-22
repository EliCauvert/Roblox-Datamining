local Parent = script:FindFirstAncestor("MockDialog").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local MockDialogViewModelModule = require(script.Parent.MockDialogViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(p1): number
	local Count = 0
	
	for _, call in p1.calls do
		if call.method == "closeDialog" then
			Count += 1
		end
	end
	return Count
end

local _ = function(p2)
	for _, call in p2.calls do
		if call.method == "showDialog" then
			return call.arguments[1]
		end
	end
	error("no Dialog shown")
end

DescribeFunction("MockDialog ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), MockDialogViewModelModule (copy), ExpectFunction (copy)
	ItFunction("Confirm reports and closes the Dialog", function()
		-- upvalues: Callback (upval), MockDialogViewModelModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MockDialogViewModelModuleResult = MockDialogViewModelModule({})
		MockDialogViewModelModuleResult.onConfirmHost()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				Argument.actions[1].onActivated()
				ExpectFunction(MockDialogViewModelModuleResult.result()).toBe("Confirmed")
				local Count = 0
				
				for _, call1 in CallbackResult.calls do
					if call1.method == "closeDialog" then
						Count += 1
					end
				end
				ExpectFunction(Count).toBe(1)
				
				return
			end
		end
		error("no Dialog shown")
		Argument = nil
	end)
	ItFunction("Cancel reports and closes the Dialog", function()
		-- upvalues: Callback (upval), MockDialogViewModelModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MockDialogViewModelModuleResult = MockDialogViewModelModule({})
		MockDialogViewModelModuleResult.onConfirmHost()
		local Argument = nil
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Argument = call.arguments[1]
				Argument.actions[2].onActivated()
				ExpectFunction(MockDialogViewModelModuleResult.result()).toBe("Cancelled")
				local Count = 0
				
				for _, call1 in CallbackResult.calls do
					if call1.method == "closeDialog" then
						Count += 1
					end
				end
				ExpectFunction(Count).toBe(1)
				
				return
			end
		end
		error("no Dialog shown")
		Argument = nil
	end)
end)