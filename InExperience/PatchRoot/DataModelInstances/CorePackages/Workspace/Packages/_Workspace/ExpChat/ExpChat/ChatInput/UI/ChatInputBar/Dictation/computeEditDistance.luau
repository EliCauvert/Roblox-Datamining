-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

return function(Text: string, Text1: string)
	if Text == Text1 then
		return 0
	end
	local CountText = #Text
	local CountText1 = #Text1
	
	if CountText == 0 then
		return CountText1
	end
	if CountText1 == 0 then
		return CountText
	end
	if CountText < CountText1 then
		local Temp: string = Text1
		Text1 = Text
		Text = Temp
		local Temp1: number = CountText1
		CountText1 = CountText
		CountText = Temp1
	end
	local Buffer = table.create(CountText1 + 1)
	local Buffer1 = table.create(CountText1 + 1)
	
	for i = 0, CountText1 do
		Buffer[i + 1] = i
	end
	for i = 1, CountText do
		Buffer1[1] = i
		local ByteValue = string.byte(Text, i)
		
		for i1 = 1, CountText1 do
			local NewBufferEntry = Buffer1[i1] + 1
			local NewBufferEntry1 = Buffer[i1] + (if ByteValue == string.byte(Text1, i1) then 0 else 1)
			local NewBufferEntry2 = Buffer[i1 + 1] + 1
			
			if NewBufferEntry < NewBufferEntry2 then
				NewBufferEntry2 = NewBufferEntry
			end
			if NewBufferEntry1 < NewBufferEntry2 then
				NewBufferEntry2 = NewBufferEntry1
			end
			Buffer1[i1 + 1] = NewBufferEntry2
		end
		local Temp2 = Buffer1
		Buffer1 = Buffer
		Buffer = Temp2
	end
	return Buffer[CountText1 + 1]
end