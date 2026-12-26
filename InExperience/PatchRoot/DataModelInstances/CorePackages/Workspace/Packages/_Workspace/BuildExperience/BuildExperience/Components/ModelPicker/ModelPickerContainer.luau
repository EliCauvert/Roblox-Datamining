-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local _ = require(script.Parent.ModelPickerTypes)
local ModelPickerViewModule = require(script.Parent.ModelPickerView)
local UseModelPickerViewModelModule = require(script.Parent.useModelPickerViewModel)

return function(p1)
	-- upvalues: UseModelPickerViewModelModule (copy), ReactModule (copy), ModelPickerViewModule (copy)
	return ReactModule.createElement(ModelPickerViewModule, (UseModelPickerViewModelModule(p1)))
end