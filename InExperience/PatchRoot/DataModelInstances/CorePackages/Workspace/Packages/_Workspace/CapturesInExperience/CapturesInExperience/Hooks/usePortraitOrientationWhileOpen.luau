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
		local P1 = p2 or (if LocalPlayer then LocalPlayer:FindFirstChildOfClass("PlayerGui") else nil)
		
		if P1 == nil then return end
		local ScreenOrientation = P1.ScreenOrientation
		local ScreenOrientation1 = nil
		
		if P1.CurrentScreenOrientation == Portrait and ScreenOrientation ~= Portrait and ScreenOrientation ~= Sensor then
			ScreenOrientation1 = ScreenOrientation
			ScreenOrientation = Portrait
		end
		local Flag = false
		local Count = 0
		local v1 = 0
		local Connection = P1:GetPropertyChangedSignal("ScreenOrientation"):Connect(function()
			-- upvalues: P1 (copy), Flag (ref), Portrait (upval), ScreenOrientation1 (ref), ScreenOrientation (ref), v1 (ref), Count (ref)
			local ScreenOrientation2 = P1.ScreenOrientation
			
			if Flag or ScreenOrientation2 == Portrait then return end
			if ScreenOrientation2 ~= ScreenOrientation1 then
				ScreenOrientation = ScreenOrientation2
				ScreenOrientation1 = nil
			end
			local ClockTime = os.clock()
			
			if ClockTime - v1 > 1 then
				v1 = ClockTime
				Count = 0
			end
			if Count >= 3 then
				Flag = true
				
				return
			else
				Count += 1
				P1.ScreenOrientation = Portrait
			end
		end)
		P1.ScreenOrientation = Portrait
		
		return function()
			-- upvalues: Connection (copy), Flag (ref), P1 (copy), Portrait (upval), ScreenOrientation (ref)
			Connection:Disconnect()
			
			if not Flag and P1.ScreenOrientation == Portrait then
				P1.ScreenOrientation = ScreenOrientation
			end
		end
	end, { p1, p2 })
end