-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Map = LuauPolyfillModule.Map
local Set = LuauPolyfillModule.Set
local Object = LuauPolyfillModule.Object
local Console = LuauPolyfillModule.console
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local InvariantModule = require(Parent.jsUtils.invariant)
local Callback2 = nil
local Callback1 = nil
local Callback = nil
local Module = {}
Module.__index = Module

function Module.new(_config)
	-- upvalues: Module (copy), Set (copy), Map (copy)
	local Meta = setmetatable({}, Module)
	
	if _config == nil then
		_config = { viewAreaCoveragePercentThreshold = 0 }
	end
	Meta._hasInteracted = false
	Meta._timers = Set.new()
	Meta._viewableIndices = {}
	Meta._viewableItems = Map.new()
	Meta._config = _config
	
	return Meta
end

function Module:dispose()
	-- upvalues: ClearTimeoutFunction (copy)
	self._timers:forEach(function(p1)
		-- upvalues: ClearTimeoutFunction (upval)
		ClearTimeoutFunction(p1)
	end)
end

function Module:computeViewableItems(Last, p1, p2, Callback1, p3)
	-- upvalues: InvariantModule (copy), Console (copy), Callback (ref)
	local ItemVisiblePercentThreshold = self._config.itemVisiblePercentThreshold
	local ViewAreaCoveragePercentThreshold = self._config.viewAreaCoveragePercentThreshold
	local HasViewAreaCoveragePercentThreshold = ViewAreaCoveragePercentThreshold ~= nil
	local ViewAreaCoveragePercentThreshold1 = if HasViewAreaCoveragePercentThreshold then ViewAreaCoveragePercentThreshold else ItemVisiblePercentThreshold
	InvariantModule(ViewAreaCoveragePercentThreshold1 ~= nil and (ItemVisiblePercentThreshold ~= nil) ~= (ViewAreaCoveragePercentThreshold ~= nil), "Must set exactly one of itemVisiblePercentThreshold or viewAreaCoveragePercentThreshold")
	local Firsts = {}
	
	if Last == 0 then
		return Firsts
	end
	local A = 0
	local Data = if p3 then p3 else { first = 1, last = Last }
	local First = Data.first
	local Last1 = Data.last
	
	if Last < Last1 then
		Console.warn("Invalid render range computing viewability { renderRange = " .. tostring(p3) .. ", itemCount = " .. tostring(Last) .. " }")
		
		return {}
	end
	local First1: number = First
	while First1 <= Last1 do
		local First2: number = First1
		local CallbackResult = Callback1(First2)
		
		if not CallbackResult then
			First1 += 1
			continue
		end
		local OffsetDelta = CallbackResult.offset - p1
		local NewOffsetDelta = OffsetDelta + CallbackResult.length
		
		if OffsetDelta < p2 and NewOffsetDelta > 0 then
			A = First2
			
			if Callback(HasViewAreaCoveragePercentThreshold, ViewAreaCoveragePercentThreshold1, OffsetDelta, NewOffsetDelta, p2, CallbackResult.length) then
				table.insert(Firsts, First2)
			end
		elseif A >= 1 then
			break
		end
		First1 += 1
	end
	return Firsts
end

function Module:onUpdate(Last, p4, p5, Callback, p6, p7, p8)
	-- upvalues: Array (copy), SetTimeoutFunction (copy)
	if self._config.waitForInteraction and not self._hasInteracted or (Last == 0 or not Callback(1)) then return end
	local ViewableItems = if Last then self:computeViewableItems(Last, p4, p5, Callback, p8) else {}
	
	if #self._viewableIndices == #ViewableItems and Array.every(self._viewableIndices, function(p9, p10): boolean
		-- upvalues: ViewableItems (ref)
		return p9 == ViewableItems[p10]
	end) then return end
	self._viewableIndices = ViewableItems
	
	if self._config.minimumViewTime then
		local v1 = nil
		v1 = SetTimeoutFunction(function()
			-- upvalues: self (copy), v1 (ref), ViewableItems (ref), p7 (copy), p6 (copy)
			self._timers:delete(v1)
			self:_onUpdateSync(ViewableItems, p7, p6)
		end, self._config.minimumViewTime)
		self._timers:add(v1)
	else
		self:_onUpdateSync(ViewableItems, p7, p6)
	end
end

function Module:resetViewableIndices()
	self._viewableIndices = {}
end

function Module:recordInteraction()
	self._hasInteracted = true
end

function Module:_onUpdateSync(ViewableItems, Callback: (any) -> (), Callback1)
	-- upvalues: Array (copy), Map (copy), Object (copy)
	local ViewableItems1 = self._viewableItems
	local NewMap = Map.new(Array.map(Array.filter(ViewableItems, function(p4)
		-- upvalues: Array (upval), self (copy)
		return Array.includes(self._viewableIndices, p4)
	end), function(p4)
		-- upvalues: Callback1 (copy)
		local CallbackResult = Callback1(p4, true)
		
		return { CallbackResult.key, CallbackResult }
	end))
	local Changed = {}
	
	for _, Value in ipairs(NewMap:keys()) do
		if not ViewableItems1:has(Value) then
			table.insert(Changed, NewMap:get(Value))
		end
	end
	for _, Value in ipairs(ViewableItems1:keys()) do
		if not NewMap:has(Value) then
			table.insert(Changed, Object.assign({}, ViewableItems1:get(Value), { isViewable = false }))
		end
	end
	if #Changed > 0 then
		self._viewableItems = NewMap
		Callback({
			viewableItems = Array.from(NewMap:values()),
			changed = Changed,
			viewabilityConfig = self._config
		})
	end
end

Callback = function(p4, p5, OffsetDelta, NewLength, p6, Length): boolean
	-- upvalues: Callback2 (ref), Callback1 (ref)
	if Callback2(OffsetDelta, NewLength, p6) then
		return true
	else
		local CallbackResult = Callback1(OffsetDelta, NewLength, p6)
		
		return p5 <= 100 * (if p4 then CallbackResult / p6 else CallbackResult / Length)
	end
end

Callback1 = function(A: number, B: number, C: number): number
	return (math.max(0, math.min(B, C) - math.max(A, 0)))
end

Callback2 = function(p4: number, p5, p6): boolean
	return p4 >= 0 and p5 <= p6 and p4 < p5
end

return Module