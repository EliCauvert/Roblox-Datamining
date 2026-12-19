local function signature(Object): string
	local List = {}
	
	for _, Gui in Object:GetDescendants() do
		if Gui:IsA("GuiObject") then
			table.insert(List, `{Gui.AbsolutePosition}{Gui.AbsoluteSize}{Gui.Visible}`)
		end
	end
	return table.concat(List, ";")
end

return function(Object, p1, p2)
	-- upvalues: signature (copy)
	local P2 = p1 or 60
	local SignatureResult = signature(Object)
	local Count = 0
	
	for _ = 1, P2 do
		task.wait()
		local SignatureResult1 = signature(Object)
		
		if SignatureResult1 == SignatureResult then
			Count += 1
		else
			Count = 0
		end
		if Count >= 3 then return end
		SignatureResult = SignatureResult1
	end
	error(`layout did not settle within {P2} frames: {p2 or `every GuiObject under {Object:GetFullName()} keeping its absolute rect for {3} frames`}`)
end