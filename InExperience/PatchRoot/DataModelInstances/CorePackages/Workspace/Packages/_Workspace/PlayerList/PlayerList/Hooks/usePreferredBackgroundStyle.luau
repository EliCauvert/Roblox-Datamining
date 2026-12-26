-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local UsePreferencesFunction = require(Parent1.Foundation).Hooks.usePreferences
local UsePreferredTransparencyBindingModule = require(Parent.Hooks.usePreferredTransparencyBinding)
local FFlagPlayerListContrastingTeamTextModule = require(Parent.Flags.FFlagPlayerListContrastingTeamText)

return function(p1)
	-- upvalues: FFlagPlayerListContrastingTeamTextModule (copy), UsePreferencesFunction (copy), ReactModule (copy), UsePreferredTransparencyBindingModule (copy)
	local _Color3 = p1.Color3
	local Transparency = p1.Transparency
	
	if FFlagPlayerListContrastingTeamTextModule then
		local UsePreferencesResult = UsePreferencesFunction()
		local PreferredTransparency = if UsePreferencesResult.preferredTransparency == nil then 1 else UsePreferencesResult.preferredTransparency
		
		return ReactModule.useMemo(function()
			-- upvalues: ReactModule (upval), _Color3 (copy), Transparency (copy), PreferredTransparency (copy)
			return ReactModule.createBinding({
				Color3 = _Color3,
				Transparency = Transparency * PreferredTransparency
			})
		end, { _Color3, Transparency, PreferredTransparency })
	else
		local UsePreferredTransparencyBindingModuleResult = UsePreferredTransparencyBindingModule()
		
		return ReactModule.useMemo(function()
			-- upvalues: UsePreferredTransparencyBindingModuleResult (copy), _Color3 (copy), Transparency (copy)
			return UsePreferredTransparencyBindingModuleResult:map(function(Scale)
				-- upvalues: _Color3 (upval), Transparency (upval)
				return { Color3 = _Color3, Transparency = Transparency * Scale }
			end)
		end, {
			UsePreferredTransparencyBindingModuleResult,
			_Color3,
			Transparency
		})
	end
end