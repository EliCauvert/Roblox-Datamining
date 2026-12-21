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
	ItFunction("owns its identity when no reader is passed: the writers move the readers, over a stub engine", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({})
		ExpectFunction((TestRobloxAppHostModule.identity.completeSignIn({
			method = "login",
			user = {
				userId = 6,
				username = "six",
				displayName = "Six",
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US"
			}
		}))).toBe("signedIn")
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBe(6)
		local LocalUserResult = TestRobloxAppHostModule.identity.localUser(false)
		ExpectFunction(LocalUserResult and LocalUserResult.displayName).toBe("Six")
		TestRobloxAppHostModule.identity.signOut()
		ExpectFunction(TestRobloxAppHostModule.identity.signInState(false)).toBe("signedOut")
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBeNil()
		ExpectFunction(TestRobloxAppHostModule.identity.takeLaunchSwitch()).toBe(false)
	end)
	ItFunction("refuses completeSignIn and keeps the readers when the engine's reads are passed in", function()
		-- upvalues: SignalsModule (upval), CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ signInState = SignalsModule.createSignal("signedIn") })
		local UserIdResult = TestRobloxAppHostModule.identity.userId(false)
		local CompleteSignInResult = TestRobloxAppHostModule.identity.completeSignIn({
			method = "login",
			user = {
				userId = 6,
				username = "six",
				displayName = "Six",
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US"
			}
		})
		TestRobloxAppHostModule.identity.signOut()
		ExpectFunction(CompleteSignInResult).toBe("refused")
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBe(UserIdResult)
		ExpectFunction(TestRobloxAppHostModule.identity.signInState(false)).toBe("signedIn")
	end)
	ItFunction("sends the refusal to the host's log sink as a Warning", function()
		-- upvalues: SignalsModule (upval), CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({ signInState = SignalsModule.createSignal("signedIn") })
		local List = {}
		
		function TestRobloxAppHostModule.log(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end
		
		TestRobloxAppHostModule.identity.completeSignIn({
			method = "login",
			user = {
				userId = 6,
				username = "six",
				displayName = "Six",
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US"
			}
		})
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1].level).toBe("Warning")
		ExpectFunction(List[1].message).toContain("does nothing")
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
		writable = false,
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
}, "RobloxAppHost owning its identity", function()
	-- upvalues: CreateTestRobloxAppHostModule (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({})
	
	return {
		writable = true,
		identity = TestRobloxAppHostModule.identity,
		states = { "signedIn", "signedOut" },
		feed = function(UserId, p1)
			-- upvalues: TestRobloxAppHostModule (copy)
			if p1 == "signedIn" and UserId ~= nil then
				TestRobloxAppHostModule.identity.completeSignIn({
					method = "login",
					user = {
						membershipType = 0,
						isUnder13 = false,
						isVerified = false,
						hasRobloxSubscription = false,
						countryCode = "US",
						userId = UserId,
						username = `player{UserId}`,
						displayName = `Player{UserId}`
					}
				})
				
				return
			else
				TestRobloxAppHostModule.identity.signOut()
			end
		end
	}
end)