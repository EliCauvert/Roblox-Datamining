-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local _ = require(ProfilePlatform.Components.CTARow.Types)
local CoreGui = game:GetService("CoreGui")
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local FoundationModule = require(Parent.Foundation)
local UseIsSpatialFunction = require(Parent.Responsive).useIsSpatial
local Menu = FoundationModule.Menu
local OverlayProvider = FoundationModule.OverlayProvider
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local InputSize = FoundationModule.Enums.InputSize

local function getVROverlaySurfaceGui() --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: CoreGui (copy)
	local LuaAppScreenGui = CoreGui:FindFirstChild("LuaAppScreenGui")
	
	return if LuaAppScreenGui then LuaAppScreenGui:FindFirstChild("MainAppScreen_SurfaceGui") else nil
end

local function convertToMenuItems(MenuItems, Callback)
	-- upvalues: DashModule (copy)
	return DashModule.map(MenuItems, function(p1)
		-- upvalues: DashModule (upval), Callback (copy)
		return {
			items = DashModule.map(p1.items, function(p2)
				-- upvalues: Callback (upval)
				local DisplayValue = p2.displayValue
				
				return {
					id = p2.id,
					onActivated = function()
						-- upvalues: Callback (upval), p2 (copy)
						Callback()
						p2.onActivated()
					end,
					isDisabled = p2.isDisabled,
					text = DisplayValue.text or "",
					icon = DisplayValue.icon
				}
			end)
		}
	end)
end

return function(p1)
	-- upvalues: UseIsSpatialFunction (copy), ReactModule (copy), CoreGui (copy), convertToMenuItems (copy), OverlayProvider (copy), Menu (copy), PopoverAlign (copy), InputSize (copy), getVROverlaySurfaceGui (copy)
	local UseIsSpatialResult = UseIsSpatialFunction()
	
	return (ReactModule.createElement(OverlayProvider, {
		gui = ReactModule.useMemo(function()
			-- upvalues: UseIsSpatialResult (copy), CoreGui (upval), getVROverlaySurfaceGui (upval)
			if UseIsSpatialResult then
				return getVROverlaySurfaceGui()
			else
				return nil
			end
		end, { UseIsSpatialResult })
	}, {
		Menu = ReactModule.createElement(Menu, {
			isOpen = p1.isOpen,
			align = p1.align or PopoverAlign.End,
			anchorRef = p1.anchorRef,
			items = ReactModule.useMemo(function()
				-- upvalues: convertToMenuItems (upval), p1 (copy)
				return convertToMenuItems(p1.menuItems, p1.closeMenu)
			end, { p1.menuItems, p1.closeMenu }),
			onPressedOutside = p1.closeMenu,
			ref = p1.menuRef,
			size = InputSize.Medium
		})
	}))
end