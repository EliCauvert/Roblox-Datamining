-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local _ = require(script.Parent.ProfilerDataFormatV2)
local Module = {
	getDurations = function(p1, p2: number)
		if p2 > 0 then
			local Node = p1.Nodes[p2]
			assert(Node ~= nil)
			
			return Node.TotalDuration, Node.Duration
		end
		local NewTotalDuration = 0
		
		for _, Category in p1.Categories do
			NewTotalDuration += p1.Nodes[Category.NodeId].TotalDuration
		end
		return NewTotalDuration, 0
	end,
	getName = function(_, p3)
		return p3 and p3.Name
	end,
	getSourceName = function(_, p3)
		return p3 and p3.Source
	end,
	getLine = function(_, p3)
		return p3 and p3.Line
	end,
	getNativeFlag = function(_, p3)
		return p3 and p3.IsNative or false
	end,
	getPluginFlag = function(_, p3)
		return p3 and p3.IsPlugin or false
	end,
	standardizeChildren = function(_, p3)
		return p3 and p3.Children
	end,
	formatSessionLength = function(A: number): string?
		if A then
			return string.format("%02i:%02i:%02i.%04i", A / 3600000, A / 60000 % 60, A / 1000 % 60, A % 1000)
		else
			return nil
		end
	end,
	formatTimer = function(A: number): string
		if A == nil then
			return ""
		elseif A == 0 then
			return ""
		elseif A >= 60 then
			return string.format("%dm", A / 60)
		else
			return string.format("%ds", A)
		end
	end,
	formatFrequency = function(A: number): string
		return if A < 1000 then tostring(A) .. " Hz" else tostring(A / 1000) .. " KHz"
	end
}

function Module.getSourceLocationString(p3, p4, p5): string
	-- upvalues: Module (copy)
	local SourceName = Module.getSourceName(p3, p4)
	local SourceName1 = if SourceName and #SourceName ~= 0 then SourceName else p5
	local Formatted: string = SourceName1
	local Line: number = Module.getLine(p3, p4)
	
	if Line and Line >= 1 then
		Formatted = string.format("%s:%s", SourceName1, (tostring(Line)))
	end
	return Formatted
end

return Module