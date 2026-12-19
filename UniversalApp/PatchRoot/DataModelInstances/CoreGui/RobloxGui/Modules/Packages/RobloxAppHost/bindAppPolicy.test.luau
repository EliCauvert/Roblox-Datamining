local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BindAppPolicyModule = require(RobloxAppHost.bindAppPolicy)
local RecordedAppPolicyBodyModule = require(RobloxAppHost.recordedAppPolicyBody)
local HttpService = game:GetService("HttpService")

local function fakeEngine(Bodies)
	local t = {}
	local PolicyName = "GUAC:-1:app-policy"
	local v1 = nil
	local Callback = nil
	
	return {
		engine = {
			getItem = function(p1)
				-- upvalues: Bodies (copy)
				return Bodies[p1]
			end,
			bindAndFire = function(Key, Callback: (any) -> ())
				-- upvalues: t (copy), Bodies (copy)
				t[Key] = Callback
				
				if Bodies[Key] ~= nil then
					Callback(Bodies[Key])
				end
				return function()
					-- upvalues: t (upval), Key (copy)
					t[Key] = nil
				end
			end,
			storeKey = function()
				-- upvalues: PolicyName (ref)
				return PolicyName
			end,
			storeUserId = function()
				-- upvalues: v1 (ref)
				return v1
			end,
			onStoreKeyChanged = function(p1)
				-- upvalues: Callback (ref)
				Callback = p1
			end
		},
		bodies = Bodies,
		write = function(Key, Json)
			-- upvalues: Bodies (copy), t (copy)
			Bodies[Key] = Json
			local Entry: (any) -> () = t[Key]
			
			if Entry then
				Entry(Json)
			end
		end,
		setUserId = function(p1: number)
			-- upvalues: v1 (ref), PolicyName (ref), Callback (ref)
			v1 = if p1 and p1 > 0 then p1 else nil
			PolicyName = `GUAC:{if v1 then v1 else -1}:app-policy`
			
			if Callback then
				Callback()
			end
		end
	}
end

local function encode(Input)
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode(Input)
end

