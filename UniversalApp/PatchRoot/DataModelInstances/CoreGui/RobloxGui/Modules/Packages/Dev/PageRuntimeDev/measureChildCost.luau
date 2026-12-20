local Parent = script:FindFirstAncestor("PageRuntimeDev").Parent.Parent
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)

local function _(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return Copy
end

local _ = function(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return {
		low = Copy[1],
		high = Copy[#Copy],
		median = Copy[(#Copy + 1) // 2]
	}
end

local function liveBytes(p1): number
	local t = {}
	local ScaledLargest = ((p1 or 2) + 1) * math.max(gcinfo(), 16384)
	local Count = 0
	local Smallest = 1e999
	local Count1 = 0
	while Count < ScaledLargest do
		Count1 += 1
		t[Count1 % 16 + 1] = table.create(256, Count1)
		Count += 2
		Smallest = math.min(Smallest, gcinfo())
	end
	return Smallest * 1024
end

local function entriesFor(p2, Callback, Callback1)
	local t = {}
	
	for i = 1, p2 do
		t[i] = {
			identity = `child{i}`,
			inputs = Callback(i, Callback1(i))
		}
	end
	return t
end

local function build(p3, p4)
	-- upvalues: SignalsModule (copy), CreateViewModelParentModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p4)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	local Children, Children2 = ViewModelParentModule.createChildren(Signal, {
		identity = function(p5)
			return p5.identity
		end,
		definition = p3.definition,
		inputs = function(p5)
			return p5.inputs
		end,
		lazy = p3.lazy,
		attached = p3.attached
	})
	local Effects = {}
	local BindFunction = p3.bind
	
	return {
		setEntries = function(p5)
			-- upvalues: Signal2 (copy), Children (copy)
			Signal2(p5)
			Children(false)
		end,
		read = function()
			-- upvalues: Children (copy)
			return Children(false)
		end,
		bindAll = function()
			-- upvalues: BindFunction (copy), Children (copy), Children2 (copy), Effects (copy), SignalsModule (upval)
			if BindFunction == nil then return end
			for _, value in Children(false) do
				local ChildrenResult = Children2(value.identity)
				table.insert(Effects, SignalsModule.createEffect(function(p5)
					-- upvalues: BindFunction (copy), ChildrenResult (copy)
					BindFunction(ChildrenResult, p5)
				end))
			end
		end,
		dispose = function()
			-- upvalues: Effects (copy), ViewModelParentModule2 (copy)
			for _, effect in Effects do
				effect()
			end
			ViewModelParentModule2()
		end
	}
end

local function retainedOnce(p5, Count)
	-- upvalues: entriesFor (copy), SignalsModule (copy), liveBytes (copy), build (copy)
	local EntriesForResult = entriesFor(Count, p5.inputsOf, function(): number
		return 1
	end)
	local _, _ = SignalsModule.createSignal(EntriesForResult)
	local LiveBytesResult = liveBytes()
	local BuildResult = build(p5, EntriesForResult)
	BuildResult.read()
	local LiveBytesResult1 = liveBytes()
	BuildResult.bindAll()
	local LiveBytesResult2 = liveBytes()
	BuildResult.dispose()
	
	return (LiveBytesResult1 - LiveBytesResult) / Count, (LiveBytesResult2 - LiveBytesResult) / Count
end

local function updateBytes(p5, Count, p6: number, p7)
	-- upvalues: entriesFor (copy), build (copy)
	local BuildResult = build(p5, (entriesFor(Count, p5.inputsOf, function(): number
		return 1
	end)))
	BuildResult.read()
	BuildResult.bindAll()
	local List = {}
	
	for i = 1, p6 + 1 do
		table.insert(List, (entriesFor(Count, p5.inputsOf, function(p8): number
			-- upvalues: p7 (copy), i (copy)
			return if p7 or p8 == 1 then i + 1 else 1
		end)))
	end
	BuildResult.setEntries(List[1])
	local List1 = {}
	local List2 = {}
	
	for i1 = 2, p6 + 1 do
		local GcinfoResult = gcinfo()
		local ClockTime = os.clock()
		BuildResult.setEntries(List[i1])
		table.insert(List2, os.clock() - ClockTime)
		table.insert(List1, (gcinfo() - GcinfoResult) * 1024)
	end
	BuildResult.dispose()
	
	return List1, List2
end

local function mode(Entry)
	local t = {}
	local Entry1 = Entry[1]
	local v1 = 0
	
	for _, value in Entry do
		t[value] = (t[value] or 0) + 1
		
		if v1 < t[value] then
			Entry1 = value
			v1 = t[value]
		end
	end
	return Entry1
end

local _ = function(Tbl)
	-- upvalues: mode (copy)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	local config = {
		low = Copy[1],
		high = Copy[#Copy],
		median = Copy[(#Copy + 1) // 2]
	}
	config.median = mode(Tbl)
	
	return config
end

local function slope(Tbl, Tbl1, Count: number)
	-- upvalues: mode (copy)
	local CountDelta = Count - Count // 2
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	local config = {
		low = Copy[1],
		high = Copy[#Copy],
		median = Copy[(#Copy + 1) // 2]
	}
	local Copy1 = table.clone(Tbl1)
	table.sort(Copy1)
	local config1 = {
		low = Copy1[1],
		high = Copy1[#Copy1],
		median = Copy1[(#Copy1 + 1) // 2]
	}
	
	return {
		median = (mode(Tbl) - mode(Tbl1)) / CountDelta,
		low = (config.low - config1.high) / CountDelta,
		high = (config.high - config1.low) / CountDelta
	}
end

local function primitiveBytes(p8, Callback)
	-- upvalues: liveBytes (copy)
	local Buffer = table.create(p8)
	local LiveBytesResult = liveBytes()
	
	for i = 1, p8 do
		Buffer[i] = Callback(i)
	end
	return (liveBytes() - LiveBytesResult) / p8
end

local _ = function(p9): string
	return string.format("%.0f", p9)
end

local _ = function(OneChangedTotal): string
	return `{string.format("%.0f", OneChangedTotal.median)} B (median or mode; spread {string.format("%.0f", OneChangedTotal.low)}..{string.format("%.0f", OneChangedTotal.high)})`
end

return table.freeze({
	measureChildCost = function(p9)
		-- upvalues: retainedOnce (copy), liveBytes (copy), updateBytes (copy), slope (copy), mode (copy)
		local Count = p9.count or 200
		local Repeats = p9.repeats or 7
		local List = {}
		local List1 = {}
		retainedOnce(p9, Count)
		
		for _ = 1, Repeats do
			local RetainedOnceResult, RetainedOnceResult2 = retainedOnce(p9, Count)
			table.insert(List, RetainedOnceResult)
			table.insert(List1, RetainedOnceResult2)
		end
		local List2 = {}
		
		for _ = 1, Repeats do
			table.insert(List2, (liveBytes()))
		end
		local Copy = table.clone(List2)
		table.sort(Copy)
		local config = {
			low = Copy[1],
			high = Copy[#Copy],
			median = Copy[(#Copy + 1) // 2]
		}
		local ScaledRepeats = Repeats * 3
		local _ = table.create(8388608, 0)
		liveBytes(1)
		local UpdateBytesResult, UpdateBytesResult2 = updateBytes(p9, Count, ScaledRepeats, false)
		local UpdateBytesResult1 = updateBytes(p9, Count // 2, ScaledRepeats, false)
		local UpdateBytesResult3, UpdateBytesResult2_1 = updateBytes(p9, Count, ScaledRepeats, true)
		local UpdateBytesResult4 = updateBytes(p9, Count // 2, ScaledRepeats, true)
		local config1 = { count = Count }
		local Copy1 = table.clone(List)
		table.sort(Copy1)
		config1.retained = {
			low = Copy1[1],
			high = Copy1[#Copy1],
			median = Copy1[(#Copy1 + 1) // 2]
		}
		local Copy2 = table.clone(List1)
		table.sort(Copy2)
		config1.retainedBound = {
			low = Copy2[1],
			high = Copy2[#Copy2],
			median = Copy2[(#Copy2 + 1) // 2]
		}
		config1.oneChanged = slope(UpdateBytesResult, UpdateBytesResult1, Count)
		config1.allChanged = slope(UpdateBytesResult3, UpdateBytesResult4, Count)
		local Copy3 = table.clone(UpdateBytesResult)
		table.sort(Copy3)
		local OneChangedTotal = {
			low = Copy3[1],
			high = Copy3[#Copy3],
			median = Copy3[(#Copy3 + 1) // 2]
		}
		OneChangedTotal.median = mode(UpdateBytesResult)
		config1.oneChangedTotal = OneChangedTotal
		local Copy4 = table.clone(UpdateBytesResult3)
		table.sort(Copy4)
		local AllChangedTotal = {
			low = Copy4[1],
			high = Copy4[#Copy4],
			median = Copy4[(#Copy4 + 1) // 2]
		}
		AllChangedTotal.median = mode(UpdateBytesResult3)
		config1.allChangedTotal = AllChangedTotal
		config1.heapNoise = config.high - config.low
		local Copy5 = table.clone(UpdateBytesResult2)
		table.sort(Copy5)
		config1.oneChangedMicroseconds = ({
			low = Copy5[1],
			high = Copy5[#Copy5],
			median = Copy5[(#Copy5 + 1) // 2]
		}).median * 1000000 / Count
		local Copy6 = table.clone(UpdateBytesResult2_1)
		table.sort(Copy6)
		config1.allChangedMicroseconds = ({
			low = Copy6[1],
			high = Copy6[#Copy6],
			median = Copy6[(#Copy6 + 1) // 2]
		}).median * 1000000 / Count
		
		return config1
	end,
	primitives = function()
		-- upvalues: primitiveBytes (copy), SignalsModule (copy)
		local Signal = SignalsModule.createSignal(0)
		local Effects = {}
		local config = {
			emptyTable = primitiveBytes(2000, function()
				return {}
			end),
			table4Fields = primitiveBytes(2000, function(First)
				return {
					first = First,
					second = First,
					third = First,
					fourth = First
				}
			end),
			closure0Upvalues = primitiveBytes(2000, function()
				return function() end
			end),
			closure2Upvalues = primitiveBytes(2000, function(p10)
				return function()
					-- upvalues: p10 (copy), p10 (copy)
					return p10 + p10
				end
			end),
			signal = primitiveBytes(2000, function(p10)
				-- upvalues: SignalsModule (upval)
				local Signal: (any) -> () = SignalsModule.createSignal(p10)
				Signal(false)
				
				return Signal
			end),
			computedRead = primitiveBytes(2000, function(p10)
				-- upvalues: SignalsModule (upval)
				local Computed: (any) -> () = SignalsModule.createComputed(function()
					-- upvalues: p10 (copy)
					return p10
				end)
				Computed(false)
				
				return Computed
			end),
			computedUnread = primitiveBytes(2000, function(p10)
				-- upvalues: SignalsModule (upval)
				return SignalsModule.createComputed(function()
					-- upvalues: p10 (copy)
					return p10
				end)
			end),
			computedOverSignal = primitiveBytes(2000, function()
				-- upvalues: SignalsModule (upval), Signal (copy)
				local Computed: (any) -> () = SignalsModule.createComputed(function(p10)
					-- upvalues: Signal (upval)
					return Signal(p10)
				end)
				Computed(false)
				
				return Computed
			end),
			effectOverSignal = primitiveBytes(2000, function()
				-- upvalues: SignalsModule (upval), Signal (copy), Effects (copy)
				local Effect = SignalsModule.createEffect(function(p10)
					-- upvalues: Signal (upval)
					Signal(p10)
				end)
				table.insert(Effects, Effect)
				
				return Effect
			end)
		}
		
		for _, effect in Effects do
			effect()
		end
		return config
	end,
	format = function(p10): string
		local Retained = p10.retained
		local RetainedBound = p10.retainedBound
		local OneChanged = p10.oneChanged
		local AllChanged = p10.allChanged
		local OneChangedTotal = p10.oneChangedTotal
		local AllChangedTotal = p10.allChangedTotal
		
		return table.concat({
			`children: {p10.count} (slopes against {p10.count // 2})`,
			`heap noise (spread of repeated minimums): {string.format("%.0f", p10.heapNoise)} B whole heap = {string.format("%.0f", p10.heapNoise / p10.count)} B per child`,
			`retained per child, created: {`{string.format("%.0f", Retained.median)} B (median or mode; spread {string.format("%.0f", Retained.low)}..{string.format("%.0f", Retained.high)})`}`,
			`retained per child, created + View bound: {`{string.format("%.0f", RetainedBound.median)} B (median or mode; spread {string.format("%.0f", RetainedBound.low)}..{string.format("%.0f", RetainedBound.high)})`}`,
			`allocated per unchanged child, (a) one entry changes: {`{string.format("%.0f", OneChanged.median)} B (median or mode; spread {string.format("%.0f", OneChanged.low)}..{string.format("%.0f", OneChanged.high)})`}`,
			`allocated per child, (b) every entry changes: {`{string.format("%.0f", AllChanged.median)} B (median or mode; spread {string.format("%.0f", AllChanged.low)}..{string.format("%.0f", AllChanged.high)})`}`,
			`whole update, (a): {`{string.format("%.0f", OneChangedTotal.median)} B (median or mode; spread {string.format("%.0f", OneChangedTotal.low)}..{string.format("%.0f", OneChangedTotal.high)})`}`,
			`whole update, (b): {`{string.format("%.0f", AllChangedTotal.median)} B (median or mode; spread {string.format("%.0f", AllChangedTotal.low)}..{string.format("%.0f", AllChangedTotal.high)})`}`,
			`time per child per update (median; os.clock): (a) {string.format("%.2f", p10.oneChangedMicroseconds)} µs, (b) {string.format("%.2f", p10.allChangedMicroseconds)} µs`
		}, "\n")
	end,
	liveBytes = liveBytes
})