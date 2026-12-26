-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local UserInputService = game:GetService("UserInputService")
local ReactModule = require(script.Parent.Parent.Parent.React)
local Default = Enum.MouseBehavior.Default

return function(p1, p2)
	-- upvalues: ReactModule (copy), UserInputService (copy), Default (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), UserInputService (upval), Default (upval)
		if not p1 then return end
		local UserInputService1 = if p2 == nil then UserInputService else p2
		local MouseInfo = {
			MouseBehavior = UserInputService1.MouseBehavior,
			MouseIconEnabled = UserInputService1.MouseIconEnabled,
			MouseIcon = UserInputService1.MouseIcon
		}
		
		local function pin(Key, p3)
			-- upvalues: UserInputService1 (copy)
			UserInputService1[Key] = p3
		end
		
		UserInputService1.MouseBehavior = Default
		UserInputService1.MouseIconEnabled = true
		UserInputService1.MouseIcon = ""
		local PropertyName = "MouseBehavior"
		local Connection = UserInputService1:GetPropertyChangedSignal("MouseBehavior"):Connect(function()
			-- upvalues: UserInputService1 (copy), PropertyName (copy), Default (copy), MouseInfo (copy)
			local UserInputServiceEntry = UserInputService1[PropertyName]
			
			if UserInputServiceEntry ~= Default then
				MouseInfo[PropertyName] = UserInputServiceEntry
				UserInputService1[PropertyName] = Default
			end
		end)
		local PropertyName1 = "MouseIconEnabled"
		local Enabled = true
		local function watch(PropertyName, Str)
			-- upvalues: UserInputService1 (copy), MouseInfo (copy)
			return UserInputService1:GetPropertyChangedSignal(PropertyName):Connect(function()
				-- upvalues: UserInputService1 (upval), PropertyName (copy), Str (copy), MouseInfo (upval)
				local UserInputServiceEntry = UserInputService1[PropertyName]
				
				if UserInputServiceEntry ~= Str then
					MouseInfo[PropertyName] = UserInputServiceEntry
					UserInputService1[PropertyName] = Str
				end
			end)
		end
		
		local Connections = {
			Connection,
			UserInputService1:GetPropertyChangedSignal("MouseIconEnabled"):Connect(function()
				-- upvalues: UserInputService1 (copy), PropertyName1 (copy), Enabled (copy), MouseInfo (copy)
				local UserInputServiceEntry = UserInputService1[PropertyName1]
				
				if UserInputServiceEntry ~= Enabled then
					MouseInfo[PropertyName1] = UserInputServiceEntry
					UserInputService1[PropertyName1] = Enabled
				end
			end),
			watch("MouseIcon", "")
		}
		
		return function()
			-- upvalues: Connections (copy), UserInputService1 (copy), MouseInfo (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			UserInputService1.MouseBehavior = MouseInfo.MouseBehavior
			UserInputService1.MouseIconEnabled = MouseInfo.MouseIconEnabled
			UserInputService1.MouseIcon = MouseInfo.MouseIcon
		end
	end, { p1, p2 })
end