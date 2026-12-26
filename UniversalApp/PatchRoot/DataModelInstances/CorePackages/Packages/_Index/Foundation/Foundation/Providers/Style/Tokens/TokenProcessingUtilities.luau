-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local LoggerModule = require(Foundation.Utility.Logger)
local _ = require(Foundation.Components.Types)

local function getRoundedNumber(Scale: number): number --[[ Line: 27 | Recovered 7 calls inlined by the compiler ]]
	return math.round(Scale * 1000) / 1000
end

local function getRGBAValues(p1, p2: number)
	-- upvalues: getRoundedNumber (copy)
	local RoundedR = math.round(p1.R * 255)
	local RoundedG = math.round(p1.G * 255)
	local RoundedB = math.round(p1.B * 255)
	
	if p2 then
		return RoundedR, RoundedG, RoundedB, getRoundedNumber(1 - p2)
	else
		return RoundedR, RoundedG, RoundedB
	end
end

local function collectTokens(List, Category, FullPath, p1)
	-- upvalues: collectTokens (copy)
	local List1 = {}
	
	for Key, Value in List do
		local Text = if FullPath then `{FullPath}.{Key}` else Key
		
		if type(Value) ~= "table" or getmetatable(Value) or p1 and (type(Value) == "table" and (Value.Color3 ~= nil and (typeof(Value.Color3) == "Color3" and (Value.Transparency ~= nil and typeof(Value.Transparency) == "number")))) then
			table.insert(List1, {
				key = Key,
				value = Value,
				category = Category,
				fullPath = Text
			})
			continue
		end
		for _, Value1 in collectTokens(Value, Category, Text, p1) do
			table.insert(List1, Value1)
		end
	end
	return List1
end

local function getTokenValue(p2, Text: string)
	local v1 = p2
	
	for _, Value in string.split(Text, ".") do
		if v1 == nil or type(v1) ~= "table" then
			return nil
		end
		v1 = v1[Value]
	end
	return v1
end

local function tokenOverrideValuesCompatible(List, List1): boolean
	-- upvalues: tokenOverrideValuesCompatible (copy)
	if List == nil or List1 == nil then
		return false
	end
	if type(List) ~= "table" or type(List1) ~= "table" then
		return typeof(List) == typeof(List1)
	end
	for i, Value in List do
		if not tokenOverrideValuesCompatible(Value, List1[i]) then
			return false
		end
	end
	for i1 in List1 do
		if List[i1] == nil then
			return false
		end
	end
	return true
end

