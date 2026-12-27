local Parent = script.Parent.Parent
local FFlagPlayerListReskinModule = require(Parent.Flags.FFlagPlayerListReskin)
local FFlagEnableMobilePlayerListOnGamepadModule = require(Parent.Flags.FFlagEnableMobilePlayerListOnGamepad)
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function _(PreferredInput, p1): boolean
	return PreferredInput == Enum.PreferredInput.Gamepad or p1 and PreferredInput == Enum.PreferredInput.MicroGamepad
end

return function(p1, p2): boolean
	-- upvalues: FFlagPlayerListReskinModule (copy), FFlagEnableMobilePlayerListOnGamepadModule (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy)
	local FFlagEnableMobilePlayerListOnGamepadModule1 = if p2 == nil then FFlagEnableMobilePlayerListOnGamepadModule else p2.isGamepadMobileEnabled
	local FFlagLuaSupportMicroGamepadPreferredInput1 = if p2 == nil then FFlagLuaSupportMicroGamepadPreferredInput else p2.isMicroGamepadEnabled
	
	if if p2 == nil then FFlagPlayerListReskinModule else p2.isReskinEnabled then
		local PreferredInput = p1.preferredInput
		local IsPreferredInputMatch: boolean = PreferredInput == Enum.PreferredInput.Gamepad or FFlagLuaSupportMicroGamepadPreferredInput1 and PreferredInput == Enum.PreferredInput.MicroGamepad
		
		return (p1.preferredInput == Enum.PreferredInput.Touch or IsPreferredInputMatch) and p1.displaySize == Enum.DisplaySize.Large or FFlagEnableMobilePlayerListOnGamepadModule1 and IsPreferredInputMatch
	else
		return false
	end
end