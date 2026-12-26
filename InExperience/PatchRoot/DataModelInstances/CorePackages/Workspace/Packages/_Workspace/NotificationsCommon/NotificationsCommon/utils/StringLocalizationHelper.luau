-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(script:FindFirstAncestor("NotificationsCommon").type)
local RobloxTranslatorModule = require(Parent.RobloxTranslator)

return {
	getLocalizedStrings = function(List)
		-- upvalues: ReactModule (copy), LocalizationRoactContext (copy), UseLocalizationFunction (copy), RobloxTranslatorModule (copy)
		if ReactModule.useContext(LocalizationRoactContext) ~= nil then
			return UseLocalizationFunction(List)
		end
		local T = {}
		
		for i, Value in pairs(List) do
			local Success, Result = pcall(function()
				-- upvalues: RobloxTranslatorModule (upval), Value (copy)
				return RobloxTranslatorModule:FormatByKey(Value)
			end)
			
			if Success then
				T[i] = Result
			else
				T[i] = Value
			end
		end
		return T
	end
}