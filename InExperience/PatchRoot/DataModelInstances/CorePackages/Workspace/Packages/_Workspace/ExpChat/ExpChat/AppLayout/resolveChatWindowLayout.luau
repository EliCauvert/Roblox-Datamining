local ExpChat = script:FindFirstAncestor("ExpChat")
local ExpChatSharedModule = require(ExpChat.Parent.ExpChatShared)
local ConfigModule = require(ExpChat.Config)
local ChatLayoutOffsetsResetModule = require(ExpChat.Actions.ChatLayoutOffsetsReset)
local ChatWindowLayoutCountersModule = require(script.Parent.ChatWindowLayoutCounters)
local _ = require(script.Parent.ChatWindowLayoutRules)
local t = {}

local function _(p1, p2)
	-- upvalues: t (copy), ChatWindowLayoutCountersModule (copy)
	local Text: string = `{p1}:{p2}`
	
	if not t[Text] then
		t[Text] = true
		ChatWindowLayoutCountersModule.reportFailed(p1, p2)
	end
end

local _ = function()
	-- upvalues: ConfigModule (copy), ExpChatSharedModule (copy), ChatLayoutOffsetsResetModule (copy)
	ConfigModule.resetToDefaults()
	local Store = ExpChatSharedModule.context.store
	
	if Store then
		Store:dispatch(ChatLayoutOffsetsResetModule())
	end
end

local function matches(p1, p2): boolean
	for i, value in p1.match do
		if i ~= "developer" then
			local v1 = p2[i]
			
			if not (if type(value) == "function" then value(v1) else v1 == value) then
				return false
			end
			continue
		end
		for i1, value1 in value do
			local DeveloperEntry = p2.developer[i1]
			
			if not (if type(value1) == "function" then value1(DeveloperEntry) else DeveloperEntry == value1) then
				return false
			end
		end
	end
	return true
end

local function findActiveRule(p3, List)
	-- upvalues: matches (copy), t (copy), ChatWindowLayoutCountersModule (copy)
	for _, value in List do
		local Success, Result = pcall(matches, value, p3)
		
		if Success then
			if Result then
				local Success1, Result1 = pcall(value.isActive, p3)
				
				if not Success1 then
					local Name = value.name
					local IsActiveName: string = `{Name}:isActive`
					
					if not t[IsActiveName] then
						t[IsActiveName] = true
						ChatWindowLayoutCountersModule.reportFailed(Name, "isActive")
					end
				elseif Result1 then
					return value
				end
			end
		else
			local Name = value.name
			local MatchName: string = `{Name}:match`
			
			if not t[MatchName] then
				t[MatchName] = true
				ChatWindowLayoutCountersModule.reportFailed(Name, "match")
			end
		end
	end
	return nil
end

return function(p4, p5, p6)
	-- upvalues: findActiveRule (copy), ConfigModule (copy), ExpChatSharedModule (copy), ChatLayoutOffsetsResetModule (copy), t (copy), ChatWindowLayoutCountersModule (copy)
	local ActiveRule = findActiveRule(p4, p5)
	
	if ActiveRule == p6 then
		return ActiveRule
	end
	ConfigModule.resetToDefaults()
	local Store = ExpChatSharedModule.context.store
	
	if Store then
		Store:dispatch(ChatLayoutOffsetsResetModule())
	end
	if ActiveRule == nil then
		return nil
	end
	if pcall(ActiveRule.applyLayout, p4) then
		return ActiveRule
	end
	ConfigModule.resetToDefaults()
	local Store1 = ExpChatSharedModule.context.store
	
	if Store1 then
		Store1:dispatch(ChatLayoutOffsetsResetModule())
	end
	local Name = ActiveRule.name
	local ApplyLayoutName: string = `{Name}:applyLayout`
	
	if not t[ApplyLayoutName] then
		t[ApplyLayoutName] = true
		ChatWindowLayoutCountersModule.reportFailed(Name, "applyLayout")
	end
	return nil
end