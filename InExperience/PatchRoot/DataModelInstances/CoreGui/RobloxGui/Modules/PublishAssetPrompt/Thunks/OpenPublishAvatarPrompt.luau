-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local OpenPublishAvatarPromptModule = require(Parent.Actions.OpenPublishAvatarPrompt)
local PromptTypeModule = require(Parent.PromptType)

return function(p1, p2)
	-- upvalues: OpenPublishAvatarPromptModule (copy), PromptTypeModule (copy)
	return function(p3)
		-- upvalues: OpenPublishAvatarPromptModule (upval), PromptTypeModule (upval), p1 (copy), p2 (copy)
		p3:dispatch(OpenPublishAvatarPromptModule(PromptTypeModule.PublishAvatar, p1, p2))
	end
end