-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local RoactUtilsModule = require(Parent.RoactUtils)
local TutilsModule = require(Parent.tutils)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local _ = require(ExpChat.installReducer.Messages)

return function()
	-- upvalues: UseSelectorFunction (copy), TutilsModule (copy)
	return (UseSelectorFunction(function(p1)
		return p1.Messages
	end, TutilsModule.shallowEqual))
end