local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateAppStorageIdentityEngineModule = require(RobloxAppHost.createAppStorageIdentityEngine)
local CreateStubIdentityEngineModule = require(RobloxAppHost.createStubIdentityEngine)
local CreateTestRobloxAppHostModule = require(RobloxAppHost.createTestRobloxAppHost)
local DefineIdentityConformanceModule: (any, any, any) -> () = require(Parent.Dev.HostDev.defineIdentityConformance)

local function recordingEngine(List, p1)
	-- upvalues: CreateStubIdentityEngineModule (copy)
	local StubIdentityEngineModule = CreateStubIdentityEngineModule(function() end)
	
	return {
		setLocalPlayer = function(p2)
			-- upvalues: p1 (copy), List (copy)
			if p1 then
				error("SetLocalPlayerInfo not permitted")
			end
			table.insert(List, `player {if p2 then p2.userId else "nil"}`)
		end,
		writeCachedUser = StubIdentityEngineModule.writeCachedUser,
		writeAccountBlob = StubIdentityEngineModule.writeAccountBlob,
		writeSwitchStatus = StubIdentityEngineModule.writeSwitchStatus,
		initializeUserLayers = function(p3)
			-- upvalues: List (copy)
			table.insert(List, `layers {p3}`)
		end,
		clearUserLayers = StubIdentityEngineModule.clearUserLayers,
		flush = StubIdentityEngineModule.flush,
		notify = function(p3, _, _)
			-- upvalues: List (copy)
			table.insert(List, `notify {p3}`)
		end,
		hasSavedAccounts = StubIdentityEngineModule.hasSavedAccounts,
		takeSwitch = StubIdentityEngineModule.takeSwitch,
		writeSwitchStartupQueryParameters = StubIdentityEngineModule.writeSwitchStartupQueryParameters,
		canRelaunch = StubIdentityEngineModule.canRelaunch,
		log = StubIdentityEngineModule.log
	}
end

