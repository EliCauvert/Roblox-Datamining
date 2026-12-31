local _ = require(script:FindFirstAncestor("BuildUI").CASDataHydration.Types.acpSession)

local function _(p1)
	return if p1 == nil then "" elseif p1.type == "text" and p1.text ~= nil then p1.text else `[{p1.type}]`
end

local function getBlocksText(Content): string
	local List = {}
	local Content1 = Content or {}
	for _, value in Content1 do
		table.insert(List, if value == nil then "" elseif value.type == "text" and value.text ~= nil then value.text else `[{value.type}]`)
	end
	return table.concat(List, "")
end

return function(List): string
	-- upvalues: getBlocksText (copy)
	local List1 = {}
	local t = {}
	
	local function getEntry(AgentName, Label)
		-- upvalues: t (copy), List1 (copy)
		local Entry = t[AgentName]
		
		if Entry == nil then
			Entry = { label = Label, parts = {} }
			t[AgentName] = Entry
			table.insert(List1, Entry)
		end
		return Entry
	end
	
	for i, value in List do
		local SessionUpdate = value.sessionUpdate
		
		if SessionUpdate == "user_message" then
			table.insert(getEntry(`user:{value.messageId or i}`, "user").parts, getBlocksText(value.content))
		elseif SessionUpdate == "user_message_chunk" then
			local Content = value.content
			table.insert(getEntry(`user:{value.messageId or i}`, "user").parts, if Content == nil then "" elseif Content.type == "text" and Content.text ~= nil then Content.text else `[{Content.type}]`)
		elseif SessionUpdate == "agent_message" then
			table.insert(getEntry(`agent:{value.messageId or i}`, "assistant").parts, getBlocksText(value.content))
		elseif SessionUpdate == "agent_message_chunk" then
			local Content = value.content
			table.insert(getEntry(`agent:{value.messageId or i}`, "assistant").parts, if Content == nil then "" elseif Content.type == "text" and Content.text ~= nil then Content.text else `[{Content.type}]`)
		elseif SessionUpdate == "tool_call_update" then
			getEntry(`tool:{value.toolCallId or i}`, "tool").parts = {
				`{value.title or (value.kind or "tool call")} ({value.status or "unknown"})`
			}
		end
	end
	local List2 = {}
	
	for _, value1 in List1 do
		table.insert(List2, `{value1.label}: {table.concat(value1.parts, "")}`)
	end
	return table.concat(List2, "\n\n")
end