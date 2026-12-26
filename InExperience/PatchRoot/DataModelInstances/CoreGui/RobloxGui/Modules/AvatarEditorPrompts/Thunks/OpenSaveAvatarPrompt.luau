-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local OpenPromptModule = require(Parent.Actions.OpenPrompt)
local PromptTypeModule = require(Parent.PromptType)

return function(HumanoidDescription, RigType)
	-- upvalues: OpenPromptModule (copy), PromptTypeModule (copy)
	return function(p1)
		-- upvalues: OpenPromptModule (upval), PromptTypeModule (upval), HumanoidDescription (copy), RigType (copy)
		p1:dispatch(OpenPromptModule(PromptTypeModule.SaveAvatar, {
			humanoidDescription = HumanoidDescription,
			rigType = RigType
		}))
	end
end