-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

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
	findInsertedNewline = function(Text1: string, Text: string, A: number)
		if #Text ~= #Text1 + 1 then
			return nil
		end
		local function removingAt(StartIndex: number): boolean --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Text (copy), Text1 (copy)
			return string.sub(Text, StartIndex, StartIndex) == "\n" and string.sub(Text, 1, StartIndex - 1) .. string.sub(Text, StartIndex + 1) == Text1
		end
		
		if A ~= nil and A > 1 then
			local B = A - 1
			
			if removingAt(B) then
				return A - 1
			end
		end
		local StartIndex = 1
		while StartIndex <= #Text1 and string.byte(Text1, StartIndex) == string.byte(Text, StartIndex) do
			StartIndex += 1
		end
		return if string.sub(Text, StartIndex, StartIndex) == "\n" and string.sub(Text, StartIndex + 1) == string.sub(Text1, StartIndex) then StartIndex else nil
	end
}