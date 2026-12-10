local _ = require(script.Parent.PromptQueueUiTypes)

return function(p1): string
	if p1 == nil then
		return ""
	end
	local List = {}
	
	for _, item in p1.items do
		table.insert(List, `{item.id}:{item.attachmentCount or 0}:{item.isPinned == true}:{item.isPending == true}:{item.text}`)
	end
	if p1.paused ~= nil then
		table.insert(List, `paused={p1.paused.reason or "yes"}`)
	end
	if p1.isDispatching == true then
		table.insert(List, "dispatching")
	end
	if p1.notice ~= nil then
		table.insert(List, `notice={p1.notice}`)
	end
	if p1.busy ~= nil then
		table.insert(List, `busy={p1.busy.kind}:{p1.busy.itemId or ""}`)
	end
	return table.concat(List, "\n")
end