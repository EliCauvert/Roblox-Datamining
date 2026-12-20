local TextFeedbackForm = script:FindFirstAncestor("TextFeedbackForm")
local Parent = TextFeedbackForm.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreatePageFunction = require(Parent.PageRuntime.createPage).createPage
local CreatePageViewModelModule = require(Parent.PageRuntime.createPageViewModel)
local JsonAdapterModule = require(Parent.PageRuntime.jsonAdapter)
local TextFeedbackFormDefinitionModule = require(TextFeedbackForm.Generated.TextFeedbackFormDefinition)
local TextFeedbackFormDialog = require(Parent.GameTile.Generated.GameTileSheetRoutes).TextFeedbackFormDialog
local TextFeedbackFormViewModule = require(script.Parent.TextFeedbackFormView)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("TextFeedbackForm View default focus", function()
	-- upvalues: ItFunction (copy), Callback (copy), TextFeedbackFormDialog (copy), CreatePageFunction (copy), TextFeedbackFormDefinitionModule (copy), JsonAdapterModule (copy), CreatePageViewModelModule (copy), TextFeedbackForm (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), TextFeedbackFormViewModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD register the default-focus ref on the text input", function()
		-- upvalues: Callback (upval), TextFeedbackFormDialog (upval), CreatePageFunction (upval), TextFeedbackFormDefinitionModule (upval), JsonAdapterModule (upval), CreatePageViewModelModule (upval), TextFeedbackForm (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), TextFeedbackFormViewModule (upval), ExpectFunction (upval)
		Callback()
		TextFeedbackFormDialog.attach({
			dialogTitle = "Title",
			dialogText = "Text",
			onSubmit = function() end
		})("entry-key")
		local List = {}
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			View = TypedReactModule.createElement(TextFeedbackFormViewModule, {
				viewModel = CreatePageViewModelModule({
					entryKey = "entry-key",
					resource = CreatePageFunction({
						definition = TextFeedbackFormDefinitionModule,
						adapter = JsonAdapterModule
					}),
					create = require(TextFeedbackForm.TextFeedbackFormViewModel),
					routeParameters = {}
				}),
				defaultFocusRef = function(p1)
					-- upvalues: List (copy)
					if p1 ~= nil then
						table.insert(List, p1)
					end
				end
			})
		}))
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toBe(RenderResult.getByTestId("TextFeedbackFormTextResponse"))
	end)
end)