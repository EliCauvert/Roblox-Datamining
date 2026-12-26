-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactUtilsModule = require(Parent1.ReactUtils)
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent1.React)
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection
local InputUtilitiesModule = require(Parent.Utils.InputUtilities)

return function()
	-- upvalues: ReactModule (copy), InputUtilitiesModule (copy), UseEventConnectionFunction (copy), UserInputService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: InputUtilitiesModule (upval), UseStateResult2 (copy)
		if InputUtilitiesModule.isTouchInput(p1) then
			UseStateResult2(true)
		end
	end, { UseStateResult2 })
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: InputUtilitiesModule (upval), UseStateResult2 (copy)
		if InputUtilitiesModule.isTouchInput(p1) then
			UseStateResult2(false)
		end
	end, { UseStateResult2 })
	UseEventConnectionFunction(UserInputService.InputBegan, UseResult)
	UseEventConnectionFunction(UserInputService.InputEnded, UseResult1)
	
	return UseStateResult
end