-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local RoactModule = require(Parent.Roact)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local WithStyleFunction = require(Parent.UIBlox).Style.withStyle
local FFlagCoreUiMigrateUIBloxToFoundation = require(Parent.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation

local function FoundationStyleAdapter(p1)
	-- upvalues: UseTokensFunction (copy), UsePreferencesFunction (copy)
	local UseTokensResult = UseTokensFunction()
	
	return p1.renderContent((p1.tokenMapper(UseTokensResult, (UsePreferencesFunction()))))
end

return function(TokenMapper, Callback)
	-- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (copy), RoactModule (copy), FoundationStyleAdapter (copy), WithStyleFunction (copy)
	if FFlagCoreUiMigrateUIBloxToFoundation then
		return RoactModule.createElement(FoundationStyleAdapter, { tokenMapper = TokenMapper, renderContent = Callback })
	else
		return WithStyleFunction(function(p1)
			-- upvalues: Callback (copy)
			return Callback(p1)
		end)
	end
end