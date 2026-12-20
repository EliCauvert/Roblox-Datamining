local JestGlobalsModule = require(script:FindFirstAncestor("AppShell").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(script.Parent.AppLayouts)
local config = { onActivated = true, onDeactivated = true, navBar = true }

local function walk(Options, p1, p2)
	-- upvalues: walk (copy)
	if not table.isfrozen(Options) then
		table.insert(p2.unfrozen, p1)
	end
	for i, option in Options do
		if type(option) == "table" then
			walk(option, `{p1}.{i}`, p2)
		elseif type(option) == "function" then
			table.insert(p2.callbacks, (tostring(i)))
		end
	end
end

DescribeFunction("AppLayouts route options", function()
	-- upvalues: ItFunction (copy), AppLayoutsModule (copy), walk (copy), ExpectFunction (copy), config (copy)
	ItFunction("are frozen to their depth and hold only the allowed callbacks (SPA-012)", function()
		-- upvalues: AppLayoutsModule (upval), walk (upval), ExpectFunction (upval), config (upval)
		local RootResult = AppLayoutsModule.root({
			pages = {
				AppLayoutsModule.page("Home", {
					header = { titleKey = "Home.Title", actions = { { id = "search" } } },
					chrome = {
						navBar = function(): string
							return "visible"
						end
					},
					onActivated = function() end
				}),
				AppLayoutsModule.page("Detail", { header = { titleKey = "Detail.Title" } })
			},
			transients = { AppLayoutsModule.transient("Menu", { sheet = {} }) }
		})
		
		for _, value in { "Home", "Detail", "Menu" } do
			local config1 = { unfrozen = {}, callbacks = {} }
			walk((if value == "Menu" then RootResult.getTransient(value, "sheet") else RootResult.get(value)).options, value, config1)
			ExpectFunction(config1.unfrozen).toEqual({})
			
			for _, callback in config1.callbacks do
				ExpectFunction(config[callback]).toBe(true)
			end
		end
	end)
end)