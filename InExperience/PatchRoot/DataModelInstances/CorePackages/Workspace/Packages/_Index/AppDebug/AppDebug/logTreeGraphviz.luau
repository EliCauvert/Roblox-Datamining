-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local AppDebug = script:FindFirstAncestor("AppDebug")
local Parent = AppDebug.Parent
local LogTreeModule = require(AppDebug.LogTree)
local Levels = require(Parent.Lumberyak).Logger.Levels
local Map = {
	[Levels.Error] = "pink",
	[Levels.Warning] = "orange",
	[Levels.Info] = "yellow",
	[Levels.Debug] = "cyan",
	[Levels.Trace] = "green"
}
local Map1 = {
	[Levels.Error] = 1,
	[Levels.Warning] = 2,
	[Levels.Info] = 3,
	[Levels.Debug] = 4,
	[Levels.Trace] = 5
}

local function maxLevelToGraphvizAttr(p1): string --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map (copy)
	local Entry = Map[p1]
	
	return Entry and string.format(" fillcolor=%s style=filled", Entry) or ""
end

local function getLevelRank(p1) --[[ Line: 33 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: Map1 (copy)
	return Map1[p1] or 0
end

local function maxLogLevel(p1, MaxLevel) --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map1 (copy), getLevelRank (copy)
	return getLevelRank(MaxLevel) < getLevelRank(p1) and p1 or MaxLevel
end

local function dfsGraphviz(p1, p2): string
	-- upvalues: Map1 (copy), Map (copy), dfsGraphviz (copy), maxLevelToGraphvizAttr (copy), getLevelRank (copy), maxLogLevel (copy)
	local Str = ""
	local Text = tostring(p1.name)
	
	for _, Sink in p1.sinks do
		Text ..= "\\n(sink: " .. tostring(Sink.maxLevel) .. ")"
		local MaxLevel = Sink.maxLevel
		p2 = maxLogLevel(p2, MaxLevel)
	end
	local Text1 = Str .. string.format("\"%s\" [label=\"%s\"%s];\n", p1.name, Text, maxLevelToGraphvizAttr(p2))
	
	for i, _ in p1.children do
		Text1 = (Text1 .. string.format("\"%s\" -> \"%s\"\n", tostring(i.name), p1.name)) .. dfsGraphviz(i, p2)
	end
	return Text1
end

return function(): string
	-- upvalues: LogTreeModule (copy), dfsGraphviz (copy)
	return "digraph {\n" .. dfsGraphviz((LogTreeModule.logger("*"))) .. "}\n"
end