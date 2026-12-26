-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoduxModule = require(Parent.Rodux)
local NewResult = require(Parent.ExpChatShared).Logger:new("ExpChat/Reducers/" .. script.Name)
local Actions = ExpChat.Actions

return RoduxModule.createReducer(1, {
	[require(Actions.AvatarContextMenuWhisperSelected).name] = function(Scale: number, _): number
		-- upvalues: NewResult (copy)
		NewResult:trace("AvatarContextMenuWhisperSelected dispatched")
		
		return Scale * -1
	end,
	[require(Actions.PresetTrayKeyboardSelected).name] = function(Scale: number, _): number
		-- upvalues: NewResult (copy)
		NewResult:trace("PresetTrayKeyboardSelected dispatched")
		
		return Scale * -1
	end
})