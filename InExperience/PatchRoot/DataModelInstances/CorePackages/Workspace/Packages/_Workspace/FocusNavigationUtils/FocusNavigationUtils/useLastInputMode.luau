-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local ReactModule = require(Parent.React)
local UseLastInputMethodModule = require(script.Parent.useLastInputMethod)
local UseFocusedTextBoxModule = require(script.Parent.useFocusedTextBox)
local VRService = require(Parent.MockableProxyServices).VRService
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagFixSelectionWithWebViews = SharedFlagsModule.FFlagFixSelectionWithWebViews
local FFlagEnableFocusNavTelemetry = SharedFlagsModule.FFlagEnableFocusNavTelemetry
local FFlagUAFocusEntryArrowsOnly = SharedFlagsModule.FFlagUAFocusEntryArrowsOnly
local Config = {
	Keyboard = "Focus",
	Gamepad = "Focus",
	Mouse = "Cursor",
	Touch = "Cursor",
	None = "None"
}
local Set = {
	[Enum.KeyCode.Up] = true,
	[Enum.KeyCode.Down] = true,
	[Enum.KeyCode.Left] = true,
	[Enum.KeyCode.Right] = true,
	[Enum.KeyCode.W] = true,
	[Enum.KeyCode.A] = true,
	[Enum.KeyCode.S] = true,
	[Enum.KeyCode.D] = true,
	[Enum.KeyCode.Escape] = true
}
local Set1 = {
	[Enum.KeyCode.Up] = true,
	[Enum.KeyCode.Down] = true,
	[Enum.KeyCode.Left] = true,
	[Enum.KeyCode.Right] = true
}

return function()
	-- upvalues: UseLastInputMethodModule (copy), Config (copy), UseFocusedTextBoxModule (copy), ReactModule (copy), GamepadService (copy), FFlagEnableFocusNavTelemetry (copy), UserInputService (copy), FFlagFixSelectionWithWebViews (copy), GuiService (copy), Set (copy), FFlagUAFocusEntryArrowsOnly (copy), Set1 (copy), VRService (copy)
	local UseLastInputMethodModuleResult = UseLastInputMethodModule()
	local Setting = Config[UseLastInputMethodModuleResult]
	local UseFocusedTextBoxModuleResult = UseFocusedTextBoxModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(GamepadService.GamepadCursorEnabled)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(if UseLastInputMethodModuleResult == "Keyboard" then "Cursor" else Setting)
	local UseRefResult1 = if FFlagEnableFocusNavTelemetry then ReactModule.useRef(nil) else nil
	ReactModule.useEffect(function()
		-- upvalues: UserInputService (upval), FFlagFixSelectionWithWebViews (upval), GuiService (upval), Set (upval), FFlagUAFocusEntryArrowsOnly (upval), Set1 (upval), UseFocusedTextBoxModuleResult (copy), FFlagEnableFocusNavTelemetry (upval), UseRefResult1 (ref), UseStateResult2_1 (copy)
		local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: FFlagFixSelectionWithWebViews (upval), GuiService (upval), Set (upval), FFlagUAFocusEntryArrowsOnly (upval), Set1 (upval), UseFocusedTextBoxModuleResult (upval), FFlagEnableFocusNavTelemetry (upval), UseRefResult1 (upval), UseStateResult2_1 (upval)
			local NoFFlagFixSelectionWithWebViews = not FFlagFixSelectionWithWebViews or GuiService.CoreGuiNavigationEnabled
			
			if not (if FFlagUAFocusEntryArrowsOnly and game.GameId == 0 then Set1 else Set)[Input.KeyCode] or UseFocusedTextBoxModuleResult ~= nil or not NoFFlagFixSelectionWithWebViews then
				UseStateResult2_1(false)
				
				return
			end
			if FFlagEnableFocusNavTelemetry and UseRefResult1 then
				UseRefResult1.current = Input.KeyCode
			end
			UseStateResult2_1(true)
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy)
			InputBeganConnection:Disconnect()
		end
	end, { UseFocusedTextBoxModuleResult })
	ReactModule.useEffect(function()
		-- upvalues: GamepadService (upval), UseStateResult2 (copy)
		local Connection = GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function()
			-- upvalues: UseStateResult2 (upval), GamepadService (upval)
			UseStateResult2(GamepadService.GamepadCursorEnabled)
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {})
	
	if VRService.VREnabled then
		Setting = "Cursor"
	elseif UseLastInputMethodModuleResult == "Keyboard" then
		Setting = if UseStateResult1 or UseRefResult.current == "Focus" then "Focus" else "Cursor"
	elseif UseLastInputMethodModuleResult == "Gamepad" then
		Setting = if UseStateResult then "Cursor" else "Focus"
	end
	UseRefResult.current = Setting
	
	if FFlagEnableFocusNavTelemetry and UseRefResult1 and Setting == "Focus" and UseLastInputMethodModuleResult == "Keyboard" then
		return Setting, UseRefResult1.current
	else
		return Setting
	end
end