-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

return {
	Filter = function(p1, Callback)
		local List = {}
		
		for i = 1, #p1 do
			local v1 = p1[i]
			
			if Callback(v1, i) then
				table.insert(List, v1)
			end
		end
		return List
	end,
	Map = function(p2, Callback)
		local T = {}
		
		for i = 1, #p2 do
			T[i] = Callback(p2[i], i)
		end
		return T
	end,
	MapReverse = function(p3, Callback)
		local T = {}
		
		for i = #p3, 1, -1 do
			T[i] = Callback(p3[i], i)
		end
		return T
	end,
	FilterMap = function(p4, Callback)
		local List = {}
		
		for i = 1, #p4 do
			local CallbackResult = Callback(p4[i], i)
			
			if CallbackResult ~= nil then
				table.insert(List, CallbackResult)
			end
		end
		return List
	end,
	Fold = function(p5, p6, Callback)
		local v2 = p6
		
		for i = 1, #p5 do
			v2 = Callback(v2, p5[i], i)
		end
		return v2
	end,
	FoldDictionary = function(List, p7, Callback)
		local v3 = p7
		
		for i, Value in pairs(List) do
			v3 = Callback(v3, i, Value)
		end
		return v3
	end,
	Take = function(p8, p9, p10)
		local p11 = p10 or 1
		local NewP = p9 + (p11 - 1)
		
		if #p8 < NewP then
			NewP = #p8
		end
		local T = {}
		
		for i = p11, NewP do
			T[i - (p11 - 1)] = p8[i]
		end
		return T
	end,
	Find = function(List, p12)
		for i, Value in ipairs(List) do
			if Value == p12 then
				return i
			end
		end
		return nil
	end
}