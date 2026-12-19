local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.Parent.groupMessages)
local Frozen = if require(ChatUIPrimitives.Flags.FFlagExpChatMessageListThreadsAndReactions) then table.freeze({}) else nil

local function _(p1)
	return p1.message.reactions
end

local function areReactionsEqual(p1, p2): boolean
	-- upvalues: Frozen (copy)
	local P1 = p1 or Frozen
	local P2 = p2 or Frozen
	
	if #P1 ~= #P2 then
		return false
	end
	for i, value in P1 do
		local Entry = P2[i]
		
		if Entry.reactionId ~= value.reactionId or Entry.count ~= value.count or Entry.reactedByViewer ~= value.reactedByViewer then
			return false
		end
	end
	return true
end

return function(Callback)
	-- upvalues: ReactModule (copy), SignalsModule (copy), areReactionsEqual (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Callback (copy), areReactionsEqual (upval)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: Callback (upval)
			return Callback(p3).message.reactions
		end, areReactionsEqual)
	end, { Callback })))
end