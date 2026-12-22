local Parent = script:FindFirstAncestor("HttpClient").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BuildRequestModule = require(script.Parent.buildRequest)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local config = {
	name = "ListTemplates",
	method = "GET",
	origin = "origin",
	path = "/template-management-service-api/v1beta1/template-management-service/templates",
	shouldSendAnalytics = false,
	query = {
		pageSize = { kind = "literal", value = 100 },
		pageToken = { kind = "field", field = "pageToken" }
	}
}
DescribeFunction("request origin", function()
	-- upvalues: ItFunction (copy), Callback (copy), BuildRequestModule (copy), config (copy), ExpectFunction (copy)
	ItFunction("SHOULD send to the origin the request field holds, for each environment", function()
		-- upvalues: Callback (upval), BuildRequestModule (upval), config (upval), ExpectFunction (upval)
		Callback()
		
		for _, Origin in {
			"https://apis.simulprod.com",
			"https://snc2-apis.sitetest1.simulpong.com",
			"https://apis.sitetest3.simulpong.com"
		} do
			ExpectFunction(BuildRequestModule.buildFetchOptions(config, { pageToken = "t2", origin = Origin }).url).toBe(`{Origin}/template-management-service-api/v1beta1/template-management-service/templates?pageSize=100&pageToken=t2`)
		end
	end)
	ItFunction("SHOULD refuse a field that is not an origin", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuildRequestModule (upval), config (upval)
		Callback()
		
		for _, Origin in {
			"apis.simulprod.com",
			"https://apis.simulprod.com/",
			"http://apis.simulprod.com"
		} do
			ExpectFunction(function()
				-- upvalues: BuildRequestModule (upval), config (upval), Origin (copy)
				BuildRequestModule.buildFetchOptions(config, { origin = Origin })
			end).toThrow("must be an origin")
		end
	end)
	ItFunction("SHOULD accept an origin with a port", function()
		-- upvalues: Callback (upval), BuildRequestModule (upval), config (upval), ExpectFunction (upval)
		Callback()
		ExpectFunction(BuildRequestModule.buildFetchOptions(config, { origin = "https://apis.sitetest3.simulpong.com:8443" }).url).toBe("https://apis.sitetest3.simulpong.com:8443/template-management-service-api/v1beta1/template-management-service/templates?pageSize=100")
	end)
	ItFunction("SHOULD refuse a definition that declares both a base and an origin", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuildRequestModule (upval)
		Callback()
		local config = {
			name = "Both",
			method = "GET",
			base = "apis",
			origin = "origin",
			path = "/x",
			shouldSendAnalytics = false
		}
		ExpectFunction(function()
			-- upvalues: BuildRequestModule (upval), config (copy)
			BuildRequestModule.buildFetchOptions(config, { origin = "https://apis.simulprod.com" })
		end).toThrow("declares both base and origin")
	end)
end)