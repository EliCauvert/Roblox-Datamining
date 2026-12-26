-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceControlBar").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)

return function()
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(false)
	
	return UseBindingResult, (ReactModule.useCallback(function(Default)
		-- upvalues: FoundationModule (upval), UseBindingResult2 (copy)
		if Default == FoundationModule.Enums.ControlState.Default then
			UseBindingResult2(false)
			
			return
		end
		if Default == FoundationModule.Enums.ControlState.Hover then
			UseBindingResult2(true)
		end
	end, {}))
end