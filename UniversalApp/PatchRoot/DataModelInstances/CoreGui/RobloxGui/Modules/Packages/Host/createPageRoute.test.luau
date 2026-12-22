local Parent = script:FindFirstAncestor("Host").Parent
local CreatePageRouteModule = require(Parent.Host.createPageRoute)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
JestGlobalsModule.it("holds the payload for the entry until it is released", function()
	-- upvalues: CreatePageRouteModule (copy), ExpectFunction (copy)
	local WebPage = CreatePageRouteModule("WebPage")
	local WebPage1: () -> () = WebPage.attach("request")("WebPage-1")
	ExpectFunction(WebPage.route).toBe("WebPage")
	ExpectFunction(WebPage.payloadOf("WebPage-1")).toBe("request")
	ExpectFunction(WebPage.payloadOf("WebPage-2")).toBeNil()
	WebPage1()
	ExpectFunction(WebPage.payloadOf("WebPage-1")).toBeNil()
end)