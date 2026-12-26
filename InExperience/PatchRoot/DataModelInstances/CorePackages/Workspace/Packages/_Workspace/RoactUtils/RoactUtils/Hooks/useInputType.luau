-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("RoactUtils").Parent
local ReactModule = require(Parent.React)
local UseExternalEventModule = require(script.Parent.useExternalEvent)
local GetInputGroupFunction = require(Parent.InputType).getInputGroup

return function(p1)
	-- upvalues: UserInputService (copy), GetInputGroupFunction (copy), ReactModule (copy), UseExternalEventModule (copy)
	local p2 = p1 or UserInputService
	
	local function getLastInputType()
		-- upvalues: p2 (copy), GetInputGroupFunction (upval)
		return GetInputGroupFunction((p2:GetLastInputType()))
	end
	
	local UseStateResult, UseStateResult2 = ReactModule.useState(getLastInputType)
	UseExternalEventModule(p2.LastInputTypeChanged, (ReactModule.useCallback(function(p3)
		-- upvalues: GetInputGroupFunction (upval), UseStateResult2 (copy)
		local InputGroup = GetInputGroupFunction(p3)
		
		if InputGroup ~= nil then
			UseStateResult2(InputGroup)
		end
	end)))
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), getLastInputType (copy)
		UseStateResult2(getLastInputType())
	end, {})
	
	return UseStateResult
end