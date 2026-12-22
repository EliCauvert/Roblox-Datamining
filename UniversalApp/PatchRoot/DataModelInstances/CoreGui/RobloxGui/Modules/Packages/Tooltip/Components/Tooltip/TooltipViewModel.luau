local Components = script:FindFirstAncestor("Components")
local GetRuntimeHostFunction = require(Components.Parent.Parent.Host.RuntimeHost).getRuntimeHost
local TooltipContentModule = require(Components.TooltipContent)

return function(p1)
	-- upvalues: TooltipContentModule (copy), GetRuntimeHostFunction (copy), Components (copy)
	local v1 = nil
	
	local function shownContent(p2)
		-- upvalues: v1 (ref), p1 (copy)
		local v2 = v1
		
		if v2 == nil then
			local InputsResult = p1.inputs(p2)
			
			return { title = InputsResult.title, text = InputsResult.text }
		else
			return { title = v2.title, text = v2.text }
		end
	end
	
	local Tooltip = p1.tethered("tooltip")
	local IsOpenFunction = Tooltip.isOpen
	local Mode = "hover"
	local Flag = false
	local Flag1 = false
	local AnchorRef = p1.peekInputs().anchorRef
	
	local function close()
		-- upvalues: Tooltip (copy)
		Tooltip.close()
	end
	
	local v2 = nil
	local Controller = {
		isOpen = IsOpenFunction,
		ref = function(p2)
			-- upvalues: v2 (ref), IsOpenFunction (copy)
			if p2 == nil and v2 ~= nil and not IsOpenFunction(false) then
				local Callback: () -> () = v2
				v2 = nil
				Callback()
			end
		end
	}
	local LazyChild, LazyChild2 = p1.createLazyChild(TooltipContentModule.definition, function(p2)
		-- upvalues: IsOpenFunction (copy), shownContent (copy), p1 (copy), Mode (ref), close (copy), Controller (copy)
		local _ = IsOpenFunction(p2)
		local ShownContentResult = shownContent(p2)
		
		return {
			title = ShownContentResult.title,
			text = ShownContentResult.text,
			side = p1.inputs(p2).side,
			align = p1.inputs(p2).align,
			mode = Mode,
			onClose = close,
			controller = Controller
		}
	end)
	
	local function openContent(p2)
		-- upvalues: IsOpenFunction (copy), LazyChild (copy)
		return if IsOpenFunction(p2) then LazyChild(p2) else nil
	end
	
	local DelayResult = nil
	local Callback = nil
	
	local function _()
		-- upvalues: DelayResult (ref)
		local Callback: () -> () = DelayResult
		DelayResult = nil
		
		if Callback ~= nil then
			Callback()
		end
	end
	
	local _ = function()
		-- upvalues: DelayResult (ref), Flag (ref), Flag1 (ref), Tooltip (copy)
		local Callback: () -> () = DelayResult
		DelayResult = nil
		
		if Callback ~= nil then
			Callback()
		end
		Flag = false
		Flag1 = false
		Tooltip.close()
	end
	
	local function open(p2, p3)
		-- upvalues: Tooltip (copy), p1 (copy), v1 (ref), Mode (ref), v2 (ref), LazyChild2 (copy)
		if not Tooltip.isOpen(false) and p1.attached(false) then
			v1 = p3
			Mode = p2
			Tooltip.toggle()
			
			if not Tooltip.isOpen(false) then
				v1 = nil
				Mode = "hover"
			elseif v2 == nil then
				v2 = LazyChild2()
				
				return
			end
		end
	end
	
	local function toggle(p2)
		-- upvalues: DelayResult (ref), Tooltip (copy), Flag1 (ref), Flag (ref), open (copy)
		local Callback: () -> () = DelayResult
		DelayResult = nil
		
		if Callback ~= nil then
			Callback()
		end
		if Tooltip.isOpen(false) then
			Flag1 = Flag
			Tooltip.close()
			
			return
		else
			Flag1 = false
			open("pinned", p2)
		end
	end
	
	local function onGuiState(GuiState)
		-- upvalues: Flag (ref), p1 (copy), Flag1 (ref), open (copy), DelayResult (ref), Callback (ref), Tooltip (copy)
		if GuiState == Enum.GuiState.Hover then
			Flag = true
			local PeekInputsResult = p1.peekInputs()
			
			if not Flag1 and (PeekInputsResult.title ~= "" or (PeekInputsResult.text or "") ~= "") then
				local HoverDelay: number = PeekInputsResult.hoverDelay
				
				if HoverDelay == nil or HoverDelay <= 0 then
					open("hover")
					
					return
				end
				if DelayResult == nil and Callback ~= nil then
					Callback(HoverDelay)
					
					return
				end
			end
		elseif GuiState == Enum.GuiState.Idle or GuiState == Enum.GuiState.NonInteractable then
			local Callback1: () -> () = DelayResult
			DelayResult = nil
			
			if Callback1 ~= nil then
				Callback1()
			end
			if Flag then
				Tooltip.close()
			end
			Flag = false
			Flag1 = false
		end
	end
	
	local _ = function(Object)
		-- upvalues: Tooltip (copy)
		if Object.Parent == nil or not Object:IsDescendantOf(game) then
			Tooltip.close()
		end
	end
	
	local v3 = nil
	local Callback1 = nil
	p1.whileAttached(function(p2)
		-- upvalues: onGuiState (copy), close (copy), Tooltip (copy), Callback (ref), DelayResult (ref), GetRuntimeHostFunction (upval), Flag (ref), Flag1 (ref), open (copy), Callback1 (ref), AnchorRef (copy), v3 (ref)
		local List = {}
		
		local function _()
			-- upvalues: List (copy)
			for _, Connection in List do
				Connection:Disconnect()
			end
			table.clear(List)
		end
		
		local function bind(Object)
			-- upvalues: List (copy), onGuiState (upval), close (upval), Tooltip (upval)
			for _, Connection in List do
				Connection:Disconnect()
			end
			table.clear(List)
			
			if Object ~= nil then
				table.insert(List, Object:GetPropertyChangedSignal("GuiState"):Connect(function()
					-- upvalues: onGuiState (upval), Object (copy)
					onGuiState(Object.GuiState)
				end))
				table.insert(List, Object.Destroying:Connect(close))
				table.insert(List, Object.AncestryChanged:Connect(function()
					-- upvalues: Object (copy), Tooltip (upval)
					if Object.Parent == nil or not Object:IsDescendantOf(game) then
						Tooltip.close()
					end
				end))
				
				return
			end
		end
		
		Callback = function(p3)
			-- upvalues: DelayResult (upval), GetRuntimeHostFunction (upval), Flag (upval), Flag1 (upval), open (upval)
			DelayResult = GetRuntimeHostFunction().clock.delay(p3, function()
				-- upvalues: DelayResult (upval), Flag (upval), Flag1 (upval), open (upval)
				DelayResult = nil
				
				if Flag and not Flag1 then
					open("hover")
				end
			end)
		end
		
		Callback1 = bind
		bind(if AnchorRef == nil then v3 else AnchorRef.current)
		p2.onDispose(function()
			-- upvalues: Callback1 (upval), Callback (upval), List (copy), DelayResult (upval), Flag (upval), Flag1 (upval), Tooltip (upval)
			Callback1 = nil
			Callback = nil
			
			for _, Connection in List do
				Connection:Disconnect()
			end
			table.clear(List)
			local Callback2: () -> () = DelayResult
			DelayResult = nil
			
			if Callback2 ~= nil then
				Callback2()
			end
			Flag = false
			Flag1 = false
			Tooltip.close()
		end)
	end)
	local RegisterResult = nil
	local Flag2 = false
	p1.scope.onDispose(function()
		-- upvalues: Flag2 (ref), RegisterResult (ref)
		Flag2 = true
		
		if RegisterResult then
			RegisterResult()
			RegisterResult = nil
		end
	end)
	
	return {
		content = openContent,
		isOpen = IsOpenFunction,
		anchorRef = function(_)
			-- upvalues: AnchorRef (copy)
			return AnchorRef
		end,
		inputs = p1.inputs,
		onAnchorRef = function(p3)
			-- upvalues: AnchorRef (copy), Flag2 (ref), RegisterResult (ref), DelayResult (ref), Flag (ref), Flag1 (ref), Tooltip (copy), v3 (ref), Components (upval), toggle (copy), Callback1 (ref)
			if AnchorRef ~= nil or Flag2 then return end
			local HasRegisterResult = RegisterResult ~= nil
			
			if RegisterResult then
				RegisterResult()
				RegisterResult = nil
			end
			if HasRegisterResult then
				local Callback: () -> () = DelayResult
				DelayResult = nil
				
				if Callback ~= nil then
					Callback()
				end
				Flag = false
				Flag1 = false
				Tooltip.close()
			end
			v3 = p3
			
			if p3 ~= nil then
				RegisterResult = require(Components.Parent.Generated.StateStores.TooltipAnchorsStateStore).get().register(p3, toggle)
			end
			if Callback1 ~= nil then
				Callback1(p3)
			end
		end,
		onToggle = toggle,
		onHover = function()
			-- upvalues: onGuiState (copy)
			onGuiState(Enum.GuiState.Hover)
		end
	}
end