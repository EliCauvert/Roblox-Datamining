-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script.Parent.Parent.Parent.Parent.Parent
local TModule = require(Parent.t)
local Array = require(Parent.LuauPolyfill).Array

local function hasValue(List, p1): boolean
	for _, Value in List do
		if Value == p1 then
			return true
		end
	end
	return false
end

local function matches(p2, List): boolean
	if not p2 or not List then
		return true
	end
	if typeof(List) ~= "table" then
		return List == p2
	end
	for _, Value in List do
		if Value == p2 then
			return true
		end
	end
	return false
end

local function readValue(p3, Breakpoint, Kind, p4, p5)
	-- upvalues: Array (copy), readValue (copy)
	local v1 = p3[p4]
	local A = if v1 == nil then -1 else p5
	Array.forEach(p3, function(p6)
		-- upvalues: Breakpoint (copy), Kind (copy), readValue (upval), p4 (copy), p5 (copy), A (ref), v1 (ref)
		local Breakpoint1 = p6.breakpoint
		local Flag = nil
		
		if Breakpoint and Breakpoint1 then
			if typeof(Breakpoint1) == "table" then
				Flag = false
				
				for _, Value in Breakpoint1 do
					if Value == Breakpoint then
						Flag = true
						break
					end
				end
			else
				Flag = Breakpoint1 == Breakpoint
			end
		else
			Flag = true
		end
		if Flag then
			local Kind1 = p6.kind
			local Flag1 = nil
			
			if Kind and Kind1 then
				if typeof(Kind1) == "table" then
					Flag1 = false
					
					for _, Value1 in Kind1 do
						if Value1 == Kind then
							Flag1 = true
							break
						end
					end
				else
					Flag1 = Kind1 == Kind
				end
			else
				Flag1 = true
			end
			if Flag1 then
				local v2, v3 = readValue(p6, Breakpoint, Kind, p4, p5 + 1)
				
				if A < v3 then
					v1 = v2
					A = v3
				end
			end
		end
	end)
	
	return v1, A
end

local DefaultInfo = { name = "_default", min = math.huge, max = 0 }
local Methods = {
	[TModule.strictInterface({ Scale = TModule.number, Offset = TModule.number })] = function(p7): UDim
		return UDim.new(p7.Scale, p7.Offset)
	end
}

return {
	getValue = function(p7, p8)
		-- upvalues: Array (copy), readValue (copy), Methods (copy)
		local Config = p7.config
		local Breakpoint = p7.breakpoint
		local Kind = p7.kind
		local Setting = Config[p8]
		local v4: number = if Setting == nil then -1 else 0
		local A = 0
		Array.forEach(Config, function(p9)
			-- upvalues: Breakpoint (copy), Kind (copy), readValue (upval), p8 (copy), A (copy), v4 (ref), Setting (ref)
			local Breakpoint1 = p9.breakpoint
			local Flag = nil
			
			if Breakpoint and Breakpoint1 then
				if typeof(Breakpoint1) == "table" then
					Flag = false
					
					for _, Value in Breakpoint1 do
						if Value == Breakpoint then
							Flag = true
							break
						end
					end
				else
					Flag = Breakpoint1 == Breakpoint
				end
			else
				Flag = true
			end
			if Flag then
				local Kind1 = p9.kind
				local Flag1 = nil
				
				if Kind and Kind1 then
					if typeof(Kind1) == "table" then
						Flag1 = false
						
						for _, Value1 in Kind1 do
							if Value1 == Kind then
								Flag1 = true
								break
							end
						end
					else
						Flag1 = Kind1 == Kind
					end
				else
					Flag1 = true
				end
				if Flag1 then
					local v5, v6 = readValue(p9, Breakpoint, Kind, p8, A + 1)
					
					if v4 < v6 then
						Setting = v5
						v4 = v6
					end
				end
			end
		end)
		local Setting1 = Setting
		
		for i, Method in Methods do
			if i(Setting1) then
				return Method(Setting1)
			end
		end
		return Setting1
	end,
	findBreakpoint = function(p10, p11)
		-- upvalues: Array (copy), DefaultInfo (copy)
		local FindResult = Array.find(p10, function(DefaultInfo): boolean
			-- upvalues: p11 (copy)
			return type(DefaultInfo) == "table" and (type(DefaultInfo.breakpoint) == "string" and p11 <= (DefaultInfo.max or math.huge)) and (DefaultInfo.min or 0) <= p11
		end)
		
		return if FindResult then {
			name = FindResult.breakpoint,
			min = FindResult.min or 0,
			max = FindResult.max or math.huge
		} else DefaultInfo
	end
}