-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local PlatformModule = require(script.Parent.Platform)
local GetInputPlatformModule = require(script.Parent.getInputPlatform)
local PlatformIconMapModule = require(script.Parent.PlatformIconMap)
local UserInputService = require(script.Parent.Parent.Services).UserInputService
local GuiService = require(script.Parent.Parent.Services).GuiService
local Map = {
	[PlatformModule.PS4] = Enum.Platform.PS4,
	[PlatformModule.PS5] = Enum.Platform.PS5,
	[PlatformModule.Xbox] = Enum.Platform.XBoxOne
}

local function getPlatform() --[[ Line: 13 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserInputService (copy), GuiService (copy), GetInputPlatformModule (copy), Map (copy)
	local Success, Result = pcall(UserInputService.GetPlatform, UserInputService)
	
	if Success then
		return Result
	else
		local IsTenFootInterface = GuiService:IsTenFootInterface()
		local InputPlatformModule = GetInputPlatformModule()
		
		return if IsTenFootInterface then Map[InputPlatformModule] else nil
	end
end

return function()
	-- upvalues: UserInputService (copy), GuiService (copy), GetInputPlatformModule (copy), Map (copy), PlatformIconMapModule (copy), getPlatform (copy)
	local Platform = getPlatform()
	return PlatformIconMapModule[Platform]
end