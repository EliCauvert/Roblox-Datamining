-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)

return function(p1, Callback, p2, p3)
	-- upvalues: UserInputService (copy), GuiService (copy), ReactModule (copy)
	local p4 = p2 or UserInputService
	local p5 = p3 or GuiService
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), Callback (copy), p4 (copy), p5 (copy)
		if not p1 then return end
		local Flag = false
		local InputBeganConnection = p4.InputBegan:Connect(function(Input)
			-- upvalues: Flag (ref), Callback (upval)
			if Input.KeyCode == Enum.KeyCode.Escape or Input.KeyCode == Enum.KeyCode.ButtonB then
				if Flag then return end
				Flag = true
				Callback()
			end
		end)
		local MenuOpenedConnection = p5.MenuOpened:Connect(function()
			-- upvalues: Flag (ref), Callback (upval)
			if not Flag then
				Flag = true
				Callback()
			end
		end)
		
		return function()
			-- upvalues: InputBeganConnection (copy), MenuOpenedConnection (copy)
			InputBeganConnection:Disconnect()
			MenuOpenedConnection:Disconnect()
		end
	end, { p1, Callback, p4, p5 })
end