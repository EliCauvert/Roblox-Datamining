-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local AppDebug = script:FindFirstAncestor("AppDebug")
local Parent = AppDebug.Parent
local DashModule = require(Parent.Dash)
local LumberyakModule = require(Parent.Lumberyak)
local Levels = LumberyakModule.Logger.Levels
local SharedSinkModule = require(AppDebug.SharedSink)
local Root = LumberyakModule.Logger.new(nil, "root")
local CurrentTime = tick()
local Map = { ["*"] = Root }
Root:setContext({
	tostring = function(p1)
		-- upvalues: DashModule (copy)
		if typeof(p1) == "string" then
			return p1
		end
		local Meta = getmetatable(p1)
		
		if Meta and Meta.__tostring then
			return (tostring(p1))
		else
			return DashModule.pretty(p1)
		end
	end
})

local function newLogger(Root, Key) --[[ Line: 63 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: LumberyakModule (copy), Map (copy)
	local NewResult = LumberyakModule.Logger.new(Root, Key)
	Map[Key] = NewResult
	
	return NewResult
end

local function createLoggerTree(Text: string)
	-- upvalues: Root (copy), Map (copy), LumberyakModule (copy), newLogger (copy)
	local Text1 = ""
	local Root1 = Root
	
	for i, Value in Text:split(".") do
		if Value == "" then
			error("Invalid log tag: " .. Text)
		end
		if i == 1 then
			Text1 = Value
		else
			Text1 ..= "." .. Value
		end
		local Entry = Map[Text1]
		
		if not Entry then
			Entry = newLogger(Root1, Text1)
		end
		Root1 = Entry
	end
	return Root1
end

local function parseTag(Text: string)
	-- upvalues: DashModule (copy), Levels (copy)
	local v1 = Text:split(":")
	
	if #v1 == 2 then
		local Unpacked, Unpacked2 = table.unpack(v1)
		
		return DashModule.trim(Unpacked), Levels.fromString(Unpacked2)
	else
		warn("Invalid LogTree value: " .. Text)
		
		return nil, nil
	end
end

local function splitNonEmpty(p1)
	-- upvalues: DashModule (copy)
	return DashModule.filter(DashModule.splitOn(p1, "%s+"), function(p2): boolean
		return #p2 > 0
	end)
end

return {
	logger = function(p1)
		-- upvalues: Map (copy), createLoggerTree (copy)
		return Map[p1] or createLoggerTree(p1)
	end,
	formatLog = function(p1, p2, p3): string
		-- upvalues: CurrentTime (copy)
		local Formatted = string.format("%s [%s] %s", p2.level:sub(1, 1), p2.loggerName, p1)
		
		if p3 then
			Formatted = string.format("[%0.3f] %s", tick() - CurrentTime, Formatted)
		end
		return Formatted
	end,
	logToConsole = function(_, p1, p2)
		-- upvalues: Levels (copy)
		local Level = p2.level
		local Formatted = string.format("%s [%s] %s", p2.level:sub(1, 1), p2.loggerName, p1)
		
		if Level == Levels.Error or Level == Levels.Warning then
			warn(Formatted)
		else
			print(Formatted)
		end
	end,
	setLogTags = function(p1, p2)
		-- upvalues: SharedSinkModule (copy), DashModule (copy), Levels (copy), Map (copy), createLoggerTree (copy)
		local NewSharedSink = SharedSinkModule.new(p2)
		
		for _, Text in DashModule.filter(DashModule.splitOn(p1, "%s+"), function(p3): boolean
			return #p3 > 0
		end) do
			local v1 = Text:split(":")
			local FromStringResult = nil
			local TrimResult = nil
			
			if #v1 == 2 then
				local Unpacked, Unpacked2 = table.unpack(v1)
				TrimResult = DashModule.trim(Unpacked)
				FromStringResult = Levels.fromString(Unpacked2)
			else
				warn("Invalid LogTree value: " .. Text)
				TrimResult = nil
				FromStringResult = nil
			end
			if TrimResult ~= nil then
				local Text1 = tostring(TrimResult);
				(Map[Text1] or createLoggerTree(Text1)):addSink((NewSharedSink:newSink(FromStringResult)))
			end
		end
	end
}