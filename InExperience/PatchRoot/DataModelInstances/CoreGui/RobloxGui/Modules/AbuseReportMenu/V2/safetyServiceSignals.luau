-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SafetyService = game:GetService("SafetyService")

return {
	reportMenuTabOpen = function()
		-- upvalues: SafetyService (copy)
		SafetyService:ReportMenuTabOpen()
	end,
	reportMenuTabClose = function()
		-- upvalues: SafetyService (copy)
		SafetyService:ReportMenuTabClose()
	end
}