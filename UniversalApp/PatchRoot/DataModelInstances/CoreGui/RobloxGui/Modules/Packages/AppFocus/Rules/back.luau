local Parent = script:FindFirstAncestor("AppFocus").Parent
local SignalsModule = require(Parent.Signals)
local DefaultEventMapModule = require(script.Parent.Parent.defaultEventMap)
local InputHandlersModule = require(Parent.InputHandlers)
local IsInsideModule = require(Parent.AppFocus.Selection.isInside)
local PrecedenceModule = require(script.Parent.precedence)

local function run(p1)
	-- upvalues: IsInsideModule (copy), PrecedenceModule (copy)
	local GetResult = p1.selection.get(false)
	local v1 = nil
	
	if GetResult ~= nil then
		for _, value in p1.scopes.list do
			local Root = value.options.root
			
			if value.backHandle ~= nil and IsInsideModule(GetResult, Root) and (v1 == nil or IsInsideModule(Root, v1.options.root)) then
				v1 = value
			end
		end
	end
	local V19 = v1 or PrecedenceModule.findOwner(p1, false, nil)
	local BackHandle = if V19 then V19.backHandle else nil
	
	return if p1.engagement.takeBack() then true else BackHandle ~= nil and BackHandle()
end

return {
	start = function(p2)
		-- upvalues: DefaultEventMapModule (copy), run (copy)
		local t = {}
		
		local function _(Input): boolean
			-- upvalues: DefaultEventMapModule (upval)
			return DefaultEventMapModule[Input.KeyCode] == "NavigateBack"
		end
		
		local _ = function(): boolean
			-- upvalues: p2 (copy)
			return p2.typingGate.getTextBoxFocused(false) and not p2.typingGate.getTextBoxBlocksBack(false)
		end
		
		local InputBeganConnection = p2.coreGuiInterface.InputBegan:Connect(function(Input, GameProcessed)
			-- upvalues: DefaultEventMapModule (upval), t (copy), p2 (copy)
			if DefaultEventMapModule[Input.KeyCode] ~= "NavigateBack" then return end
			t[Input.KeyCode] = nil
			
			if p2.selection.get(false) ~= nil or p2.isBackBlocked(false) then return end
			if not GameProcessed then
				t[Input.KeyCode] = "plain"
				
				return
			end
			if p2.typingGate.getTextBoxFocused(false) and not p2.typingGate.getTextBoxBlocksBack(false) then
				t[Input.KeyCode] = "captured"
			end
		end)
		local InputEndedConnection = p2.coreGuiInterface.InputEnded:Connect(function(Input, GameProcessed)
			-- upvalues: t (copy), p2 (copy), run (upval)
			local Entry = t[Input.KeyCode]
			
			if Entry == nil then return end
			t[Input.KeyCode] = nil
			
			if (Entry == "captured" or not GameProcessed) and p2.selection.get(false) == nil then
				run(p2)
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy), InputEndedConnection (copy)
			InputBeganConnection:Disconnect()
			InputEndedConnection:Disconnect()
		end
	end,
	bindScope = function(p2, p3)
		-- upvalues: SignalsModule (copy), InputHandlersModule (copy)
		local OnBackFunction = p3.options.onBack
		
		if OnBackFunction ~= nil then
			local Root = p3.options.root
			
			local function _()
				-- upvalues: p3 (copy), p2 (copy), Root (copy)
				p3.backHandle = nil
				
				if p3.backHandler ~= nil then
					p2.service:deregisterEventHandler(Root, "NavigateBack", p3.backHandler)
					p3.backHandler = nil
				end
			end
			
			local Effect = SignalsModule.createEffect(function(p4)
				-- upvalues: OnBackFunction (copy), p3 (copy), p2 (copy), Root (copy), InputHandlersModule (upval)
				local OnBackResult = OnBackFunction(p4)
				p3.backHandle = nil
				
				if p3.backHandler ~= nil then
					p2.service:deregisterEventHandler(Root, "NavigateBack", p3.backHandler)
					p3.backHandler = nil
				end
				p3.backHandle = OnBackResult
				
				if OnBackResult ~= nil then
					local TextBoxBlocksBack = false
					local BlocksBack = false
					local HandleInputResult = InputHandlersModule.handleInput({
						onPress = function()
							-- upvalues: TextBoxBlocksBack (ref), p2 (upval), BlocksBack (ref)
							TextBoxBlocksBack = p2.typingGate.getTextBoxBlocksBack(false)
							BlocksBack = p2.engagement.getBlocksBack()
						end,
						onRelease = function(p5)
							-- upvalues: TextBoxBlocksBack (ref), BlocksBack (ref), p2 (upval), OnBackResult (copy)
							local EventData = p5.eventData
							local IsImmediateDispatch: boolean = EventData ~= nil and EventData.immediateDispatch == true
							local NoIsImmediateDispatch: boolean = TextBoxBlocksBack and not IsImmediateDispatch
							local NoIsImmediateDispatch1: boolean = BlocksBack and not IsImmediateDispatch
							TextBoxBlocksBack = false
							BlocksBack = false
							
							if NoIsImmediateDispatch then return end
							if NoIsImmediateDispatch1 then
								p2.engagement.takeBack()
								p5.cancelled = true
								
								return
							end
							if if p2.engagement.takeBack() then true else OnBackResult ~= nil and OnBackResult() then
								p5.cancelled = true
							end
						end
					})
					p3.backHandler = HandleInputResult
					p2.service:registerEventHandler(Root, "NavigateBack", HandleInputResult)
				end
			end)
			
			function p3.stopBack()
				-- upvalues: Effect (copy), p3 (copy), p2 (copy), Root (copy)
				Effect()
				p3.backHandle = nil
				
				if p3.backHandler ~= nil then
					p2.service:deregisterEventHandler(Root, "NavigateBack", p3.backHandler)
					p3.backHandler = nil
				end
			end
			
			return
		end
	end,
	run = run,
	request = function(p2, Callback)
		return if p2.engagement.takeBack() then true else Callback ~= nil and Callback()
	end
}