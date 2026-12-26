-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local ReactModule = require(Parent.React)
local ReactUtilsModule = require(Parent.ReactUtils)
local NewValue = Enum.ContextActionPriority.High.Value + 1

return function(ActionName, p1, Callback, p2)
	-- upvalues: ReactModule (copy), ContextActionService (copy), GuiService (copy), NewValue (copy), ReactUtilsModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), ContextActionService (upval), ActionName (copy), GuiService (upval), UseRefResult (copy), Callback (copy), NewValue (upval)
		if p1 then
			ContextActionService:BindCoreActionAtPriority(ActionName, function(_, UserInputState)
				-- upvalues: GuiService (upval), UseRefResult (upval), Callback (upval)
				if UserInputState == Enum.UserInputState.End then
					local SelectedCoreObject = GuiService.SelectedCoreObject
					local Current = UseRefResult.current
					
					if SelectedCoreObject == nil or Current ~= nil and (SelectedCoreObject == Current or SelectedCoreObject:IsDescendantOf(Current)) then
						Callback()
					end
				end
				return Enum.ContextActionResult.Sink
			end, false, NewValue, Enum.KeyCode.ButtonB, Enum.KeyCode.Escape)
			
			return function()
				-- upvalues: ContextActionService (upval), ActionName (upval)
				ContextActionService:UnbindCoreAction(ActionName)
			end
		else
			return nil
		end
	end, { ActionName, p1, Callback })
	
	return ReactUtilsModule.useComposedRef(UseRefResult, p2)
end