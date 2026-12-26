-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local UseExternalEventFunction = require(Parent.RoactUtils).Hooks.useExternalEvent

return function(p1, Callback, p2)
	-- upvalues: UseExternalEventFunction (copy), UserInputService (copy), CryoModule (copy)
	UseExternalEventFunction(UserInputService.InputBegan, function(Input)
		-- upvalues: p1 (copy), Callback (copy)
		if Input.KeyCode == p1.keyCode and (p1.modifierKey == nil or Input:IsModifierKeyDown(p1.modifierKey)) then
			Callback()
		end
	end, CryoModule.List.join({ p1 }, { Callback }, p2))
end