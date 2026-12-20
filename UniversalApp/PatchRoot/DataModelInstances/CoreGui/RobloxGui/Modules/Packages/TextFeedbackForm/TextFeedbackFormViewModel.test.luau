local TextFeedbackForm = script:FindFirstAncestor("TextFeedbackForm")
local Parent = TextFeedbackForm.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local TextFeedbackFormDefinitionModule = require(TextFeedbackForm.Generated.TextFeedbackFormDefinition)
local TextFeedbackFormDialog = require(Parent.GameTile.Generated.GameTileSheetRoutes).TextFeedbackFormDialog
local TextFeedbackFormViewModelModule = require(script.Parent.TextFeedbackFormViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function dismissedKeys(p1)
	local Arguments = {}
	
	for _, call in p1.calls do
		if call.method == "dismiss" then
			table.insert(Arguments, call.arguments[1])
		end
	end
	return Arguments
end

local function _(p2): number
	local Count = 0
	
	for _, call in p2.calls do
		if call.method == "goBack" then
			Count += 1
		end
	end
	return Count
end

local function create(p3)
	-- upvalues: Callback (copy), dismissedKeys (copy), TextFeedbackFormDialog (copy), CreatePageFunction (copy), TextFeedbackFormDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), TextFeedbackFormViewModelModule (copy)
	local CallbackResult = Callback()
	local List = {}
	local config = {
		dialogTitle = "Request title",
		dialogText = "Request text",
		placeholderText = if p3 then p3.placeholderText else nil,
		onSubmit = function(Text)
			-- upvalues: List (copy), dismissedKeys (upval), CallbackResult (copy)
			table.insert(List, {
				text = nil,
				name = "dismissed=" .. tostring(#dismissedKeys(CallbackResult))
			})
			table.insert(List, { name = "onSubmit", text = Text })
		end
	}
	TextFeedbackFormDialog.attach(config)("entry-key")
	
	return CreatePageViewModelModule({
		entryKey = "entry-key",
		resource = CreatePageFunction({
			definition = TextFeedbackFormDefinitionModule,
			adapter = JsonAdapterModule
		}),
		create = TextFeedbackFormViewModelModule,
		routeParameters = {}
	}), CallbackResult, config, List
end

DescribeFunction("TextFeedbackForm ViewModel", function()
	-- upvalues: ItFunction (copy), create (copy), ExpectFunction (copy), dismissedKeys (copy)
	ItFunction("SHOULD enable Submit only from 10 characters", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult = create()
		ExpectFunction(CreateResult.canSubmit(false)).toBe(false)
		CreateResult.onTextResponseChanged(string.rep("a", 9))
		ExpectFunction(CreateResult.canSubmit(false)).toBe(false)
		CreateResult.onTextResponseChanged(string.rep("a", 10))
		ExpectFunction(CreateResult.canSubmit(false)).toBe(true)
	end)
	ItFunction("SHOULD cut the entered text to 500 characters", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult = create()
		CreateResult.onTextResponseChanged(string.rep("a", 600))
		ExpectFunction(#CreateResult.textResponse(false)).toBe(500)
	end)
	ItFunction("SHOULD ignore Submit below 10 characters", function()
		-- upvalues: create (upval), ExpectFunction (upval), dismissedKeys (upval)
		local CreateResult, CreateResult2, _, CreateResult4 = create()
		CreateResult.onTextResponseChanged(string.rep("a", 9))
		CreateResult.onSubmit()
		ExpectFunction(#CreateResult4).toBe(0)
		ExpectFunction(#dismissedKeys(CreateResult2)).toBe(0)
	end)
	ItFunction("SHOULD close the dialog and then send the entered text once on Submit, as lua-apps does", function()
		-- upvalues: create (upval), ExpectFunction (upval), dismissedKeys (upval)
		local CreateResult, CreateResult2, _, CreateResult4 = create()
		local Repeated = string.rep("b", 10)
		CreateResult.onTextResponseChanged(Repeated)
		CreateResult.onSubmit()
		ExpectFunction((dismissedKeys(CreateResult2))).toEqual({ "entry-key" })
		local Count = 0
		
		for _, call in CreateResult2.calls do
			if call.method == "goBack" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(0)
		ExpectFunction(CreateResult4).toEqual({
			{ name = "dismissed=1" },
			{ name = "onSubmit", text = Repeated }
		})
	end)
	ItFunction("SHOULD show the request's title, text and placeholder", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3 = create({ placeholderText = "Request placeholder" })
		ExpectFunction(CreateResult.dialogTitle(false)).toBe(CreateResult3.dialogTitle)
		ExpectFunction(CreateResult.dialogText(false)).toBe(CreateResult3.dialogText)
		ExpectFunction(CreateResult.placeholderText(false)).toBe(CreateResult3.placeholderText)
	end)
end)