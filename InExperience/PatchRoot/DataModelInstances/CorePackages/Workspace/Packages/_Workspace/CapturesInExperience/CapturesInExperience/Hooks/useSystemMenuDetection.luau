local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local ReactUtilsModule = require(Parent1.ReactUtils)
local EngineStateTrackerModule = require(Parent.Utils.EngineStateTracker)
local FFlagCapturesInExpLoadUIOnFirstUseModule = require(Parent.Flags.FFlagCapturesInExpLoadUIOnFirstUse)
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection
local UseStateFunction = ReactModule.useState

return function()
	-- upvalues: UseStateFunction (copy), FFlagCapturesInExpLoadUIOnFirstUseModule (copy), EngineStateTrackerModule (copy), UseEventConnectionFunction (copy), GuiService (copy)
	local UseStateResult, UseStateResult2 = UseStateFunction(if FFlagCapturesInExpLoadUIOnFirstUseModule then EngineStateTrackerModule.getIsSystemMenuOpen() else false)
	UseEventConnectionFunction(GuiService.MenuOpened, function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end)
	UseEventConnectionFunction(GuiService.MenuClosed, function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end)
	
	return UseStateResult
end