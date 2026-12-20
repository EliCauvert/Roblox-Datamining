return function(p1, p2, p3, p4)
	local Items = p1.items
	local Gaps = p4.gaps
	local Buffer = table.create(#Items, 0)
	local Forms = {}
	
	for i = 1, #Items do
		Forms[i] = false
	end
	local NewMin = 0
	local NewMin1 = 0
	local MaxValue = 0
	local MinValue = 0
	local Count = 0
	local Count1 = 0
	local Count2 = 0
	local v1 = nil
	
	for i1, item in Items do
		local Form = item.forms[p1.formAt(i1, p2)]
		
		if Form ~= nil and Form.isHidden ~= true then
			Forms[i1] = Form
			
			if Form.slot == "leading" then
				NewMin += Form.min + (if Count > 0 then Gaps.leading else 0)
				Count += 1
				Buffer[i1] = Form.min
			elseif Form.slot == "center" then
				NewMin1 += Form.min + (if Count1 > 0 then Gaps.center else 0)
				Count1 += 1
				Buffer[i1] = Form.min
				
				if Form.max ~= nil then
					v1 = i1
				end
			else
				local Trailing = if Count2 > 0 then Gaps.trailing else 0
				local Max = Form.max or Form.min
				MinValue += math.min(Form.min, Max) + Trailing
				MaxValue += Max + Trailing
				Count2 += 1
				Buffer[i1] = Max
			end
		end
	end
	local ClampedValue = math.clamp(p4.trailingRoom(p3, NewMin, NewMin1), MinValue, MaxValue)
	local MaxValueDelta = MaxValue - ClampedValue
	
	if MaxValueDelta > 0 then
		for i2, form in Forms do
			if form and form.slot == "trailing" and form.max ~= nil and MaxValueDelta > 0 then
				local Smallest = math.min(MaxValueDelta, (math.max(0, Buffer[i2] - form.min)))
				Buffer[i2] -= Smallest
				MaxValueDelta -= Smallest
			end
		end
	end
	if v1 ~= nil then
		local Form = Forms[v1]
		
		if Form then
			Buffer[v1] = math.clamp(p4.room(p3, NewMin, ClampedValue) - (NewMin1 - Form.min), Form.min, (math.max(Form.min, Form.max or Form.min)))
		end
	end
	return Buffer
end