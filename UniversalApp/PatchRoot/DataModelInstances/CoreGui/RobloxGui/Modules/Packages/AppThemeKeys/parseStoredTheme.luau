local AppThemeKeysErrorsModule = require(script:FindFirstAncestor("AppThemeKeys").Generated.AppThemeKeysErrors)
local config = { Light = "Light", Dark = "Dark", System = "System" }
local config1 = {
	light = "light",
	dark = "dark",
	systemLight = "systemLight",
	systemDark = "systemDark"
}
local config2 = { light = "light", dark = "dark" }

local function _(p1, p2, p3)
	-- upvalues: AppThemeKeysErrorsModule (copy)
	if p1 == nil or p1 == "" then
		return nil
	end
	if not p3 then
		AppThemeKeysErrorsModule.report("storage", `unknown stored value "{p0}"`, { source = `AppThemeKeys.ThemeKeys.{p2}.parse` })
	end
	return p1
end

return table.freeze({
	parseLaunchColorMode = function(p1)
		-- upvalues: config (copy), AppThemeKeysErrorsModule (copy)
		local HasEntry: boolean = p1 ~= nil and config[p1] ~= nil
		local v1 = nil
		
		if p1 == nil or p1 == "" then
			v1 = nil
		else
			if not HasEntry then
				AppThemeKeysErrorsModule.report("storage", `unknown stored value "{p3}"`, { source = "AppThemeKeys.ThemeKeys.launchColorMode.parse" })
			end
			v1 = p1
		end
		return if v1 == nil then nil else config[v1]
	end,
	parseDeviceLevelTheme = function(p1)
		-- upvalues: config1 (copy), AppThemeKeysErrorsModule (copy)
		local HasEntry: boolean = p1 ~= nil and config1[p1] ~= nil
		local v1 = nil
		
		if p1 == nil or p1 == "" then
			v1 = nil
		else
			if not HasEntry then
				AppThemeKeysErrorsModule.report("storage", `unknown stored value "{p4}"`, { source = "AppThemeKeys.ThemeKeys.deviceLevelTheme.parse" })
			end
			v1 = p1
		end
		return if v1 == nil then nil else config1[v1]
	end,
	parseAuthenticatedTheme = function(p1)
		-- upvalues: config2 (copy), AppThemeKeysErrorsModule (copy)
		local HasEntry: boolean = p1 ~= nil and config2[p1] ~= nil
		local v1 = nil
		
		if p1 == nil or p1 == "" then
			v1 = nil
		else
			if not HasEntry then
				AppThemeKeysErrorsModule.report("storage", `unknown stored value "{p5}"`, {
					source = "AppThemeKeys.ThemeKeys.authenticatedTheme.parse"
				})
			end
			v1 = p1
		end
		return if v1 == nil then nil else config2[v1]
	end
})