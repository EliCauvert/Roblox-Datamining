-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(LayerName, IXPService)
	if LayerName == "" then return end
	local IXPService1 = IXPService
	
	if IXPService1 == nil then
		if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then return end
		IXPService1 = game:GetService("IXPService")
	end
	pcall(function()
		-- upvalues: IXPService1 (ref), LayerName (copy)
		IXPService1:LogFlagLinkedUserLayerExposure(LayerName)
	end)
end