return {
	isColorStyle = function(p3): boolean
		return type(p3) == "table" and (p3.Color3 ~= nil and (typeof(p3.Color3) == "Color3" and (p3.Transparency ~= nil and typeof(p3.Transparency) == "number")))
	end,
	formatColorPreviewHTML = function(p3, p4: number): string
		-- upvalues: getRoundedNumber (copy)
		local RoundedR = math.round(p3.R * 255)
		local RoundedG = math.round(p3.G * 255)
		local RoundedB = math.round(p3.B * 255)
		local RoundedNumber = nil
		local RoundedG1 = nil
		local RoundedR1 = nil
		local RoundedB1 = nil
		
		if p4 then
			RoundedR1 = RoundedR
			RoundedG1 = RoundedG
			RoundedB1 = RoundedB
			RoundedNumber = getRoundedNumber(1 - p4)
		else
			RoundedR1 = RoundedR
			RoundedG1 = RoundedG
			RoundedB1 = RoundedB
			RoundedNumber = nil
		end
		return `<span class="color-preview" style="background-color: rgba({RoundedR1},{RoundedG1},{RoundedB1},{RoundedNumber or 1});"></span>`
	end,
	formatTokenValue = function(A: number): string
		-- upvalues: getRoundedNumber (copy)
		if typeof(A) == "Color3" then
			return `rgb({math.round(A.R * 255)}, {math.round(A.G * 255)}, {math.round(A.B * 255)})`
		end
		if typeof(A) == "number" then
			return (tostring(getRoundedNumber(A)))
		end
		if type(A) ~= "table" or (A.Color3 == nil or (typeof(A.Color3) ~= "Color3" or (A.Transparency == nil or typeof(A.Transparency) ~= "number"))) then
			return (tostring(A))
		end
		local _Color3 = A.Color3
		local Transparency: number = A.Transparency
		local RoundedR = math.round(_Color3.R * 255)
		local RoundedG = math.round(_Color3.G * 255)
		local RoundedB = math.round(_Color3.B * 255)
		local RoundedB1 = nil
		local RoundedG1 = nil
		local RoundedR1 = nil
		local RoundedNumber = nil
		
		if Transparency then
			RoundedR1 = RoundedR
			RoundedG1 = RoundedG
			RoundedB1 = RoundedB
			RoundedNumber = getRoundedNumber(1 - Transparency)
		else
			RoundedR1 = RoundedR
			RoundedG1 = RoundedG
			RoundedB1 = RoundedB
			RoundedNumber = nil
		end
		return `rgba({RoundedR1}, {RoundedG1}, {RoundedB1}, {RoundedNumber})`
	end,
	formatTokenValueHTML = function(A: number): string
		-- upvalues: getRoundedNumber (copy)
		if typeof(A) == "Color3" then
			return `<span class="color">{`<span class="color-preview" style="background-color: rgba({math.round(A.R * 255)},{math.round(A.G * 255)},{math.round(A.B * 255)},{1});"></span>`} rgb({math.round(A.R * 255)}, {math.round(A.G * 255)}, {math.round(A.B * 255)})</span>`
		end
		if typeof(A) == "number" then
			return (tostring(getRoundedNumber(A)))
		end
		if type(A) ~= "table" or (A.Color3 == nil or (typeof(A.Color3) ~= "Color3" or (A.Transparency == nil or typeof(A.Transparency) ~= "number"))) then
			return (tostring(A))
		end
		local _Color3 = A.Color3
		local Transparency: number = A.Transparency
		local RoundedR = math.round(_Color3.R * 255)
		local RoundedG = math.round(_Color3.G * 255)
		local RoundedB = math.round(_Color3.B * 255)
		local RoundedR1 = nil
		local RoundedG1 = nil
		local RoundedB1 = nil
		local RoundedNumber = nil
		
		if Transparency then
			RoundedR1 = RoundedR
			RoundedG1 = RoundedG
			RoundedB1 = RoundedB
			RoundedNumber = getRoundedNumber(1 - Transparency)
		else
			RoundedR1 = RoundedR
			RoundedG1 = RoundedG
			RoundedB1 = RoundedB
			RoundedNumber = nil
		end
		local _Color31 = A.Color3
		local Transparency1: number = A.Transparency
		local RoundedR2 = math.round(_Color31.R * 255)
		local RoundedG2 = math.round(_Color31.G * 255)
		local RoundedB2 = math.round(_Color31.B * 255)
		local RoundedNumber1 = nil
		local RoundedR21 = nil
		local RoundedG21 = nil
		local RoundedB21 = nil
		
		if Transparency1 then
			RoundedR21 = RoundedR2
			RoundedG21 = RoundedG2
			RoundedB21 = RoundedB2
			RoundedNumber1 = getRoundedNumber(1 - Transparency1)
		else
			RoundedR21 = RoundedR2
			RoundedG21 = RoundedG2
			RoundedB21 = RoundedB2
			RoundedNumber1 = nil
		end
		return `<span class="color">{`<span class="color-preview" style="background-color: rgba({RoundedR21},{RoundedG21},{RoundedB21},{RoundedNumber1 or 1});"></span>`} rgba({RoundedR1}, {RoundedG1}, {RoundedB1}, {RoundedNumber})</span>`
	end,
	collectTokens = collectTokens,
	collectTokensWithSubcategories = function(List, Category, Text: string, p3)
		-- upvalues: collectTokens (copy)
		local T = {}
		
		for Key, Value in List do
			local Text1 = if Text then `{Text}.{Key}` else Key
			
			if type(Value) == "table" then
				if p3 and (type(Value) == "table" and (Value.Color3 ~= nil and (typeof(Value.Color3) == "Color3" and (Value.Transparency ~= nil and typeof(Value.Transparency) == "number")))) then
					local Default1 = if Text then Text:split(".")[1] else "Default"
					
					if not T[Default1] then
						T[Default1] = {}
					end
					table.insert(T[Default1], {
						key = Key,
						value = Value,
						category = Category,
						fullPath = Text1
					})
				else
					if not Text then
						local CollectTokensResult = collectTokens(Value, Category, Key, p3)
						
						if #CollectTokensResult > 0 then
							T[Key] = CollectTokensResult
						end
						continue
					end
					local CollectTokensResult1 = collectTokens(Value, Category, Text1, p3)
					local v2 = Text:split(".")[1]
					
					if not T[v2] then
						T[v2] = {}
					end
					for _, Value1 in CollectTokensResult1 do
						table.insert(T[v2], Value1)
					end
				end
			else
				local Default = if Text then Text:split(".")[1] else "Default"
				
				if not T[Default] then
					T[Default] = {}
				end
				table.insert(T[Default], {
					key = Key,
					value = Value,
					category = Category,
					fullPath = Text1
				})
			end
		end
		return T
	end,
	hasSubcategories = function(List): boolean
		local Flag = nil
		for _, Value in List do
			if type(Value) == "table" then
				Flag = false
				
				for _, Value1 in Value do
					if type(Value1) == "table" or typeof(Value1) == "Color3" or typeof(Value1) == "number" then
						Flag = true
						break
					end
				end
				if Flag then
					return true
				end
			end
		end
		return false
	end,
	sortTokens = function(p4: string, p5: string, p6): boolean
		if p4:find("(%u%a+)_(%d+)%.?(%u?%w*)") and p5:find("(%u%a+)_(%d+)%.?(%u?%w*)") then
			local UADUW, UADUW2, UADUW3 = p4:match("(%u%a+)_(%d+)%.?(%u?%w*)")
			local UADUW1, UADUW2_1, UADUW3_1 = p5:match("(%u%a+)_(%d+)%.?(%u?%w*)")
			
			return if UADUW == UADUW1 then if UADUW2 == UADUW2_1 then UADUW3 < UADUW3_1 else tonumber(UADUW2) < tonumber(UADUW2_1) else p4 < p5
		else
			return if p6 then tonumber((p4:match("| (%-?[%d.]+) |$"))) < tonumber((p5:match("| (%-?[%d.]+) |$"))) else p4 < p5
		end
	end,
	orderedTokenCategories = {
		"Color", "Stroke", "Size", "Radius", "Padding", "Margin", "Gap", "Typography",
		"FontSize", "FontWeight", "LineHeight", "Ease", "Time", "Inverse", "DarkMode",
		"LightMode", "Config"
	},
	getTokenValue = getTokenValue,
	setTokenValue = function(p4, Text: string, p5)
		local Parts = string.split(Text, ".")
		local v3 = p4
		
		for i = 1, #Parts - 1 do
			local Part = Parts[i]
			
			if v3[Part] == nil then return end
			v3 = v3[Part]
		end
		local Part1 = Parts[#Parts]
		
		if v3 and Part1 then
			v3[Part1] = p5
		end
	end,
	resolveTokenOverride = function(p6, p7, p8)
		-- upvalues: getTokenValue (copy), LoggerModule (copy), tokenOverrideValuesCompatible (copy)
		local v4 = nil
		if type(p8) == "string" then
			local TokenValue = getTokenValue(p6, p8)
			
			if TokenValue == nil then
				LoggerModule:warning(`Token override skipped: unknown source token path "{p29}"`)
				v4 = nil
			else
				v4 = TokenValue
			end
		else
			v4 = p8
		end
		if v4 == nil then
			return nil
		end
		local TokenValue = getTokenValue(p6, p7)
		
		if TokenValue == nil then
			LoggerModule:warning(`Token override skipped: unknown target token path "{p28}"`)
			
			return nil
		elseif tokenOverrideValuesCompatible(TokenValue, v4) then
			return v4
		else
			LoggerModule:warning(`Token override skipped: type or shape mismatch for "{p28}"`)
			
			return nil
		end
	end,
	_resolveTokenOverrideSource = function(p9, p10)
		-- upvalues: getTokenValue (copy), LoggerModule (copy)
		if type(p10) ~= "string" then
			return p10
		end
		local TokenValue = getTokenValue(p9, p10)
		
		if TokenValue == nil then
			LoggerModule:warning(`Token override skipped: unknown source token path "{p26}"`)
			
			return nil
		else
			return TokenValue
		end
	end
}