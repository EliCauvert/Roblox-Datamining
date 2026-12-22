local Parent = script:FindFirstAncestor("Data").Parent
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PersistedValueTelemetryModule = require(script.Parent.Generated.PersistedValueTelemetry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function setup(p1)
	-- upvalues: Callback (copy), CreatePersistedValueModule (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(86400000000)
	local List = {}
	
	return CallbackResult, CreatePersistedValueModule(CallbackResult, {
		key = "Cache",
		backend = "clientStorage",
		timeToLiveSec = 2592000,
		version = p1 or 3,
		onError = function(p2, p3)
			-- upvalues: List (copy)
			table.insert(List, `{p2}: {p3}`)
		end
	}), List
end

DescribeFunction("createPersistedValue", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), CreatePersistedValueModule (copy), PersistedValueTelemetryModule (copy), DescribeFunction (copy), Callback (copy), Parent (copy)
	ItFunction("reads back what was written, after the current frame", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.write({ feed = { 1, 2 } })
		ExpectFunction(SetupResult2.read()).toBeNil()
		SetupResult.advance(0)
		ExpectFunction(SetupResult2.read()).toEqual({ feed = { 1, 2 } })
	end)
	ItFunction("reads nil for another version and for a copy past its time to live", function()
		-- upvalues: setup (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.write("kept")
		SetupResult.advance(0)
		ExpectFunction(CreatePersistedValueModule(SetupResult, {
			key = "Cache",
			version = 4,
			backend = "clientStorage",
			timeToLiveSec = 2592000
		}).read()).toBeNil()
		SetupResult.setWallTimeMillis(SetupResult.clock.wallTimeMillis() + 2678400000)
		ExpectFunction(SetupResult2.read()).toBeNil()
	end)
	ItFunction("reports a corrupt copy and one missing its version or time, and reads nil", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.storageValues.Cache = "not json"
		ExpectFunction(SetupResult2.read()).toBeNil()
		ExpectFunction(SetupResult3[1]).toContain("Failed to decode")
		SetupResult.storageValues.Cache = "{\"data\":1,\"lastUpdatedTime\":5}"
		ExpectFunction(SetupResult2.read()).toBeNil()
		ExpectFunction(SetupResult3[2]).toContain("version not found")
		SetupResult.storageValues.Cache = "{\"data\":1,\"version\":3}"
		ExpectFunction(SetupResult2.read()).toBeNil()
		ExpectFunction(SetupResult3[3]).toContain("time not found")
		ExpectFunction(#SetupResult3).toBe(3)
	end)
	ItFunction("reports a storage read that throws and reads nil", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult.set.storageReadRefusal("storage gone")
		ExpectFunction(SetupResult2.read()).toBeNil()
		ExpectFunction(SetupResult3).toEqual({ "read: storage gone" })
	end)
	ItFunction("reads, writes and logs nothing while signed out", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult.set.identity(nil, "signedOut")
		SetupResult.advance(0)
		table.clear(SetupResult.recorded.telemetry)
		SetupResult2.write("x")
		SetupResult.advance(0)
		ExpectFunction(SetupResult2.read()).toBeNil()
		ExpectFunction(SetupResult.storageValues.Cache).toBeNil()
		ExpectFunction(#SetupResult.recorded.telemetry).toBe(0)
	end)
	ItFunction("drops a save when the user changed before it ran", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.write("user1")
		SetupResult.set.identity(2, "signedIn")
		SetupResult.advance(0)
		ExpectFunction(SetupResult.storageValues.Cache).toBeNil()
	end)
	ItFunction("clears the copy when the user signs out, and keeps it with identity keep", function()
		-- upvalues: setup (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local PersistedValueModule = CreatePersistedValueModule(SetupResult, {
			key = "Kept",
			version = 3,
			backend = "clientStorage",
			timeToLiveSec = 86400,
			identity = "keep"
		})
		SetupResult2.write("a")
		PersistedValueModule.write("b")
		SetupResult.advance(0)
		SetupResult.set.identity(2, "signedIn")
		ExpectFunction(SetupResult.storageValues.Cache).toBeNil()
		ExpectFunction(SetupResult.storageValues.Kept).never.toBeNil()
	end)
	ItFunction("clear() removes the key through storage.remove", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.write("a")
		SetupResult.advance(0)
		SetupResult2.clear()
		ExpectFunction(SetupResult.storageValues.Cache).toBeNil()
		ExpectFunction(SetupResult2.read()).toBeNil()
	end)
	ItFunction("logs the empty-read event with the key when nothing is stored, and nothing when a copy is", function()
		-- upvalues: setup (upval), ExpectFunction (upval), PersistedValueTelemetryModule (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.read()
		ExpectFunction(#SetupResult.recorded.telemetry).toBe(1)
		local TelemetryEntry = SetupResult.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(PersistedValueTelemetryModule.eventNames.discoveryClientAppStorageEmptyCache)
		ExpectFunction(TelemetryEntry.config.throttlingPercentage).toBe(10000)
		ExpectFunction(TelemetryEntry.data and TelemetryEntry.data.customFields).toEqual({ cacheKey = "Cache" })
		SetupResult2.write("a")
		SetupResult.advance(0)
		table.clear(SetupResult.recorded.telemetry)
		SetupResult2.read()
		ExpectFunction(#SetupResult.recorded.telemetry).toBe(0)
	end)
	DescribeFunction("options", function()
		-- upvalues: ItFunction (upval), Callback (upval), ExpectFunction (upval), CreatePersistedValueModule (upval), Parent (upval)
		ItFunction("rejects a device-scoped clientStorage value, a key over 128 characters, and mixed options", function()
			-- upvalues: Callback (upval), ExpectFunction (upval), CreatePersistedValueModule (upval)
			local CallbackResult = Callback()
			ExpectFunction(function()
				-- upvalues: CreatePersistedValueModule (upval), CallbackResult (copy)
				CreatePersistedValueModule(CallbackResult, {
					key = "K",
					version = 1,
					scope = "device",
					backend = "clientStorage"
				})
			end).toThrow("device-scoped")
			ExpectFunction(function()
				-- upvalues: CreatePersistedValueModule (upval), CallbackResult (copy)
				CreatePersistedValueModule(CallbackResult, {
					version = 1,
					backend = "clientStorage",
					key = string.rep("k", 129)
				})
			end).toThrow("128")
			ExpectFunction(function()
				-- upvalues: CreatePersistedValueModule (upval), CallbackResult (copy)
				CreatePersistedValueModule(CallbackResult, { key = "K" })
			end).toThrow("version")
			ExpectFunction(function()
				-- upvalues: CreatePersistedValueModule (upval), CallbackResult (copy)
				CreatePersistedValueModule(CallbackResult, { key = "K", format = "text", version = 1 })
			end).toThrow("only an envelope")
			ExpectFunction(function()
				-- upvalues: CreatePersistedValueModule (upval), CallbackResult (copy)
				CreatePersistedValueModule(CallbackResult, { key = "K", format = "codec" })
			end).toThrow("codec")
			ExpectFunction(function()
				-- upvalues: CreatePersistedValueModule (upval), CallbackResult (copy)
				CreatePersistedValueModule(CallbackResult, {
					key = "K",
					memory = true,
					backend = "appStorage",
					format = "text"
				})
			end).toThrow("memory")
		end)
		ItFunction("text format reads and writes the raw string at once, device scope, with no envelope and no event", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, { key = "Raw", backend = "appStorage", format = "text" })
			ExpectFunction(PersistedValueModule.read()).toBeNil()
			ExpectFunction(#CallbackResult.recorded.telemetry).toBe(0)
			PersistedValueModule.write("abc")
			ExpectFunction(CallbackResult.storageValues.Raw).toBe("abc")
			ExpectFunction(PersistedValueModule.read()).toBe("abc")
		end)
		ItFunction("readOnly reads what the engine wrote, throws on write and clear, and is never cleared on sign-out", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.storageValues.Id = "engine-id"
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "Id",
				backend = "appStorage",
				format = "text",
				readOnly = true
			})
			ExpectFunction(PersistedValueModule.read()).toBe("engine-id")
			ExpectFunction(function()
				-- upvalues: PersistedValueModule (copy)
				PersistedValueModule.write("x")
			end).toThrow("read-only")
			ExpectFunction(function()
				-- upvalues: PersistedValueModule (copy)
				PersistedValueModule.clear()
			end).toThrow("read-only")
			CallbackResult.set.identity(2, "signedIn")
			ExpectFunction(CallbackResult.storageValues.Id).toBe("engine-id")
		end)
		ItFunction("codec stores the owner's shape; undecodable text is reported and reads nil", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local List = {}
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "Codec",
				backend = "appStorage",
				format = "codec",
				codec = {
					decode = function(p1): number
						return (tonumber(p1))
					end,
					encode = function(p1): string
						return (tostring(p1))
					end
				},
				onError = function(p1, p2)
					-- upvalues: List (copy)
					table.insert(List, `{p1}: {p2}`)
				end
			})
			PersistedValueModule.write(42)
			ExpectFunction(CallbackResult.storageValues.Codec).toBe("42")
			ExpectFunction(PersistedValueModule.read()).toBe(42)
			CallbackResult.storageValues.Codec = "nope"
			ExpectFunction(PersistedValueModule.read()).toBeNil()
			ExpectFunction(#List).toBe(1)
			ExpectFunction(List[1]).toContain("Failed to decode stored value")
		end)
		ItFunction("a save the storage refuses is reported to onError and never thrown", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local List = {}
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "Refused",
				backend = "appStorage",
				format = "text",
				onError = function(p1, p2)
					-- upvalues: List (copy)
					table.insert(List, `{p1}: {p2}`)
				end
			})
			CallbackResult.set.storageRefusal("quota full")
			ExpectFunction(function()
				-- upvalues: PersistedValueModule (copy)
				PersistedValueModule.write("x")
			end).never.toThrow()
			ExpectFunction(#List).toBe(1)
			ExpectFunction(List[1]).toBe("write: quota full")
		end)
		ItFunction("a clear the storage refuses is reported to onError and never thrown", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local List = {}
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "Refused",
				backend = "appStorage",
				format = "text",
				onError = function(p1, p2)
					-- upvalues: List (copy)
					table.insert(List, `{p1}: {p2}`)
				end
			})
			PersistedValueModule.write("x")
			CallbackResult.set.storageRefusal("quota full")
			ExpectFunction(function()
				-- upvalues: PersistedValueModule (copy)
				PersistedValueModule.clear()
			end).never.toThrow()
			ExpectFunction(List).toEqual({ "write: quota full" })
			ExpectFunction(PersistedValueModule.read()).toBe("x")
			CallbackResult.set.storageRefusal(nil)
			PersistedValueModule.dispose()
		end)
		ItFunction("a clear on leaving the user that the storage refuses is reported to onError, never thrown", function()
			-- upvalues: Parent (upval), Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local SignalsModule = require(Parent.Signals)
			local CallbackResult = Callback()
			CallbackResult.set.identity(1, "signedIn")
			local List = {}
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "Refused",
				backend = "appStorage",
				format = "text",
				onError = function(p1, p2)
					-- upvalues: List (copy)
					table.insert(List, `{p1}: {p2}`)
				end
			})
			PersistedValueModule.write("x")
			local List1 = {}
			local Effect: () -> () = SignalsModule.createEffect(function(p1)
				-- upvalues: List1 (copy), CallbackResult (copy)
				table.insert(List1, CallbackResult.identity.userId(p1))
			end)
			CallbackResult.set.storageRefusal("quota full")
			ExpectFunction(function()
				-- upvalues: CallbackResult (copy)
				CallbackResult.set.identity(2, "signedIn")
			end).never.toThrow()
			ExpectFunction(List).toEqual({ "write: quota full" })
			ExpectFunction(List1[#List1]).toBe(2)
			CallbackResult.set.storageRefusal(nil)
			CallbackResult.set.identity(3, "signedIn")
			ExpectFunction(List1[#List1]).toBe(3)
			Effect()
			PersistedValueModule.dispose()
		end)
		ItFunction("memory values use memoryGet/memorySet, device scope, and clear on leaving the user", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, { key = "Mem", memory = true, format = "text" })
			PersistedValueModule.write("m")
			ExpectFunction(CallbackResult.memoryValues.Mem).toBe("m")
			ExpectFunction(CallbackResult.storageValues.Mem).toBeNil()
			ExpectFunction(PersistedValueModule.read()).toBe("m")
			CallbackResult.set.identity(2, "signedIn")
			ExpectFunction(PersistedValueModule.read()).toBeNil()
		end)
		ItFunction("the default is an appStorage envelope that saves after the frame and drops a save after a user switch", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(86400000000)
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, { key = "Dev", version = 1, scope = "user" })
			PersistedValueModule.write({ count = 1 })
			ExpectFunction(PersistedValueModule.read()).toBeNil()
			CallbackResult.advance(0)
			ExpectFunction(PersistedValueModule.read()).toEqual({ count = 1 })
			PersistedValueModule.write({ count = 2 })
			CallbackResult.set.identity(2, "signedIn")
			CallbackResult.advance(0)
			ExpectFunction(PersistedValueModule.read()).toBeNil()
			ExpectFunction(CallbackResult.storageValues.Dev).toBeNil()
		end)
		ItFunction("an explicit appStorage device envelope writes at once and keeps identity keep across users", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(86400000000)
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "Dev",
				version = 1,
				backend = "appStorage",
				identity = "keep"
			})
			PersistedValueModule.write({ count = 1 })
			ExpectFunction(PersistedValueModule.read()).toEqual({ count = 1 })
			CallbackResult.set.identity(2, "signedIn")
			ExpectFunction(PersistedValueModule.read()).toEqual({ count = 1 })
		end)
		ItFunction("appStorage user scope keeps one entry per user id and clears only the leaving user's", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			CallbackResult.setWallTimeMillis(86400000000)
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "PerUser",
				version = 1,
				backend = "appStorage",
				scope = "user",
				timeToLiveSec = 86400
			})
			PersistedValueModule.write("one")
			CallbackResult.set.identity(2, "signedIn")
			ExpectFunction(PersistedValueModule.read()).toBeNil()
			PersistedValueModule.write("two")
			ExpectFunction(PersistedValueModule.read()).toBe("two")
			local PersistedValueModule1 = CreatePersistedValueModule(CallbackResult, {
				key = "PerUserKeep",
				version = 1,
				backend = "appStorage",
				scope = "user",
				identity = "keep"
			})
			PersistedValueModule1.write("k2")
			CallbackResult.set.identity(3, "signedIn")
			ExpectFunction(PersistedValueModule1.read()).toBeNil()
			PersistedValueModule1.write("k3")
			CallbackResult.set.identity(2, "signedIn")
			ExpectFunction(PersistedValueModule1.read()).toBe("k2")
			CallbackResult.set.identity(3, "signedIn")
			ExpectFunction(PersistedValueModule1.read()).toBe("k3")
		end)
		ItFunction("signed out, a user-scoped appStorage value reads nil and writes nothing", function()
			-- upvalues: Callback (upval), CreatePersistedValueModule (upval), ExpectFunction (upval)
			local CallbackResult = Callback()
			local PersistedValueModule = CreatePersistedValueModule(CallbackResult, {
				key = "PerUser",
				version = 1,
				backend = "appStorage",
				scope = "user"
			})
			CallbackResult.set.signInState("signedOut")
			PersistedValueModule.write("x")
			ExpectFunction(PersistedValueModule.read()).toBeNil()
			ExpectFunction(CallbackResult.storageValues.PerUser or "").toBe("")
		end)
	end)
end)