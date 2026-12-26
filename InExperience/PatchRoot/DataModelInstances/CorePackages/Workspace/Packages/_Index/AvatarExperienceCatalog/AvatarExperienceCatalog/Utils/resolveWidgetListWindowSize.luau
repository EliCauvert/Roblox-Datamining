-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local DeviceTier = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.Devices).DeviceTier
local AXWidgetListWindowSizeLow = game:DefineFastInt("AXWidgetListWindowSizeLow", 5)
local AXWidgetListWindowSizeMid = game:DefineFastInt("AXWidgetListWindowSizeMid", 8)
local AXWidgetListWindowSizeHigh = game:DefineFastInt("AXWidgetListWindowSizeHigh", 11)

return function(p1)
	-- upvalues: DeviceTier (copy), AXWidgetListWindowSizeLow (copy), AXWidgetListWindowSizeMid (copy), AXWidgetListWindowSizeHigh (copy)
	local DeviceMemoryTier = DeviceTier.GetDeviceMemoryTier()
	
	return if DeviceMemoryTier == "LowEnd" then AXWidgetListWindowSizeLow elseif DeviceMemoryTier == "MidTier" then AXWidgetListWindowSizeMid elseif DeviceMemoryTier == "HighEnd" then AXWidgetListWindowSizeHigh else p1
end