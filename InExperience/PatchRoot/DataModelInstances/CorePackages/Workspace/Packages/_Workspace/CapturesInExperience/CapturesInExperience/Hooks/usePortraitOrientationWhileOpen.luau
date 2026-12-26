-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local Players = game:GetService("Players")
local ReactModule = require(script.Parent.Parent.Parent.React)
local Portrait = Enum.ScreenOrientation.Portrait
local Sensor = Enum.ScreenOrientation.Sensor

return function(p1, p2)
	-- upvalues: ReactModule (copy), Players (copy), Portrait (copy), Sensor (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), Players (upval), p2 (copy), Portrait (upval), Sensor (upval)
		if not p1 then return end
		local LocalPlayer = Players.LocalPlayer
		local p3 = p2 or (if LocalPlayer then LocalPlayer:FindFirstChildOfClass("PlayerGui") else nil)
		
		if p3 == nil then return end
		local ScreenOrientation = p3.ScreenOrientation
		local ScreenOrientation1 = nil
		
		if p3.CurrentScreenOrientation == Portrait and ScreenOrientation ~= Portrait and ScreenOrientation ~= Sensor then
			ScreenOrientation1 = ScreenOrientation
			ScreenOrientation = Portrait
		end
		local Flag = false
		local Count = 0
		local A = 0
		local Connection = p3:GetPropertyChangedSignal("ScreenOrientation"):Connect(function()
			-- upvalues: p3 (copy), Flag (ref), Portrait (upval), ScreenOrientation1 (ref), ScreenOrientation (ref), A (ref), Count (ref)
			local ScreenOrientation2 = p3.ScreenOrientation
			
			if Flag or ScreenOrientation2 == Portrait then return end
			if ScreenOrientation2 ~= ScreenOrientation1 then
				ScreenOrientation = ScreenOrientation2
				ScreenOrientation1 = nil
			end
			local ClockTime = os.clock()
			
			if ClockTime - A > 1 then
				A = ClockTime
				Count = 0
			end
			if Count >= 3 then
				Flag = true
			else
				Count += 1
				p3.ScreenOrientation = Portrait
			end
		end)
		p3.ScreenOrientation = Portrait
		
		return function()
			-- upvalues: Connection (copy), Flag (ref), p3 (copy), Portrait (upval), ScreenOrientation (ref)
			Connection:Disconnect()
			
			if not Flag and p3.ScreenOrientation == Portrait then
				p3.ScreenOrientation = ScreenOrientation
			end
		end
	end, { p1, p2 })
end