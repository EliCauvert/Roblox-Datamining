-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local SettingEnum = require(Parent1.SettingsService).SettingEnum
local ReactModule = require(Parent1.React)
local Fields = Parent.Fields
local ToggleModule = require(Fields.Toggle)
local TextButtonModule = require(Fields.TextButton)

return function(p1)
	-- upvalues: SettingEnum (copy), ReactModule (copy), ToggleModule (copy), TextButtonModule (copy)
	local Element = {}
	
	if p1.field_type == SettingEnum.Toggle then
		Element = ReactModule.createElement(ToggleModule, p1)
		
		return Element
	end
	if p1.field_type == SettingEnum.TextButton then
		Element = ReactModule.createElement(TextButtonModule, p1)
	end
	return Element
end