local User = {
	userId = 5,
	username = "five",
	displayName = "Five",
	membershipType = 0,
	isUnder13 = false,
	isVerified = false,
	hasRobloxSubscription = false,
	countryCode = "US"
}
DescribeFunction("RobloxAppHost identity", function()
	-- upvalues: ItFunction (copy), CreateTestRobloxAppHostModule (copy), recordingEngine (copy), User (copy), ExpectFunction (copy), SignalsModule (copy), CreateAppStorageIdentityEngineModule (copy)
	ItFunction("sets the engine's local player and the user layers for the launch user, and notifies nothing", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), recordingEngine (upval), User (upval), ExpectFunction (upval)
		local t = {}
		ExpectFunction(CreateTestRobloxAppHostModule({
			identityEngine = recordingEngine(t),
			launchUser = function()
				-- upvalues: User (upval)
				return User
			end
		}).identity.userId(false)).toBe(5)
		ExpectFunction(t).toEqual({ "player 5", "layers 5" })
	end)
	ItFunction("is signed out, and touches the engine not at all, when the launch reads no user", function()
		-- upvalues: CreateTestRobloxAppHostModule (upval), recordingEngine (upval), ExpectFunction (upval)
		local t = {}
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			identityEngine = recordingEngine(t),
			launchUser = function()
				return nil
			end
		})
		ExpectFunction(TestRobloxAppHostModule.identity.signInState(false)).toBe("signedOut")
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBeNil()
		ExpectFunction(t).toEqual({})
	end)
	ItFunction("starts signed out, and logs, when a launch step throws: the app still starts", function()
		-- upvalues: recordingEngine (upval), CreateTestRobloxAppHostModule (upval), ExpectFunction (upval), User (upval)
		local t = {}
		ExpectFunction(CreateTestRobloxAppHostModule({
			identityEngine = recordingEngine(t),
			launchUser = function()
				error("AppStorage read failed")
			end
		}).identity.signInState(false)).toBe("signedOut")
		ExpectFunction(CreateTestRobloxAppHostModule({
			identityEngine = recordingEngine(t, true),
			launchUser = function()
				-- upvalues: User (upval)
				return User
			end
		}).identity.userId(false)).toBe(5)
		ExpectFunction(t).toEqual({ "layers 5" })
	end)
	ItFunction("lets a passed signInState win over the engine: the readers are the engine's and the writers refuse", function()
		-- upvalues: SignalsModule (upval), CreateTestRobloxAppHostModule (upval), recordingEngine (upval), User (upval), ExpectFunction (upval)
		local t = {}
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			signInState = SignalsModule.createSignal("unknown"),
			identityEngine = recordingEngine(t),
			launchUser = function()
				-- upvalues: User (upval)
				return User
			end
		})
		ExpectFunction(TestRobloxAppHostModule.identity.signInState(false)).toBe("unknown")
		ExpectFunction(TestRobloxAppHostModule.identity.completeSignIn({ method = "login", user = User })).toBe("refused")
		ExpectFunction(t).toEqual({})
	end)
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
	ItFunction("owns its identity over the engine it is passed, starting as the launch user, and the writers call that engine", function()
		-- upvalues: CreateAppStorageIdentityEngineModule (upval), CreateTestRobloxAppHostModule (upval), ExpectFunction (upval)
		local List = {}
		local config = {
			userId = 5,
			username = "five",
			displayName = "Five",
			membershipType = 0,
			isUnder13 = false,
			isVerified = false,
			hasRobloxSubscription = false,
			countryCode = "US"
		}
		local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
			identityEngine = CreateAppStorageIdentityEngineModule({
				FFlagLuaEnableDidSwitchAccount = true,
				FFlagLuaEnableLoginAndSignupDifferentiatedStatusValues = true,
				FFlagEnableLuaAccountSwitchRelease2 = false
			}, function() end, {
				players = {
					SetLocalPlayerInfo = function(_, p2)
						-- upvalues: List (copy)
						table.insert(List, `player {p2}`)
					end
				},
				appStorage = {
					GetItem = function()
						return nil
					end,
					SetItem = function(_, p2)
						-- upvalues: List (copy)
						table.insert(List, `set {p2}`)
					end,
					Flush = function()
						-- upvalues: List (copy)
						table.insert(List, "flush")
					end
				},
				guiService = {
					BroadcastNotification = function(_, _, p2)
						-- upvalues: List (copy)
						table.insert(List, `notify {p2}`)
					end,
					GetNotificationTypeList = function()
						return {
							DID_LOG_IN = 28,
							DID_LOG_OUT = 24,
							DID_SWITCH_ACCOUNT = 42
						}
					end
				},
				ixp = {
					InitializeUserLayers = function(_, p2)
						-- upvalues: List (copy)
						table.insert(List, `layers {p2}`)
					end,
					ClearUserLayers = function()
						-- upvalues: List (copy)
						table.insert(List, "layers cleared")
					end
				},
				jsonEncode = function(): string
					return "{}"
				end,
				jsonDecode = function()
					return {}
				end,
				hasEngineFeature = function(): boolean
					return false
				end,
				isStudio = function(): boolean
					return false
				end
			}),
			launchUser = function()
				-- upvalues: config (copy)
				return config
			end
		})
		ExpectFunction(TestRobloxAppHostModule.identity.userId(false)).toBe(5)
		TestRobloxAppHostModule.identity.signOut()
		ExpectFunction(TestRobloxAppHostModule.identity.signInState(false)).toBe("signedOut")
		ExpectFunction(table.find(List, "player -1")).never.toBeNil()
		ExpectFunction(table.find(List, "layers cleared")).never.toBeNil()
		ExpectFunction(List[#List]).toBe("notify 24")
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
		
		function TestRobloxAppHostModule.log(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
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
	describe = function(p2, p3)
		-- upvalues: DescribeFunction (copy)
		DescribeFunction(p2, p3)
	end,
	it = function(p2, Callback)
		-- upvalues: ItFunction (copy)
		ItFunction(p2, function()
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
		feed = function(p2, p3)
			-- upvalues: v1 (ref), Unknown2 (copy)
			v1 = p2
			Unknown2(p3)
		end
	}
end)
DefineIdentityConformanceModule({
	describe = function(p2, p3)
		-- upvalues: DescribeFunction (copy)
		DescribeFunction(p2, p3)
	end,
	it = function(p2, Callback)
		-- upvalues: ItFunction (copy)
		ItFunction(p2, function()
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
		feed = function(UserId, p2)
			-- upvalues: TestRobloxAppHostModule (copy)
			if p2 == "signedIn" and UserId ~= nil then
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