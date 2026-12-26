-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local AppBtidLayers = require(Parent.ExperimentLayers).AppBtidLayers

return function()
	-- upvalues: IXPServiceWrapper (copy), AppBtidLayers (copy)
	local BTIDLayerData = IXPServiceWrapper:GetBTIDLayerData(AppBtidLayers.AccountRecoveryUILayer)
	IXPServiceWrapper:LogBrowserTrackerLayerExposure(AppBtidLayers.AccountRecoveryUILayer)
	
	return BTIDLayerData and BTIDLayerData.shouldShowLuafiedRecoveryFlow or false
end