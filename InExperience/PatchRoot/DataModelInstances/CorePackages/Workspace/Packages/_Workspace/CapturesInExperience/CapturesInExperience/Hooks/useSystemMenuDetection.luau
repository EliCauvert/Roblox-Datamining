-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local UseEventConnectionFunction = require(Parent.ReactUtils).useEventConnection
local UseStateFunction = ReactModule.useState

return function()
	-- upvalues: UseStateFunction (copy), UseEventConnectionFunction (copy), GuiService (copy)
	local UseStateResult, UseStateResult2 = UseStateFunction(false)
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