local _ = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local PageEntry = script.Parent.Parent.Parent.Parent.Parent.specs.apppageplatform.shared.v1beta1.page_entry

return (require(script.Parent.Parent.Parent.Parent.Parent.proto.messageRuntime).module({}, require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry), { surfacing = require(script.Parent.surfacing) }, "roblox.apppageplatform.shared.v1beta1.", function()
	-- upvalues: PageEntry (copy)
	return require(PageEntry)
end))