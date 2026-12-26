-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatSharedModule = require(ExpChat.Parent.ExpChatShared)
local ConfigModule = require(ExpChat.Config)
local ChatLayoutOffsetsResetModule = require(ExpChat.Actions.ChatLayoutOffsetsReset)
local ChatWindowLayoutCountersModule = require(script.Parent.ChatWindowLayoutCounters)
local _ = require(script.Parent.ChatWindowLayoutRules)
local T = {}

local function reportFailure(p1, p2)
	-- upvalues: T (copy), ChatWindowLayoutCountersModule (copy)
	local Text: string = `{p1}:{p2}`
	
	if not T[Text] then
		T[Text] = true
		ChatWindowLayoutCountersModule.reportFailed(p1, p2)
	end
end

local function resetToDefaults() --[[ Line: 24 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ConfigModule (copy), ExpChatSharedModule (copy), ChatLayoutOffsetsResetModule (copy)
	ConfigModule.resetToDefaults()
	local Store = ExpChatSharedModule.context.store
	
	if Store then
		Store:dispatch(ChatLayoutOffsetsResetModule())
	end
end

local function matches(p1, p2): boolean
	for i, Value in p1.match do
		if i ~= "developer" then
			local v1 = p2[i]
			
			if not (if type(Value) == "function" then Value(v1) else v1 == Value) then
				return false
			end
			continue
		end
		for i1, Value1 in Value do
			local DeveloperEntry = p2.developer[i1]
			
			if not (if type(Value1) == "function" then Value1(DeveloperEntry) else DeveloperEntry == Value1) then
				return false
			end
		end
	end
	return true
end

local function findActiveRule(p3, List)
	-- upvalues: matches (copy), T (copy), ChatWindowLayoutCountersModule (copy)
	for _, Value in List do
		local Success, Result = pcall(matches, Value, p3)
		
		if Success then
			if Result then
				local Success1, Result1 = pcall(Value.isActive, p3)
				
				if not Success1 then
					local Name = Value.name
					local IsActiveName: string = `{Name}:isActive`
					
					if not T[IsActiveName] then
						T[IsActiveName] = true
						ChatWindowLayoutCountersModule.reportFailed(Name, "isActive")
					end
				elseif Result1 then
					return Value
				end
			end
		else
			local Name = Value.name
			local MatchName: string = `{Name}:match`
			
			if not T[MatchName] then
				T[MatchName] = true
				ChatWindowLayoutCountersModule.reportFailed(Name, "match")
			end
		end
	end
	return nil
end

return function(p4, p5, p6)
	-- upvalues: findActiveRule (copy), ConfigModule (copy), ExpChatSharedModule (copy), ChatLayoutOffsetsResetModule (copy), T (copy), ChatWindowLayoutCountersModule (copy), resetToDefaults (copy)
	local ActiveRule = findActiveRule(p4, p5)
	
	if ActiveRule == p6 then
		return ActiveRule
	end
	resetToDefaults()
	if ActiveRule == nil then
		return nil
	end
	if pcall(ActiveRule.applyLayout, p4) then
		return ActiveRule
	end
	resetToDefaults()
	local Name = ActiveRule.name
	local ApplyLayoutName: string = `{Name}:applyLayout`
	
	if not T[ApplyLayoutName] then
		T[ApplyLayoutName] = true
		ChatWindowLayoutCountersModule.reportFailed(Name, "applyLayout")
	end
	return nil
end