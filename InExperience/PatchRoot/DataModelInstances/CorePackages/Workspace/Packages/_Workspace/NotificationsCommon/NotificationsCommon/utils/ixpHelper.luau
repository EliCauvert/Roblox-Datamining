-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local IXPService = game:GetService("IXPService")

return {
	getIxpLayerData = function(LayerName)
		-- upvalues: IXPService (copy)
		local Success, Result = pcall(function()
			-- upvalues: IXPService (upval), LayerName (copy)
			return IXPService:GetUserLayerVariables(LayerName)
		end)
		
		return Success and Result or nil
	end,
	logUserLayerExposure = function(LayerName)
		-- upvalues: IXPService (copy)
		pcall(function()
			-- upvalues: IXPService (upval), LayerName (copy)
			IXPService:LogUserLayerExposure(LayerName)
		end)
	end
}