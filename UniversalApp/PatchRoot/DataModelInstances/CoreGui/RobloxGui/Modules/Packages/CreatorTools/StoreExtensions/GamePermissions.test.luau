local CreatorTools = script:FindFirstAncestor("CreatorTools")
local Parent = CreatorTools.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GamePermissionsDataStoreModule = require(CreatorTools.Generated.DataStores.GamePermissionsDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("GamePermissions fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), GamePermissionsDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("reads omitted permissions as false", function()
		-- upvalues: Callback (upval), GamePermissionsDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1.url)
			
			return {
				ok = true,
				status = 200,
				body = "{\"permissions\":{\"canEdit\":true}}",
				headers = {}
			}
		end)
		local AndFetch = GamePermissionsDataStoreModule.get().getAndFetch(42)
		CallbackResult.advance(0)
		ExpectFunction(List).toEqual({
			"https://groups.roblox.com/v2/universes/42/permissions/resolved"
		})
		local DataResult = AndFetch.data(false)
		ExpectFunction(DataResult.canEdit).toBe(true)
		ExpectFunction(DataResult.canPublish).toBe(false)
	end)
	ItFunction("fails a response without permissions", function()
		-- upvalues: Callback (upval), GamePermissionsDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function(_)
			return { ok = true, status = 200, body = "{}", headers = {} }
		end)
		local AndFetch = GamePermissionsDataStoreModule.get().getAndFetch(42)
		CallbackResult.advance(0)
		ExpectFunction(AndFetch.status(false)).toBe("Failed")
	end)
end)