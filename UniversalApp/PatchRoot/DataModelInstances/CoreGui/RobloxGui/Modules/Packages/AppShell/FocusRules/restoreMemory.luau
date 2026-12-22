local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local IsInsideFunction = require(Parent.AppFocus.Selection).isInside

return {
	start = function(p1)
		-- upvalues: SignalsModule (copy), IsInsideFunction (copy)
		local Shell = p1.shell
		local Frames = p1.frames
		local Manager = p1.manager
		local Remembered = p1.remembered
		local t = {}
		
		return SignalsModule.createEffect(function(p2)
			-- upvalues: Manager (copy), Frames (copy), Shell (copy), IsInsideFunction (upval), t (copy), Remembered (copy)
			local Selection = Manager.getSelection(p2)
			
			if Selection == nil then return end
			local EntriesResult = Frames.entries(p2)
			
			for _, value in Shell.state.routeStack(p2) do
				if IsInsideFunction(Selection, EntriesResult[value.key]) then
					local Key = value.key
					
					if t[Key] == nil then
						if value.scope.isDisposed() then break end
						t[Key] = true
						value.scope.onDispose(function()
							-- upvalues: Remembered (upval), Key (copy), t (upval)
							Remembered[Key] = nil
							t[Key] = nil
						end)
					end
					Remembered[Key] = Selection
					break
				end
			end
		end)
	end
}