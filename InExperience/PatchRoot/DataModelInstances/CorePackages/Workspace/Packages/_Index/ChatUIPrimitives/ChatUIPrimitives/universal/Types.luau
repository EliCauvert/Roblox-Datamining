local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local TModule = require(Parent.t)
local FFlagExpChatIdentityDisplayColorModule = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)
local FFlagExpChatMessageListThreadsAndReactionsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListThreadsAndReactions)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local PlainTextTypesModule = require(script.Parent.ContentKinds.PlainText.PlainTextTypes)
local PresetTypesModule = require(script.Parent.ContentKinds.Preset.PresetTypes)
local EmojiTypesModule = require(script.Parent.ContentKinds.Emoji.EmojiTypes)
local _ = require(script.Parent.Identity.IdentityTypes)
local ArrayResult = TModule.array(TModule.union(TModule.strictInterface({ plainText = PlainTextTypesModule.isValid }), TModule.strictInterface({ preset = PresetTypesModule.isValid }), TModule.strictInterface({ emoji = EmojiTypesModule.isValid }), TModule.strictInterface({
	system = require(script.Parent.ContentKinds.System.SystemTypes).isValid
})))
local ArrayResult1 = TModule.array(TModule.union(TModule.strictInterface({ plainText = PlainTextTypesModule.isValidDraft }), TModule.strictInterface({ preset = PresetTypesModule.isValidDraft }), TModule.strictInterface({ emoji = EmojiTypesModule.isValidDraft })))
local InterfaceResult = TModule.interface({
	userId = TModule.string,
	displayName = TModule.string,
	displayColor = if FFlagExpChatIdentityDisplayColorModule then TModule.optional(TModule.Color3) else nil,
	roles = if FFlagExpChatTextChannelWindowPlayerRoles then TModule.optional(TModule.array(TModule.interface({ displayText = TModule.string, color = TModule.Color3 }))) else nil
})
local InterfaceResult1 = TModule.interface({
	contents = ArrayResult1,
	repliesToIds = TModule.optional(TModule.array(TModule.string))
})
local ArrayResult2 = if FFlagExpChatMessageListThreadsAndReactionsModule then TModule.array(TModule.interface({
	reactionId = TModule.string,
	count = TModule.number,
	reactedByViewer = TModule.boolean
})) else nil

local function isValidReactions(List)
	-- upvalues: ArrayResult2 (copy)
	assert(ArrayResult2 ~= nil, "reaction validation is behind FFlagExpChatMessageListThreadsAndReactions")
	local ArrayResultResult, ArrayResultResult2 = ArrayResult2(List)
	
	if not ArrayResultResult then
		return false, ArrayResultResult2
	end
	local t = {}
	
	for _, value in List do
		if t[value.reactionId] then
			return false, `duplicate reactionId {value.reactionId}`
		end
		t[value.reactionId] = true
	end
	return true
end

local InterfaceResult2 = TModule.interface({
	id = TModule.string,
	sentAtUnixMilliseconds = TModule.number,
	author = TModule.optional(InterfaceResult),
	contents = function(List)
		-- upvalues: ArrayResult (copy)
		local ArrayResultResult, ArrayResultResult2 = ArrayResult(List)
		
		if not ArrayResultResult then
			return false, ArrayResultResult2
		end
		if #List > 1 then
			for _, value in List do
				if value.system ~= nil then
					return false, "a system content must be the message's only content"
				end
			end
		end
		return true
	end,
	repliesTo = TModule.optional(TModule.array(TModule.interface({
		id = TModule.string,
		preview = TModule.optional(TModule.interface({
			author = TModule.optional(InterfaceResult),
			fallbackText = TModule.string
		})),
		label = TModule.optional(TModule.string)
	}))),
	thread = if FFlagExpChatMessageListThreadsAndReactionsModule then TModule.optional(TModule.interface({ replyCount = TModule.number, label = TModule.string })) else nil,
	reactions = if FFlagExpChatMessageListThreadsAndReactionsModule then TModule.optional(isValidReactions) else nil
})
local StrictInterfaceResult = TModule.strictInterface({
	kind = TModule.literal("draft"),
	draft = InterfaceResult1,
	author = TModule.optional(InterfaceResult)
})
local UnionResult = TModule.union(TModule.strictInterface({
	direction = TModule.literal("incoming"),
	stableId = TModule.string,
	payload = TModule.strictInterface({
		kind = TModule.literal("message"),
		message = InterfaceResult2
	})
}), TModule.strictInterface({
	direction = TModule.literal("outgoing"),
	stableId = TModule.string,
	payload = StrictInterfaceResult,
	delivery = TModule.strictInterface({
		state = TModule.literal("sending"),
		attemptedAtUnixMilliseconds = TModule.number,
		resolvedAtUnixMilliseconds = TModule.optional(TModule.number)
	})
}), TModule.strictInterface({
	direction = TModule.literal("outgoing"),
	stableId = TModule.string,
	payload = StrictInterfaceResult,
	delivery = TModule.strictInterface({
		state = TModule.literal("failed"),
		attemptedAtUnixMilliseconds = TModule.number,
		resolvedAtUnixMilliseconds = TModule.optional(TModule.number)
	})
}), TModule.strictInterface({
	direction = TModule.literal("outgoing"),
	stableId = TModule.string,
	payload = TModule.strictInterface({
		kind = TModule.literal("message"),
		message = InterfaceResult2
	}),
	delivery = TModule.strictInterface({
		state = TModule.literal("acknowledged"),
		attemptedAtUnixMilliseconds = TModule.number,
		resolvedAtUnixMilliseconds = TModule.number
	})
}))

return {
	isValidMessageDraft = InterfaceResult1,
	isValidMessage = InterfaceResult2,
	isValidMessageEnvelope = function(p1)
		-- upvalues: UnionResult (copy)
		local UnionResultResult, UnionResultResult2 = UnionResult(p1)
		
		if not UnionResultResult then
			return false, UnionResultResult2
		elseif p1.direction == "incoming" and p1.stableId ~= p1.payload.message.id then
			return false, "incoming envelope stableId must equal message.id"
		else
			return true
		end
	end
}