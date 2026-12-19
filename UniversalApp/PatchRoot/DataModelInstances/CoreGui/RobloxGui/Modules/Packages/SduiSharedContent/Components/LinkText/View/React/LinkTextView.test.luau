local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local LinkTextViewModule = require(Parent.SduiSharedContent.Components.LinkText.View.React.LinkTextView)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function textLabel(p1)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), LinkTextViewModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Subject = TypedReactModule.createElement(LinkTextViewModule, p1)
	})).getByTestId("link")
end

DescribeFunction("LinkTextView", function()
	-- upvalues: ItFunction (copy), textLabel (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy)
	ItFunction("SHOULD turn the link span into bold rich text and leave plain text alone", function()
		-- upvalues: textLabel (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local SeeLinkStartTermsLinkEnd = textLabel({ text = "See {linkStart}terms{linkEnd}.", testId = "link" })
		ExpectFunction(SeeLinkStartTermsLinkEnd.RichText).toBe(true)
		ExpectFunction(SeeLinkStartTermsLinkEnd.Text).toContain("<b>terms</b>")
		ReactTestingLibraryModule.cleanup()
		ExpectFunction(textLabel({ text = "No link here", testId = "link" }).Text).toBe("No link here")
	end)
	ItFunction("SHOULD drop the bold when isLinkBold is false", function()
		-- upvalues: textLabel (upval), ExpectFunction (upval)
		ExpectFunction(textLabel({
			text = "See {linkStart}terms{linkEnd}.",
			isLinkBold = false,
			testId = "link"
		}).Text).never.toContain("<b>")
	end)
end)