-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local StartAttributionOrchestratorModule = require(script.Parent.StartAttributionOrchestrator)
local Module = {
	toAdConsent = function(p1)
		return p1 == "Enabled" or p1 ~= "Disabled" and nil
	end
}

function Module.resolveAndPublish(p1, p2, Callback, p3)
	-- upvalues: Module (copy), StartAttributionOrchestratorModule (copy)
	StartAttributionOrchestratorModule.resolveAndPublish(p1, p2, Module.toAdConsent(Callback()), p3)
end

return Module