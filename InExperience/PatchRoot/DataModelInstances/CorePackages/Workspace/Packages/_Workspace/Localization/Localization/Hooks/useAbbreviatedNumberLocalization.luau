-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Localization = script:FindFirstAncestor("Localization")
local Parent = Localization.Parent
local LocalizationService = game:GetService("LocalizationService")
local ReactModule = require(Parent.React)
local AbbreviateCountModule = require(Localization.abbreviateCount)
local LocalizationRoactContextModule = require(Localization.LocalizationRoactContext)
local UseSignalFunction = require(Parent.RoactUtils).Hooks.useSignal

return function(p1)
	-- upvalues: ReactModule (copy), LocalizationRoactContextModule (copy), LocalizationService (copy), UseSignalFunction (copy), AbbreviateCountModule (copy)
	local UseContextResult = ReactModule.useContext(LocalizationRoactContextModule)
	local UseStateResult, UseStateResult2 = ReactModule.useState(LocalizationService.RobloxLocaleId)
	local UseResult = ReactModule.useCallback(function(_)
		-- upvalues: UseContextResult (copy), UseStateResult (copy), UseStateResult2 (copy)
		local Locale = UseContextResult:GetLocale()
		
		if Locale ~= UseStateResult then
			UseStateResult2(Locale)
		end
	end, { UseContextResult })
	UseSignalFunction(UseContextResult.changed, UseResult)
	
	return ReactModule.useMemo(function()
		-- upvalues: p1 (copy), AbbreviateCountModule (upval), UseStateResult (copy)
		if p1 == nil then
			return nil
		else
			return AbbreviateCountModule(p1, UseStateResult)
		end
	end, { p1, UseStateResult })
end