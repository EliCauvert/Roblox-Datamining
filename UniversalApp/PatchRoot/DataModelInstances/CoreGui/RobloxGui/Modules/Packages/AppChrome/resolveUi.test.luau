local JestGlobalsModule = require(script:FindFirstAncestor("AppChrome").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(script.Parent.affixedElements, function()
	-- upvalues: Jest (copy)
	local RequireActualResult = Jest.requireActual(script.Parent.affixedElements)
	
	return {
		order = RequireActualResult.order,
		byPosition = RequireActualResult.byPosition,
		rows = {
			navigationRail = RequireActualResult.rows.navigationRail,
			navigationBar = RequireActualResult.rows.navigationBar,
			screenTop = RequireActualResult.rows.screenTop,
			headerBar = RequireActualResult.rows.headerBar,
			headerBelowRow = RequireActualResult.rows.headerBelowRow,
			subtab = RequireActualResult.rows.subtab,
			screenBottom = { region = "content", kind = "persistent" }
		}
	}
end)
local ResolveUiModule = require(script.Parent.resolveUi)

local function _(p1, Id)
	for _, value in p1.affixed do
		if value.id == Id then
			return value
		end
	end
	error(`no element {Id}`)
end

DescribeFunction("resolveUi", function()
	-- upvalues: ItFunction (copy), ResolveUiModule (copy), ExpectFunction (copy)
	ItFunction("keeps a persistent element expressed while a conditional one adapts (SPA-029)", function()
		-- upvalues: ResolveUiModule (upval), ExpectFunction (upval)
		local ResolveUiModuleResult = ResolveUiModule({
			variant = "default",
			isNavigationShown = false,
			placement = "bottom",
			isHeaderBarShown = false,
			isContainer = false,
			hasScreenTop = true,
			hasHeaderBelowRow = false,
			hasSubtab = false,
			isScreenBottomShown = false,
			isScreenTopHiddenByRequest = true
		})
		local value1 = nil
		
		for _, value in ResolveUiModuleResult.affixed do
			if value.id == "screenBottom" then
				value1 = value
				ExpectFunction(value1.expressed).toBe(true)
				local value3 = nil
				
				for _, value2 in ResolveUiModuleResult.affixed do
					if value2.id == "screenTop" then
						value3 = value2
						ExpectFunction(value3.expressed).toBe(false)
						
						return
					end
				end
				error("no element screenTop")
				value3 = nil
			end
		end
		error("no element screenBottom")
		value1 = nil
	end)
end)