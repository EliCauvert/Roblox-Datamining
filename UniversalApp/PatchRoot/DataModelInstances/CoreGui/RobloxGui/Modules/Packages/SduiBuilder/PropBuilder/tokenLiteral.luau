local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiClientBindingParsersModule = require(SduiBuilder.PropBuilder.SduiClientBindingParsers)
local ApplyTokenScalingFunction = SduiClientBindingParsersModule.applyTokenScaling
local ResolveTokenValueToNumberFunction = SduiClientBindingParsersModule.resolveTokenValueToNumber
local Frozen = table.freeze({})

local function parsePart(Token)
	local Number: number? = tonumber(Token)
	
	if Number then
		return table.freeze({ number = Number })
	elseif typeof(Token) == "string" then
		return table.freeze({ token = Token })
	else
		error("Expected number or token string, got " .. typeof(Token))
	end
end

local function resolvePart(p1, Scaled, p2)
	-- upvalues: ApplyTokenScalingFunction (copy), ResolveTokenValueToNumberFunction (copy), Frozen (copy)
	local Number = p1.number
	
	return if Number == nil then ResolveTokenValueToNumberFunction(p2 or Frozen, p1.token) elseif Scaled and p2 ~= nil then ApplyTokenScalingFunction(Number, p2) else Number
end

return {
	parse = function(Shape, Scaled, Text: string)
		-- upvalues: parsePart (copy)
		if Shape == "number" then
			local Number: number? = tonumber(Text)
			
			if not Number then
				error(`Expected a number, got {Text}`)
			end
			return table.freeze({
				shape = Shape,
				scaled = Scaled,
				scales = table.freeze({}),
				parts = table.freeze({ table.freeze({ number = Number }) }),
				needsTokens = Scaled
			})
		else
			local Parts = string.split(Text, ",")
			local List = {}
			local List1 = {}
			local NeedsTokens: boolean = Scaled
			
			if Shape == "udim" then
				if #Parts ~= 2 then
					error("Not enough components in string to parse UDim")
				end
				table.insert(List, tonumber(Parts[1]) or 0)
				table.insert(List1, parsePart(Parts[2]))
			else
				if #Parts ~= 4 then
					error("Not enough components in string to parse UDim2")
				end
				table.insert(List, tonumber(Parts[1]) or 0)
				table.insert(List, tonumber(Parts[3]) or 0)
				table.insert(List1, parsePart(Parts[2]))
				table.insert(List1, parsePart(Parts[4]))
			end
			for _, value in List1 do
				if value.token ~= nil then
					NeedsTokens = true
				end
			end
			return table.freeze({
				shape = Shape,
				scaled = Scaled,
				scales = table.freeze(List),
				parts = table.freeze(List1),
				needsTokens = NeedsTokens
			})
		end
	end,
	resolve = function(p1, p2)
		-- upvalues: resolvePart (copy), ApplyTokenScalingFunction (copy), ResolveTokenValueToNumberFunction (copy), Frozen (copy)
		local Parts = p1.parts
		
		if p1.shape == "number" then
			return resolvePart(Parts[1], p1.scaled, p2)
		end
		local Part = Parts[1]
		local Scaled = p1.scaled
		local Number = Part.number
		local ResolveTokenValueToNumberResult = if Number == nil then ResolveTokenValueToNumberFunction(p2 or Frozen, Part.token) elseif Scaled and p2 ~= nil then ApplyTokenScalingFunction(Number, p2) else Number
		
		if p1.shape == "udim" then
			return UDim.new(p1.scales[1], ResolveTokenValueToNumberResult)
		else
			local Part1 = Parts[2]
			local Scaled1 = p1.scaled
			local Number1 = Part1.number
			
			return UDim2.new(p1.scales[1], ResolveTokenValueToNumberResult, p1.scales[2], if Number1 == nil then ResolveTokenValueToNumberFunction(p2 or Frozen, Part1.token) elseif Scaled1 and p2 ~= nil then ApplyTokenScalingFunction(Number1, p2) else Number1)
		end
	end
}