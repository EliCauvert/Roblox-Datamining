-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local Features = Parent.Features
local PlatformEnumModule = require(Parent.Enums.PlatformEnum)
local EnableSafetyBubbleDummyModule = require(Features.EnableSafetyBubbleDummy)

function GetFeatures(QuestVR)
	-- upvalues: PlatformEnumModule (copy), EnableSafetyBubbleDummyModule (copy)
	if QuestVR == PlatformEnumModule.QuestVR then
		EnableSafetyBubbleDummyModule()
	end
end

return GetFeatures