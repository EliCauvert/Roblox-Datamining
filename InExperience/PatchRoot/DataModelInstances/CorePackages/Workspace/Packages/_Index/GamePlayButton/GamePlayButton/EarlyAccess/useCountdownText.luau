-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local RunService = game:GetService("RunService")
local ReactModule = require(Parent.React)

local function formatRemaining(Value: number): string
	local Largest = math.max(math.floor(Value), 0)
	local FlooredLargest = math.floor(Largest / 86400)
	local FlooredLargest1 = math.floor(Largest % 86400 / 3600)
	local FlooredLargest2 = math.floor(Largest % 3600 / 60)
	local LargestRemainder = Largest % 60
	local List = {}
	
	if FlooredLargest > 0 then
		table.insert(List, string.format("%dd", FlooredLargest))
	end
	if FlooredLargest1 > 0 then
		table.insert(List, string.format("%dh", FlooredLargest1))
	end
	if FlooredLargest2 > 0 then
		table.insert(List, string.format("%dm", FlooredLargest2))
	end
	table.insert(List, string.format("%ds", LargestRemainder))
	
	return table.concat(List, " ")
end

local function computeText(p1)
	-- upvalues: formatRemaining (copy)
	if p1 == nil then
		return ""
	end
	local A = p1 - DateTime.now().UnixTimestamp
	
	if A <= 0 then
		return ""
	else
		return formatRemaining(A)
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), computeText (copy), RunService (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: computeText (upval), p1 (copy)
		return computeText(p1)
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), computeText (upval), p1 (copy), RunService (upval)
		UseStateResult2(computeText(p1))
		
		if p1 == nil or p1 - DateTime.now().UnixTimestamp <= 0 then return end
		local Connection = nil
		local A = 0
		Connection = RunService.Heartbeat:Connect(function()
			-- upvalues: A (ref), UseStateResult2 (upval), computeText (upval), p1 (upval), Connection (ref)
			local ClockTime = os.clock()
			
			if ClockTime - A < 1 then return end
			A = ClockTime
			UseStateResult2(computeText(p1))
			
			if p1 - DateTime.now().UnixTimestamp <= 0 and Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end)
		
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end
	end, { p1 })
	
	return UseStateResult
end