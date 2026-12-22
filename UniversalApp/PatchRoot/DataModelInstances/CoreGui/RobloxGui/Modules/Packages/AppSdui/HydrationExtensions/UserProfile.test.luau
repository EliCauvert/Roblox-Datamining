local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local DataStatus = require(Parent.Data.DataStatus).DataStatus
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SduiDataBinderModule = require(Parent.SduiBuilder.SduiDataBinder)
local UserProfileModule = require(AppSdui.HydrationExtensions.UserProfile)
local HydrationSourcesModule = require(AppSdui.Generated.HydrationSources)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
ItFunction("asks again after a failed get-profiles request and reads the name", function()
	-- upvalues: Callback (copy), EncodeJsonModule (copy), ExpectFunction (copy), UserProfileModule (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref), EncodeJsonModule (upval)
		Count += 1
		
		return if Count == 1 then { ok = false, status = 500, body = "", headers = {} } else {
			ok = true,
			status = 200,
			body = EncodeJsonModule({
				profileDetails = {
					{
						userId = 7,
						names = { combinedName = "Seven", username = "seven" }
					}
				}
			}),
			headers = {}
		}
	end)
	ExpectFunction((UserProfileModule.resolveField({ "userProfile", "combinedName" }, "7", false))).toBeNil()
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
	CallbackResult.advance(3)
	ExpectFunction(Count).toBe(2)
	ExpectFunction((UserProfileModule.resolveField({ "userProfile", "combinedName" }, "7", false))).toBe("Seven")
	ExpectFunction((UserProfileModule.resolveField({ "userProfile", "username" }, "7", false))).toBe("seven")
end)
ItFunction("fetches the names of a profile a hydration wrote without them", function()
	-- upvalues: Callback (copy), EncodeJsonModule (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), UserProfileModule (copy), ExpectFunction (copy), DataStatus (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref), EncodeJsonModule (upval)
		Count += 1
		
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule({
				profileDetails = {
					{
						userId = 7,
						names = { combinedName = "Seven", username = "seven" }
					}
				}
			}),
			headers = {}
		}
	end)
	HydrationSourcesModule()
	SduiDataBinderModule.updateDataStores({ userProfile = { ["7"] = { isVerified = true } } })
	local _7, _72 = UserProfileModule.resolveField({ "userProfile", "combinedName" }, "7", false)
	ExpectFunction(_7).toBeNil()
	ExpectFunction(_72).toBe(DataStatus.NotReady)
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
	ExpectFunction((UserProfileModule.resolveField({ "userProfile", "combinedName" }, "7", false))).toBe("Seven")
	ExpectFunction((UserProfileModule.resolveField({ "userProfile", "isVerified" }, "7", false))).toBe(true)
end)
ItFunction("reads a profile the API omits as no name and Ready once the fetch completed", function()
	-- upvalues: Callback (copy), EncodeJsonModule (copy), UserProfileModule (copy), ExpectFunction (copy), DataStatus (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	CallbackResult.respond(function()
		-- upvalues: EncodeJsonModule (upval)
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule({ profileDetails = {} }),
			headers = {}
		}
	end)
	UserProfileModule.resolveField({ "userProfile", "combinedName" }, "9", false)
	CallbackResult.advance(0)
	local _9, _92 = UserProfileModule.resolveField({ "userProfile", "combinedName" }, "9", false)
	ExpectFunction(_9).toBeNil()
	ExpectFunction(_92).toBe(DataStatus.Ready)
end)
ItFunction("reads nothing for an id that is not a number and sends no request", function()
	-- upvalues: Callback (copy), ExpectFunction (copy), UserProfileModule (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref)
		Count += 1
		
		return { ok = false, status = 500, body = "", headers = {} }
	end)
	ExpectFunction((UserProfileModule.resolveField({ "userProfile", "combinedName" }, "abc", false))).toBeNil()
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(0)
end)
ItFunction("starts at most one get-profiles request per row for a page of 25 users and reads every name", function()
	-- upvalues: Callback (copy), EncodeJsonModule (copy), UserProfileModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref), EncodeJsonModule (upval)
		Count += 1
		local ProfileDetails = {}
		
		for i = 100, 124 do
			table.insert(ProfileDetails, {
				userId = i,
				names = { combinedName = `Name{i}`, username = `user{i}` }
			})
		end
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule({ profileDetails = ProfileDetails }),
			headers = {}
		}
	end)
	
	for i = 100, 124 do
		UserProfileModule.resolveField({ "userProfile", "combinedName" }, tostring(i), false)
		UserProfileModule.resolveField({ "userProfile", "username" }, tostring(i), false)
	end
	CallbackResult.advance(0)
	ExpectFunction(Count).toBeLessThanOrEqual(25)
	
	for i1 = 100, 124 do
		ExpectFunction((UserProfileModule.resolveField({ "userProfile", "combinedName" }, tostring(i1), false))).toBe(`Name{i1}`)
		ExpectFunction((UserProfileModule.resolveField({ "userProfile", "username" }, tostring(i1), false))).toBe(`user{i1}`)
	end
end)