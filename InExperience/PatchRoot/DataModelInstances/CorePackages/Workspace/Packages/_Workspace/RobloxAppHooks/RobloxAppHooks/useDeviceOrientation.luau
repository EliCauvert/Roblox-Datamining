-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RobloxAppHooks = script:FindFirstAncestor("RobloxAppHooks")
local Parent = RobloxAppHooks.Parent
local UseCurrentCameraModule = require(RobloxAppHooks.useCurrentCamera)
local UsePropertyFunction = require(Parent.GuiObjectUtils).useProperty
local DeviceOrientationMode = require(Parent.RobloxAppEnums).DeviceOrientationMode

return function()
	-- upvalues: UseCurrentCameraModule (copy), UsePropertyFunction (copy), DeviceOrientationMode (copy)
	local ViewportSize = UsePropertyFunction(UseCurrentCameraModule(), "ViewportSize")
	
	return if ViewportSize and ViewportSize.X > 1 and ViewportSize.Y > 1 then ViewportSize.Y < ViewportSize.X and DeviceOrientationMode.Landscape or DeviceOrientationMode.Portrait else nil
end