-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

return {
	JoinDictionaries = function(...)
		local T = {}
		
		for i = 1, select("#", ...) do
			for i1, Value in pairs((select(i, ...))) do
				T[i1] = Value
			end
		end
		return T
	end,
	JoinLists = function(...)
		local T = {}
		
		for i = 1, select("#", ...) do
			local Selected = select(i, ...)
			local CountT = #T
			
			for i1 = 1, #Selected do
				T[CountT + i1] = Selected[i1]
			end
		end
		return T
	end,
	Set = function(List, Key, p1)
		local T = {}
		
		for i, Value in pairs(List) do
			T[i] = Value
		end
		T[Key] = p1
		
		return T
	end,
	Append = function(p2, ...)
		local T = {}
		local CountP3 = #p2
		
		for i = 1, CountP3 do
			T[i] = p2[i]
		end
		for i = 1, select("#", ...) do
			T[CountP3 + i] = select(i, ...)
		end
		return T
	end,
	RemoveFromDictionary = function(List, ...)
		local T = {}
		local Flag = nil
		
		for i1, Value in pairs(List) do
			Flag = false
			
			for i = 1, select("#", ...) do
				if i1 ~= select(i, ...) then
					continue
				end
				Flag = true
				break
			end
			if not Flag then
				T[i1] = Value
			end
		end
		return T
	end,
	RemoveFromList = function(p3, p4)
		local List = {}
		
		for i = 1, #p3 do
			if i ~= p4 then
				table.insert(List, p3[i])
			end
		end
		return List
	end,
	RemoveRangeFromList = function(p5, p6, p7)
		local List = {}
		
		for i = 1, #p5 do
			if i < p6 or p6 + p7 <= i then
				table.insert(List, p5[i])
			end
		end
		return List
	end,
	RemoveValueFromList = function(p8, p9)
		local List = {}
		
		for i = 1, #p8 do
			if p8[i] ~= p9 then
				table.insert(List, p8[i])
			end
		end
		return List
	end
}