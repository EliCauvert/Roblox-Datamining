-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local RunService = game:GetService("RunService")
local GameCollections = script:FindFirstAncestor("GameCollections")
local ReactModule = require(GameCollections.Parent.React)
local CalculateCountdownTimeModule = require(GameCollections.calculateCountdownTime)

local function validateTimeValues(p1): boolean --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	return not (p1.days < 0 or (p1.hours < 0 or p1.hours > 23) or (p1.minutes < 0 or p1.minutes > 59))
end

local function getUpdateFrequency(A: number): number --[[ Line: 35 | Recovered 2 calls inlined by the compiler ]]
	return if A < 15 then 1 else 15
end

return function(p1, Text, Minutes)
	-- upvalues: ReactModule (copy), CalculateCountdownTimeModule (copy), RunService (copy), validateTimeValues (copy), getUpdateFrequency (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState("")
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Minutes (copy), p1 (copy), Text (copy), CalculateCountdownTimeModule (upval), UseStateResult2 (copy), validateTimeValues (upval)
		if Minutes == nil or Minutes == "" or p1 == nil or Text == nil or Text == "" then
			return 0
		end
		local Minutes1 = Minutes
		local v1 = p1 - DateTime.now().UnixTimestamp
		local CountdownTimeModule = CalculateCountdownTimeModule(v1)
		
		if validateTimeValues(CountdownTimeModule) then
			Minutes1 = if CountdownTimeModule.days > 0 then Minutes else Text:gsub("{hours}", (tostring(CountdownTimeModule.hours))):gsub("{minutes}", (tostring(CountdownTimeModule.minutes)))
		end
		UseStateResult2(Minutes1)
		
		return v1
	end, { Minutes, p1, Text })
	ReactModule.useEffect(function()
		-- upvalues: UseResult (copy)
		UseResult()
	end, { UseResult })
	ReactModule.useEffect(function()
		-- upvalues: Minutes (copy), p1 (copy), Text (copy), RunService (upval), UseResult (copy), getUpdateFrequency (upval)
		local Connection = nil
		
		if Minutes ~= nil and Minutes ~= "" and p1 ~= nil and Text ~= nil and Text ~= "" then
			local v1 = p1 - DateTime.now().UnixTimestamp
			
			if v1 > 0 then
				local A = 0
				local UpdateFrequency: number = getUpdateFrequency(v1)
				Connection = RunService.Heartbeat:Connect(function()
					-- upvalues: A (ref), UpdateFrequency (ref), v1 (ref), UseResult (upval), Connection (ref), getUpdateFrequency (upval)
					local ClockTime = os.clock()
					
					if ClockTime - A < UpdateFrequency then return end
					A = ClockTime
					v1 = UseResult()
					UpdateFrequency = getUpdateFrequency(v1)
					
					if v1 <= 0 and Connection then
						Connection:Disconnect()
						Connection = nil
					end
				end)
			end
		end
		return function()
			-- upvalues: Connection (ref)
			if Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
		end
	end, { p1, UseResult })
	
	return UseStateResult
end