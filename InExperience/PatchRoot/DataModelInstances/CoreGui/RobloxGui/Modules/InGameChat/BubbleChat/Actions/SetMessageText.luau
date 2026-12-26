-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CorePackages = game:GetService("CorePackages")
local ExpChatModule = require(CorePackages.Workspace.Packages.ExpChat)
local MakeActionCreatorFunction = require(CorePackages.Packages.Rodux).makeActionCreator
local TModule = require(CorePackages.Packages.t)
local MaybeAssertModule = require(script.Parent.Parent.Helpers.maybeAssert)
local TupleResult = TModule.tuple(TModule.string, TModule.string)

return MakeActionCreatorFunction(script.Name, function(MessageId, NewText)
	-- upvalues: MaybeAssertModule (copy), TupleResult (copy), ExpChatModule (copy)
	MaybeAssertModule(TupleResult(MessageId, NewText))
	ExpChatModule.Events.LegacyBubbleTextUpdated(MessageId, NewText)
	
	return { messageId = MessageId, newText = NewText }
end)