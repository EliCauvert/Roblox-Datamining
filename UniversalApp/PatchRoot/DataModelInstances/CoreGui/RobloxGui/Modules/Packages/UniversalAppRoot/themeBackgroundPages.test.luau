local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PagesModule = require(Parent.Pages.Pages)
local config = {
	Home = true,
	Games = true,
	Settings = true,
	Build = true,
	Accessibility = true,
	Chat = true,
	ViewFriends = true,
	ConnectionsHub = true
}
DescribeFunction("theme background pages", function()
	-- upvalues: ItFunction (copy), PagesModule (copy), config (copy), ExpectFunction (copy)
	ItFunction("SHOULD declare the theme background on exactly the listed pages the app has", function()
		-- upvalues: PagesModule (upval), config (upval), ExpectFunction (upval)
		local t = {}
		local t1 = {}
		
		for i, value in PagesModule do
			local Route = value.route
			local Name = Route.name or i
			
			if Route.chrome ~= nil and Route.chrome.hasThemeBackground == true then
				t[Name] = true
			end
			if config[Name] then
				t1[Name] = true
			end
		end
		ExpectFunction(t).toEqual(t1)
		ExpectFunction(t.Home).toBe(true)
	end)
	ItFunction("SHOULD draw the Classic header art on the Home tab the app starts on, its HomeSubtabs container", function()
		-- upvalues: PagesModule (upval), ExpectFunction (upval)
		ExpectFunction(PagesModule.HomeSubtabs.route.header.hasThemeArt).toBe(true)
	end)
end)