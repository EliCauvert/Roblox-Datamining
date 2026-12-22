local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BindBeforePageBuildModule = require(Parent.SduiPage.bindBeforePageBuild)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Frozen = table.freeze({
	name = "Charts",
	sduiPage = table.freeze({ surfaceKey = "Charts" })
})
DescribeFunction("bindBeforePageBuild", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), BindBeforePageBuildModule (copy), Frozen (copy)
	ItFunction("SHOULD be nil for a page without the extension", function()
		-- upvalues: ExpectFunction (upval), BindBeforePageBuildModule (upval), Frozen (upval)
		ExpectFunction(BindBeforePageBuildModule(Frozen, nil, {})).toBeNil()
		ExpectFunction(BindBeforePageBuildModule(Frozen, {}, {})).toBeNil()
	end)
	ItFunction("SHOULD be nil for a Template API page with its own data request (that request runs the extension)", function()
		-- upvalues: ExpectFunction (upval), BindBeforePageBuildModule (upval)
		ExpectFunction(BindBeforePageBuildModule({
			name = "Profile",
			sduiPage = {
				surfaceKey = "Profile",
				dataRequest = { name = "ProfileData" }
			}
		}, { beforePageBuild = function() end }, {})).toBeNil()
	end)
	ItFunction("SHOULD run the extension with the response and the route parameters", function()
		-- upvalues: BindBeforePageBuildModule (upval), Frozen (upval), ExpectFunction (upval)
		local List = {}
		local BindBeforePageBuildModuleResult: (any, any) -> () = BindBeforePageBuildModule(Frozen, {
			beforePageBuild = function(Response, RouteParameters, IsStoredCopy)
				-- upvalues: List (copy)
				table.insert(List, {
					response = Response,
					routeParameters = RouteParameters,
					isStoredCopy = IsStoredCopy
				})
			end
		}, { universeId = "7" })
		local config = { sdui = "tree" }
		BindBeforePageBuildModuleResult(config, false)
		BindBeforePageBuildModuleResult(config, true)
		ExpectFunction(List).toEqual({
			{
				isStoredCopy = false,
				response = { sdui = "tree" },
				routeParameters = { universeId = "7" }
			},
			{
				isStoredCopy = true,
				response = { sdui = "tree" },
				routeParameters = { universeId = "7" }
			}
		})
	end)
	ItFunction("SHOULD run nothing for a streamed frame or the finalize marker", function()
		-- upvalues: BindBeforePageBuildModule (upval), Frozen (upval), ExpectFunction (upval)
		local Count = 0
		local BindBeforePageBuildModuleResult: (any, any) -> () = BindBeforePageBuildModule(Frozen, {
			beforePageBuild = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		}, {})
		BindBeforePageBuildModuleResult({ streamFrame = { part = 1 }, stream = {} }, false)
		BindBeforePageBuildModuleResult({}, false)
		ExpectFunction(Count).toBe(0)
	end)
end)