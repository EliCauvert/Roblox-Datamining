-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IXPService = game:GetService("IXPService")
local SduiChartsSeeAllIxpLayer = game:DefineFastString("SduiChartsSeeAllIxpLayer", "PlayerApp.Discovery.Charts.SeeAll.Exposure")

return function()
	-- upvalues: IXPService (copy), SduiChartsSeeAllIxpLayer (copy)
	IXPService:LogFlagLinkedUserLayerExposure(SduiChartsSeeAllIxpLayer)
end