local Users = script:FindFirstAncestor("Users")
local Parent = Users.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local TryJsonDecodeFunction = require(Parent.HttpClient.codecs).tryJsonDecode
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local UserProfilesDataStoreModule = require(Users.Generated.DataStores.UserProfilesDataStore)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
ItFunction("fetches 25 ids per request and reads an empty name as absent", function()
	-- upvalues: Callback (copy), TryJsonDecodeFunction (copy), EncodeJsonModule (copy), UserProfilesDataStoreModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	CallbackResult.respond(function(p1)
		-- upvalues: TryJsonDecodeFunction (upval), List (copy), EncodeJsonModule (upval)
		local TryJsonDecodeResult = TryJsonDecodeFunction(p1.body)
		table.insert(List, TryJsonDecodeResult.userIds)
		local ProfileDetails = {}
		
		for _, userId in TryJsonDecodeResult.userIds do
			table.insert(ProfileDetails, {
				userId = tonumber(userId),
				names = {
					combinedName = if userId == "2" then "" else `Name {userId}`,
					username = `user{userId}`
				}
			})
		end
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule({ profileDetails = ProfileDetails }),
			headers = {}
		}
	end)
	local List1 = {}
	
	for i = 1, 30 do
		table.insert(List1, (tostring(i)))
	end
	local GetResult = UserProfilesDataStoreModule.get()
	ExpectFunction(GetResult.getNamesByUserIds(List1, false)).toEqual({})
	CallbackResult.advance(0)
	ExpectFunction(#List).toBe(2)
	ExpectFunction(#List[1] + #List[2]).toBe(30)
	ExpectFunction((math.max(#List[1], #List[2]))).toBe(25)
	local NamesByUserIds = GetResult.getNamesByUserIds(List1, false)
	ExpectFunction(NamesByUserIds["1"]).toEqual({ combinedName = "Name 1", username = "user1" })
	ExpectFunction(NamesByUserIds["2"].combinedName).toBe(nil)
end)
ItFunction("asks for names and badges in one request, at priority 0 with the profile timeout", function()
	-- upvalues: Callback (copy), TryJsonDecodeFunction (copy), EncodeJsonModule (copy), UserProfilesDataStoreModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	CallbackResult.respond(function(p2)
		-- upvalues: TryJsonDecodeFunction (upval), List (copy), EncodeJsonModule (upval)
		table.insert(List, {
			fields = TryJsonDecodeFunction(p2.body).fields,
			priority = p2.priority,
			timeoutMs = p2.timeoutMs
		})
		
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule({
				profileDetails = {
					{
						userId = 7,
						isVerified = true,
						hasRobloxSubscription = false,
						names = { combinedName = "Seven", username = "seven" }
					}
				}
			}),
			headers = {}
		}
	end)
	local GetResult = UserProfilesDataStoreModule.get()
	GetResult.getNamesByUserIds({ "7" }, false)
	CallbackResult.advance(0)
	ExpectFunction(#List).toBe(1)
	ExpectFunction(List[1].priority).toBe(0)
	ExpectFunction(List[1].timeoutMs).toBe(1500)
	ExpectFunction(table.find(List[1].fields, "isVerified")).never.toBe(nil)
	ExpectFunction(table.find(List[1].fields, "hasRobloxSubscription")).never.toBe(nil)
	local DataResult = GetResult.get("7").data(false)
	ExpectFunction(DataResult.isVerified).toBe(true)
	ExpectFunction(DataResult.hasRobloxSubscription).toBe(false)
end)
ItFunction("sends no user id that is not a number", function()
	-- upvalues: Callback (copy), TryJsonDecodeFunction (copy), EncodeJsonModule (copy), UserProfilesDataStoreModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local List = {}
	CallbackResult.respond(function(p2)
		-- upvalues: List (copy), TryJsonDecodeFunction (upval), EncodeJsonModule (upval)
		table.insert(List, TryJsonDecodeFunction(p2.body))
		
		return {
			ok = true,
			status = 200,
			body = EncodeJsonModule({ profileDetails = {} }),
			headers = {}
		}
	end)
	UserProfilesDataStoreModule.get().getAndFetch("not-a-number")
	CallbackResult.advance(0)
	ExpectFunction(#List).toBe(1)
	ExpectFunction(List[1].userIds).toEqual({})
end)
ItFunction("waits out the retry backoff only while the app is in front", function()
	-- upvalues: Callback (copy), UserProfilesDataStoreModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref)
		Count += 1
		
		return { ok = false, status = 500, body = "", headers = {} }
	end)
	UserProfilesDataStoreModule.get().getNamesByUserIds({ "1" }, false)
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
	CallbackResult.hide()
	CallbackResult.advance(100)
	ExpectFunction(Count).toBe(1)
	CallbackResult.show()
	CallbackResult.advance(3)
	ExpectFunction(Count).toBe(2)
end)
ItFunction("retries a failed fetch after a garbage collection while the fetch was in flight", function()
	-- upvalues: Callback (copy), UserProfilesDataStoreModule (copy), GcProbeModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.set.userId(1)
	local Count = 0
	CallbackResult.respond(function()
		-- upvalues: Count (ref)
		Count += 1
		
		return { ok = false, status = 500, body = "", headers = {} }
	end)
	local HoldResult: () -> () = CallbackResult.hold()
	UserProfilesDataStoreModule.get().getNamesByUserIds({ "1" }, false)
	CallbackResult.advance(0)
	GcProbeModule.collect()
	HoldResult()
	CallbackResult.advance(0)
	ExpectFunction(Count).toBe(1)
	CallbackResult.advance(3)
	ExpectFunction(Count).toBe(2)
end)