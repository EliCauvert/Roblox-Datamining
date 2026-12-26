-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local _ = require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)
local _ = require(script.Parent.ResolverTypes)
local TransformJsonLeafFirstModule = require(script.Parent.transformJsonLeafFirst)
local _ = require(GenericAbuseReporting.BeduiV2.Types)

local function getByPath(Attribute, Text: string)
	local Attribute1 = Attribute
	
	for _, Value in ipairs((string.split(Text, "."))) do
		if type(Attribute1) ~= "table" or Attribute1 == nil then
			return nil
		end
		Attribute1 = Attribute1[Value]
		
		if Attribute1 == nil then
			return nil
		end
	end
	return Attribute1
end

local function isTruthy(Enabled): boolean --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	return Enabled ~= nil and (Enabled ~= false and Enabled ~= "")
end

local Map = {
	["$attribute"] = {
		is = function(p1): boolean
			return type(p1) == "table" and (p1["$attribute"] ~= nil and type(p1["$attribute"]) == "string")
		end,
		resolve = function(p1, p2)
			-- upvalues: getByPath (copy)
			return (getByPath(p2.attribute, p1["$attribute"]))
		end
	},
	["$resource"] = {
		is = function(p1): boolean
			return type(p1) == "table" and (p1["$resource"] ~= nil and type(p1["$resource"]) == "string")
		end,
		resolve = function(p1, p2)
			local Resource = p2.resources[p1["$resource"]]
			
			return if Resource then Resource.value else nil
		end
	},
	["$switch"] = {
		is = function(p1): boolean
			return type(p1) == "table" and (p1["$switch"] ~= nil and type(p1["$switch"]) == "table")
		end,
		resolve = function(p1, _)
			-- upvalues: isTruthy (copy)
			for _, Value in ipairs(p1["$switch"]) do
				if type(Value) == "string" then
					return Value
				elseif type(Value) == "table" and Value.condition then
					local Condition = Value.condition
					
					if isTruthy(Condition) then
						return Value.value
					end
				end
			end
			return nil
		end
	},
	["$store"] = {
		is = function(p2): boolean
			return type(p2) == "table" and (p2["$store"] ~= nil and type(p2["$store"]) == "string")
		end,
		resolve = function(p2, p3)
			-- upvalues: getByPath (copy)
			return (getByPath(p3.store, p2["$store"]))
		end
	}
}

return {
	resolveArConfig = function(p2, p3)
		-- upvalues: Map (copy), TransformJsonLeafFirstModule (copy)
		local Data = {
			attribute = p2.attributes,
			resources = {},
			store = p3.store
		}
		local Data1 = {
			attribute = p2.attributes,
			resources = TransformJsonLeafFirstModule(p2.resources, function(p4)
				-- upvalues: Map (upval), Data (copy)
				if type(p4) == "table" then
					if Map["$attribute"].is(p4) then
						return Map["$attribute"].resolve(p4, Data)
					elseif Map["$resource"].is(p4) then
						return Map["$resource"].resolve(p4, Data)
					elseif Map["$switch"].is(p4) then
						return Map["$switch"].resolve(p4, Data)
					elseif Map["$store"].is(p4) then
						return Map["$store"].resolve(p4, Data)
					end
				end
				return p4
			end),
			store = p3.store
		}
		
		return (TransformJsonLeafFirstModule(p2, function(p4)
			-- upvalues: Map (upval), Data1 (copy)
			if type(p4) == "table" then
				if Map["$attribute"].is(p4) then
					return Map["$attribute"].resolve(p4, Data1)
				elseif Map["$resource"].is(p4) then
					return Map["$resource"].resolve(p4, Data1)
				elseif Map["$switch"].is(p4) then
					return Map["$switch"].resolve(p4, Data1)
				elseif Map["$store"].is(p4) then
					return Map["$store"].resolve(p4, Data1)
				end
			end
			return p4
		end))
	end,
	resolveConfig = function(p2, p3)
		-- upvalues: Map (copy), TransformJsonLeafFirstModule (copy)
		return (TransformJsonLeafFirstModule(p2, function(p4)
			-- upvalues: Map (upval), p3 (copy)
			if type(p4) == "table" then
				if Map["$attribute"].is(p4) then
					return Map["$attribute"].resolve(p4, p3)
				elseif Map["$resource"].is(p4) then
					return Map["$resource"].resolve(p4, p3)
				elseif Map["$switch"].is(p4) then
					return Map["$switch"].resolve(p4, p3)
				elseif Map["$store"].is(p4) then
					return Map["$store"].resolve(p4, p3)
				end
			end
			return p4
		end))
	end
}