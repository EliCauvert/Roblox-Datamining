-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local Parent = script:FindFirstAncestor("SplashScreenManager").Parent
local RunService = game:GetService("RunService")
RunService = require(Parent.MockableProxyServices).RunService
local ColorCorrect = nil

local function obfuscateEnvironment() --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ColorCorrect (ref)
	ColorCorrect = Instance.new("ColorCorrectionEffect")
	
	if ColorCorrect then
		ColorCorrect.Name = "__SplashScreenManager_Fader__"
		ColorCorrect.Parent = game:GetService("Lighting")
		ColorCorrect.TintColor = Color3.new(0, 0, 0)
		ColorCorrect.Enabled = true
	end
end

local function unobfuscateEnvironment() --[[ Line: 30 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ColorCorrect (ref)
	if ColorCorrect then
		ColorCorrect:Destroy()
		ColorCorrect = nil
	end
end

local Flag = false
local Flag1 = true
local Flag2 = false
local List = {}

local function callCallbacks() --[[ Line: 43 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: List (copy), Flag1 (ref)
	for _, Value in List do
		Value(Flag1)
	end
end

return {
	initialize = function(p1: number, p2, p3)
		-- upvalues: Flag2 (ref), Flag (ref), Flag1 (ref), ColorCorrect (ref), List (copy), RunService (ref), obfuscateEnvironment (copy), callCallbacks (copy), unobfuscateEnvironment (copy)
		if not Flag2 and not Flag then
			Flag1 = false
			obfuscateEnvironment()
			callCallbacks()
			local List1 = {}
			local Total = 0
			local A = 1 / p1
			local p4 = p3 or p1
			local CurrentTime = tick()
			local Elapsed = 0
			local Connection = nil
			
			local function v18() --[[ Line: 65 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Connection (ref), ColorCorrect (upval), Flag1 (upval), Flag2 (upval), unobfuscateEnvironment (upval)
				if Connection then
					Connection:Disconnect()
				end
				unobfuscateEnvironment()
				Flag1 = true
				Flag2 = false
			end
			
			Connection = RunService.RenderStepped:Connect(function(DeltaTime)
				-- upvalues: Elapsed (ref), CurrentTime (copy), List1 (copy), Total (ref), p4 (copy), p2 (copy), A (copy), Flag1 (upval), List (upval), Connection (ref), ColorCorrect (upval), Flag2 (upval), v18 (copy), callCallbacks (upval)
				Elapsed = tick() - CurrentTime
				table.insert(List1, DeltaTime)
				Total += DeltaTime
				
				if p4 < #List1 then
					local Removed = table.remove(List1, 1)
					
					if Removed ~= nil then
						Total -= Removed
					end
				end
				local TotalRatio = Total / #List1
				
				if p2 and p2 < Elapsed or p4 <= #List1 and math.floor(TotalRatio * 100) <= math.floor(A * 100) then
					Flag1 = true
					callCallbacks()
					v18()
				end
			end)
			Flag2 = true
		end
	end,
	addStatusChangeListener = function(p1)
		-- upvalues: List (copy)
		table.insert(List, p1)
		
		return p1
	end,
	removeStatusChangeListener = function(p1)
		-- upvalues: List (copy)
		for i, Value in List do
			if Value == p1 then
				table.remove(List, i)
			end
		end
	end,
	isFPSAtTarget = function()
		-- upvalues: Flag1 (ref)
		return Flag1
	end,
	__setTestMode = function()
		-- upvalues: Flag (ref)
		Flag = true
	end
}