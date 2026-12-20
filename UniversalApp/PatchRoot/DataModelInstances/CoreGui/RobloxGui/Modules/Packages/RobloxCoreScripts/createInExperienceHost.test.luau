local JestGlobalsModule = require(script:FindFirstAncestor("RobloxCoreScripts").Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateInExperienceHostModule = require(script.Parent.createInExperienceHost)
local GetServiceFunction = game.GetService
local t = {}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), t (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: t (upval), GetServiceFunction (upval)
		local Entry = t[p1]
		
		return if Entry == nil then GetServiceFunction(game, p1) else Entry
	end)
end)
AfterEachFunction(function()
	-- upvalues: t (ref)
	t = {}
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("createInExperienceHost identity", function()
	-- upvalues: ItFunction (copy), t (ref), CreateInExperienceHostModule (copy), ExpectFunction (copy)
	ItFunction("is signed in as the engine's local player", function()
		-- upvalues: t (upval), CreateInExperienceHostModule (upval), ExpectFunction (upval)
		t.Players = { LocalPlayer = { UserId = 4242 } }
		local InExperienceHostModule = CreateInExperienceHostModule()
		ExpectFunction(InExperienceHostModule.identity.signInState(false)).toBe("signedIn")
		ExpectFunction(InExperienceHostModule.identity.userId(false)).toBe(4242)
	end)
	ItFunction("is unknown, never signed out, until the local player arrives, then signed in as it", function()
		-- upvalues: ExpectFunction (upval), t (upval), CreateInExperienceHostModule (upval)
		local Callback: () -> () = nil
		local Count = 0
		local Players = {
			LocalPlayer = nil,
			GetPropertyChangedSignal = function(_, p1)
				-- upvalues: ExpectFunction (upval), Callback (ref), Count (ref)
				ExpectFunction(p1).toBe("LocalPlayer")
				
				return {
					Connect = function(_, p2)
						-- upvalues: Callback (upval), Count (upval)
						Callback = p2
						
						return {
							Disconnect = function()
								-- upvalues: Count (upval)
								Count += 1
							end
						}
					end
				}
			end
		}
		t.Players = Players
		local InExperienceHostModule = CreateInExperienceHostModule()
		ExpectFunction(InExperienceHostModule.identity.signInState(false)).toBe("unknown")
		ExpectFunction(InExperienceHostModule.identity.userId(false)).toBeNil()
		Players.LocalPlayer = { UserId = 4242 }
		ExpectFunction(Callback).never.toBeNil()
		Callback()
		ExpectFunction(InExperienceHostModule.identity.signInState(false)).toBe("signedIn")
		ExpectFunction(InExperienceHostModule.identity.userId(false)).toBe(4242)
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("is signed out with no user id for a local player without a positive id", function()
		-- upvalues: t (upval), CreateInExperienceHostModule (upval), ExpectFunction (upval)
		t.Players = { LocalPlayer = { UserId = 0 } }
		local InExperienceHostModule = CreateInExperienceHostModule()
		ExpectFunction(InExperienceHostModule.identity.signInState(false)).toBe("signedOut")
		ExpectFunction(InExperienceHostModule.identity.userId(false)).toBeNil()
	end)
end)