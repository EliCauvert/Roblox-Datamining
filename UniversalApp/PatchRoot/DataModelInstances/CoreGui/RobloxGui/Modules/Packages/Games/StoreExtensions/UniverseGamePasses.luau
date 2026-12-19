local Games = script:FindFirstAncestor("Games")
local _ = Games.Parent

local function _(p1, Tbl)
	local PassIds = if p1 then p1.passIds else nil
	local PassIds1 = Tbl.passIds
	
	if PassIds == nil or PassIds1 == nil then
		return Tbl
	end
	local Copy = table.clone(PassIds)
	
	for i, value in PassIds1 do
		Copy[i] = value
	end
	local Copy1 = table.clone(Tbl)
	Copy1.passIds = Copy
	
	return Copy1
end

local function mergeAllPassIds(p2, List)
	local t = {}
	
	for i, value in List do
		local DataResult = p2.get(i).data(false)
		local PassIds = if DataResult then DataResult.passIds else nil
		local PassIds1 = value.passIds
		local value1 = nil
		
		if PassIds == nil or PassIds1 == nil then
			value1 = value
		else
			local Copy = table.clone(PassIds)
			
			for i1, value2 in PassIds1 do
				Copy[i1] = value2
			end
			local Copy1 = table.clone(value)
			Copy1.passIds = Copy
			value1 = Copy1
		end
		t[i] = value1
	end
	return t
end

local _ = function()
	-- upvalues: Games (copy)
	return require(Games.Generated.DataStores.GamePassDataStore).get()
end

return {
	create = function(_)
		-- upvalues: Games (copy), mergeAllPassIds (copy)
		local v1 = nil
		local self = setmetatable({}, { __mode = "k" })
		
		return {
			sanitizeItem = function(p3)
				-- upvalues: self (copy), Games (upval)
				local PassIds = p3.passIds
				local SelfEntry = if PassIds == nil then nil else self[PassIds]
				
				if PassIds ~= nil and SelfEntry ~= nil then
					self[PassIds] = nil
					require(Games.Generated.DataStores.GamePassDataStore).get().updateMany(SelfEntry)
				end
				return p3
			end,
			fromResponse = function(p3, p4)
				-- upvalues: v1 (ref), self (copy)
				local PassIds = {}
				local t = {}
				
				for _, value in p3.gamePasses or {} do
					local Text = tostring(value.id)
					table.insert(PassIds, Text)
					t[Text] = value
				end
				local DataResult = if v1 then v1.get(p4).data(false) else nil
				local config = { passIds = PassIds }
				local PassIds1 = if DataResult then DataResult.passIds else nil
				local PassIds11 = config.passIds
				local config1 = nil
				
				if PassIds1 == nil or PassIds11 == nil then
					config1 = config
				else
					local Copy = table.clone(PassIds1)
					
					for i, value1 in PassIds11 do
						Copy[i] = value1
					end
					local Copy1 = table.clone(config)
					Copy1.passIds = Copy
					config1 = Copy1
				end
				local PassIds2 = config1.passIds
				
				if PassIds2 ~= nil and next(t) ~= nil then
					self[PassIds2] = t
				end
				return config1
			end,
			api = function(p5)
				-- upvalues: v1 (ref), mergeAllPassIds (upval)
				v1 = p5
				
				return {
					updateMany = function(p6, p7)
						-- upvalues: p5 (copy), mergeAllPassIds (upval)
						p5.updateMany(mergeAllPassIds(p5, p6), p7)
					end
				}
			end
		}
	end
}