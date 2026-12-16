local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local UsePreferencesFunction = require(Parent.Foundation).Hooks.usePreferences

return function(p1)
	-- upvalues: UsePreferencesFunction (copy), ReactModule (copy)
	local _Color3 = p1.Color3
	local Transparency = p1.Transparency
	local UsePreferencesResult = UsePreferencesFunction()
	local PreferredTransparency = if UsePreferencesResult.preferredTransparency == nil then 1 else UsePreferencesResult.preferredTransparency
	
	return ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), _Color3 (copy), Transparency (copy), PreferredTransparency (copy)
		return ReactModule.createBinding({
			Color3 = _Color3,
			Transparency = Transparency * PreferredTransparency
		})
	end, { _Color3, Transparency, PreferredTransparency })
end