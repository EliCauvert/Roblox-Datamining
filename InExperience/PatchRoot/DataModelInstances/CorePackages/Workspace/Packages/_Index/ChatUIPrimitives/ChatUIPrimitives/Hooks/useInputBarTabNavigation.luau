-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local UserInputService = game:GetService("UserInputService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local ReactModule = require(ChatUIPrimitives.Parent.React)
local ChatTabNavigationSignalModule = require(ChatUIPrimitives.chatTabNavigationSignal)

local function withoutTabs(Text: string): string --[[ Line: 21 | Recovered 7 calls inlined by the compiler ]]
	return (string.gsub(Text, "\t", ""))
end

local function stripTabs(TextBox) --[[ Line: 25 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: withoutTabs (copy)
	local Text: string = TextBox.Text
	local WithoutTabsResult: string = withoutTabs(Text)
	
	if WithoutTabsResult == Text then return end
	local CursorPosition: number = TextBox.CursorPosition
	TextBox.Text = WithoutTabsResult
	
	if CursorPosition > 0 then
		local _, WithoutTabsResult2 = withoutTabs(string.sub(Text, 1, CursorPosition - 1))
		TextBox.CursorPosition = CursorPosition - WithoutTabsResult2
	end
end

return function(p1, p2)
	-- upvalues: UserInputService (copy), ReactModule (copy), ChatTabNavigationSignalModule (copy), withoutTabs (copy), stripTabs (copy)
	local p3 = p2 or UserInputService
	ReactModule.useEffect(function()
		-- upvalues: p3 (copy), p1 (copy), ChatTabNavigationSignalModule (upval), withoutTabs (upval), stripTabs (upval)
		local TextBox = nil
		local Connection = nil
		
		local function watch(TextBox1) --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: TextBox (ref), Connection (ref), withoutTabs (upval)
			if TextBox == TextBox1 then return end
			if Connection then
				Connection:Disconnect()
			end
			TextBox = TextBox1
			Connection = TextBox1:GetPropertyChangedSignal("Text"):Connect(function()
				-- upvalues: TextBox1 (copy), withoutTabs (upval)
				local Text: string = TextBox1.Text
				local WithoutTabsResult: string = withoutTabs(Text)
				
				if WithoutTabsResult == Text then return end
				local CursorPosition: number = TextBox1.CursorPosition
				TextBox1.Text = WithoutTabsResult
				
				if CursorPosition > 0 then
					local _, WithoutTabsResult2 = withoutTabs(string.sub(Text, 1, CursorPosition - 1))
					TextBox1.CursorPosition = CursorPosition - WithoutTabsResult2
				end
			end)
		end
		
		local InputBeganConnection = p3.InputBegan:connect(function(Input)
			-- upvalues: p1 (upval), TextBox (ref), Connection (ref), ChatTabNavigationSignalModule (upval), watch (copy), withoutTabs (upval), stripTabs (upval)
			if Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
			if Input.KeyCode ~= Enum.KeyCode.Tab then return end
			local Current = p1.current
			
			if Current == nil or not Current:IsFocused() then return end
			watch(Current)
			local IsWithoutTabsResultMatch = withoutTabs(Current.Text) == ""
			stripTabs(Current)
			if IsWithoutTabsResultMatch then
				ChatTabNavigationSignalModule:fire(if Input:IsModifierKeyDown(Enum.ModifierKey.Shift) then -1 else 1)
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy), Connection (ref)
			InputBeganConnection:Disconnect()
			
			if Connection then
				Connection:Disconnect()
			end
		end
	end, { p1, p3 })
end