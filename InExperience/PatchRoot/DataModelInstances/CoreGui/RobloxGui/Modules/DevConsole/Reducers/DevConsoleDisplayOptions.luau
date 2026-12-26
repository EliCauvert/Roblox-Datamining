-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local ConstantsModule = require(script.Parent.Parent.Constants)
local SetDevConsoleVisibilityModule = require(script.Parent.Parent.Actions.SetDevConsoleVisibility)
local SetDevConsoleMinimizedModule = require(script.Parent.Parent.Actions.SetDevConsoleMinimized)
local ChangeDevConsoleSizeModule = require(script.Parent.Parent.Actions.ChangeDevConsoleSize)
local SetDevConsolePositionModule = require(script.Parent.Parent.Actions.SetDevConsolePosition)
local SetActiveTabModule = require(script.Parent.Parent.Actions.SetActiveTab)

return function(p1, p2)
	-- upvalues: ConstantsModule (copy), SetDevConsoleVisibilityModule (copy), ImmutableModule (copy), SetDevConsolePositionModule (copy), SetDevConsoleMinimizedModule (copy), ChangeDevConsoleSizeModule (copy), SetActiveTabModule (copy)
	local p3 = p1 or {
		isVisible = false,
		isMinimized = false,
		visibleStartTime = 0,
		formFactor = ConstantsModule.FormFactor.Large,
		position = ConstantsModule.MainWindowInit.Position,
		size = ConstantsModule.MainWindowInit.Size
	}
	
	if p2.type == SetDevConsoleVisibilityModule.name then
		local Data = { isVisible = p2.isVisible }
		
		if Data.isVisible then
			Data.isMinimized = false
			Data.visibleStartTime = tick()
		end
		return ImmutableModule.JoinDictionaries(p3, Data)
	elseif p2.type == SetDevConsolePositionModule.name then
		return (ImmutableModule.Set(p3, "position", p2.position))
	elseif p2.type == SetDevConsoleMinimizedModule.name then
		return (ImmutableModule.Set(p3, "isMinimized", p2.isMinimized))
	elseif p2.type == ChangeDevConsoleSizeModule.name then
		if p3.formFactor == ConstantsModule.FormFactor.Large then
			return (ImmutableModule.Set(p3, "size", p2.newSize))
		end
	elseif p2.type == SetActiveTabModule.name then
		return (ImmutableModule.Set(p3, "isMinimized", false))
	end
	return p3
end