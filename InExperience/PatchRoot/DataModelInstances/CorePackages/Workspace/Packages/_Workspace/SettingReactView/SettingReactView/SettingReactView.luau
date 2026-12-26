-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local _ = require(Parent1.SettingsService)
local FieldRowModule = require(Parent.FieldRow)
local ReactModule = require(Parent1.React)
local View = require(Parent1.Foundation).View

return function(p1)
	-- upvalues: ReactModule (copy), FieldRowModule (copy), View (copy)
	local function getFields()
		-- upvalues: p1 (copy), ReactModule (upval), FieldRowModule (upval)
		local Elements = {}
		
		for _, Setting in p1.settings do
			Elements[Setting.id] = ReactModule.createElement(FieldRowModule, Setting)
		end
		return Elements
	end
	
	return ReactModule.createElement(View, {
		tag = "padding-x-medium align-x-center align-y-top padding-small col size-full auto-y gui-object-defaults",
		Visible = p1.visible
	}, { (getFields()) })
end