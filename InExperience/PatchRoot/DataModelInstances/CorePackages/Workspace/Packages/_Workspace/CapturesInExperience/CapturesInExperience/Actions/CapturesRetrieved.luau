-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local RoduxModule = require(Parent.Parent.Rodux)
local _ = require(Parent.Types)

return RoduxModule.makeActionCreator(script.Name, function(Captures, SelectedCapture)
	return { captures = Captures, selectedCapture = SelectedCapture }
end)