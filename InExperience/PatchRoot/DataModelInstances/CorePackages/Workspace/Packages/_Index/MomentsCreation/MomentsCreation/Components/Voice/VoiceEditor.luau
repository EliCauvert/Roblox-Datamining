-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("MomentsCreation").Parent.React)
local VoiceEditorViewModule = require(script.Parent.VoiceEditorView)
local UseVoiceEditorViewModelModule = require(script.Parent.useVoiceEditorViewModel)

return function(p1)
	-- upvalues: UseVoiceEditorViewModelModule (copy), ReactModule (copy), VoiceEditorViewModule (copy)
	return ReactModule.createElement(VoiceEditorViewModule, (UseVoiceEditorViewModelModule(p1)))
end