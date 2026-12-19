local Parent = script:FindFirstAncestor("AppShell").Parent
local OnReleaseUnlessTypingModule = require(Parent.AppFocus.onReleaseUnlessTyping)
local SignalsModule = require(Parent.Signals)
local EventMapResult = require(Parent.Adaptivity.Input.actionMap).eventMap({ "TabForward", "TabBackward" })

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy), OnReleaseUnlessTypingModule (copy), EventMapResult (copy)
		local Frames = p1.frames
		local Manager = p1.manager
		local Bumpers = p1.bumpers
		
		local function v7() end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: v7 (ref), Frames (copy), Bumpers (copy), Manager (copy), OnReleaseUnlessTypingModule (upval), EventMapResult (upval)
			v7()
			
			v7 = function() end
			
			local RootResult = Frames.root(p2)
			
			if Bumpers ~= nil and RootResult ~= nil and Bumpers.isEnabled(p2) then
				local PressFunction = Bumpers.press
				local Service = Manager.service
				local GetTextBoxFocused = Manager.typingGate.getTextBoxFocused
				local config = {
					TabForward = {
						handler = OnReleaseUnlessTypingModule(GetTextBoxFocused, function(_)
							-- upvalues: PressFunction (copy)
							PressFunction("next")
						end)
					},
					TabBackward = {
						handler = OnReleaseUnlessTypingModule(GetTextBoxFocused, function(_)
							-- upvalues: PressFunction (copy)
							PressFunction("previous")
						end)
					}
				}
				Service:registerEventMap(RootResult, EventMapResult)
				Service:registerEventHandlers(RootResult, config)
				
				v7 = function()
					-- upvalues: Service (copy), RootResult (copy), config (copy), EventMapResult (upval)
					Service:deregisterEventHandlers(RootResult, config)
					Service:deregisterEventMap(RootResult, EventMapResult)
				end
				
				return
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), v7 (ref)
			Effect()
			v7()
		end
	end
}