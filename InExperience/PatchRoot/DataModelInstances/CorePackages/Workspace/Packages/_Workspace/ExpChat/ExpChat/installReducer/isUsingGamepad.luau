-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent

return require(Parent.Rodux).createReducer(false, {
	[require(Parent.ExpChatShared).Actions.ClientAppLoaded.name] = function(_, p1)
		return p1.isGamepadEnabled
	end,
	[require(ExpChat.Actions.LastInputTypeChanged).name] = function(p1, p2)
		return p2.lastInputTypeUsed == Enum.UserInputType.Gamepad1 or p2.lastInputTypeUsed ~= Enum.UserInputType.Keyboard and p1
	end
})