DescribeFunction("bindAppPolicy", function()
	-- upvalues: ItFunction (copy), fakeEngine (copy), HttpService (copy), BindAppPolicyModule (copy), SignalsModule (copy), ExpectFunction (copy), encode (copy), RecordedAppPolicyBodyModule (copy)
	ItFunction("sets the policy again when the engine writes the key, and reruns nothing for the same body", function()
		-- upvalues: fakeEngine (upval), HttpService (upval), BindAppPolicyModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local FakeEngineResult = fakeEngine({
			["GUAC:-1:app-policy"] = HttpService:JSONEncode({ CanSeeChatTab2 = false })
		})
		local PolicyFunction = BindAppPolicyModule(FakeEngineResult.engine, function() end).policy
		local Count = 0
		local Computed = SignalsModule.createComputed(function(p1): boolean
			-- upvalues: Count (ref), PolicyFunction (copy)
			Count += 1
			
			return PolicyFunction("CanSeeChatTab2", p1) == true
		end)
		ExpectFunction(Computed(false)).toBe(false)
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Computed (copy)
			Computed(p1)
		end)
		local Count1: number = Count
		local Json = HttpService:JSONEncode({ CanSeeChatTab2 = true })
		FakeEngineResult.write("GUAC:-1:app-policy", Json)
		ExpectFunction(Computed(false)).toBe(true)
		ExpectFunction(Count).toBe(Count1 + 1)
		FakeEngineResult.write("GUAC:-1:app-policy", Json)
		ExpectFunction(Count).toBe(Count1 + 1)
		Effect()
	end)
	ItFunction("ignores an empty write, and keeps the last policy with a logged warning on a malformed write", function()
		-- upvalues: fakeEngine (upval), HttpService (upval), BindAppPolicyModule (upval), ExpectFunction (upval)
		local FakeEngineResult = fakeEngine({
			["GUAC:-1:app-policy"] = HttpService:JSONEncode({ SomePolicy = true })
		})
		local List = {}
		local PolicyFunction = BindAppPolicyModule(FakeEngineResult.engine, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end).policy
		FakeEngineResult.write("GUAC:-1:app-policy", "")
		ExpectFunction(PolicyFunction("SomePolicy", false)).toBe(true)
		ExpectFunction(#List).toBe(0)
		FakeEngineResult.write("GUAC:-1:app-policy", "{not json")
		ExpectFunction(PolicyFunction("SomePolicy", false)).toBe(true)
		FakeEngineResult.write("GUAC:-1:app-policy", "[1,2]")
		ExpectFunction(PolicyFunction("SomePolicy", false)).toBe(true)
		ExpectFunction(#List).toBe(2)
	end)
	ItFunction("moves to the local player's key when its UserId changes, and keeps the last policy for a key with no body", function()
		-- upvalues: fakeEngine (upval), HttpService (upval), BindAppPolicyModule (upval), ExpectFunction (upval), encode (upval)
		local FakeEngineResult = fakeEngine({
			["GUAC:-1:app-policy"] = HttpService:JSONEncode({ CanViewBuild = false })
		})
		local PolicyFunction = BindAppPolicyModule(FakeEngineResult.engine, function() end).policy
		ExpectFunction(PolicyFunction("CanViewBuild", false)).toBe(false)
		FakeEngineResult.setUserId(42)
		ExpectFunction(PolicyFunction("CanViewBuild", false)).toBe(false)
		FakeEngineResult.write("GUAC:42:app-policy", encode({ CanViewBuild = true }))
		ExpectFunction(PolicyFunction("CanViewBuild", false)).toBe(true)
		FakeEngineResult.write("GUAC:-1:app-policy", encode({ CanViewBuild = false }))
		ExpectFunction(PolicyFunction("CanViewBuild", false)).toBe(true)
		FakeEngineResult.setUserId(nil)
		ExpectFunction(PolicyFunction("CanViewBuild", false)).toBe(false)
	end)
	ItFunction("moves policyUserId with the new key's body in one batch; its own fire and later writes leave the user", function()
		-- upvalues: fakeEngine (upval), HttpService (upval), BindAppPolicyModule (upval), ExpectFunction (upval), SignalsModule (upval), encode (upval)
		local FakeEngineResult = fakeEngine({
			["GUAC:-1:app-policy"] = HttpService:JSONEncode({ CanViewBuild = false }),
			["GUAC:42:app-policy"] = HttpService:JSONEncode({ CanViewBuild = true })
		})
		local BindAppPolicyModuleResult = BindAppPolicyModule(FakeEngineResult.engine, function() end)
		ExpectFunction(BindAppPolicyModuleResult.policyUserId(false)).toBeNil()
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: List (copy), BindAppPolicyModuleResult (copy)
			table.insert(List, `{BindAppPolicyModuleResult.policyUserId(p1)}:{BindAppPolicyModuleResult.policy("CanViewBuild", p1)}`)
		end)
		FakeEngineResult.setUserId(42)
		ExpectFunction(List).toEqual({ "nil:false", "42:true" })
		local Count = 0
		local Effect1: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: BindAppPolicyModuleResult (copy), Count (ref)
			BindAppPolicyModuleResult.policyUserId(p1)
			Count += 1
		end)
		FakeEngineResult.write("GUAC:42:app-policy", encode({ CanViewBuild = false }))
		ExpectFunction(BindAppPolicyModuleResult.policy("CanViewBuild", false)).toBe(false)
		ExpectFunction(BindAppPolicyModuleResult.policyUserId(false)).toBe(42)
		ExpectFunction(Count).toBe(1)
		Effect1()
		Effect()
	end)
	ItFunction("reads the body recorded from the engine: a present value, an empty value, a value the engine omits", function()
		-- upvalues: BindAppPolicyModule (upval), fakeEngine (upval), RecordedAppPolicyBodyModule (upval), ExpectFunction (upval)
		local PolicyFunction = BindAppPolicyModule(fakeEngine({ ["GUAC:-1:app-policy"] = RecordedAppPolicyBodyModule }).engine, function() end).policy
		ExpectFunction(PolicyFunction("SearchBar", false)).toBe(true)
		ExpectFunction(PolicyFunction("GamesPageCreationCenterTitle", false)).toBe(false)
		ExpectFunction(PolicyFunction("UseGridPageLayout", false)).toBeNil()
	end)
	ItFunction("answers nil for every name when the seed is absent or empty", function()
		-- upvalues: ExpectFunction (upval), BindAppPolicyModule (upval), fakeEngine (upval)
		ExpectFunction(BindAppPolicyModule(fakeEngine({}).engine, function() end).policy("SomePolicy", false)).toBeNil()
		ExpectFunction(BindAppPolicyModule(fakeEngine({ ["GUAC:-1:app-policy"] = "" }).engine, function() end).policy("SomePolicy", false)).toBeNil()
	end)
	ItFunction("treats a malformed seed as {} and logs it", function()
		-- upvalues: BindAppPolicyModule (upval), fakeEngine (upval), ExpectFunction (upval)
		local List = {}
		ExpectFunction(BindAppPolicyModule(fakeEngine({ ["GUAC:-1:app-policy"] = "{not json" }).engine, function(p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end).policy("SomePolicy", false)).toBeNil()
		ExpectFunction(#List).toBe(1)
	end)
end)