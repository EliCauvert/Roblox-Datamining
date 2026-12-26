-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local UseTokensFunction = require(Parent1.Foundation).Hooks.useTokens
local UsePreferredBackgroundStyleModule = require(Parent.Hooks.usePreferredBackgroundStyle)

return function(Enabled)
	-- upvalues: UseTokensFunction (copy), UsePreferredBackgroundStyleModule (copy), ReactModule (copy)
	local UsePreferredBackgroundStyleModuleResult = UsePreferredBackgroundStyleModule(UseTokensFunction().Color.OverMedia.OverMedia_0)
	local IsEnabled = Enabled == true
	
	return {
		panelTag = ReactModule.useMemo(function()
			return {
				["col fill size-full-0 padding-large gap-medium align-x-center align-y-center"] = true
			}
		end, {}),
		backgroundStyle = if IsEnabled then nil else UsePreferredBackgroundStyleModuleResult
	}
end