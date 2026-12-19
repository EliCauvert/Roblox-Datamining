local config = {
	UNCHANGING = function(_, _): number
		return 0
	end
}
local UNCHANGING = config.UNCHANGING
local PageRuntimeSourceProbe = require(script:FindFirstAncestor("PageRuntime").Parent.Host.HostScope).declare("PageRuntime.sourceProbe", function()
	-- upvalues: UNCHANGING (copy)
	local Running = { depth = 0, reader = false }
	local FirstSources = {}
	local SecondSources = {}
	local ThirdSources = {}
	local ReadsMore = {}
	local SkipsUnchanging = {}
	local Stops = {}
	
	return {
		running = Running,
		firstSources = FirstSources,
		secondSources = SecondSources,
		thirdSources = ThirdSources,
		readsMore = ReadsMore,
		skipsUnchanging = SkipsUnchanging,
		stops = Stops,
		scope = function(UNCHANGING1)
			-- upvalues: Running (copy), SkipsUnchanging (copy), UNCHANGING (upval), FirstSources (copy), SecondSources (copy), ThirdSources (copy), ReadsMore (copy), Stops (copy)
			for i = Running.depth, 1, -1 do
				if not SkipsUnchanging[i] or UNCHANGING1 ~= UNCHANGING then
					local FirstSource = FirstSources[i]
					
					if FirstSource == false then
						FirstSources[i] = UNCHANGING1
					elseif UNCHANGING1 ~= FirstSource then
						local SecondSource = SecondSources[i]
						
						if SecondSource == false then
							SecondSources[i] = UNCHANGING1
						elseif UNCHANGING1 ~= SecondSource then
							local ThirdSource = ThirdSources[i]
							
							if ThirdSource == false then
								ThirdSources[i] = UNCHANGING1
							elseif UNCHANGING1 ~= ThirdSource then
								ReadsMore[i] = true
							end
						end
					end
				end
				if Stops[i] then break end
			end
			local ReaderFunction = Running.reader
			
			return if ReaderFunction then ReaderFunction(UNCHANGING1) else nil
		end
	}
end)

local function _(p1, p2, p3): number
	local NewDepth = p1.running.depth + 1
	p1.running.depth = NewDepth
	p1.firstSources[NewDepth] = false
	p1.secondSources[NewDepth] = false
	p1.thirdSources[NewDepth] = false
	p1.readsMore[NewDepth] = false
	p1.skipsUnchanging[NewDepth] = p2
	p1.stops[NewDepth] = p3
	
	return NewDepth
end

local _ = function(p1, p2: number, Reader)
	local FirstSource = p1.firstSources[p2]
	local SecondSource = p1.secondSources[p2]
	local ThirdSource = p1.thirdSources[p2]
	p1.running.depth = p2 - 1
	p1.running.reader = Reader
	
	return FirstSource or nil, SecondSource or nil, ThirdSource or nil, p1.readsMore[p2]
end

local function runRead(Callback: (any) -> (), p1)
	Callback(p1)
	
	return nil
end

function config.sources(p1, Enabled)
	-- upvalues: PageRuntimeSourceProbe (copy), runRead (copy)
	local GetResult = PageRuntimeSourceProbe.get()
	local Reader = GetResult.running.reader
	local NewDepth = GetResult.running.depth + 1
	GetResult.running.depth = NewDepth
	GetResult.firstSources[NewDepth] = false
	GetResult.secondSources[NewDepth] = false
	GetResult.thirdSources[NewDepth] = false
	GetResult.readsMore[NewDepth] = false
	GetResult.skipsUnchanging[NewDepth] = Enabled ~= true
	GetResult.stops[NewDepth] = true
	GetResult.running.reader = false
	local Success, Result = pcall(runRead, p1, GetResult.scope)
	local FirstSource = GetResult.firstSources[NewDepth]
	local SecondSource = GetResult.secondSources[NewDepth]
	local ThirdSource = GetResult.thirdSources[NewDepth]
	GetResult.running.depth = NewDepth - 1
	GetResult.running.reader = Reader
	local FirstSource1 = FirstSource or nil
	local SecondSource1 = SecondSource or nil
	local ThirdSource1 = ThirdSource or nil
	local ReadsMoreEntry = GetResult.readsMore[NewDepth]
	
	if not Success then
		error(Result, 0)
	end
	return FirstSource1, SecondSource1, ThirdSource1 ~= nil or ReadsMoreEntry
end

function config.onlySourceOf(p1)
	-- upvalues: config (copy)
	local SourcesResult, SourcesResult2 = config.sources(p1)
	
	return if SourcesResult2 == nil then SourcesResult else nil
end

function config.track(p1, Reader)
	-- upvalues: PageRuntimeSourceProbe (copy)
	local GetResult = PageRuntimeSourceProbe.get()
	local Reader1 = GetResult.running.reader
	local NewDepth = GetResult.running.depth + 1
	GetResult.running.depth = NewDepth
	GetResult.firstSources[NewDepth] = false
	GetResult.secondSources[NewDepth] = false
	GetResult.thirdSources[NewDepth] = false
	GetResult.readsMore[NewDepth] = false
	GetResult.skipsUnchanging[NewDepth] = true
	GetResult.stops[NewDepth] = Reader ~= GetResult.scope
	
	if Reader ~= GetResult.scope then
		GetResult.running.reader = Reader
	end
	local Success, Result = pcall(p1, GetResult.scope)
	local FirstSource = GetResult.firstSources[NewDepth]
	local SecondSource = GetResult.secondSources[NewDepth]
	local ThirdSource = GetResult.thirdSources[NewDepth]
	GetResult.running.depth = NewDepth - 1
	GetResult.running.reader = Reader1
	local FirstSource1 = FirstSource or nil
	local SecondSource1 = SecondSource or nil
	local ThirdSource1 = ThirdSource or nil
	local ReadsMoreEntry = GetResult.readsMore[NewDepth]
	
	if not Success then
		error(Result, 0)
	end
	return Result, FirstSource1, SecondSource1, ThirdSource1, ReadsMoreEntry
end

function config.observe(Callback1: (any) -> (), Callback)
	if Callback1 == nil or not Callback then return end
	local CallbackResult = Callback(Callback1)
	
	if CallbackResult ~= nil then
		Callback1(CallbackResult)
	end
end

return table.freeze(config)