-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local UserInputService = game:GetService("UserInputService")
local AppShortcutBar1 = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar1.Parent
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local UIBloxModule = require(Parent.UIBlox)
local UseFocusedTextBoxFunction = require(Parent.FocusNavigationUtils).useFocusedTextBox
local ShortcutBar = UIBloxModule.App.Navigation.ShortcutBar
local DisableAppShortcutBarAndroidTV = game:DefineFastFlag("DisableAppShortcutBarAndroidTV", false)
local FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled = require(AppShortcutBar1.Flags).FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled
local FFlagUnifyShortcutBarUnifiedIXPExposure = require(Parent.SharedFlags).FFlagUnifyShortcutBarUnifiedIXPExposure
local UseStickyShortcutBarExposureLoggingModule = require(AppShortcutBar1.Hooks.useStickyShortcutBarExposureLogging)

function AppShortcutBar(Frame: Frame)
	-- upvalues: UseFocusedTextBoxFunction (copy), ResponsiveModule (copy), ReactModule (copy), UserInputService (copy), DisableAppShortcutBarAndroidTV (copy), FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled (copy), FFlagUnifyShortcutBarUnifiedIXPExposure (copy), UseStickyShortcutBarExposureLoggingModule (copy), ShortcutBar (copy)
	local Position = if Frame.Position then Frame.Position else UDim2.fromScale(0.5, 0)
	local AnchorPoint = if Frame.AnchorPoint then Frame.AnchorPoint else Vector2.new(0.5, 0)
	local UseFocusedTextBoxResult = UseFocusedTextBoxFunction()
	local UseLastInputResult = ResponsiveModule.useLastInput()
	local UseStateResult, UseStateResult2 = ReactModule.useState(UseLastInputResult ~= ResponsiveModule.Input.Directional or UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.Thumbstick1))
	
	if DisableAppShortcutBarAndroidTV then
		ReactModule.useEffect(function()
			-- upvalues: UserInputService (upval), UseStateResult2 (copy), UseLastInputResult (copy), ResponsiveModule (upval)
			local LastInputTypeChangedConnection = UserInputService.LastInputTypeChanged:Connect(function()
				-- upvalues: UseStateResult2 (upval), UseLastInputResult (upval), ResponsiveModule (upval), UserInputService (upval)
				UseStateResult2(UseLastInputResult ~= ResponsiveModule.Input.Directional or UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.Thumbstick1))
			end)
			
			return function()
				-- upvalues: LastInputTypeChangedConnection (copy)
				LastInputTypeChangedConnection:Disconnect()
			end
		end, { UseLastInputResult })
	end
	local NoDisableAppShortcutBarAndroidTV = #Frame.items > 0 and (not UseFocusedTextBoxResult and (not DisableAppShortcutBarAndroidTV or UseStateResult))
	local Inverted = not ResponsiveModule.useBreakpointXOrSmaller(ResponsiveModule.Keys.Small)
	local Inverted1 = not ResponsiveModule.useBreakpointYOrSmaller(ResponsiveModule.Keys.XSmall)
	local Inverted1_1: boolean = NoDisableAppShortcutBarAndroidTV and (Inverted and Inverted1)
	
	if FFlagEnableStickyShortcutBarOnAllPlatformsIxpEnabled and not FFlagUnifyShortcutBarUnifiedIXPExposure then
		UseStickyShortcutBarExposureLoggingModule(Inverted1_1)
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromScale(0, 0),
		Size = if Frame.Size then Frame.Size else UDim2.fromScale(1, 1)
	}, if Inverted1_1 then ReactModule.createElement(ShortcutBar, {
		items = Frame.items,
		position = Position,
		anchorPoint = AnchorPoint
	}) else nil)
end

return AppShortcutBar