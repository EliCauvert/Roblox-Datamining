local Parent = script:FindFirstAncestor("AppTheme").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ResolveThemeNameModule = require(script.Parent.resolveThemeName)
local ShippedThemeNamesModule = require(Parent.AppThemeKeys.shippedThemeNames)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function resolve(p1)
	-- upvalues: ResolveThemeNameModule (copy)
	return ResolveThemeNameModule({
		previewKey = p1.previewKey,
		accountKey = p1.accountKey,
		shouldSuppressAccountTheme = p1.shouldSuppressAccountTheme == true,
		isSignedIn = p1.isSignedIn ~= false,
		access = p1.access or "Enabled",
		isKids = p1.isKids == true
	})
end

DescribeFunction("resolveThemeName", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), resolve (copy), ShippedThemeNamesModule (copy)
	ItFunction("draws Default with no key, the account's theme with access Enabled, and the preview over the account", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({})).toBe("Default")
		ExpectFunction(resolve({ accountKey = "Classic" })).toBe("Classic")
		ExpectFunction(resolve({ accountKey = "Classic", previewKey = "Halloween2026" })).toBe("Halloween2026")
		ExpectFunction(resolve({ accountKey = "Classic", previewKey = "Default" })).toBe("Default")
	end)
	ItFunction("applies the account key only with access Enabled and the preview key unless access is Disabled", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ accountKey = "Classic", access = "Eligible" })).toBe("Default")
		ExpectFunction(resolve({ accountKey = "Classic", access = "Disabled" })).toBe("Default")
		ExpectFunction(resolve({ previewKey = "Classic", access = "Eligible" })).toBe("Classic")
		ExpectFunction(resolve({ previewKey = "Classic", access = "Disabled" })).toBe("Default")
	end)
	ItFunction("draws Default signed out or while the account theme is suppressed, or when the key isn't shipped", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ accountKey = "Classic", isSignedIn = false })).toBe("Default")
		ExpectFunction(resolve({
			accountKey = "Classic",
			shouldSuppressAccountTheme = true
		})).toBe("Default")
		ExpectFunction(resolve({ accountKey = "NotATheme" })).toBe("Default")
	end)
	ItFunction("draws Kids for a kids account when no key applies, and a key that applies over Kids", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ isKids = true, access = "Disabled" })).toBe("Kids")
		ExpectFunction(resolve({ isKids = true, accountKey = "Default" })).toBe("Kids")
		ExpectFunction(resolve({ isKids = true, accountKey = "Classic" })).toBe("Classic")
		ExpectFunction(resolve({ isKids = true, isSignedIn = false })).toBe("Default")
	end)
	ItFunction("draws every shipped theme, Kids included, for an Enabled account", function()
		-- upvalues: ExpectFunction (upval), ShippedThemeNamesModule (upval), resolve (upval)
		ExpectFunction(table.find(ShippedThemeNamesModule, "Kids")).never.toBeNil()
		
		for _, AccountKey in ShippedThemeNamesModule do
			ExpectFunction(resolve({ accountKey = AccountKey })).toBe(AccountKey)
		end
	end)
end)