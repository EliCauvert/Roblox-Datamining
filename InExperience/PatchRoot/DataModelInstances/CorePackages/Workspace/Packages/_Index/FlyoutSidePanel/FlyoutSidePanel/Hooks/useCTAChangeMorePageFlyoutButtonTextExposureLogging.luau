-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local ReactModule = require(Parent.React)
local UseDrawerVisibleFunction = require(Parent.Drawer).Hooks.useDrawerVisible
local LogCTAChangeMorePageFlyoutButtonTextExposureModule = require(FlyoutSidePanel.Utils.logCTAChangeMorePageFlyoutButtonTextExposure)

return function()
	-- upvalues: UseDrawerVisibleFunction (copy), ReactModule (copy), LogCTAChangeMorePageFlyoutButtonTextExposureModule (copy)
	local UseDrawerVisibleResult = UseDrawerVisibleFunction()
	ReactModule.useEffect(function()
		-- upvalues: UseDrawerVisibleResult (copy), LogCTAChangeMorePageFlyoutButtonTextExposureModule (upval)
		if UseDrawerVisibleResult then
			LogCTAChangeMorePageFlyoutButtonTextExposureModule()
		end
	end, { UseDrawerVisibleResult })
end