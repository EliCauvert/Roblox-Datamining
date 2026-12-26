-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CoreGui = game:GetService("CoreGui")
local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseIsSpatialFunction = require(Parent.Responsive).useIsSpatial
local FFlagProfileFixMenuNavigation = require(Parent.SharedFlags).FFlagProfileFixMenuNavigation
local PopoverSide = FoundationModule.Enums.PopoverSide
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local InputSize = FoundationModule.Enums.InputSize
local Menu = FoundationModule.Menu
local OverlayProvider = FoundationModule.OverlayProvider

local function getVROverlaySurfaceGui() --[[ Line: 38 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagProfileFixMenuNavigation (copy), CoreGui (copy)
	if FFlagProfileFixMenuNavigation then
		local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
		
		return if LuaAppScreenGui then LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui") else nil
	else
		return nil
	end
end

return function(p1)
	-- upvalues: FFlagProfileFixMenuNavigation (copy), UseIsSpatialFunction (copy), CoreGui (copy), PopoverSide (copy), ReactModule (copy), OverlayProvider (copy), Menu (copy), PopoverAlign (copy), InputSize (copy), getVROverlaySurfaceGui (copy)
	local Gui = nil
	if FFlagProfileFixMenuNavigation and UseIsSpatialFunction() then
		Gui = getVROverlaySurfaceGui()
	else
		Gui = nil
	end
	local Top = if p1.screenSize.Y / 2 < p1.rootElementPosition.Y then PopoverSide.Top else PopoverSide.Bottom
	
	if Top == PopoverSide.Top then
		local XRatio = p1.screenSize.X / p1.screenSize.Y
		local A = -(p1.screenSize.Y - p1.rootElementPosition.Y) + -20
		
		if p1.screenSize.Y > 700 and not (XRatio >= 1.3 and XRatio < 1.7) then
			local _ = A + p1.screenSize.Y * 0.05
		end
	else
		local _ = p1.rootElementPosition.Y + 60
	end
	return if FFlagProfileFixMenuNavigation then ReactModule.createElement(OverlayProvider, { gui = Gui }, {
		Menu = ReactModule.createElement(Menu, {
			align = PopoverAlign.End,
			anchorRef = p1.rootElementRef,
			isOpen = p1.isOpen == nil or p1.isOpen,
			items = p1.buttonProps,
			onPressedOutside = p1.onDismiss,
			side = Top,
			size = InputSize.Medium,
			ref = if FFlagProfileFixMenuNavigation then p1.menuRef else nil
		})
	}) else ReactModule.createElement(Menu, {
		align = PopoverAlign.End,
		anchorRef = p1.rootElementRef,
		isOpen = p1.isOpen == nil or p1.isOpen,
		items = p1.buttonProps,
		onPressedOutside = p1.onDismiss,
		side = Top,
		size = InputSize.Medium,
		ref = if FFlagProfileFixMenuNavigation then p1.menuRef else nil
	})
end