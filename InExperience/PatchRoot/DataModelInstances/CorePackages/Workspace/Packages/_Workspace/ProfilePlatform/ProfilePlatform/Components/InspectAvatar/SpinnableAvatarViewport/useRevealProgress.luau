local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReactModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.React)

local function _(List, p1)
	local t = {}
	
	for _, value in List do
		t[value] = p1
	end
	return t
end

return function(p2)
	-- upvalues: RunService (copy), ReactModule (copy), TweenService (copy)
	local RunService1 = p2.runService or RunService
	local IsShown = p2.isShown
	local IsIsInstant = p2.isInstant == true
	local StaggerSeconds = p2.staggerSeconds or 0
	local Joined = table.concat(p2.ids, "\0")
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		local v1: number = if IsShown and IsIsInstant then 1 else 0
		local Current = {}
		
		for _, id in p2.ids do
			Current[id] = v1
		end
		UseRefResult.current = Current
	end
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UseRefResult.current)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: IsShown (copy), p2 (copy), IsIsInstant (copy)
		if IsShown then
			if not IsIsInstant then
				return {}
			end
			local t = {}
			
			for _, id1 in p2.ids do
				t[id1] = 1
			end
			return t
		else
			local t = {}
			
			for _, id in p2.ids do
				t[id] = 0
			end
			return t
		end
	end)
	ReactModule.useEffect(function()
		-- upvalues: Joined (copy), IsShown (copy), UseRefResult (copy), IsIsInstant (copy), StaggerSeconds (copy), UseBindingResult2 (copy), UseStateResult2 (copy), RunService1 (copy), TweenService (upval)
		local T = if Joined == "" then {} else string.split(Joined, "\0")
		local From: number = if IsShown then 1 else 0
		local Current = UseRefResult.current
		local Froms = {}
		local Froms1 = {}
		local List = {}
		
		for i, Id in T do
			local CurrentEntry = Current[Id] or 0
			
			if IsIsInstant or CurrentEntry == From then
				Froms[Id] = From
				Froms1[Id] = From
			else
				Froms[Id] = CurrentEntry
				table.insert(List, {
					id = Id,
					from = CurrentEntry,
					delay = if IsShown then (i - 1) * StaggerSeconds else 0,
					duration = math.abs(From - CurrentEntry) * (if IsShown then 0.18 else 0.12)
				})
			end
		end
		UseRefResult.current = Froms
		UseBindingResult2(Froms)
		UseStateResult2(Froms1)
		
		if #List == 0 then
			return nil
		else
			local Total = 0
			local Connection = nil
			Connection = RunService1.RenderStepped:Connect(function(DeltaTime)
				-- upvalues: Total (ref), UseRefResult (upval), List (copy), TweenService (upval), From (copy), UseBindingResult2 (upval), Connection (ref), UseStateResult2 (upval), T (copy)
				Total += DeltaTime
				local Copy = table.clone(UseRefResult.current)
				local Flag = true
				
				for _, value in List do
					local ClampedValue = math.clamp((Total - value.delay) / value.duration, 0, 1)
					
					if ClampedValue < 1 then
						Flag = false
					end
					Copy[value.id] = value.from + (From - value.from) * TweenService:GetValue(ClampedValue, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
				end
				UseRefResult.current = Copy
				UseBindingResult2(Copy)
				
				if Flag then
					Connection:Disconnect()
					local Froms = {}
					
					for _, value1 in T do
						Froms[value1] = From
					end
					UseStateResult2(Froms)
				end
			end)
			
			return function()
				-- upvalues: Connection (ref)
				Connection:Disconnect()
			end
		end
	end, {
		Joined,
		IsShown,
		IsIsInstant,
		StaggerSeconds,
		RunService1
	})
	
	return { progress = UseBindingResult, settled = UseStateResult }
end