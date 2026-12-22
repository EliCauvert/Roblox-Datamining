local Parent = script:FindFirstAncestor("AppThemeKeysDev").Parent.Parent
local CreateFakeHostModule = require(Parent.Dev.HostDev.createFakeHost)

return table.freeze({
	AccountThemeSync = function(p1, p2)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.AppThemeKeys.Generated.StateStores.AccountThemeSyncStateStore).create(CreateFakeHostModule())
		local P0 = p1 or {}
		for Text, value in P0 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P1 = p2 or {}
		for i, value1 in P1 do
			Copy[i] = value1
		end
		return Copy
	end,
	DrawnColorMode = function(p3, p4)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.AppThemeKeys.Generated.StateStores.DrawnColorModeStateStore).create(CreateFakeHostModule())
		local P2 = p3 or {}
		for Text, value in P2 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P3 = p4 or {}
		for i, value1 in P3 do
			Copy[i] = value1
		end
		return Copy
	end,
	ThemeKeys = function(p5, p6)
		-- upvalues: Parent (copy), CreateFakeHostModule (copy)
		local CreateResult = require(Parent.AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).create(CreateFakeHostModule())
		local P4 = p5 or {}
		for Text, value in P4 do
			CreateResult["set" .. string.upper((string.sub(Text, 1, 1))) .. string.sub(Text, 2)](value)
		end
		local Copy = table.clone(CreateResult)
		local P5 = p6 or {}
		for i, value1 in P5 do
			Copy[i] = value1
		end
		return Copy
	end
})