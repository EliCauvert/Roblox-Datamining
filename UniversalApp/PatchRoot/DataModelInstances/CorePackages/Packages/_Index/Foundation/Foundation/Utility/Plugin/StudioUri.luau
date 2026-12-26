-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local JoinFunction = require(script:FindFirstAncestor("Foundation").Parent.Dash).join
local T = {}
local Module = {
	equals = function(p1, p2): boolean
		return if rawequal(p1, p2) then true else p1.DataModel == p2.DataModel and (p1.PluginType == p2.PluginType and (p1.PluginId == p2.PluginId and p1.Category == p2.Category)) and p1.ItemId == p2.ItemId
	end
}
Module.RESTRICTED_Mt = table.freeze({
	__eq = function(p1, p2)
		-- upvalues: Module (copy)
		return Module.equals(p1, p2)
	end
})

function Module.wrap(Tbl)
	-- upvalues: Module (copy)
	if table.isfrozen(Tbl) and getmetatable(Tbl) == Module.RESTRICTED_Mt then
		return Tbl
	end
	if table.isfrozen(Tbl) then
		Tbl = table.clone(Tbl)
	end
	return table.freeze((setmetatable(Tbl, Module.RESTRICTED_Mt)))
end

function Module.join(p1, p2)
	-- upvalues: Module (copy), JoinFunction (copy)
	return Module.wrap(JoinFunction(p1, p2))
end

function Module.toString(p1): string
	-- upvalues: T (copy)
	local Buffer = table.create(5)
	local p2 = p1 or T
	
	if not p2 then
		return ""
	end
	if p2.DataModel then
		table.insert(Buffer, `DataModel:{p2.DataModel}`)
	end
	if p2.PluginType then
		table.insert(Buffer, `PluginType:{p2.PluginType}`)
	end
	if p2.PluginId then
		table.insert(Buffer, `PluginId:{p2.PluginId}`)
	end
	if p2.Category then
		table.insert(Buffer, `Category:{p2.Category}`)
	end
	if p2.ItemId then
		table.insert(Buffer, `ItemId:{p2.ItemId}`)
	end
	return table.concat(Buffer, ", ")
end

function Module.child(p1, p2)
	-- upvalues: Module (copy)
	return Module.join(p1, { ItemId = if p1.ItemId then `{p1.ItemId}/{p2}` else p2 })
end

function Module.isNull(p1): boolean
	return p1.DataModel == "Null"
end

function Module.isValid(p1): boolean
	return type(p1) == "table"
end

function Module.isStudioUri(p1): boolean
	return type(p1) == "table" and (p1.DataModel ~= nil or (p1.PluginType ~= nil or (p1.PluginId ~= nil or p1.Category ~= nil)) or p1.ItemId ~= nil)
end

function Module.fromAction(PluginId, ItemId)
	-- upvalues: Module (copy)
	return Module.wrap({
		DataModel = "Standalone",
		Category = "Actions",
		PluginId = PluginId,
		ItemId = ItemId
	})
end

function Module.fromSetting(PluginId, ItemId)
	-- upvalues: Module (copy)
	return Module.wrap({
		DataModel = "Standalone",
		Category = "Settings",
		PluginId = PluginId,
		ItemId = ItemId
	})
end

function Module.fromWidget(PluginId, ItemId)
	-- upvalues: Module (copy)
	return Module.wrap({
		DataModel = "Standalone",
		Category = "Widgets",
		PluginId = PluginId,
		ItemId = ItemId
	})
end

function Module.fromPanel(PluginId, ItemId)
	-- upvalues: Module (copy)
	return Module.wrap({
		DataModel = "Standalone",
		Category = "Panels",
		PluginId = PluginId,
		ItemId = ItemId
	})
end

return Module