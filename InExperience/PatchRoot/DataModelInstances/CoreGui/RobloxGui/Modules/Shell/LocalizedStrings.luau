-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Localization = require(game:GetService("CorePackages").Workspace.Packages.RobloxAppLocales).Localization
local Success = nil
local Result = nil
local NewResult = nil
Success, Result = pcall(function()
	return game:GetService("LocalizationService").RobloxLocaleId
end)

return {
	LocStringUA = function(_, p1)
		-- upvalues: Success (ref), NewResult (ref), Localization (copy), Result (ref)
		NewResult = if Success and not NewResult then Localization.new(Result) else Localization.new("en-us")
		
		return NewResult.localizationContext:getString(Result, p1) or p1
	end
}