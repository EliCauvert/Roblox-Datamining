-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script.Parent.PromptQueueUiTypes)

return function(p1): string
	if p1 == nil then
		return ""
	end
	local List = {}
	
	for _, Item in p1.items do
		table.insert(List, `{Item.id}:{Item.attachmentCount or 0}:{Item.isPinned == true}:{Item.isPending == true}:{Item.text}`)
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