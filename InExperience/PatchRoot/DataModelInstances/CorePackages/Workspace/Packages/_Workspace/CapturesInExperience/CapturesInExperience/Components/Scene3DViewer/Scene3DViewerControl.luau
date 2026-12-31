local Parent = script.Parent.Parent.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.useScene3DViewerToggle)
local View = FoundationModule.View
local ControlState = FoundationModule.Enums.ControlState
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance
local config = {
	[Enum.GuiState.Idle] = ControlState.Default,
	[Enum.GuiState.Hover] = ControlState.Hover,
	[Enum.GuiState.Press] = ControlState.Pressed,
	[Enum.GuiState.NonInteractable] = ControlState.Disabled
}

return function(p1)
	-- upvalues: ReactModule (copy), config (copy), ControlState (copy), View (copy), StateLayerAffordance (copy)
	local Toggle = p1.toggle
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), Toggle (copy), config (upval), ControlState (upval)
		local Current = UseRefResult.current
		
		if Current == nil then
			return nil
		else
			local SelectionLostConnection = Current.SelectionLost:Connect(function()
				-- upvalues: Toggle (upval), config (upval), Current (copy), ControlState (upval)
				Toggle.onSelectionLost(config[Current.GuiState] or ControlState.Default)
			end)
			
			return function()
				-- upvalues: SelectionLostConnection (copy)
				SelectionLostConnection:Disconnect()
			end
		end
	end, { Toggle.onSelectionLost })
	
	return ReactModule.createElement(View, {
		testId = "Scene3DViewerControl",
		tag = "size-full",
		ZIndex = p1.ZIndex,
		isDisabled = not Toggle.isViewable,
		selection = { Selectable = Toggle.isViewable },
		stateLayer = { affordance = StateLayerAffordance.None },
		onStateChanged = Toggle.onStateChanged,
		onActivated = Toggle.onActivated,
		ref = UseRefResult
	})
end