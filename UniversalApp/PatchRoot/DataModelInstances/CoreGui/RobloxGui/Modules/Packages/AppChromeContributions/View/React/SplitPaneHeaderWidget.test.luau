local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local SplitPaneHeaderWidgetModule = require(Parent.AppChromeContributions.View.React.SplitPaneHeaderWidget)
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function icon(): string
	return "icon"
end

DescribeFunction("splitPane header action", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), TypedReactModule (copy), FoundationModule (copy), SplitPaneHeaderWidgetModule (copy), icon (copy), Callback (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("toggles the support pane to collapsed when pressed", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SplitPaneHeaderWidgetModule (upval), icon (upval), Callback (upval), ExpectFunction (upval)
		local List = {}
		Callback(ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
			Action = TypedReactModule.createElement(SplitPaneHeaderWidgetModule, {
				action = "splitPane",
				entryKey = "entry",
				headerKey = "entry",
				form = icon,
				shell = {
					layoutMode = {
						toggleSupportPaneMode = function(p1)
							-- upvalues: List (copy)
							table.insert(List, p1)
						end
					}
				}
			})
		})).getByTestId("open-split-pane-button"))
		ExpectFunction(List).toEqual({ "collapsed" })
	end)
end)