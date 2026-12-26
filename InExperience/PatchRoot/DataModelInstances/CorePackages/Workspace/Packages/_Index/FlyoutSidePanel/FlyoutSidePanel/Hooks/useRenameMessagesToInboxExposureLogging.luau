-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local ReactModule = require(Parent.React)
local UseDrawerVisibleFunction = require(Parent.Drawer).Hooks.useDrawerVisible
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FlyoutContentSettingsModule = require(FlyoutSidePanel.Config.FlyoutContentSettings)
local LogRenameMessagesToInboxExposureModule = require(FlyoutSidePanel.Utils.logRenameMessagesToInboxExposure)

return function(p1)
	-- upvalues: UseDrawerVisibleFunction (copy), UseSelectorFunction (copy), ReactModule (copy), FlyoutContentSettingsModule (copy), LogRenameMessagesToInboxExposureModule (copy)
	local UseDrawerVisibleResult = UseDrawerVisibleFunction()
	local UseSelectorResult = UseSelectorFunction(function(p2)
		return p2.LocalUserId
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseDrawerVisibleResult (copy), p1 (copy), FlyoutContentSettingsModule (upval), LogRenameMessagesToInboxExposureModule (upval), UseSelectorResult (copy)
		if not UseDrawerVisibleResult then return end
		for _, Value in p1 do
			if Value.itemType == FlyoutContentSettingsModule.ItemType.Messages then
				LogRenameMessagesToInboxExposureModule("SidePanel", UseSelectorResult)
				break
			end
		end
	end, { UseDrawerVisibleResult, p1, UseSelectorResult })
end