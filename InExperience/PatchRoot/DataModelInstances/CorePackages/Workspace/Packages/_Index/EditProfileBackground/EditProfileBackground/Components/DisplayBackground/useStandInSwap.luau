-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local ReactModule = require(script:FindFirstAncestor("EditProfileBackground").Parent.React)
local RunService = game:GetService("RunService")

local function withVisibility(Entry): number
	return 1 - (1 - Entry[1]) * Entry[2]
end

local function approach(A, B: number, C, D): number --[[ Line: 29 | Recovered 2 calls inlined by the compiler ]]
	return if A < B then math.min(B, A + D / C) else math.max(B, A - D / C)
end

return function(p1)
	-- upvalues: ReactModule (copy), RunService (copy), withVisibility (copy), approach (copy)
	local UserId = p1.userId
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(if UserId then 0 else 1)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(0)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UserId (copy), UseBindingResult2 (copy), p1 (copy), RunService (upval), UseRefResult (copy), UseRefResult1 (copy), UseBindingResult2_1 (copy), approach (upval)
		if UserId == nil then
			UseBindingResult2(1)
			
			return nil
		else
			local v1 = 0
			local v2 = 0
			local Total = 0
			local Connection = nil
			Connection = (p1.runService or RunService).RenderStepped:Connect(function(DeltaTime: number)
				-- upvalues: Total (ref), UseRefResult (upval), UserId (upval), UseRefResult1 (upval), v1 (ref), p1 (upval), v2 (ref), UseBindingResult2 (upval), UseBindingResult2_1 (upval), Connection (ref), approach (upval)
				Total += DeltaTime
				local IsCurrentMatch = UseRefResult.current == UserId
				local IsCurrentMatch1 = UseRefResult1.current == UserId
				local A: number = if IsCurrentMatch or not (IsCurrentMatch1 or Total >= 0.6) then 0 else 1
				local B: number = if IsCurrentMatch and v1 <= 0 then 1 else 0
				
				if p1.isReducedMotion or p1.transparency:getValue() >= 1 then
					v1 = A
					v2 = if IsCurrentMatch then 1 else 0
				else
					local C: number = v1
					local D: number = if v1 < A then 0.15 else 0.1
					v1 = approach(C, A, D, DeltaTime)
					local E: number = v2
					v2 = approach(E, B, 0.15, DeltaTime)
				end
				UseBindingResult2(v1)
				UseBindingResult2_1(v2)
				
				if (if IsCurrentMatch then v1 <= 0 and v2 >= 1 else IsCurrentMatch1 and v1 >= 1) and Connection then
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