-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ControlStateModule = require(Foundation.Enums.ControlState)
local _ = require(Foundation.Enums.ControlStateEvent)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Components.Types)
local Map = {
	[Enum.GuiState.Idle] = ControlStateModule.Default,
	[Enum.GuiState.Hover] = ControlStateModule.Hover,
	[Enum.GuiState.Press] = ControlStateModule.Pressed,
	[Enum.GuiState.NonInteractable] = ControlStateModule.Disabled
}

local function assignRef(Callback: (any) -> (), Current) --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	if typeof(Callback) == "function" then
		Callback(Current)
		
		return
	end
	if Callback ~= nil then
		Callback.current = Current
	end
end

local function setControlState(Current, ControlState)
	-- upvalues: ControlStateModule (copy)
	if Current.isSelected then
		if ControlState == ControlStateModule.Default or ControlState == ControlStateModule.Hover then
			ControlState = ControlStateModule.Selected
		elseif ControlState == ControlStateModule.Pressed then
			ControlState = ControlStateModule.SelectedPressed
		end
	end
	if Current.controlState == ControlState then return end
	Current.controlState = ControlState
	
	if Current.onStateChanged ~= nil then
		Current.onStateChanged(ControlState)
	end
end

return function(p1, OnStateChanged)
	-- upvalues: ReactModule (copy), ControlStateModule (copy), Map (copy), assignRef (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = {
			isSelected = false,
			connections = nil,
			controlState = ControlStateModule.Initialize,
			onStateChanged = OnStateChanged
		}
	end
	UseRefResult.current.onStateChanged = OnStateChanged
	
	return ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), p1 (copy), Map (upval), ControlStateModule (upval), assignRef (upval)
		local Current1 = UseRefResult.current
		assignRef(p1, Current)
		local Connections = Current1.connections
		
		if Connections ~= nil then
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			Current1.connections = nil
		end
		if Current == nil then return end
		local Entry = Map[Current.GuiState]
		
		if Current1.isSelected then
			if Entry == ControlStateModule.Default or Entry == ControlStateModule.Hover then
				Entry = ControlStateModule.Selected
			elseif Entry == ControlStateModule.Pressed then
				Entry = ControlStateModule.SelectedPressed
			end
		end
		if Current1.controlState ~= Entry then
			Current1.controlState = Entry
			
			if Current1.onStateChanged ~= nil then
				Current1.onStateChanged(Entry)
			end
		end
		Current1.connections = {
			Current:GetPropertyChangedSignal("GuiState"):Connect(function()
				-- upvalues: Current1 (copy), Map (upval), Current (copy), ControlStateModule (upval)
				local Entry = Map[Current.GuiState]
				
				if Current1.isSelected then
					if Entry == ControlStateModule.Default or Entry == ControlStateModule.Hover then
						Entry = ControlStateModule.Selected
					elseif Entry == ControlStateModule.Pressed then
						Entry = ControlStateModule.SelectedPressed
					end
				end
				if Current1.controlState == Entry then return end
				Current1.controlState = Entry
				
				if Current1.onStateChanged ~= nil then
					Current1.onStateChanged(Entry)
				end
			end),
			Current.SelectionGained:Connect(function()
				-- upvalues: Current1 (copy), ControlStateModule (upval)
				Current1.isSelected = true
				local ControlState = Current1.controlState
				
				if Current1.isSelected then
					if ControlState == ControlStateModule.Default or ControlState == ControlStateModule.Hover then
						ControlState = ControlStateModule.Selected
					elseif ControlState == ControlStateModule.Pressed then
						ControlState = ControlStateModule.SelectedPressed
					end
				end
				if Current1.controlState == ControlState then return end
				Current1.controlState = ControlState
				
				if Current1.onStateChanged ~= nil then
					Current1.onStateChanged(ControlState)
				end
			end),
			Current.SelectionLost:Connect(function()
				-- upvalues: Current1 (copy), ControlStateModule (upval)
				Current1.isSelected = false
				local ControlState = Current1.controlState
				
				if Current1.isSelected then
					if ControlState == ControlStateModule.Default or ControlState == ControlStateModule.Hover then
						ControlState = ControlStateModule.Selected
					elseif ControlState == ControlStateModule.Pressed then
						ControlState = ControlStateModule.SelectedPressed
					end
				end
				if Current1.controlState == ControlState then return end
				Current1.controlState = ControlState
				
				if Current1.onStateChanged ~= nil then
					Current1.onStateChanged(ControlState)
				end
			end)
		}
	end, { p1 })
end