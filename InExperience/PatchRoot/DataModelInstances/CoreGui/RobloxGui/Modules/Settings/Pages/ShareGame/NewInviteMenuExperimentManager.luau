-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local CorePackages = game:GetService("CorePackages")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local GetFStringInExperienceNotificationsLayerModule = require(Modules.Flags.GetFStringInExperienceNotificationsLayer)
local GetFFlagEnableNewInviteMenuIXPModule = require(Modules.Flags.GetFFlagEnableNewInviteMenuIXP)
local GetFFlagInviteListRerankFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagInviteListRerank
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: IXPServiceWrapper (copy), GetFFlagInviteListRerankFunction (copy), Module (copy)
	local Data = {
		_styleEnabled = false,
		_customizationEnabled = false,
		_newSendEndpointEnabled = false,
		_ixpServiceWrapper = p1 or IXPServiceWrapper,
		_inviteListSortOrder = if GetFFlagInviteListRerankFunction() then 0 else nil
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:getStyleEnabled()
	return self._styleEnabled
end

function Module:getCustomizationEnabled()
	return self._customizationEnabled
end

function Module:getNewSendEndpointEnabled()
	return self._newSendEndpointEnabled
end

if GetFFlagInviteListRerankFunction() then
	function Module:getInviteListSortOrder()
		return self._inviteListSortOrder
	end
end
function Module.initialize(p1)
	-- upvalues: GetFFlagEnableNewInviteMenuIXPModule (copy), GetFStringInExperienceNotificationsLayerModule (copy), GetFFlagInviteListRerankFunction (copy)
	if GetFFlagEnableNewInviteMenuIXPModule() then
		task.spawn(function()
			-- upvalues: p1 (copy), GetFStringInExperienceNotificationsLayerModule (upval), GetFFlagInviteListRerankFunction (upval)
			p1._ixpServiceWrapper:WaitForInitialization()
			local LayerData = p1._ixpServiceWrapper:GetLayerData(GetFStringInExperienceNotificationsLayerModule())
			
			if LayerData then
				p1._styleEnabled = LayerData.NewInviteMenuStyleEnabled or false
				p1._customizationEnabled = LayerData.NewInviteMenuCustomizationEnabled or false
				p1._newSendEndpointEnabled = LayerData.NewInviteMenuEndpointEnabled or false
				p1._inviteListSortOrder = if GetFFlagInviteListRerankFunction() then LayerData.invite_list_sort_order or 0 else nil
			end
		end)
	end
end

Module.default = Module.new()

return Module