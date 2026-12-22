local NotInterestedFeedback = script:FindFirstAncestor("NotInterestedFeedback")
local Parent = NotInterestedFeedback.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local NotInterestedFeedbackDefinitionModule = require(NotInterestedFeedback.Generated.NotInterestedFeedbackDefinition)
local NotInterestedFeedbackViewModelModule = require(script.Parent.NotInterestedFeedbackViewModel)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(Parent.GameTile.notInterestedFeedback, function()
	-- upvalues: Jest (copy), Parent (copy), List (copy)
	return {
		DIALOG_TEXT_KEY = "DialogText",
		CHECKBOX_LIST_TITLE_KEY = "ListTitle",
		CHECKBOX_ITEMS = Jest.requireActual(Parent.GameTile.notInterestedFeedback).CHECKBOX_ITEMS,
		closed = function(_, Argument)
			-- upvalues: List (upval)
			table.insert(List, { name = "closed", argument = Argument })
		end,
		submit = function(_, p1, p2)
			-- upvalues: List (upval)
			table.insert(List, { name = "submit", argument = { p1, p2 } })
		end
	}
end)
local Callback = FakeRuntimeHostsModule(AfterEach)
local Callback1 = nil

local function create()
	-- upvalues: Callback (copy), List (copy), Callback1 (ref), CreatePageFunction (copy), NotInterestedFeedbackDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), NotInterestedFeedbackViewModelModule (copy)
	Callback()
	table.clear(List)
	Callback1 = nil
	
	return CreatePageViewModelModule({
		resource = CreatePageFunction({
			definition = NotInterestedFeedbackDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = NotInterestedFeedbackViewModelModule,
		routeParameters = { universeId = "1", collectionId = "2", appPage = "Home" },
		setDismissHandler = function(Value)
			-- upvalues: Callback1 (upval)
			Callback1 = Value
			
			return function() end
		end
	})
end

DescribeFunction("NotInterestedFeedback ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy), List (copy), Callback1 (ref)
	ItFunction("enables Submit for a regular item, or for Something else with 10 characters, and caps the text at 500", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult = create()
		ExpectFunction(CreateResult.canSubmit()).toBe(false)
		CreateResult.onItemToggled("SomethingElse")
		ExpectFunction(CreateResult.isOtherSelected()).toBe(true)
		CreateResult.onTextResponseChanged("123456789")
		ExpectFunction(CreateResult.canSubmit()).toBe(false)
		CreateResult.onTextResponseChanged("1234567890")
		ExpectFunction(CreateResult.canSubmit()).toBe(true)
		CreateResult.onTextResponseChanged(string.rep("a", 501))
		ExpectFunction(#CreateResult.textResponse()).toBe(500)
		CreateResult.onItemToggled("SomethingElse")
		ExpectFunction(CreateResult.canSubmit()).toBe(false)
		CreateResult.onItemToggled("TooRepetitive")
		ExpectFunction(CreateResult.canSubmit()).toBe(true)
	end)
	ItFunction("Submit closes as a submit, then sends the response; it is not a close without submit", function()
		-- upvalues: create (upval), ExpectFunction (upval), List (upval)
		local CreateResult, CreateResult2 = create()
		CreateResult.onSubmit()
		ExpectFunction(#List).toBe(0)
		CreateResult.onItemToggled("TooRepetitive")
		CreateResult.onSubmit()
		CreateResult2()
		ExpectFunction(List[1]).toEqual({ name = "closed", argument = true })
		ExpectFunction(List[2].name).toBe("submit")
		ExpectFunction(List[2].argument[1]).toEqual({ TooRepetitive = true })
		ExpectFunction(#List).toBe(2)
	end)
	ItFunction("reports a close without submit on the Dialog's dismissal, not on a dispose", function()
		-- upvalues: create (upval), ExpectFunction (upval), List (upval), Callback1 (upval)
		local _, CreateResult2 = create()
		CreateResult2()
		ExpectFunction(#List).toBe(0)
		local _, CreateResult2_1 = create()
		Callback1()
		CreateResult2_1()
		ExpectFunction(List).toEqual({ { name = "closed", argument = false } })
	end)
end)