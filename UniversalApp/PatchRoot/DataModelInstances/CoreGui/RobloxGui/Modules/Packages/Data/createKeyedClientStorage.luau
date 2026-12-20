local _ = script:FindFirstAncestor("Data").Parent
local Text: string = `%0{15}d`

return function(p1, p2, p3: number)
	-- upvalues: Text (copy)
	local v1 = p3 / 2
	
	return table.freeze({
		maxValueBytes = 1048561,
		get = function(Text)
			-- upvalues: p1 (copy), p2 (copy), v1 (copy)
			local GetResult: string = p1.storage.get(p2 .. Text)
			
			if GetResult == nil or #GetResult < 15 then
				return nil, false
			end
			local Number: number? = tonumber((string.sub(GetResult, 1, 15)))
			
			if Number == nil then
				return nil, false
			end
			local NumberDelta = Number - p1.clock.wallTimeMillis()
			
			if NumberDelta <= 0 then
				return nil, false
			else
				return string.sub(GetResult, 16), NumberDelta < v1
			end
		end,
		set = function(Text1, Text2)
			-- upvalues: p1 (copy), p3 (copy), p2 (copy), Text (upval)
			local NewWallTimeMillisResult = p1.clock.wallTimeMillis() + p3
			p1.storage.set(p2 .. Text1, string.format(Text, NewWallTimeMillisResult) .. Text2, { expiresAtMillis = NewWallTimeMillisResult })
		end,
		remove = function(Text)
			-- upvalues: p1 (copy), p2 (copy)
			p1.storage.remove(p2 .. Text)
		end,
		maxKeyLength = 128 - #p2
	})
end