-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local function coerceToString(p1): string --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	return if p1 == nil then "" else tostring(p1)
end

local Module = {
	sanitizeSegment = function(p1)
		-- upvalues: coerceToString (copy)
		return (coerceToString(p1):gsub("%s+", "_"):gsub("[^%w_]", ""))
	end
}

function Module.build(List): string
	-- upvalues: Module (copy)
	local List1 = {}
	
	for _, Value in List do
		local SanitizeSegmentResult = Module.sanitizeSegment(Value)
		
		if SanitizeSegmentResult ~= "" then
			table.insert(List1, SanitizeSegmentResult)
		end
	end
	return table.concat(List1, "-")
end

function Module.chatLandingTopBarIconButton(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatLanding",
		"topBar",
		"button",
		p1
	})
end

function Module.appChatLoadingOverlayBackButton()
	-- upvalues: Module (copy)
	return Module.build({ "chat", "loadingOverlay", "button", "back" })
end

function Module.chatLandingConversationListHeader(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatLanding",
		"conversationList",
		"conversationListHeader",
		p1
	})
end

function Module.chatLandingConversationEntry(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatLanding",
		"conversationList",
		"conversationEntry",
		p1
	})
end

function Module.chatLandingConversationEntrySquadButton(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat", "chatLanding", "conversationList", "conversationEntry", "button",
		`squad_{p1}`
	})
end

function Module.chatDetailsTopBarActionButton(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatDetails",
		"topBar",
		"button",
		p1
	})
end

function Module.chatDetailsListActionButton(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatDetails",
		"detailsList",
		"button",
		p1
	})
end

function Module.chatDetailsParticipantMoreButton(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat", "chatDetails", "detailsList", "participantList", "participantEntry",
		"button", `{p1}_moreDetails`
	})
end

function Module.chatConversationTopBarButton(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatConversation",
		"topBar",
		"button",
		p1
	})
end

function Module.chatConversationSystemMessageCard(List)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatConversation",
		"messageList",
		"systemMessageCard",
		if type(List) == "table" then table.concat(List, "_") else List
	})
end

function Module.chatConversationSystemMessage(p1)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"chatConversation",
		"messageList",
		"systemMessageText",
		p1
	})
end

function Module.selectChatMembersUserCellWithCheckbox(p1, p2)
	-- upvalues: Module (copy)
	return Module.build({
		"chat", "selectChatMembers", "friendsList", "userCellWithCheckbox", "checkbox",
		`{p1}_{if p2 then "checked" else "unchecked"}`
	})
end

function Module.selectChatMembersSearchInput(p3)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"selectChatMembers",
		"searchBar",
		"textInput",
		p3
	})
end

function Module.selectChatMembersTopBarActionButton(p3)
	-- upvalues: Module (copy)
	return Module.build({
		"chat",
		"selectChatMembers",
		"topBar",
		"button",
		p3
	})
end

return Module