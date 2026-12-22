local Parent = script:FindFirstAncestor("Host").Parent
local CreateDialogRouteModule = require(Parent.Host.createDialogRoute)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
JestGlobalsModule.it("holds the payload for the entry until it is released", function()
	-- upvalues: CreateDialogRouteModule (copy), ExpectFunction (copy)
	local Wizard = CreateDialogRouteModule("Wizard")
	local Wizard1: () -> () = Wizard.attach("request")("Wizard-1")
	ExpectFunction(Wizard.route).toBe("Wizard")
	ExpectFunction(Wizard.payloadOf("Wizard-1")).toBe("request")
	ExpectFunction(Wizard.payloadOf("Wizard-2")).toBeNil()
	Wizard1()
	ExpectFunction(Wizard.payloadOf("Wizard-1")).toBeNil()
end)