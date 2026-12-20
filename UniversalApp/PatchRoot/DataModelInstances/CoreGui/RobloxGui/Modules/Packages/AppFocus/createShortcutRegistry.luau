local Parent = script:FindFirstAncestor("AppFocus").Parent
local SignalsModule = require(Parent.Signals)
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)

return function(p1, Callback)
	-- upvalues: CreateSignalMapModule (copy), ActionMapModule (copy), SignalsModule (copy)
	local SignalMapModule = CreateSignalMapModule({})
	
	local function _(p2, p3)
		return p2.when == nil or p2.when(p3)
	end
	
	return table.freeze({
		register = function(p2)
			-- upvalues: p1 (copy), Callback (copy), ActionMapModule (upval), SignalMapModule (copy)
			assert(p2.action ~= "NavigateBack", `shortcut {p2.id}: Back is its own path, not a shortcut`)
			local AppShortcutName: string = `AppShortcut.{p2.id}`
			p1.unbind(AppShortcutName)
			p1.bind(AppShortcutName, function(_, UserInputState, Input)
				-- upvalues: p2 (copy), Callback (upval), ActionMapModule (upval)
				if UserInputState == Enum.UserInputState.Begin then
					local NoWhen = p2.when == nil or p2.when(false)
					
					return if NoWhen then if Callback(false) and ActionMapModule.deviceOf(Input.KeyCode) ~= "Gamepad" then Enum.ContextActionResult.Pass elseif p2.activate() then Enum.ContextActionResult.Sink else Enum.ContextActionResult.Pass else Enum.ContextActionResult.Pass
				else
					return Enum.ContextActionResult.Pass
				end
			end, ActionMapModule.bindings(p2.action))
			SignalMapModule.set(p2.id, p2)
			
			return function()
				-- upvalues: SignalMapModule (upval), p2 (copy), p1 (upval), AppShortcutName (copy)
				if SignalMapModule.get(false)[p2.id] == p2 then
					p1.unbind(AppShortcutName)
					SignalMapModule.set(p2.id, nil)
					
					return
				end
			end
		end,
		getShortcuts = SignalsModule.createComputed(function(p2)
			-- upvalues: SignalMapModule (copy)
			local List = {}
			
			for _, value in SignalMapModule.get(p2) do
				if value.label ~= nil and (value.when == nil or value.when(p2)) then
					table.insert(List, value)
				end
			end
			table.sort(List, function(A, B): boolean
				local DisplayPriority = A.displayPriority or 0
				local DisplayPriority1 = B.displayPriority or 0
				
				return if DisplayPriority == DisplayPriority1 then A.id < B.id else DisplayPriority1 < DisplayPriority
			end)
			
			return List
		end),
		destroy = function()
			-- upvalues: SignalMapModule (copy), p1 (copy)
			for i in SignalMapModule.get(false) do
				p1.unbind(`AppShortcut.{i}`)
			end
			SignalMapModule.clear()
		end
	})
end