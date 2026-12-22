local Segment = ("\nRedacted.Stack.Trace:1337 function epicDuck"):rep(4):sub(2)

return function(Text: string): string?
	-- upvalues: Segment (copy)
	if Text == nil then
		return nil
	end
	local List = {}
	local v1 = false
	
	for _, Text1 in Text:split("\n") do
		local WWDW = Text1:gsub("[%w_%-]+%.[%w_%-%.]+%:%d+[%w \t_]*", if v1 then "" else Segment):gsub("[%w_%-]+%.[%w_%-%.]+%:%d+%:[%w \t_]*", if v1 then "" else "Redacted.Stack.Trace:1337: The epic duck is coming!")
		v1 = Text1 ~= WWDW
		
		if not v1 or WWDW:match("%S") then
			table.insert(List, WWDW)
		end
	end
	return table.concat(List, "\n")
end