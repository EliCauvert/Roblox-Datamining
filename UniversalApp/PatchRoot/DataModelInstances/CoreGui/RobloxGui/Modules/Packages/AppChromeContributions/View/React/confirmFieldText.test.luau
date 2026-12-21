local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ConnectSearchConfirmHostModule = require(Parent.SearchAutocomplete.connectSearchConfirmHost)
local ConfirmFieldTextModule = require(script.Parent.confirmFieldText)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local Callback1 = nil
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
AfterEachFunction(function()
	-- upvalues: Callback1 (ref)
	if Callback1 ~= nil then
		Callback1()
		Callback1 = nil
	end
end)
DescribeFunction("confirmFieldText", function()
	-- upvalues: ItFunction (copy), Callback1 (ref), ConnectSearchConfirmHostModule (copy), ConfirmFieldTextModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD call the newest host with the text, no search type (the layer's own), no prefix and position 0", function()
		-- upvalues: Callback1 (upval), ConnectSearchConfirmHostModule (upval), ConfirmFieldTextModule (upval), ExpectFunction (upval)
		local List = {}
		Callback1 = ConnectSearchConfirmHostModule(function(...)
			-- upvalues: List (copy)
			table.insert(List, { ... })
		end)
		ConfirmFieldTextModule("cat")
		ExpectFunction(List).toEqual({ { "cat", "", "", 0 } })
	end)
	ItFunction("SHOULD confirm nothing for empty text", function()
		-- upvalues: Callback1 (upval), ConnectSearchConfirmHostModule (upval), ConfirmFieldTextModule (upval), ExpectFunction (upval)
		local List = {}
		Callback1 = ConnectSearchConfirmHostModule(function(...)
			-- upvalues: List (copy)
			table.insert(List, { ... })
		end)
		ConfirmFieldTextModule("")
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("SHOULD NOT throw with no host attached", function()
		-- upvalues: ExpectFunction (upval), ConfirmFieldTextModule (upval)
		ExpectFunction(function()
			-- upvalues: ConfirmFieldTextModule (upval)
			ConfirmFieldTextModule("cat")
		end).never.toThrow()
	end)
end)