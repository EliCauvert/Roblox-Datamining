-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local FFlagPlayerListReskinModule = require(Parent.Flags.FFlagPlayerListReskin)
local FFlagEnableMobilePlayerListOnGamepadModule = require(Parent.Flags.FFlagEnableMobilePlayerListOnGamepad)
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent1.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function isGamepadPreferredInput(PreferredInput, IsMicroGamepadEnabled): boolean --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	return PreferredInput == Enum.PreferredInput.Gamepad or IsMicroGamepadEnabled and PreferredInput == Enum.PreferredInput.MicroGamepad
end

return function(p1, p2): boolean
	-- upvalues: FFlagPlayerListReskinModule (copy), FFlagEnableMobilePlayerListOnGamepadModule (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), isGamepadPreferredInput (copy)
	local FFlagEnableMobilePlayerListOnGamepadModule1 = if p2 == nil then FFlagEnableMobilePlayerListOnGamepadModule else p2.isGamepadMobileEnabled
	local FFlagLuaSupportMicroGamepadPreferredInput1 = if p2 == nil then FFlagLuaSupportMicroGamepadPreferredInput else p2.isMicroGamepadEnabled
	
	if if p2 == nil then FFlagPlayerListReskinModule else p2.isReskinEnabled then
		local PreferredInput = p1.preferredInput
		local IsGamepadPreferredInput: boolean = isGamepadPreferredInput(PreferredInput, FFlagLuaSupportMicroGamepadPreferredInput1)
		
		return (p1.preferredInput == Enum.PreferredInput.Touch or IsGamepadPreferredInput) and p1.displaySize == Enum.DisplaySize.Large or FFlagEnableMobilePlayerListOnGamepadModule1 and IsGamepadPreferredInput
	else
		return false
	end
end