local Parent = script:FindFirstAncestor("AppSdui").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreatePolicySourceModule = require(script.Parent.createPolicySource)
local SduiPolicyKeysModule = require(script.Parent.Parent.Generated.SduiPolicyKeys)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function desktopDisplayStore()
	return {
		getDevice = function(): string
			return "Desktop"
		end
	}
end

local GetServiceFunction = game.GetService
JestGlobalsModule.beforeAll(function()
	-- upvalues: JestGlobalsModule (copy), GetServiceFunction (copy)
	JestGlobalsModule.jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: GetServiceFunction (upval)
		return if p1 == "RunService" then {
			IsStudio = function(): boolean
				return false
			end
		} else GetServiceFunction(game, p1)
	end)
end)
JestGlobalsModule.afterAll(function()
	-- upvalues: JestGlobalsModule (copy)
	JestGlobalsModule.jest.restoreAllMocks()
end)
DescribeFunction("createPolicySource", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreatePolicySourceModule (copy), ExpectFunction (copy), SduiPolicyKeysModule (copy), desktopDisplayStore (copy), SignalsModule (copy)
	ItFunction("reads passed-in keys, raw fields, and errors on a missing raw field", function()
		-- upvalues: Callback (upval), CreatePolicySourceModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local config = {
			SearchBar = true,
			ShowCatalogPremiumContent = false,
			Raw = { on = true }
		}
		
		function CallbackResult.experiments.policy(p1)
			-- upvalues: config (copy)
			return config[p1]
		end
		
		local function _(p1)
			return function(p2, p3)
				-- upvalues: p1 (copy)
				return p2.experiments.policy(p1, p3)
			end
		end
		
		local v1 = "SearchBar"
		
		local function SearchBar(p1, p2)
			-- upvalues: v1 (copy)
			return p1.experiments.policy(v1, p2)
		end
		
		local v2 = "ShowCatalogPremiumContent"
		
		local function CatalogPremiumContent(p1, p2)
			-- upvalues: v2 (copy)
			return p1.experiments.policy(v2, p2)
		end
		
		local v3 = "Unset"
		local PolicySourceModule = CreatePolicySourceModule(CallbackResult, {
			SearchBar = SearchBar,
			CatalogPremiumContent = CatalogPremiumContent,
			Unset = function(p1, p2)
				-- upvalues: v3 (copy)
				return p1.experiments.policy(v3, p2)
			end
		})
		ExpectFunction(PolicySourceModule.kind).toBe("client")
		ExpectFunction(PolicySourceModule.read({ "policy", "SearchBar" }, false)).toBe(true)
		ExpectFunction(PolicySourceModule.read({ "policy", "CatalogPremiumContent" }, false)).toBe(false)
		ExpectFunction(PolicySourceModule.read({ "policy", "Unset" }, false)).toBeNil()
		ExpectFunction(PolicySourceModule.read({ "policy", "Raw", "on" }, false)).toBe(true)
		ExpectFunction(function()
			-- upvalues: PolicySourceModule (copy)
			PolicySourceModule.read({ "policy", "NotAKey" }, false)
		end).toThrow("Failed to find policy value for 'policy.NotAKey'")
	end)
	ItFunction("reads the engine's key for the template keys whose policy name differs", function()
		-- upvalues: Callback (upval), CreatePolicySourceModule (upval), SduiPolicyKeysModule (upval), ExpectFunction (upval)
		for i, value in {
			ShowGlobalCounters = "GameDetailsShowGlobalCounters",
			ExperienceDetailsNoticeType = "experienceDetailsNoticeType",
			CatalogPremiumContent = "CatalogPremiumContent",
			RobuxUpsellFlowMobile = "useMobileRobuxUpsellFlow"
		} do
			ExpectFunction(CreatePolicySourceModule(Callback({ policies = { [value] = "engine value" } }), SduiPolicyKeysModule).read({ "policy", i }, false)).toBe("engine value")
		end
	end)
	ItFunction("answers WebViewSupport through the host's web view support, not a policy of that name", function()
		-- upvalues: Callback (upval), desktopDisplayStore (upval), CreatePolicySourceModule (upval), SduiPolicyKeysModule (upval), ExpectFunction (upval)
		local function read(Policies)
			-- upvalues: Callback (upval), desktopDisplayStore (upval), CreatePolicySourceModule (upval), SduiPolicyKeysModule (upval)
			return CreatePolicySourceModule(Callback({
				policies = Policies,
				createDisplayStore = desktopDisplayStore
			}), SduiPolicyKeysModule).read({ "policy", "WebViewSupport" }, false)
		end
		
		ExpectFunction(read({ EnableWebViewSupport = false })).toBe(false)
		ExpectFunction(read({ EnableWebViewSupport = true })).toBe(true)
		ExpectFunction(read({})).toBe(true)
	end)
	ItFunction("re-resolves a bound policy prop after the policy is set again, and an unchanged value notifies nothing", function()
		-- upvalues: Callback (upval), CreatePolicySourceModule (upval), SignalsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({ policies = { Raw = "before" } })
		local PolicySourceModule = CreatePolicySourceModule(CallbackResult, {
			DisablePremiumEntrypoint = require(script.Parent.Parent.PolicyGetters.DisablePremiumEntrypoint)
		})
		local Computed = SignalsModule.createComputed(function(p1)
			-- upvalues: PolicySourceModule (copy)
			return PolicySourceModule.read({ "policy", "Raw" }, p1)
		end)
		local Computed1 = SignalsModule.createComputed(function(p1)
			-- upvalues: PolicySourceModule (copy)
			return PolicySourceModule.read({ "policy", "DisablePremiumEntrypoint" }, p1)
		end)
		local List = {}
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Count (ref), List (copy), Computed (copy), Computed1 (copy)
			Count += 1
			table.insert(List, { Computed(p1), Computed1(p1) })
		end)
		ExpectFunction(List[1]).toEqual({ "before", false })
		CallbackResult.set.policies({ Raw = "after", DisablePremiumEntrypoint = true })
		ExpectFunction(List[#List]).toEqual({ "after", true })
		local Count1: number = Count
		CallbackResult.set.policies({
			Raw = "after",
			DisablePremiumEntrypoint = true,
			Other = 1
		})
		ExpectFunction(Count).toBe(Count1)
		Effect()
	end)
	ItFunction("lists the five in-context recommendations keys, answered by their getters", function()
		-- upvalues: Callback (upval), CreatePolicySourceModule (upval), SduiPolicyKeysModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		
		function CallbackResult.experiments:policy()
			return nil
		end
		
		local PolicySourceModule = CreatePolicySourceModule(CallbackResult, SduiPolicyKeysModule)
		
		for _, value in {
			"showInContextPersonalizedRecommendationsSearchMarketplace",
			"showInContextPersonalizedRecommendationsSearchOmnisearchExperiences",
			"showInContextPersonalizedRecommendationsSearchOmnisearchGameItems",
			"showInContextPersonalizedRecommendationsSearchPowerSearch",
			"showInContextPersonalizedRecommendationsSettings"
		} do
			ExpectFunction((typeof(SduiPolicyKeysModule[value]))).toBe("function")
			ExpectFunction(PolicySourceModule.read({ "policy", value }, false)).toBe(false)
		end
	end)
end)