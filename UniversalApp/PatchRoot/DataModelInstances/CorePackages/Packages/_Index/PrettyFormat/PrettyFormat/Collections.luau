local Parent = script.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local Array = LuauPolyfillModule.Array
local _ = require(Parent.Types)

return {
	printTableEntries = function(p1, p2, Text, p3, p4, Callback, p5): string
		-- upvalues: Array (copy), Object (copy)
		local P5 = p5 or ": "
		local v1 = ""
		local SortResult = Array.sort(Object.keys(p1), if p2.compareKeys == nil or p2.compareKeys == Object.None then function(p6, p7): number
			return if type(p6) .. tostring(p6) < type(p7) .. tostring(p7) then -1 elseif type(p6) .. tostring(p6) == type(p7) .. tostring(p7) then 0 else 1
		end else p2.compareKeys)
		
		if #SortResult > 0 then
			local Text1 = v1 .. p2.spacingOuter
			local Text2 = Text .. p2.indent
			
			for i = 1, #SortResult do
				local SortResultEntry = SortResult[i]
				Text1 = (Text1 .. Text2) .. Callback(SortResultEntry, p2, Text2, p3, p4) .. P5 .. Callback(p1[SortResultEntry], p2, Text2, p3, p4)
				
				if i < #SortResult then
					Text1 ..= (",%s"):format((tostring(p2.spacingInner)))
				elseif not p2.min then
					Text1 ..= ","
				end
			end
			v1 = Text1 .. p2.spacingOuter .. Text
		end
		return v1
	end,
	printMapEntries = function(p6, p7, Text, p8, p9, Callback, p10): string
		-- upvalues: Array (copy), Object (copy)
		local P13 = p10 or " => "
		local v2 = ""
		local SortResult = Array.sort(Object.keys(p6), if p7.compareKeys == nil or p7.compareKeys == Object.None then function(p11, p12): number
			return if type(p11) .. tostring(p11) < type(p12) .. tostring(p12) then -1 elseif type(p11) .. tostring(p11) == type(p12) .. tostring(p12) then 0 else 1
		end else p7.compareKeys)
		
		if #SortResult > 0 then
			local Text1 = v2 .. p7.spacingOuter
			local Text2 = Text .. p7.indent
			local Text3 = nil
			
			for i = 1, #SortResult do
				local SortResultEntry = SortResult[i]
				local v3 = p6[SortResultEntry]
				Text3 = Text1 .. Text2
				
				if i == p7.maxWidth + 1 then
					Text1 = Text3 .. "…"
					break
				else
					Text1 = Text3 .. Callback(SortResultEntry, p7, Text2, p8, p9) .. P13 .. Callback(v3, p7, Text2, p8, p9)
					
					if i < #SortResult then
						Text1 ..= (",%s"):format((tostring(p7.spacingInner)))
					elseif not p7.min then
						Text1 ..= ","
					end
				end
			end
			v2 = Text1 .. p7.spacingOuter .. Text
		end
		return v2
	end,
	printListItems = function(p11, p12, Text, p13, p14, Callback): string
		local v4 = ""
		
		if #p11 > 0 then
			local Text1 = v4 .. p12.spacingOuter
			local Text2 = Text .. p12.indent
			
			for i = 1, #p11 do
				Text1 ..= Text2
				
				if i == p12.maxWidth + 1 then
					Text1 ..= "…"
					break
				else
					if p11[i] ~= nil then
						Text1 ..= Callback(p11[i], p12, Text2, p13, p14)
					end
					if i < #p11 then
						Text1 ..= (",%s"):format((tostring(p12.spacingInner)))
					elseif not p12.min then
						Text1 ..= ","
					end
				end
			end
			v4 = Text1 .. p12.spacingOuter .. Text
		end
		return v4
	end
}