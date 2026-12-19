return function(p1)
	local SStringD, SStringD2, SStringD3, SStringD4 = p1:match("(%s*)%[string \"(.-)\"%]:(%d+)(.*)")
	
	if not SStringD2 then
		return p1
	end
	local Text: string = SStringD2
	
	if SStringD then
		Text = SStringD .. Text
	end
	if SStringD3 then
		Text ..= ":" .. SStringD3
	end
	if SStringD4 then
		Text ..= SStringD4
	end
	return Text
end