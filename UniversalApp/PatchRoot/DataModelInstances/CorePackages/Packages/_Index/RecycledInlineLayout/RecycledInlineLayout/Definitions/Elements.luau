-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local _ = require(script:FindFirstAncestor("RecycledInlineLayout").Types)
local Inverted = not not _G.__DEV__
local Meta = setmetatable({}, { __mode = "k" })

local function warnUndeclared(Definition, Props)
	-- upvalues: Meta (copy)
	local Inherit = Definition.inherit
	
	for Prop in Props do
		if Definition.props[Prop] == nil and (not Inherit or not table.find(Inherit, Prop)) then
			local Entry = Meta[Definition]
			
			if Entry == nil then
				Entry = {}
				Meta[Definition] = Entry
			end
			if not Entry[Prop] then
				Entry[Prop] = true
				warn(`RecycledInlineLayout: {Definition.name} has no prop "{Prop}", so it's ignored`)
			end
		end
	end
end

local function splitKey(Tbl)
	if Tbl == nil then
		return nil, table.freeze({})
	end
	local Key = Tbl.key
	
	if Key == nil then
		return nil, table.freeze(table.clone(Tbl))
	else
		local Copy = table.clone(Tbl)
		Copy.key = nil
		
		return tostring(Key), table.freeze(Copy)
	end
end

return {
	createLeafElement = function(Definition, p1)
		-- upvalues: splitKey (copy), Inverted (copy), warnUndeclared (copy)
		local SplitKeyResult, SplitKeyResult2 = splitKey(p1)
		
		if Inverted then
			warnUndeclared(Definition, SplitKeyResult2)
		end
		return table.freeze({
			type = "Leaf",
			definition = Definition,
			key = SplitKeyResult,
			props = SplitKeyResult2
		})
	end,
	createSpanElement = function(Definition, p1, p2)
		-- upvalues: splitKey (copy), Inverted (copy), warnUndeclared (copy)
		local SplitKeyResult, SplitKeyResult2 = splitKey(p1)
		
		if Inverted then
			warnUndeclared(Definition, SplitKeyResult2)
		end
		return table.freeze({
			type = "Span",
			definition = Definition,
			key = SplitKeyResult,
			props = SplitKeyResult2,
			children = table.freeze(table.clone(p2 or {}))
		})
	end
}