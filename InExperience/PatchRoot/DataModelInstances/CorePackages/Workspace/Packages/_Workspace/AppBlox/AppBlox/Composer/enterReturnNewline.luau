local UserInputService = game:GetService("UserInputService")

local function defaultIsKeyDown(KeyCode)
	-- upvalues: UserInputService (copy)
	return UserInputService:IsKeyDown(KeyCode)
end

return {
	isPlainReturnHeld = function(p1)
		-- upvalues: defaultIsKeyDown (copy)
		local DefaultIsKeyDown = if p1 == nil then defaultIsKeyDown else p1
		
		return not DefaultIsKeyDown(Enum.KeyCode.LeftShift) and not DefaultIsKeyDown(Enum.KeyCode.RightShift) and (DefaultIsKeyDown(Enum.KeyCode.Return) or DefaultIsKeyDown(Enum.KeyCode.KeypadEnter))
	end,
	findInsertedNewline = function(Text1: string, Text: string, p1: number)
		if #Text ~= #Text1 + 1 then
			return nil
		end
		local function _(StartIndex: number): boolean
			-- upvalues: Text (copy), Text1 (copy)
			return string.sub(Text, StartIndex, StartIndex) == "\n" and string.sub(Text, 1, StartIndex - 1) .. string.sub(Text, StartIndex + 1) == Text1
		end
		
		if p1 ~= nil and p1 > 1 then
			local StartIndex = p1 - 1
			
			if string.sub(Text, StartIndex, StartIndex) == "\n" and string.sub(Text, 1, StartIndex - 1) .. string.sub(Text, StartIndex + 1) == Text1 then
				return p1 - 1
			end
		end
		local StartIndex1 = 1
		while StartIndex1 <= #Text1 and string.byte(Text1, StartIndex1) == string.byte(Text, StartIndex1) do
			StartIndex1 += 1
		end
		return if string.sub(Text, StartIndex1, StartIndex1) == "\n" and string.sub(Text, StartIndex1 + 1) == string.sub(Text1, StartIndex1) then StartIndex1 else nil
	end
}