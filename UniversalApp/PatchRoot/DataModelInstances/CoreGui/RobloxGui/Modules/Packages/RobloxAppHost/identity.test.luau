local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateTestRobloxAppHostModule = require(RobloxAppHost.createTestRobloxAppHost)
local DefineIdentityConformanceModule: (any, any, any) -> () = require(Parent.Dev.HostDev.defineIdentityConformance)
DescribeFunction("RobloxAppHost identity", function()
	-- upvalues: ItFunction (copy), CreateTestRobloxAppHostModule (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("is signedIn with a user id by default", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({})
		ExpectFunction(TestRobloxAppHostModule.identity.signInState(false)).toBe("signedIn")
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBeGreaterThan(0)
	end)
	ItFunction("carries a user id only while the passed sign-in state is signedIn", function()
		-- upvalues: SignalsModule (upval), CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		local Unknown, Unknown2 = SignalsModule.createSignal("unknown")
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ signInState = Unknown })
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBeNil()
		Unknown2("signedIn")
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBeGreaterThan(0)
		Unknown2("signedOut")
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBeNil()
	end)
end)
DefineIdentityConformanceModule({
	describe = function(p1, p2)
		-- upvalues: DescribeFunction (copy)
		DescribeFunction(p1, p2)
	end,
	it = function(p1, Callback)
		-- upvalues: ItFunction (copy)
		ItFunction(p1, function()
			-- upvalues: Callback (copy)
			Callback()
		end)
	end
}, "RobloxAppHost with a local player", function()
	-- upvalues: SignalsModule (copy), CreateTestRobloxAppHostModule (copy)
	local v1 = nil
	local Unknown, Unknown2 = SignalsModule.createSignal("unknown")
	
	return {
		identity = CreateTestRobloxAppHostModule({
			signInState = Unknown,
			localUserId = function()
				-- upvalues: v1 (ref)
				return v1
			end,
			localUser = function()
				-- upvalues: v1 (ref)
				return if v1 == nil then nil else {
					isVerified = false,
					hasRobloxSubscription = false,
					displayName = `Player{v1}`,
					username = `player{v1}`
				}
			end
		}).identity,
		feed = function(p1, p2)
			-- upvalues: v1 (ref), Unknown2 (copy)
			v1 = p1
			Unknown2(p2)
		end
	}
end)