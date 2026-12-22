local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CreateHoldGestureModule = require(Parent.AppFocus.createHoldGesture)
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local PreloadContentModule = require(Parent.ContentPreload.preloadContent)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local Tile = require(Parent.Host.createLogger)("Tile")

local function _(): boolean
	-- upvalues: GetInputStoreModule (copy)
	return GetInputStoreModule().getPreferredInput(false) == "Pointer"
end

return function(p1)
	-- upvalues: SignalsModule (copy), Tile (copy), CreateHoldGestureModule (copy), PreloadContentModule (copy), GetRuntimeHostFunction (copy), GetInputStoreModule (copy), TypedTutilsModule (copy)
	local v1 = nil
	
	local function _()
		-- upvalues: v1 (ref), SignalsModule (upval)
		local v2 = v1
		
		if v2 == nil then
			local Signal, Signal2 = SignalsModule.createSignal(false)
			local config = { read = Signal, write = Signal2 }
			v1 = config
			
			return config
		else
			return v2
		end
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Flag = false
	local v2 = nil
	local v3 = nil
	local Target = nil
	local KeyCode = nil
	local FocusNavigationEventName = nil
	local HasOnTouchLongPress = false
	local HoldActionConfig = nil
	local Flag1 = false
	
	local _ = function()
		-- upvalues: v3 (ref), Target (ref)
		local v4 = v3
		v3 = nil
		Target = nil
		
		if v4 then
			v4.stop()
		end
	end
	
	local function refreshGesture()
		-- upvalues: Flag1 (ref), p1 (copy), v2 (ref), HoldActionConfig (ref), Tile (upval), v3 (ref), Target (ref), KeyCode (ref), FocusNavigationEventName (ref), HasOnTouchLongPress (ref), Flag (ref), CreateHoldGestureModule (upval)
		if not Flag1 then return end
		local InputsResult = p1.inputs(false)
		local HoldActionConfig1 = InputsResult.holdActionConfig
		local Target1 = v2
		local KeyCode1 = if HoldActionConfig1 then HoldActionConfig1.keyCode else nil
		local FocusNavigationEventName1 = if HoldActionConfig1 then HoldActionConfig1.focusNavigationEventName else nil
		local HasFocusNavigationEventName: boolean = KeyCode1 ~= nil and FocusNavigationEventName1 ~= nil
		
		if HoldActionConfig1 ~= nil and not HasFocusNavigationEventName and HoldActionConfig1 ~= HoldActionConfig then
			HoldActionConfig = HoldActionConfig1
			Tile.warning("a hold config needs a key and an event name; no key hold is armed", {
				hasKey = KeyCode1 ~= nil,
				eventName = FocusNavigationEventName1
			})
		end
		if not HasFocusNavigationEventName then
			KeyCode1 = nil
			FocusNavigationEventName1 = nil
		end
		local HasOnTouchLongPress1 = InputsResult.onTouchLongPress ~= nil
		
		if Target1 == nil or not HasFocusNavigationEventName and not HasOnTouchLongPress1 then
			local v4 = v3
			v3 = nil
			Target = nil
			
			if v4 then
				v4.stop()
			end
			return
		else
			if v3 == nil or Target1 ~= Target or KeyCode1 ~= KeyCode or FocusNavigationEventName1 ~= FocusNavigationEventName or HasOnTouchLongPress1 ~= HasOnTouchLongPress then
				local v5 = v3
				v3 = nil
				Target = nil
				
				if v5 then
					v5.stop()
				end
				if not HasOnTouchLongPress1 and not Flag then return end
				Target = Target1
				KeyCode = KeyCode1
				FocusNavigationEventName = FocusNavigationEventName1
				HasOnTouchLongPress = HasOnTouchLongPress1
				v3 = CreateHoldGestureModule({
					suppressPressFrom = "complete",
					target = Target1,
					action = if HasFocusNavigationEventName then "HoldToPlay" else nil,
					eventName = FocusNavigationEventName1,
					keyCodes = if KeyCode1 == nil then nil else { KeyCode1 },
					hasTouch = HasOnTouchLongPress1,
					enabled = function(p2): boolean
						-- upvalues: p1 (upval)
						return p2 ~= "Touch" or not p1.inputs(false).isDisabled
					end,
					onHold = function(p2)
						-- upvalues: p1 (upval), Target1 (copy)
						local InputsResult = p1.inputs(false)
						
						if p2 == "Touch" then
							if InputsResult.onTouchLongPress then
								InputsResult.onTouchLongPress()
								
								return
							end
						elseif InputsResult.onHoldCompleted then
							InputsResult.onHoldCompleted(Target1)
						end
					end
				})
			end
			if v3 then
				v3.setSelected(Flag)
			end
		end
	end
	
	local InputsFunction = p1.inputs
	p1.whileAttached(function(p2)
		-- upvalues: Flag1 (ref), v3 (ref), Target (ref), InputsFunction (copy), refreshGesture (copy), PreloadContentModule (upval)
		Flag1 = true
		p2.onDispose(function()
			-- upvalues: Flag1 (upval), v3 (upval), Target (upval)
			Flag1 = false
			local v4 = v3
			v3 = nil
			Target = nil
			
			if v4 then
				v4.stop()
			end
		end)
		local Image = nil
		local Callback = nil
		p2.onDispose(function()
			-- upvalues: Callback (ref)
			if Callback then
				Callback()
				Callback = nil
			end
		end)
		p2.effect(function(p3)
			-- upvalues: InputsFunction (upval), refreshGesture (upval), Image (ref), Callback (ref), PreloadContentModule (upval)
			local Image1 = InputsFunction(p3).image
			refreshGesture()
			
			if Image1 == Image then return end
			Image = Image1
			
			if Callback then
				Callback()
				Callback = nil
			end
			if Image1 then
				Callback = PreloadContentModule(Image1, function() end)
			end
		end)
	end)
	
	local function onGuiObjectChanged(p2)
		-- upvalues: v2 (ref), refreshGesture (copy), p1 (copy)
		if p2 ~= v2 then
			v2 = p2
			refreshGesture()
		end
		local SetGuiObjectFunction: (any) -> () = p1.inputs(false).setGuiObject
		
		if SetGuiObjectFunction then
			SetGuiObjectFunction(p2)
		end
	end
	
	local v4 = nil
	local OnGuiObjectChanged = onGuiObjectChanged
	
	local _ = function(Callback)
		-- upvalues: onGuiObjectChanged (copy), v4 (ref), OnGuiObjectChanged (ref), v2 (ref), refreshGesture (copy), p1 (copy)
		return function(p2)
			-- upvalues: Callback (copy), onGuiObjectChanged (upval), v4 (upval), OnGuiObjectChanged (upval), v2 (upval), refreshGesture (upval), p1 (upval)
			local CallbackResult = Callback(p2)
			
			if CallbackResult == nil then
				return onGuiObjectChanged
			end
			if CallbackResult ~= v4 then
				v4 = CallbackResult
				
				OnGuiObjectChanged = function(p3)
					-- upvalues: v2 (upval), refreshGesture (upval), p1 (upval), CallbackResult (copy)
					if p3 ~= v2 then
						v2 = p3
						refreshGesture()
					end
					local SetGuiObjectFunction: (any) -> () = p1.inputs(false).setGuiObject
					
					if SetGuiObjectFunction then
						SetGuiObjectFunction(p3)
					end
					CallbackResult(p3)
				end
			end
			return OnGuiObjectChanged
		end
	end
	
	local DefaultFocusRef = p1.defaultFocusRef
	local config = {
		content = InputsFunction,
		insetImage = function(p2)
			-- upvalues: InputsFunction (copy)
			local InputsResult = InputsFunction(p2)
			
			return if InputsResult.imagePadding == nil or InputsResult.image == nil then nil else InputsResult.image
		end,
		isHovered = function(p2)
			-- upvalues: InputsFunction (copy), v1 (ref), SignalsModule (upval)
			local IsHovered = InputsFunction(p2).isHovered
			
			if IsHovered ~= nil then
				return IsHovered
			end
			local v5 = v1
			local v6 = nil
			
			if v5 == nil then
				local Signal, Signal2 = SignalsModule.createSignal(false)
				local config = { read = Signal, write = Signal2 }
				v1 = config
				v6 = config
			else
				v6 = v5
			end
			return v6.read(p2)
		end,
		isBottomButtonHovered = Signal,
		shouldShowHoverState = function(p2)
			-- upvalues: InputsFunction (copy), v1 (ref), SignalsModule (upval)
			local Inverted = not not InputsFunction(p2).enableLegacyHoverState
			
			if Inverted then
				local IsHovered = InputsFunction(p2).isHovered
				
				if IsHovered ~= nil then
					return IsHovered
				end
				local v5 = v1
				local v6 = nil
				
				if v5 == nil then
					local Signal, Signal2 = SignalsModule.createSignal(false)
					local config = { read = Signal, write = Signal2 }
					v1 = config
					v6 = config
				else
					v6 = v5
				end
				Inverted = v6.read(p2)
			end
			return Inverted
		end,
		textSizeOffset = GetRuntimeHostFunction().getDisplayStore().getTextSizeOffset,
		onMouseEnter = function()
			-- upvalues: GetInputStoreModule (upval), p1 (copy), v1 (ref), SignalsModule (upval)
			if GetInputStoreModule().getPreferredInput(false) == "Pointer" then
				if p1.inputs(false).isHovered == nil then
					local v5 = v1
					local v6 = nil
					
					if v5 == nil then
						local Signal, Signal2 = SignalsModule.createSignal(false)
						local config = { read = Signal, write = Signal2 }
						v1 = config
						v6 = config
					else
						v6 = v5
					end
					v6.write(true)
				end
				local InputsResult = p1.inputs(false)
				
				if InputsResult.onMouseEnter then
					InputsResult.onMouseEnter()
				end
			end
		end,
		onMouseLeave = function()
			-- upvalues: v1 (ref), p1 (copy)
			if v1 then
				v1.write(false)
			end
			local InputsResult = p1.inputs(false)
			
			if InputsResult.onMouseLeave then
				InputsResult.onMouseLeave()
			end
		end,
		onSelectionGained = function()
			-- upvalues: Flag (ref), refreshGesture (copy), p1 (copy)
			Flag = true
			refreshGesture()
			local InputsResult = p1.inputs(false)
			
			if InputsResult.onSelectionGained then
				InputsResult.onSelectionGained()
			end
		end,
		onSelectionLost = function()
			-- upvalues: Flag (ref), refreshGesture (copy), p1 (copy)
			Flag = false
			refreshGesture()
			local InputsResult = p1.inputs(false)
			
			if InputsResult.onSelectionLost then
				InputsResult.onSelectionLost()
			end
		end,
		onGuiStateChanged = function(p2)
			-- upvalues: p1 (copy)
			local OnGuiStateChangedFunction: (any) -> () = p1.inputs(false).onGuiStateChanged
			
			if OnGuiStateChangedFunction then
				OnGuiStateChangedFunction(p2)
			end
		end,
		onActivated = function()
			-- upvalues: v3 (ref), p1 (copy)
			if v3 ~= nil and v3.consumePress() then return end
			local OnActivatedFunction: () -> () = p1.inputs(false).onActivated
			
			if OnActivatedFunction then
				OnActivatedFunction()
			end
		end,
		onBottomButtonMouseEnter = function()
			-- upvalues: Signal2 (copy)
			Signal2(true)
		end,
		onBottomButtonMouseLeave = function()
			-- upvalues: Signal2 (copy)
			Signal2(false)
		end,
		onGuiObjectChanged = onGuiObjectChanged,
		rootRef = function(p2)
			-- upvalues: DefaultFocusRef (copy), onGuiObjectChanged (copy), v4 (ref), OnGuiObjectChanged (ref), v2 (ref), refreshGesture (copy), p1 (copy)
			local CallbackResult = DefaultFocusRef(p2)
			
			if CallbackResult == nil then
				return onGuiObjectChanged
			end
			if CallbackResult ~= v4 then
				v4 = CallbackResult
				
				OnGuiObjectChanged = function(p3)
					-- upvalues: v2 (upval), refreshGesture (upval), p1 (upval), CallbackResult (copy)
					if p3 ~= v2 then
						v2 = p3
						refreshGesture()
					end
					local SetGuiObjectFunction: (any) -> () = p1.inputs(false).setGuiObject
					
					if SetGuiObjectFunction then
						SetGuiObjectFunction(p3)
					end
					CallbackResult(p3)
				end
			end
			return OnGuiObjectChanged
		end
	}
	
	return TypedTutilsModule.shallowMemo(function(p2)
		-- upvalues: config (copy), InputsFunction (copy), v1 (ref), SignalsModule (upval)
		local P12 = p2 or false
		local InputsResult = InputsFunction(P12)
		local config1 = {
			content = config.content(P12),
			insetImage = if InputsResult.imagePadding == nil or InputsResult.image == nil then nil else InputsResult.image
		}
		local IsHovered = InputsFunction(P12).isHovered
		local IsHovered1 = nil
		
		if IsHovered == nil then
			local v5 = v1
			local v6 = nil
			
			if v5 == nil then
				local Signal, Signal2 = SignalsModule.createSignal(false)
				local config2 = { read = Signal, write = Signal2 }
				v1 = config2
				v6 = config2
			else
				v6 = v5
			end
			IsHovered1 = v6.read(P12)
		else
			IsHovered1 = IsHovered
		end
		config1.isHovered = IsHovered1
		config1.isBottomButtonHovered = config.isBottomButtonHovered(P12)
		local Inverted = not not InputsFunction(P12).enableLegacyHoverState
		
		if Inverted then
			local IsHovered2 = InputsFunction(P12).isHovered
			
			if IsHovered2 == nil then
				local v7 = v1
				local v8 = nil
				
				if v7 == nil then
					local Signal1, Signal2_1 = SignalsModule.createSignal(false)
					local config3 = { read = Signal1, write = Signal2_1 }
					v1 = config3
					v8 = config3
				else
					v8 = v7
				end
				Inverted = v8.read(P12)
			else
				Inverted = IsHovered2
			end
		end
		config1.shouldShowHoverState = Inverted
		config1.textSizeOffset = config.textSizeOffset(P12)
		config1.rootRef = config.rootRef(P12)
		config1.onMouseEnter = config.onMouseEnter
		config1.onMouseLeave = config.onMouseLeave
		config1.onSelectionGained = config.onSelectionGained
		config1.onSelectionLost = config.onSelectionLost
		config1.onGuiStateChanged = config.onGuiStateChanged
		config1.onActivated = config.onActivated
		config1.onBottomButtonMouseEnter = config.onBottomButtonMouseEnter
		config1.onBottomButtonMouseLeave = config.onBottomButtonMouseLeave
		config1.onGuiObjectChanged = config.onGuiObjectChanged
		
		return config1
	end)
end