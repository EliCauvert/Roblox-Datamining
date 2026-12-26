-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local SetWindowStateModule = require(Parent.Actions.SetWindowState)
local WindowStateModule = require(Parent.Enums.WindowState)
local ThunkModule = require(Parent.Thunk)

return function()
	-- upvalues: ThunkModule (copy), SetWindowStateModule (copy), WindowStateModule (copy)
	return ThunkModule.new(script.Name, {}, function(p1, _)
		-- upvalues: SetWindowStateModule (upval), WindowStateModule (upval)
		return p1:dispatch(SetWindowStateModule(WindowStateModule.Hidden))
	end)
end