local Host = script:FindFirstAncestor("Host")
local Parent = Host.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateHostIdentityModule = require(Host.createHostIdentity)

local function _(UserId)
	return {
		membershipType = 0,
		isUnder13 = false,
		isVerified = false,
		hasRobloxSubscription = false,
		countryCode = "US",
		userId = UserId,
		username = `user{UserId}`,
		displayName = `User {UserId}`
	}
end

local function recordingEngine(p1, p2)
	local List = {}
	local List1 = {}
	local v1 = p2
	
	local function _(p3)
		-- upvalues: List (copy)
		table.insert(List, p3)
	end
	
	return {
		setLocalPlayer = function(p3)
			-- upvalues: List (copy)
			table.insert(List, `setLocalPlayer {if p3 then p3.userId else -1}`)
		end,
		writeCachedUser = function(p4)
			-- upvalues: List (copy)
			table.insert(List, `writeCachedUser {if p4 then p4.userId else "nil"}`)
		end,
		writeAccountBlob = function(p5)
			-- upvalues: v1 (ref), List (copy)
			v1 = p5
			table.insert(List, `writeAccountBlob {p5}`)
		end,
		writeSwitchStatus = function(p5)
			-- upvalues: List (copy)
			table.insert(List, `writeSwitchStatus {p5}`)
		end,
		initializeUserLayers = function(p5)
			-- upvalues: List (copy)
			table.insert(List, `initializeUserLayers {p5}`)
		end,
		clearUserLayers = function()
			-- upvalues: List (copy)
			table.insert(List, "clearUserLayers")
		end,
		flush = function()
			-- upvalues: List (copy)
			table.insert(List, "flush")
		end,
		notify = function(p5, p6, p7)
			-- upvalues: List (copy), List1 (copy)
			table.insert(List, `notify {p5}`)
			table.insert(List1, `{p5} {if p6 then p6.userId else "nil"} {p7}`)
		end,
		hasSavedAccounts = function(): boolean
			-- upvalues: v1 (ref)
			return v1 ~= nil and v1 ~= ""
		end,
		takeSwitch = function(): boolean
			-- upvalues: List (copy)
			table.insert(List, "takeSwitch")
			
			return true
		end,
		writeSwitchStartupQueryParameters = function(p8)
			-- upvalues: List (copy)
			table.insert(List, `writeSwitchStartupQueryParameters {p8.placeId}`)
		end,
		canRelaunch = function()
			-- upvalues: p1 (copy)
			return p1
		end,
		log = function(p8)
			-- upvalues: List (copy)
			table.insert(List, `log {p8}`)
		end
	}, List, List1
end

local function withFacts(CachedUser, CachedUser1)
	return {
		userId = CachedUser.userId,
		username = CachedUser.username,
		displayName = CachedUser.displayName,
		membershipType = CachedUser.membershipType,
		isUnder13 = if CachedUser1.isUnder13 == nil then CachedUser.isUnder13 else CachedUser1.isUnder13,
		isVerified = if CachedUser1.isVerified == nil then CachedUser.isVerified else CachedUser1.isVerified,
		hasRobloxSubscription = CachedUser.hasRobloxSubscription,
		countryCode = CachedUser.countryCode
	}
end

local function changedFacts(UserId)
	local config = {
		membershipType = 0,
		isUnder13 = false,
		isVerified = false,
		hasRobloxSubscription = false,
		countryCode = "US",
		userId = UserId,
		username = `user{UserId}`,
		displayName = `User {UserId}`
	}
	
	return {
		displayName = "Renamed",
		userId = UserId,
		username = config.username,
		membershipType = config.membershipType,
		isUnder13 = config.isUnder13,
		isVerified = config.isVerified,
		hasRobloxSubscription = config.hasRobloxSubscription,
		countryCode = config.countryCode
	}
end

