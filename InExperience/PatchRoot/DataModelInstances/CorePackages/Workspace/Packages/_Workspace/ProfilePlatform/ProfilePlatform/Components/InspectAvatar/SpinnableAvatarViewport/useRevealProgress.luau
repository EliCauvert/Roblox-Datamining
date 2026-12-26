-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReactModule = require(Parent.React)

local function fill(Ids, From) --[[ Line: 35 | Recovered 4 calls inlined by the compiler ]]
	local T = {}
	
	for _, Id in Ids do
		T[Id] = From
	end
	return T
end

return function(p1)
	-- upvalues: RunService (copy), ReactModule (copy), TweenService (copy), fill (copy)
	local RunService1 = p1.runService or RunService
	local IsShown = p1.isShown
	local IsIsInstant = p1.isInstant == true
	local StaggerSeconds = p1.staggerSeconds or 0
	local Joined = table.concat(p1.ids, "\0")
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		local A: number = if IsShown and IsIsInstant then 1 else 0
		UseRefResult.current = fill(p1.ids, A)
	end
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UseRefResult.current)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: IsShown (copy), p1 (copy), IsIsInstant (copy), fill (upval)
		if IsShown then
			if not IsIsInstant then
				return {}
			end
			return fill(p1.ids, 1)
		else
			return fill(p1.ids, 0)
		end
	end)
	ReactModule.useEffect(function()
		-- upvalues: Joined (copy), IsShown (copy), UseRefResult (copy), IsIsInstant (copy), StaggerSeconds (copy), UseBindingResult2 (copy), UseStateResult2 (copy), RunService1 (copy), TweenService (upval), fill (upval)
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
				-- upvalues: Total (ref), UseRefResult (upval), List (copy), TweenService (upval), From (copy), UseBindingResult2 (upval), Connection (ref), UseStateResult2 (upval), T (copy), fill (upval)
				Total += DeltaTime
				local Copy = table.clone(UseRefResult.current)
				local Flag = true
				
				for _, Value in List do
					local ClampedTotal = math.clamp((Total - Value.delay) / Value.duration, 0, 1)
					
					if ClampedTotal < 1 then
						Flag = false
					end
					local Value1 = TweenService:GetValue(ClampedTotal, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
					Copy[Value.id] = Value.from + (From - Value.from) * Value1
				end
				UseRefResult.current = Copy
				UseBindingResult2(Copy)
				
				if Flag then
					Connection:Disconnect()
					UseStateResult2(fill(T, From))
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