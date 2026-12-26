-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(IXPService, LayerName)
	return {
		isTreatment = function(): boolean
			-- upvalues: LayerName (copy), IXPService (copy)
			if LayerName == "" then
				return true
			else
				local Success, Result = pcall(function()
					-- upvalues: IXPService (upval), LayerName (upval)
					return IXPService:GetUserLayerVariables(LayerName)
				end)
				
				return Success and (type(Result) == "table" and Result.EnableCloudClientOffer == true)
			end
		end,
		logExposure = function()
			-- upvalues: LayerName (copy), IXPService (copy)
			if LayerName ~= "" then
				pcall(function()
					-- upvalues: IXPService (upval), LayerName (upval)
					IXPService:LogUserLayerExposure(LayerName)
				end)
			end
		end
	}
end