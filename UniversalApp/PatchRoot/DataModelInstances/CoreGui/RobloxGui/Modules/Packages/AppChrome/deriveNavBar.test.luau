local Parent = script:FindFirstAncestor("AppChrome").Parent
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DeriveNavBarModule = require(script.Parent.deriveNavBar)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Registry = ShellTestStructureModule({
	bar = { "Home" },
	pages = {
		AppLayoutsModule.page("Gate", { chrome = { navBar = "hidden" } }),
		AppLayoutsModule.page("Plain", {})
	},
	transients = {
		AppLayoutsModule.transient("HidesBar", { dialog = {}, chrome = { navBar = "hidden" } }),
		AppLayoutsModule.transient("UsesPolicy", { sheet = {}, chrome = { navBar = "policy" } }),
		AppLayoutsModule.transient("NoIntent", { sheet = {} })
	}
}).registry

local function resolve(List, Name, Enabled)
	-- upvalues: DeriveNavBarModule (copy), Registry (copy)
	local Entries = {}
	
	for _, Name1 in List do
		table.insert(Entries, { name = Name1 })
	end
	return DeriveNavBarModule.resolveVisible({
		isLandscape = false,
		entries = Entries,
		registry = Registry,
		viewportSize = Vector2.new(390, 844),
		isUsuallyPresent = Enabled ~= false,
		transient = if Name then { name = Name } else nil
	})
end

DescribeFunction("deriveNavBar.resolveVisible with a transient", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), resolve (copy)
	ItFunction("hides the bar while the top transient declares navBar hidden", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home" }, "HidesBar")).toBe(false)
	end)
	ItFunction("outranks the pages below", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home", "Plain" }, "HidesBar")).toBe(false)
	end)
	ItFunction("restores the page rule once the transient is gone", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home" }, nil)).toBe(true)
	end)
	ItFunction("defers to the pages when the transient declares no navBar", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home", "Gate" }, "NoIntent")).toBe(false)
		ExpectFunction(resolve({ "Home", "Plain" }, "NoIntent")).toBe(true)
	end)
	ItFunction("takes the host policy for navBar policy", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ "Home" }, "UsesPolicy", false)).toBe(false)
		ExpectFunction(resolve({ "Home" }, "UsesPolicy", true)).toBe(true)
	end)
end)