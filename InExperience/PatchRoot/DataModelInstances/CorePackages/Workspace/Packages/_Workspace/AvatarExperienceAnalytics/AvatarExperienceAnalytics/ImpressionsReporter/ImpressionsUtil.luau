-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

return {
	writeItemAttributes = function(p1, Object, p2)
		if not p1 then
			warn("Impressions schema is nil")
			
			return
		end
		for i, Value1 in p1.mapping do
			local Value = p2[i]
			
			if Value then
				Object:SetAttribute(Value1.attribute, Value)
			end
		end
	end,
	buildSchema = function(p3, Schema)
		local Mapping = {}
		local GroupBy = Schema.groupBy
		
		for _, Value in Schema.mapping do
			Mapping[Value.prop] = {
				attribute = string.format("%s_%s", p3, Value.prop),
				out = Value.out,
				isGrouping = if GroupBy then table.find(GroupBy, Value.out) ~= nil else false
			}
		end
		if GroupBy then
			for _, Value1 in GroupBy do
				local Flag = false
				
				for _, Value2 in Schema.mapping do
					if Value2.out == Value1 then
						Flag = true
					end
					if Flag then break end
				end
				if not Flag then
					error(string.format("Impression schema groupBy field '%s' not specified in output mapping", Value1))
				end
			end
		end
		return {
			mapping = Mapping,
			enumMap = Schema.enumMap,
			surfaceSpecificAnalyticsMetadata = Schema.surfaceSpecificAnalyticsMetadata
		}
	end,
	packEvents = function(Schema, List)
		if not Schema then
			warn("Impressions schema nil")
			
			return
		end
		local T = {}
		local List1 = {}
		
		for i, Value in List do
			local Attributes = Value:GetAttributes()
			local Text = ""
			
			for _, Value1 in Schema.mapping do
				if Value1.isGrouping then
					Text ..= Attributes[Value1.attribute] or "_"
				end
			end
			local Entry = T[Text] or {}
			T[Text] = Entry
			
			for _, Value2 in Schema.mapping do
				local Attribute = Attributes[Value2.attribute]
				local Out = Value2.out
				
				if Value2.isGrouping then
					Entry[Out] = Attribute
				else
					local Entry1 = Entry[Out] or {}
					Entry[Out] = Entry1
					Entry1[i] = Attribute or ""
					
					if Schema.enumMap and Schema.enumMap[Out] then
						Entry1[i] = Schema.enumMap[Out][Attribute]
					end
				end
			end
		end
		for _, Value3 in T do
			local T1 = {}
			table.insert(List1, T1)
			
			for _, Value4 in Schema.mapping do
				local Out = Value4.out
				local Entry = Value3[Out]
				
				if typeof(Entry) ~= "table" then
					T1[Out] = Entry
					continue
				end
				for _, Value5 in Entry do
					if T1[Out] then
						T1[Out] ..= "," .. tostring(Value5)
					else
						T1[Out] = tostring(Value5)
					end
				end
			end
		end
		return List1
	end
}