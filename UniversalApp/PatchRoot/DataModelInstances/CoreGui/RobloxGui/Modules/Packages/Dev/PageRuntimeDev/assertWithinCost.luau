local function _(p1)
	return {
		signals = p1.signals,
		computeds = p1.computeds,
		effects = p1.effects,
		subscriptions = p1.subscriptions,
		renders = p1.renders,
		tables = p1.tables,
		hookSlots = p1.hookSlots
	}
end

local list = {
	"signals", "computeds", "effects", "subscriptions", "renders", "tables",
	"hookSlots"
}

return function(p1, p2)
	-- upvalues: list (copy)
	local Label = p1.label
	local config = {
		signals = p2.signals,
		computeds = p2.computeds,
		effects = p2.effects,
		subscriptions = p2.subscriptions,
		renders = p2.renders,
		tables = p2.tables,
		hookSlots = p2.hookSlots
	}
	local LuaApps = p1.luaApps
	local config1 = {
		signals = LuaApps.signals,
		computeds = LuaApps.computeds,
		effects = LuaApps.effects,
		subscriptions = LuaApps.subscriptions,
		renders = LuaApps.renders,
		tables = LuaApps.tables,
		hookSlots = LuaApps.hookSlots
	}
	local Ours = p1.ours
	local config2 = {
		signals = Ours.signals,
		computeds = Ours.computeds,
		effects = Ours.effects,
		subscriptions = Ours.subscriptions,
		renders = Ours.renders,
		tables = Ours.tables,
		hookSlots = Ours.hookSlots
	}
	local List = {}
	local Count = 0
	
	for _, value in list do
		local Entry = config[value]
		
		if Entry ~= nil then
			local Entry1 = config1[value]
			
			if Entry1 == nil then
				table.insert(List, `{Label} {value}: the row states no lua-apps count to hold {Entry} under`)
			else
				Count += 1
				
				if Entry1 < Entry then
					local Entry2 = config2[value]
					table.insert(List, `{Label} {value}: measured {Entry} is over lua-apps' {Entry1} (the row says ours {if Entry2 == nil then "is not stated" else tostring(Entry2)})`)
				end
			end
		end
	end
	if #List == 0 and Count == 0 then
		table.insert(List, `{Label}: no metric was passed, so nothing was checked`)
	end
	if #List > 0 then
		error(table.concat(List, "\n"), 0)
	end
end