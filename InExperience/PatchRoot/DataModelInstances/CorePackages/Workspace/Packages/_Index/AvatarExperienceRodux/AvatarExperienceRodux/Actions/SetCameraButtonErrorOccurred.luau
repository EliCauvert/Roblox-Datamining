-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceRodux").Parent
local ArgCheckModule = require(Parent.ArgCheck)

return require(Parent.Rodux).makeActionCreator(script.Name, function(ErrorOccurred)
	-- upvalues: ArgCheckModule (copy)
	ArgCheckModule.isType(ErrorOccurred, "boolean", "Actions.SetCameraButton.errorOccurred")
	
	return { errorOccurred = ErrorOccurred }
end)