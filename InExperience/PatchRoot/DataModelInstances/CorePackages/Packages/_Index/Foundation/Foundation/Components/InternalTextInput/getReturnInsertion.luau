return function(Text1: string, Text: string, p1: number, p2)
	local StartIndex = p1 - 1
	
	if StartIndex < 1 or string.sub(Text, StartIndex, StartIndex) ~= "\n" then
		return nil
	else
		local Segment = string.sub(Text, 1, StartIndex - 1)
		local Segment1 = string.sub(Text, StartIndex + 1)
		local EndPositionDelta = #Text1 - #Segment - #Segment1
		
		return if EndPositionDelta < 0 or string.sub(Text1, 1, #Segment) ~= Segment or string.sub(Text1, #Text1 - #Segment1 + 1) ~= Segment1 then nil elseif EndPositionDelta > 0 and (p2 == nil or p2.startPosition ~= StartIndex or p2.endPosition - p2.startPosition ~= EndPositionDelta) then nil else {
			position = StartIndex,
			replacedText = string.sub(Text1, StartIndex, StartIndex + EndPositionDelta - 1)
		}
	end
end