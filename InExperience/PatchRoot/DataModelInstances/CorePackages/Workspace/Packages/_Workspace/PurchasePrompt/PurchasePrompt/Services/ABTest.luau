-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local IXPServiceWrapper = require(script:FindFirstAncestor("PurchasePrompt").Parent.IxpServiceWrapper).IXPServiceWrapper

return {
	new = function()
		-- upvalues: IXPServiceWrapper (copy)
		local T = {}
		setmetatable(T, {
			__tostring = function(): string
				return "Service(ABTest)"
			end
		})
		
		function T.getLayerData(p1)
			-- upvalues: IXPServiceWrapper (upval)
			return IXPServiceWrapper:GetLayerData(p1)
		end
		
		function T.logUserLayerExposure(LayerName)
			-- upvalues: IXPServiceWrapper (upval)
			IXPServiceWrapper:LogUserLayerExposure(LayerName)
		end
		
		return T
	end
}