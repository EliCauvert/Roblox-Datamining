local JestGlobalsModule = require(script:FindFirstAncestor("AppThemeKeys").Parent.Dev.JestGlobals)
local ResolveAppThemesAccessModule = require(script.Parent.resolveAppThemesAccess)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("resolveAppThemesAccess", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ResolveAppThemesAccessModule (copy)
	ItFunction("follows the policy, a subscription upgrading Eligible to Enabled", function()
		-- upvalues: ExpectFunction (upval), ResolveAppThemesAccessModule (upval)
		ExpectFunction(ResolveAppThemesAccessModule({
			policyAccess = "Disabled",
			isKids = false,
			hasSubscription = true
		})).toBe("Disabled")
		ExpectFunction(ResolveAppThemesAccessModule({
			policyAccess = "Eligible",
			isKids = false,
			hasSubscription = false
		})).toBe("Eligible")
		ExpectFunction(ResolveAppThemesAccessModule({
			policyAccess = "Eligible",
			isKids = false,
			hasSubscription = true
		})).toBe("Enabled")
		ExpectFunction(ResolveAppThemesAccessModule({
			policyAccess = "Enabled",
			isKids = true,
			hasSubscription = false
		})).toBe("Enabled")
	end)
	ItFunction("falls back to the account when the policy is missing", function()
		-- upvalues: ExpectFunction (upval), ResolveAppThemesAccessModule (upval)
		ExpectFunction(ResolveAppThemesAccessModule({
			policyAccess = nil,
			isKids = true,
			hasSubscription = true
		})).toBe("Disabled")
		ExpectFunction(ResolveAppThemesAccessModule({
			policyAccess = nil,
			isKids = false,
			hasSubscription = true
		})).toBe("Enabled")
		ExpectFunction(ResolveAppThemesAccessModule({
			policyAccess = nil,
			isKids = false,
			hasSubscription = false
		})).toBe("Eligible")
	end)
end)