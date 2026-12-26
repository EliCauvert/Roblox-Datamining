-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

return function(Callback)
	local function makeKeyString(p1): string
		if type(p1) == "string" then
			return string.format("%s", p1)
		else
			return string.format("[%s]", (tostring(p1)))
		end
	end
	
	local function makeValueString(Key): string
		local ValueType = type(Key)
		
		if ValueType == "string" then
			return string.format("%q", Key)
		elseif ValueType == "function" or ValueType == "table" then
			return string.format("<%s>", (tostring(Key)))
		else
			return string.format("%s", (tostring(Key)))
		end
	end
	
	local function printKeypair(p1, p2, Repeated, p3)
		-- upvalues: makeValueString (copy), Callback (copy)
		Callback(string.format("%s%s = %s,%s", Repeated, if type(p1) == "string" then string.format("%s", p1) else string.format("[%s]", (tostring(p1))), makeValueString(p2), p3 and string.format(" -- %s", p3) or ""))
	end
	
	return function(p1, p2)
		-- upvalues: Callback (copy), makeValueString (copy), printKeypair (copy)
		local Text = p2 or "  "
		
		if type(p1) ~= "table" then
			error("tutils.Print must be passed a table", 2)
		end
		local T = {}
		
		local function recurse(Key, p3, Count: number)
			-- upvalues: T (copy), Text (ref), Callback (upval), makeValueString (upval), printKeypair (upval), recurse (copy)
			T[Key] = true
			local Repeated = string.rep(Text, Count)
			local Repeated1 = string.rep(Text, Count + 1)
			
			if p3 then
				Callback(string.format("%s%s = %s {", Repeated, if type(p3) == "string" then string.format("%s", p3) else string.format("[%s]", (tostring(p3))), makeValueString(Key)))
			else
				Callback(string.format("%s%s {", Repeated, makeValueString(Key)))
			end
			for i, Value in pairs(Key) do
				if type(Value) ~= "table" then
					Callback(string.format("%s%s = %s,%s", Repeated1, if type(i) == "string" then string.format("%s", i) else string.format("[%s]", (tostring(i))), makeValueString(Value), ""))
					continue
				end
				if T[Value] then
					printKeypair(i, Value, Repeated1, "Possible cycle")
				else
					recurse(Value, i, Count + 1)
				end
			end
			Callback(string.format("%s}%s", Repeated, if Count > 0 then "," else ""))
		end
		
		recurse(p1, nil, 0)
	end
end