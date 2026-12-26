-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UserInputService = require(script.Parent.Parent.Services).UserInputService
local PlatformModule = require(script.Parent.Platform)
local Data = {
	ps4 = PlatformModule.PS4,
	ps5 = PlatformModule.PS5,
	xbox = PlatformModule.Xbox
}

return function()
	-- upvalues: UserInputService (copy), Data (copy), PlatformModule (copy)
	local ImageForKeyCode: string = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonStart)
	
	for i, Entry in Data do
		if ImageForKeyCode:find(i) then
			return Entry
		end
	end
	return if UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross" then PlatformModule.PS5 else PlatformModule.Xbox
end