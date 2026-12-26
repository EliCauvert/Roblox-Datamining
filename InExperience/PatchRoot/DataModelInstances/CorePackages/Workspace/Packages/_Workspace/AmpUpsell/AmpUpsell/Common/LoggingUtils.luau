-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Default = require(script:FindFirstAncestor("AmpUpsell").Parent.LoggingProtocol).default
local EnableAmpUpsellLogging = game:DefineFastFlag("EnableAmpUpsellLogging", false)

return {
	logEventOnceIfEnabled = function(p1)
		-- upvalues: EnableAmpUpsellLogging (copy), Default (copy)
		if EnableAmpUpsellLogging then
			Default:logEventOnce(p1)
		end
	end
}