DescribeFunction("createHostIdentity", function()
	-- upvalues: ItFunction (copy), recordingEngine (copy), CreateHostIdentityModule (copy), SignalsModule (copy), ExpectFunction (copy), withFacts (copy), changedFacts (copy)
	ItFunction("signs in, switches with a relaunch and signs out in the legacy app's order, identity moving in one write", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "signedOut", cachedUser = nil })
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p5)
			-- upvalues: HostIdentityModule (copy), List (copy)
			local LocalUserResult = HostIdentityModule.localUser(p5)
			table.insert(List, `{HostIdentityModule.signInState(p5)} {HostIdentityModule.userId(p5)} {if LocalUserResult then LocalUserResult.username else "nil"}`)
		end)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			accountBlob = "blob1",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("signedIn")
		ExpectFunction(RecordingEngineResult2).toEqual({
			"writeAccountBlob blob1", "setLocalPlayer 1", "writeCachedUser 1",
			"initializeUserLayers 1", "flush", "notify didLogIn"
		})
		table.clear(RecordingEngineResult2)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "signUp",
			accountBlob = "blob2",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("switching")
		ExpectFunction(RecordingEngineResult2).toEqual({
			"writeCachedUser nil", "clearUserLayers", "writeAccountBlob blob2",
			"writeSwitchStatus signUp", "flush", "notify didSwitchAccount"
		})
		ExpectFunction(HostIdentityModule.userId(false)).toBeNil()
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 3,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{3}`,
				displayName = `User {3}`
			}
		})).toBe("refused")
		table.clear(RecordingEngineResult2)
		HostIdentityModule.signOut()
		ExpectFunction(RecordingEngineResult2).toEqual({})
		ExpectFunction(List).toEqual({
			"signedOut nil nil",
			"signedIn 1 user1",
			"unknown nil nil"
		})
		Effect()
	end)
	ItFunction("completes a switch in place where the relaunch is off, writing identity twice, then signs out", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(false)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p5)
			-- upvalues: List (copy), HostIdentityModule (copy)
			table.insert(List, `{HostIdentityModule.signInState(p5)} {HostIdentityModule.userId(p5)}`)
		end)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("signedIn")
		ExpectFunction(List).toEqual({ "signedIn 1", "unknown nil", "signedIn 2" })
		ExpectFunction(RecordingEngineResult2).toEqual({
			"writeCachedUser nil", "clearUserLayers", "setLocalPlayer 2",
			"writeCachedUser 2", "initializeUserLayers 2", "flush", "notify didLogIn"
		})
		table.clear(RecordingEngineResult2)
		HostIdentityModule.signOut()
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(RecordingEngineResult2).toEqual({
			"setLocalPlayer -1",
			"writeCachedUser nil",
			"clearUserLayers",
			"flush",
			"notify didLogOut"
		})
		Effect()
	end)
	ItFunction("confirms the same user with one didLogIn, storing a new blob, and rewrites an isVerified change in place", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval), withFacts (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("unchanged")
		ExpectFunction(RecordingEngineResult2).toEqual({ "notify didLogIn" })
		table.clear(RecordingEngineResult2)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			accountBlob = "blob",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("unchanged")
		ExpectFunction(RecordingEngineResult2).toEqual({ "writeAccountBlob blob", "flush", "notify didLogIn" })
		table.clear(RecordingEngineResult2)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			user = withFacts({
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}, { isVerified = true })
		})).toBe("updated")
		ExpectFunction(HostIdentityModule.localUser(false)).toEqual(ExpectFunction.objectContaining({ isVerified = true }))
		ExpectFunction(RecordingEngineResult2).toEqual({
			"setLocalPlayer 1",
			"writeCachedUser 1",
			"flush",
			"notify didLogIn"
		})
	end)
	ItFunction("resets the app when the same user's account facts change, at startup and while signed in", function()
		-- upvalues: withFacts (upval), recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval), changedFacts (upval)
		local list = {
			"writeCachedUser nil", "clearUserLayers", "setLocalPlayer 1",
			"writeCachedUser 1", "initializeUserLayers 1", "flush", "notify didLogIn"
		}
		local WithFactsResult = withFacts({
			userId = 1,
			membershipType = 0,
			isUnder13 = false,
			isVerified = false,
			hasRobloxSubscription = false,
			countryCode = "US",
			username = `user{1}`,
			displayName = `User {1}`
		}, { isUnder13 = true })
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "unknown",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({ method = "startup", user = WithFactsResult })).toBe("signedIn")
		ExpectFunction(RecordingEngineResult2).toEqual(list)
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedIn")
		table.clear(RecordingEngineResult2)
		ExpectFunction(HostIdentityModule.completeSignIn({ method = "startup", user = changedFacts(1) })).toBe("updated")
		ExpectFunction(RecordingEngineResult2).toEqual(list)
		ExpectFunction(HostIdentityModule.localUser(false)).toEqual(ExpectFunction.objectContaining({ displayName = "Renamed" }))
	end)
	ItFunction("never switches a startup confirmation: another user than the cached one is a reset and a sign-in", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("signedIn")
		ExpectFunction(HostIdentityModule.userId(false)).toBe(2)
		ExpectFunction(RecordingEngineResult2[1]).toBe("writeCachedUser nil")
	end)
	ItFunction("switches when the same user signs in again while signed in", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		ExpectFunction(CreateHostIdentityModule(recordingEngine(true), {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		}).completeSignIn({
			method = "login",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("switching")
	end)
	ItFunction("switches a multi-page sign-up only for a different user: the same user completing it is a confirmation", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "multiPageSignUp",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("unchanged")
		ExpectFunction(HostIdentityModule.userId(false)).toBe(1)
		
		for _, value in RecordingEngineResult2 do
			ExpectFunction(value).never.toBe("writeSwitchStatus multiPageSignUp")
		end
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "multiPageSignUp",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("switching")
	end)
	ItFunction("switches a single-page sign-up for any signed-in user, the same user included", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		ExpectFunction(CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		}).completeSignIn({
			method = "signUp",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("switching")
		ExpectFunction(table.find(RecordingEngineResult2, "writeSwitchStatus signUp")).never.toBeNil()
	end)
	ItFunction("hands the relaunched run its saved switch once, through the engine's read-and-clear", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		ExpectFunction(CreateHostIdentityModule(RecordingEngineResult, { state = "unknown", cachedUser = nil }).takeLaunchSwitch()).toBe(true)
		ExpectFunction(RecordingEngineResult2).toEqual({ "takeSwitch" })
	end)
	ItFunction("switches a ticket only when the device had saved accounts before the ticket's blob", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local Saved, Saved2 = recordingEngine(true, "saved")
		ExpectFunction(CreateHostIdentityModule(Saved, { state = "signedOut", cachedUser = nil }).completeSignIn({
			method = "ticket",
			accountBlob = "blob",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			},
			startupQueryParameters = { placeId = "7" }
		})).toBe("switching")
		ExpectFunction(Saved2).toEqual({
			"writeCachedUser nil", "clearUserLayers", "writeAccountBlob blob",
			"writeSwitchStatus ticket", "writeSwitchStartupQueryParameters 7", "flush",
			"notify didSwitchAccount"
		})
		ExpectFunction(CreateHostIdentityModule(recordingEngine(true), { state = "signedOut", cachedUser = nil }).completeSignIn({
			method = "ticket",
			accountBlob = "blob",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("signedIn")
	end)
	ItFunction("completes in place when the caller skips the relaunch", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			skipRelaunch = true,
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("signedIn")
		ExpectFunction(HostIdentityModule.userId(false)).toBe(2)
		ExpectFunction(RecordingEngineResult2).toEqual({
			"writeCachedUser nil", "clearUserLayers", "setLocalPlayer 2",
			"writeCachedUser 2", "initializeUserLayers 2", "flush", "notify didLogIn"
		})
	end)
	ItFunction("refuses an id that is not a positive integer and changes nothing", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "signedOut", cachedUser = nil })
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			accountBlob = "blob",
			user = {
				userId = 0,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{0}`,
				displayName = `User {0}`
			}
		})).toBe("refused")
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 1.5,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1.5}`,
				displayName = `User {1.5}`
			}
		})).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		
		for _, value in RecordingEngineResult2 do
			ExpectFunction((string.sub(value, 1, 3))).toBe("log")
		end
	end)
	ItFunction("answers the launch check with no user once, from unknown only", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "unknown", cachedUser = nil })
		HostIdentityModule.reportSignedOut()
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(RecordingEngineResult2).toEqual({})
		HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		HostIdentityModule.reportSignedOut()
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedIn")
	end)
	ItFunction("does not answer signed out while a switch waits for its relaunch", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local HostIdentityModule = CreateHostIdentityModule(recordingEngine(true), {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})
		HostIdentityModule.reportSignedOut()
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("unknown")
	end)
	ItFunction("signs out from unknown, clearing the cached user, layers and local player", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "unknown",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		HostIdentityModule.signOut()
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(HostIdentityModule.userId(false)).toBe(nil)
		ExpectFunction(RecordingEngineResult2).toEqual({
			"setLocalPlayer -1",
			"writeCachedUser nil",
			"clearUserLayers",
			"flush",
			"notify didLogOut"
		})
	end)
	ItFunction("lifts the switch fence when an engine call fails, so a later sign-in is not refused", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local Flag = true
		local FlushFunction = RecordingEngineResult.flush
		
		function RecordingEngineResult.flush()
			-- upvalues: Flag (ref), FlushFunction (copy)
			if Flag then
				Flag = false
				error("flush failed")
			end
			FlushFunction()
		end
		
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(table.find(RecordingEngineResult2, "setLocalPlayer -1")).never.toBeNil()
		table.clear(RecordingEngineResult2)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 3,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{3}`,
				displayName = `User {3}`
			}
		})).toBe("signedIn")
	end)
	ItFunction("sends the user and method with each notification", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, _, RecordingEngineResult3 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "signedOut", cachedUser = nil })
		HostIdentityModule.completeSignIn({
			method = "ticket",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})
		ExpectFunction(RecordingEngineResult3).toEqual({ "didLogIn 1 ticket", "didSwitchAccount nil login" })
	end)
	ItFunction("lifts the fence when clearing the old user fails before the switch calls", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult = recordingEngine(true)
		local Flag = true
		local ClearUserLayersFunction = RecordingEngineResult.clearUserLayers
		
		function RecordingEngineResult.clearUserLayers()
			-- upvalues: Flag (ref), ClearUserLayersFunction (copy)
			if Flag then
				Flag = false
				error("clear failed")
			end
			ClearUserLayersFunction()
		end
		
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("refused")
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 3,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{3}`,
				displayName = `User {3}`
			}
		})).toBe("signedIn")
	end)
	ItFunction("signs a startup confirmation of the cached user in when the launch state is still unknown", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local HostIdentityModule = CreateHostIdentityModule(recordingEngine(true), {
			state = "unknown",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("signedIn")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedIn")
		ExpectFunction(HostIdentityModule.userId(false)).toBe(1)
	end)
	ItFunction("confirms the launch's cached user with no reset: the id never goes through nil", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "unknown",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p5)
			-- upvalues: List (copy), HostIdentityModule (copy)
			table.insert(List, `{HostIdentityModule.signInState(p5)} {HostIdentityModule.userId(p5)}`)
		end)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("signedIn")
		ExpectFunction(RecordingEngineResult2).toEqual({ "notify didLogIn" })
		ExpectFunction(List).toEqual({ "unknown nil", "signedIn 1" })
		Effect()
	end)
	ItFunction("shows no user while the state is unknown or signedOut, whatever cached user the launch holds", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		for _, State in { "unknown", "signedOut" } do
			local HostIdentityModule = CreateHostIdentityModule(recordingEngine(true), {
				state = State,
				cachedUser = {
					userId = 1,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{1}`,
					displayName = `User {1}`
				}
			})
			ExpectFunction(HostIdentityModule.userId(false)).toBeNil()
			ExpectFunction(HostIdentityModule.localUser(false)).toBeNil()
		end
	end)
	ItFunction("does not switch a sign-in when the launch state is signedOut, whatever cached user it holds", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		ExpectFunction(CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedOut",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		}).completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("signedIn")
		ExpectFunction(RecordingEngineResult2).toEqual({
			"setLocalPlayer 2",
			"writeCachedUser 2",
			"initializeUserLayers 2",
			"flush",
			"notify didLogIn"
		})
	end)
	ItFunction("clears an unconfirmed cached user when the launch check finds no user", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "unknown",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		HostIdentityModule.reportSignedOut()
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(RecordingEngineResult2).toEqual({
			"setLocalPlayer -1",
			"writeCachedUser nil",
			"clearUserLayers",
			"flush"
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("signedIn")
	end)
	ItFunction("leaves identity signedOut when an in-place sign-in fails, and a later sign-in works", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		for _, Method in { "login", "startup" } do
			local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
			local Flag = true
			local InitializeUserLayersFunction = RecordingEngineResult.initializeUserLayers
			
			function RecordingEngineResult.initializeUserLayers(p5)
				-- upvalues: Flag (ref), InitializeUserLayersFunction (copy)
				if Flag then
					Flag = false
					error("layers failed")
				end
				InitializeUserLayersFunction(p5)
			end
			
			local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "signedOut", cachedUser = nil })
			ExpectFunction(HostIdentityModule.completeSignIn({
				user = {
					userId = 1,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{1}`,
					displayName = `User {1}`
				},
				method = Method
			})).toBe("refused")
			ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
			ExpectFunction(table.find(RecordingEngineResult2, "setLocalPlayer -1")).never.toBeNil()
			ExpectFunction(table.find(RecordingEngineResult2, "takeSwitch")).toBeNil()
			ExpectFunction(HostIdentityModule.completeSignIn({
				user = {
					userId = 2,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{2}`,
					displayName = `User {2}`
				},
				method = Method
			})).toBe("signedIn")
		end
	end)
	ItFunction("leaves identity signedOut when the in-place switch fails", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult = recordingEngine(false)
		local Flag = true
		local FlushFunction = RecordingEngineResult.flush
		
		function RecordingEngineResult.flush()
			-- upvalues: Flag (ref), FlushFunction (copy)
			if Flag then
				Flag = false
				error("flush failed")
			end
			FlushFunction()
		end
		
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 3,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{3}`,
				displayName = `User {3}`
			}
		})).toBe("signedIn")
	end)
	ItFunction("stores the blob after the reset in an in-place switch, and signOut does nothing once signedOut", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(false)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		HostIdentityModule.completeSignIn({
			method = "login",
			accountBlob = "blob",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})
		ExpectFunction(RecordingEngineResult2[3]).toBe("writeAccountBlob blob")
		HostIdentityModule.signOut()
		table.clear(RecordingEngineResult2)
		HostIdentityModule.signOut()
		ExpectFunction(RecordingEngineResult2).toEqual({})
	end)
	ItFunction("switches a ticket for a signed-in user even with no saved accounts", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		ExpectFunction(CreateHostIdentityModule(recordingEngine(true), {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		}).completeSignIn({
			method = "ticket",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("switching")
	end)
	ItFunction("refuses a sign-in that re-enters while the old user is being reset", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		local CompleteSignInResult = nil
		local ClearUserLayersFunction = RecordingEngineResult.clearUserLayers
		
		function RecordingEngineResult.clearUserLayers()
			-- upvalues: CompleteSignInResult (ref), HostIdentityModule (copy), ClearUserLayersFunction (copy)
			CompleteSignInResult = HostIdentityModule.completeSignIn({
				method = "login",
				user = {
					userId = 3,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{3}`,
					displayName = `User {3}`
				}
			})
			ClearUserLayersFunction()
		end
		
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("switching")
		ExpectFunction(CompleteSignInResult).toBe("refused")
	end)
	ItFunction("moves identity before it notifies, so a notification handler reads the new state", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "signedOut", cachedUser = nil })
		local SignInStateResult = nil
		local NotifyFunction = RecordingEngineResult.notify
		
		function RecordingEngineResult.notify(...)
			-- upvalues: SignInStateResult (ref), HostIdentityModule (copy), NotifyFunction (copy)
			SignInStateResult = HostIdentityModule.signInState(false)
			NotifyFunction(...)
		end
		
		HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(SignInStateResult).toBe("signedIn")
	end)
	
	local function storedEngine(Relaunch, p5, SwitchStatus)
		-- upvalues: recordingEngine (upval)
		local RecordingEngineResult = recordingEngine(Relaunch)
		local config = {
			localPlayer = -1,
			cachedUser = nil,
			layers = false,
			logOuts = 0,
			switchStatus = SwitchStatus
		}
		local Copy = table.clone(RecordingEngineResult)
		
		function RecordingEngineResult.setLocalPlayer(p6)
			-- upvalues: p5 (copy), Copy (copy), config (copy)
			if p5 == "setLocalPlayer" and p6 ~= nil then
				error("setLocalPlayer failed")
			end
			Copy.setLocalPlayer(p6)
			config.localPlayer = if p6 then p6.userId else -1
		end
		
		function RecordingEngineResult.writeCachedUser(p6)
			-- upvalues: p5 (copy), Copy (copy), config (copy)
			if p5 == "writeCachedUser" and p6 ~= nil then
				error("writeCachedUser failed")
			end
			Copy.writeCachedUser(p6)
			config.cachedUser = if p6 then p6.userId else nil
		end
		
		function RecordingEngineResult.initializeUserLayers(p6)
			-- upvalues: p5 (copy), Copy (copy), config (copy)
			if p5 == "initializeUserLayers" then
				error("initializeUserLayers failed")
			end
			Copy.initializeUserLayers(p6)
			config.layers = true
		end
		
		function RecordingEngineResult.clearUserLayers()
			-- upvalues: p5 (copy), Copy (copy), config (copy)
			if p5 == "clearUserLayers" then
				error("clearUserLayers failed")
			end
			Copy.clearUserLayers()
			config.layers = false
		end
		
		function RecordingEngineResult.flush()
			-- upvalues: p5 (copy), Copy (copy)
			if p5 == "flush" then
				error("flush failed")
			end
			Copy.flush()
		end
		
		function RecordingEngineResult.writeSwitchStatus(SwitchStatus)
			-- upvalues: Copy (copy), config (copy)
			Copy.writeSwitchStatus(SwitchStatus)
			config.switchStatus = SwitchStatus
		end
		
		function RecordingEngineResult.takeSwitch(): boolean
			-- upvalues: Copy (copy), config (copy)
			Copy.takeSwitch()
			config.switchStatus = nil
			
			return config.switchStatus ~= nil
		end
		
		function RecordingEngineResult.notify(p6, p7, p8)
			-- upvalues: config (copy), Copy (copy)
			if p6 == "didLogOut" then
				config.logOuts += 1
			end
			Copy.notify(p6, p7, p8)
		end
		
		return RecordingEngineResult, config
	end
	
	ItFunction("ends signedOut with the engine cleared when any engine call of any write path throws", function()
		-- upvalues: changedFacts (upval), storedEngine (copy), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local list = {
			"setLocalPlayer",
			"writeCachedUser",
			"initializeUserLayers",
			"clearUserLayers",
			"flush"
		}
		
		for _, value in {
			{
				name = "startup same user from unknown, changed facts",
				state = "unknown",
				cached = 1,
				relaunch = true,
				method = "startup",
				user = changedFacts(1)
			},
			{
				name = "startup same user from unknown, blob",
				state = "unknown",
				cached = 1,
				relaunch = true,
				method = "startup",
				blob = "b",
				user = {
					userId = 1,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{1}`,
					displayName = `User {1}`
				}
			},
			{
				name = "startup other user",
				state = "signedIn",
				cached = 1,
				relaunch = true,
				method = "startup",
				user = {
					userId = 2,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{2}`,
					displayName = `User {2}`
				}
			},
			{
				name = "in place",
				state = "signedOut",
				cached = nil,
				relaunch = true,
				method = "login",
				user = {
					userId = 1,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{1}`,
					displayName = `User {1}`
				}
			},
			{
				name = "switch without relaunch",
				state = "signedIn",
				cached = 1,
				relaunch = false,
				method = "login",
				user = {
					userId = 2,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{2}`,
					displayName = `User {2}`
				}
			},
			{
				name = "switch with relaunch",
				state = "signedIn",
				cached = 1,
				relaunch = true,
				method = "login",
				user = {
					userId = 2,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{2}`,
					displayName = `User {2}`
				}
			},
			{
				name = "multi-page sign-up",
				state = "signedIn",
				cached = 1,
				relaunch = true,
				method = "multiPageSignUp",
				user = {
					userId = 2,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{2}`,
					displayName = `User {2}`
				}
			}
		} do
			for _, value1 in list do
				local Ticket, Ticket2 = storedEngine(value.relaunch, value1, "ticket")
				local CachedUser = nil
				
				if value.cached then
					local Cached = value.cached
					CachedUser = {
						membershipType = 0,
						isUnder13 = false,
						isVerified = false,
						hasRobloxSubscription = false,
						countryCode = "US",
						userId = Cached,
						username = `user{Cached}`,
						displayName = `User {Cached}`
					}
				else
					CachedUser = nil
				end
				local HostIdentityModule = CreateHostIdentityModule(Ticket, { state = value.state, cachedUser = CachedUser })
				local CompleteSignInResult = HostIdentityModule.completeSignIn({
					user = value.user,
					method = value.method,
					accountBlob = value.blob
				})
				local ThrowsName: string = `{value.name}, {value1} throws`
				
				if CompleteSignInResult ~= "switching" then
					ExpectFunction(ThrowsName .. " " .. HostIdentityModule.signInState(false)).never.toBe(ThrowsName .. " unknown")
				end
				if CompleteSignInResult == "refused" and HostIdentityModule.signInState(false) == "signedOut" then
					ExpectFunction(Ticket2.localPlayer).toBe(-1)
					ExpectFunction(Ticket2.cachedUser).toBeNil()
					ExpectFunction(Ticket2.layers).toBe(false)
					ExpectFunction(Ticket2.switchStatus ~= "login" and Ticket2.switchStatus ~= "multiPageSignUp").toBe(true)
					ExpectFunction(Ticket2.logOuts).toBe(if value.state == "signedIn" then 1 else 0)
				end
			end
		end
	end)
	ItFunction("keeps a switch status an earlier run saved when a write fails before it stores one", function()
		-- upvalues: storedEngine (copy), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local ClearUserLayers, ClearUserLayers2 = storedEngine(true, "clearUserLayers", "ticket")
		ExpectFunction(CreateHostIdentityModule(ClearUserLayers, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		}).completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("refused")
		ExpectFunction(ClearUserLayers2.switchStatus).toBe("ticket")
	end)
	ItFunction("takes back the switch status a failed relaunch write stored", function()
		-- upvalues: storedEngine (copy), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local Flush, Flush2 = storedEngine(true, "flush", nil)
		ExpectFunction(CreateHostIdentityModule(Flush, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		}).completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("refused")
		ExpectFunction(Flush2.switchStatus).toBeNil()
		ExpectFunction(Flush2.logOuts).toBe(1)
	end)
	ItFunction("refuses a sign-in that re-enters during the recovery of a failed write", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		local CompleteSignInResult = nil
		local ClearUserLayersFunction = RecordingEngineResult.clearUserLayers
		local Count = 0
		
		function RecordingEngineResult.clearUserLayers()
			-- upvalues: Count (ref), CompleteSignInResult (ref), HostIdentityModule (copy), ClearUserLayersFunction (copy)
			Count += 1
			
			if Count == 1 then
				error("clear failed")
			end
			CompleteSignInResult = HostIdentityModule.completeSignIn({
				method = "login",
				user = {
					userId = 3,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{3}`,
					displayName = `User {3}`
				}
			})
			ClearUserLayersFunction()
		end
		
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("refused")
		ExpectFunction(CompleteSignInResult).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 3,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{3}`,
				displayName = `User {3}`
			}
		})).toBe("signedIn")
	end)
	ItFunction("takes back a same-user update that fails after it wrote the engine, so engine and identity agree", function()
		-- upvalues: storedEngine (copy), CreateHostIdentityModule (upval), withFacts (upval), ExpectFunction (upval)
		local Flush, Flush2 = storedEngine(true, "flush", nil)
		local HostIdentityModule = CreateHostIdentityModule(Flush, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			user = withFacts({
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}, { isVerified = true })
		})).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedIn")
		ExpectFunction(HostIdentityModule.userId(false)).toBe(1)
		ExpectFunction(HostIdentityModule.localUser(false).isVerified).toBe(false)
		ExpectFunction(Flush2.cachedUser).toBe(1)
		ExpectFunction(Flush2.logOuts).toBe(0)
	end)
	ItFunction("signs out when a same-user update that resets the app fails, unlike one that resets nothing", function()
		-- upvalues: storedEngine (copy), CreateHostIdentityModule (upval), ExpectFunction (upval), changedFacts (upval)
		local Flush, Flush2 = storedEngine(true, "flush", nil)
		local HostIdentityModule = CreateHostIdentityModule(Flush, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({ method = "startup", user = changedFacts(1) })).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(HostIdentityModule.userId(false)).toBeNil()
		ExpectFunction(Flush2.logOuts).toBe(1)
	end)
	ItFunction("answers the launch switch read with false when the engine's read throws", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		
		function RecordingEngineResult.takeSwitch()
			error("storage failed")
		end
		
		ExpectFunction(CreateHostIdentityModule(RecordingEngineResult, {
			state = "unknown",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		}).takeLaunchSwitch()).toBe(false)
		ExpectFunction(#RecordingEngineResult2).toBe(1)
	end)
	ItFunction("takes back a same-user update whose account blob write fails, and keeps the user", function()
		-- upvalues: storedEngine (copy), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local None, None2 = storedEngine(true, "none", nil)
		
		function None:writeAccountBlob()
			error("blob failed")
		end
		
		local HostIdentityModule = CreateHostIdentityModule(None, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "startup",
			accountBlob = "b",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedIn")
		ExpectFunction(None2.logOuts).toBe(0)
	end)
	ItFunction("refuses a sign-out and a sign-in that an effect starts while the in-place write runs", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "signedOut" })
		local CompleteSignInResults = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p5)
			-- upvalues: HostIdentityModule (copy), CompleteSignInResults (copy)
			if HostIdentityModule.signInState(p5) == "signedIn" then
				table.insert(CompleteSignInResults, HostIdentityModule.completeSignIn({
					method = "login",
					user = {
						userId = 2,
						membershipType = 0,
						isUnder13 = false,
						isVerified = false,
						hasRobloxSubscription = false,
						countryCode = "US",
						username = `user{2}`,
						displayName = `User {2}`
					}
				}))
				HostIdentityModule.signOut()
			end
		end)
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})).toBe("signedIn")
		Effect()
		ExpectFunction(CompleteSignInResults).toEqual({ "refused" })
		ExpectFunction(HostIdentityModule.userId(false)).toBe(1)
		ExpectFunction(table.find(RecordingEngineResult2, "notify didLogIn")).never.toBeNil()
		ExpectFunction(table.find(RecordingEngineResult2, "notify didLogOut")).toBeNil()
	end)
	ItFunction("finishes a sign-out when a reader effect throws: flush and didLogOut still run, the fence lifts", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		local Flag = false
		local Effect: () -> () = SignalsModule.createEffect(function(p5)
			-- upvalues: HostIdentityModule (copy), Flag (ref)
			if HostIdentityModule.signInState(p5) == "signedOut" then
				Flag = true
				error("effect failed")
			end
		end)
		HostIdentityModule.signOut()
		Effect()
		ExpectFunction(Flag).toBe(true)
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(RecordingEngineResult2).toEqual(ExpectFunction.arrayContaining({ "flush", "notify didLogOut" }))
		ExpectFunction(HostIdentityModule.completeSignIn({
			method = "login",
			user = {
				userId = 2,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{2}`,
				displayName = `User {2}`
			}
		})).toBe("signedIn")
	end)
	ItFunction("refuses a sign-in that re-enters during a sign-out", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		local CompleteSignInResult = nil
		local ClearUserLayersFunction = RecordingEngineResult.clearUserLayers
		
		function RecordingEngineResult.clearUserLayers()
			-- upvalues: CompleteSignInResult (ref), HostIdentityModule (copy), ClearUserLayersFunction (copy)
			CompleteSignInResult = HostIdentityModule.completeSignIn({
				method = "login",
				user = {
					userId = 2,
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US",
					username = `user{2}`,
					displayName = `User {2}`
				}
			})
			ClearUserLayersFunction()
		end
		
		HostIdentityModule.signOut()
		ExpectFunction(CompleteSignInResult).toBe("refused")
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
	end)
	ItFunction("signs out with a throwing engine call logged and skipped", function()
		-- upvalues: storedEngine (copy), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local ClearUserLayers, ClearUserLayers2 = storedEngine(true, "clearUserLayers", nil)
		local HostIdentityModule = CreateHostIdentityModule(ClearUserLayers, {
			state = "signedIn",
			cachedUser = {
				userId = 1,
				membershipType = 0,
				isUnder13 = false,
				isVerified = false,
				hasRobloxSubscription = false,
				countryCode = "US",
				username = `user{1}`,
				displayName = `User {1}`
			}
		})
		HostIdentityModule.signOut()
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(ClearUserLayers2.logOuts).toBe(1)
	end)
	ItFunction("starts signedOut when a signedIn launch has no cached user", function()
		-- upvalues: recordingEngine (upval), CreateHostIdentityModule (upval), ExpectFunction (upval)
		local RecordingEngineResult, RecordingEngineResult2 = recordingEngine(true)
		local HostIdentityModule = CreateHostIdentityModule(RecordingEngineResult, { state = "signedIn", cachedUser = nil })
		ExpectFunction(HostIdentityModule.signInState(false)).toBe("signedOut")
		ExpectFunction(HostIdentityModule.userId(false)).toBeNil()
		ExpectFunction(#RecordingEngineResult2).toBe(1)
	end)
end)