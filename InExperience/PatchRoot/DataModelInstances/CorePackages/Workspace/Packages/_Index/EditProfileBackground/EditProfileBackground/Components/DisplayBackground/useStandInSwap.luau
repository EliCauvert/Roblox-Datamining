local ReactModule = require(script:FindFirstAncestor("EditProfileBackground").Parent.React)
local RunService = game:GetService("RunService")

local function withVisibility(Entry): number
	return 1 - (1 - Entry[1]) * Entry[2]
end

local function _(p1, p2: number, p3, p4): number
	return if p1 < p2 then math.min(p2, p1 + p4 / p3) else math.max(p2, p1 - p4 / p3)
end

return function(p1)
	-- upvalues: ReactModule (copy), RunService (copy), withVisibility (copy)
	local UserId = p1.userId
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(if UserId then 0 else 1)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UserId (copy), UseBindingResult2 (copy), p1 (copy), RunService (upval), UseRefResult (copy), UseRefResult1 (copy), UseBindingResult2_1 (copy)
		if UserId == nil then
			UseBindingResult2(1)
			
			return nil
		else
			local Smallest = 0
			local Smallest1 = 0
			local Total = 0
			local Connection = nil
			Connection = (p1.runService or RunService).RenderStepped:Connect(function(DeltaTime: number)
				-- upvalues: Total (ref), UseRefResult (upval), UserId (upval), UseRefResult1 (upval), Smallest (ref), p1 (upval), Smallest1 (ref), UseBindingResult2 (upval), UseBindingResult2_1 (upval), Connection (ref)
				Total += DeltaTime
				local IsCurrentMatch = UseRefResult.current == UserId
				local IsCurrentMatch1 = UseRefResult1.current == UserId
				local v1: number = if IsCurrentMatch or not IsCurrentMatch1 and Total < 0.6 then 0 else 1
				local v2: number = if IsCurrentMatch and Smallest <= 0 then 1 else 0
				
				if p1.isReducedMotion or p1.transparency:getValue() >= 1 then
					Smallest = v1
					Smallest1 = if IsCurrentMatch then 1 else 0
				else
					local Smallest2: number = Smallest
					local v3: number = if Smallest < v1 then 0.15 else 0.1
					Smallest = if Smallest2 < v1 then math.min(v1, Smallest2 + DeltaTime / v3) else math.max(v1, Smallest2 - DeltaTime / v3)
					local Smallest3: number = Smallest1
					Smallest1 = if Smallest3 < v2 then math.min(v2, Smallest3 + DeltaTime / 0.15) else math.max(v2, Smallest3 - DeltaTime / 0.15)
				end
				UseBindingResult2(Smallest)
				UseBindingResult2_1(Smallest1)
				
				if (if IsCurrentMatch then Smallest <= 0 and Smallest1 >= 1 else IsCurrentMatch1 and Smallest >= 1) and Connection then
					Connection:Disconnect()
				end
			end)
			
			return function()
				-- upvalues: Connection (ref), UseRefResult (upval), UseRefResult1 (upval)
				if Connection then
					Connection:Disconnect()
				end
				UseRefResult.current = nil
				UseRefResult1.current = nil
			end
		end
	end, { UserId })
	
	return {
		genericTransparency = ReactModule.joinBindings({ p1.transparency, UseBindingResult }):map(withVisibility),
		bodyShapeTransparency = ReactModule.joinBindings({ p1.transparency, UseBindingResult1 }):map(withVisibility),
		onBodyShapePlaced = function()
			-- upvalues: UseRefResult (copy), UserId (copy)
			UseRefResult.current = UserId
		end,
		onBodyShapeMissing = function()
			-- upvalues: UseRefResult1 (copy), UserId (copy)
			UseRefResult1.current = UserId
		end
	}
end