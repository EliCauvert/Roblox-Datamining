return function(p1)
	local Order = p1.order
	local Widths = p1.widths
	local ThrottleSec = p1.throttleSec or require(script.Parent.settleSec)
	
	local function _(p2)
		-- upvalues: Order (copy), Widths (copy)
		for _, value in Order do
			if p2 <= Widths[value] then
				return value
			end
		end
		return Order[#Order]
	end
	
	local _ = function(Value): number
		-- upvalues: Order (copy)
		return (table.find(Order, Value))
	end
	
	local Width = 0
	local Width1: number = Width
	local value1 = nil
	
	for _, value in Order do
		if Width1 <= Widths[value] then
			value1 = value
			local Value = nil
			local value2 = value1
			local Largest = 0
			local Width2 = nil
			
			local _ = function(p3, Value1): boolean
				-- upvalues: Value (ref), Order (copy), Widths (copy)
				return Value == nil or Value1 ~= Value and (if table.find(Order, Value) < table.find(Order, Value1) then Widths[Value] + 5 < p3 else p3 < Widths[Value1] - 5)
			end
			
			return {
				setWidth = function(Value)
					-- upvalues: Largest (ref), Width (ref), ThrottleSec (copy), Width2 (ref)
					if Largest == 0 then
						Width = Value
						Largest = ThrottleSec
						
						return
					else
						Width2 = Value
					end
				end,
				step = function(p3: number)
					-- upvalues: Largest (ref), Width2 (ref), Width (ref), ThrottleSec (copy), Value (ref), value2 (ref), value1 (ref), Order (copy), Widths (copy)
					if Largest > 0 then
						Largest = math.max(0, Largest - p3)
						
						if Largest == 0 and Width2 ~= nil then
							Width = Width2
							Width2 = nil
							Largest = ThrottleSec
						end
					end
					Value = value2
					value2 = value1
					local Width1 = Width
					local Width3 = Width
					local Value1 = nil
					
					for _, value in Order do
						if Width3 <= Widths[value] then
							Value1 = value
							if Value == nil or Value1 ~= Value and (if table.find(Order, Value1) > table.find(Order, Value) then Widths[Value] + 5 < Width1 else Width1 < Widths[Value1] - 5) then
								local Width4 = Width
								local value4 = nil
								
								for _, value3 in Order do
									if Width4 <= Widths[value3] then
										value4 = value3
										value1 = value4
									else
										continue
									end
								end
								value4 = Order[#Order]
							end
							return
						end
					end
					Value1 = Order[#Order]
				end,
				get = function()
					-- upvalues: value2 (ref)
					return value2
				end
			}
		end
	end
	value1 = Order[#Order]
end