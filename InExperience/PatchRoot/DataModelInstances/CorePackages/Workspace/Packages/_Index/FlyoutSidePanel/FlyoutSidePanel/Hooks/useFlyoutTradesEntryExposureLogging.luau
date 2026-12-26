-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local ReactModule = require(Parent.React)
local UseDrawerVisibleFunction = require(Parent.Drawer).Hooks.useDrawerVisible
local LogFlyoutTradesEntryExposureModule = require(FlyoutSidePanel.Utils.logFlyoutTradesEntryExposure)

return function()
	-- upvalues: UseDrawerVisibleFunction (copy), ReactModule (copy), LogFlyoutTradesEntryExposureModule (copy)
	local UseDrawerVisibleResult = UseDrawerVisibleFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseDrawerVisibleResult (copy), LogFlyoutTradesEntryExposureModule (upval)
		if UseDrawerVisibleResult then
			LogFlyoutTradesEntryExposureModule()
		end
	end, { UseDrawerVisibleResult })
end