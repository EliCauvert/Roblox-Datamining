-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local FoundationModule = require(Parent1.Foundation)
local UseKeybindsModule = require(Parent.Hooks.useKeybinds)
local KeyboardGroupModule = require(script.Parent.KeyboardGroup)
local _ = require(Parent.Configs.ConfigTypes)
local FFlagHelpPageCCLModule = require(Parent.Flags.FFlagHelpPageCCL)
local View = FoundationModule.View

return ReactModule.memo(function()
	-- upvalues: UseKeybindsModule (copy), ReactModule (copy), View (copy), KeyboardGroupModule (copy), FFlagHelpPageCCLModule (copy)
	local UseKeybindsModuleResult = UseKeybindsModule()
	local Controls = UseKeybindsModuleResult.controls
	local Groups = UseKeybindsModuleResult.groups
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Controls (copy), Groups (copy), ReactModule (upval), View (upval), KeyboardGroupModule (upval)
		if Controls == nil or Groups == nil then
			return nil
		end
		local T = {}
		
		for i, Group in Groups do
			T[Group.id] = { controls = {}, group = Group }
		end
		for i, Control in Controls do
			if Control.keyboardInput ~= nil then
				local Group1 = Control.keyboardInput.group
				
				if T[Group1.id] ~= nil then
					T[Group1.id].controls[i] = Control
				end
			end
		end
		local Elements = {}
		
		for _, Value in T do
			if next(Value.controls) ~= nil then
				table.insert(Elements, ReactModule.createElement(View, {
					tag = "auto-y padding-xxsmall",
					LayoutOrder = Value.group.layoutOrder,
					Size = UDim2.new(1 / 3, -1, 0, 0),
					key = Value.group.id
				}, ReactModule.createElement(KeyboardGroupModule, Value)))
			end
		end
		return Elements
	end, { Controls, Groups })
	
	if UseMemoResult == nil then
		return nil
	else
		return ReactModule.createElement(View, {
			tag = {
				["col wrap align-x-left align-y-top size-full-0 auto-y"] = FFlagHelpPageCCLModule,
				["row wrap align-x-left align-y-top size-full-0 auto-y"] = not FFlagHelpPageCCLModule
			}
		}, UseMemoResult)
	end
end)