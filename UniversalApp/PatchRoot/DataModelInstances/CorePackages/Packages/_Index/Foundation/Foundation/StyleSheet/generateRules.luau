-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DashModule = require(Foundation.Parent.Dash)
local _ = require(Foundation.Providers.Style.Tokens)
local _ = require(script.Parent.Rules.Types)
local FormatTokensModule = require(script.Parent.formatTokens)

return function(p1, Callback)
	-- upvalues: FormatTokensModule (copy), DashModule (copy)
	local CallbackResult, CallbackResult2, CallbackResult3, CallbackResult4 = Callback(p1, (FormatTokensModule(p1)))
	
	return DashModule.joinArrays(CallbackResult, CallbackResult2, CallbackResult3), CallbackResult, CallbackResult2, CallbackResult3, CallbackResult4
end