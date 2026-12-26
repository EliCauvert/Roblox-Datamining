-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local UseEventConnectionFunction = require(Parent.ReactUtils).useEventConnection

local function resolveLayoutMode(UserInputService): string --[[ Line: 20 | Recovered 2 calls inlined by the compiler ]]
	return if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then "FlyOut" elseif UserInputService.TouchEnabled and not UserInputService.MouseEnabled then "Tray" else "FlyOut"
end

return function(p1)
	-- upvalues: UserInputService (copy), ReactModule (copy), UseEventConnectionFunction (copy), resolveLayoutMode (copy)
	local p2 = p1 or UserInputService
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): string
		-- upvalues: p2 (copy), resolveLayoutMode (upval)
		return resolveLayoutMode(p2)
	end)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), p2 (copy), resolveLayoutMode (upval)
		UseStateResult2(resolveLayoutMode(p2))
	end, { p2 })
	UseEventConnectionFunction(p2:GetPropertyChangedSignal("PreferredInput"), UseResult)
	
	return UseStateResult
end