-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local InvariantModule = require(Parent.jsUtils.invariant)
local Module = {}
Module.__index = Module

function Module.new(_numCells: number)
	-- upvalues: Module (copy), InvariantModule (copy)
	local Meta = setmetatable({}, Module)
	InvariantModule(_numCells >= 0, "CellRenderMask must contain a non-negative number os cells")
	Meta._numCells = _numCells
	
	if _numCells == 0 then
		Meta._regions = {}
		
		return Meta
	else
		Meta._regions = { { first = 0, isSpacer = true, last = _numCells - 1 } }
		
		return Meta
	end
end

function Module:enumerateRegions()
	return self._regions
end

function Module:addCells(p1)
	-- upvalues: InvariantModule (copy), Object (copy), Array (copy)
	InvariantModule(p1.first >= 0 and (p1.first < self._numCells and (p1.last >= 0 and p1.last < self._numCells)) and p1.first <= p1.last, "CellRenderMask.addCells called with invalid cell range")
	local Region, Region2 = self:_findRegion(p1.first)
	local Region1, Region2_1 = self:_findRegion(p1.last)
	
	if Region2 == Region2_1 and not Region.isSpacer then return end
	local List = {}
	local List1 = {}
	local AssignResult = Object.assign({}, p1, { isSpacer = false })
	
	if Region.first < AssignResult.first then
		if Region.isSpacer then
			table.insert(List, {
				isSpacer = true,
				first = Region.first,
				last = AssignResult.first - 1
			})
		else
			AssignResult.first = Region.first
		end
	end
	if AssignResult.last < Region1.last then
		if Region1.isSpacer then
			table.insert(List1, {
				isSpacer = true,
				first = AssignResult.last + 1,
				last = Region1.last
			})
		else
			AssignResult.last = Region1.last
		end
	end
	local ConcatResult = Array.concat(List, { AssignResult }, List1)
	Array.splice(self._regions, Region2, Region2_1 - Region2 + 1, table.unpack(ConcatResult))
end

function Module:equals(p1)
	-- upvalues: Array (copy)
	return self._numCells == p1._numCells and #self._regions == #p1._regions and Array.every(self._regions, function(p2, p3): boolean
		-- upvalues: p1 (copy)
		return p2.first == p1._regions[p3].first and p2.last == p1._regions[p3].last and p2.isSpacer == p1._regions[p3].isSpacer
	end)
end

function Module:_findRegion(First)
	-- upvalues: InvariantModule (copy)
	local A = 1
	local CountRegions = #self._regions
	local FlooredCountRegions = nil
	local Region = nil
	while A <= CountRegions do
		FlooredCountRegions = math.floor((A + CountRegions) / 2)
		Region = self._regions[FlooredCountRegions]
		
		if Region.first <= First and First <= Region.last then
			return Region, FlooredCountRegions
		end
		if First < Region.first then
			CountRegions = FlooredCountRegions - 1
		elseif Region.last < First then
			A = FlooredCountRegions + 1
		end
	end
	InvariantModule(false, string.format("A region was not found containing cellIdx %s", (tostring(First))))
	
	return nil, nil
end

return { CellRenderMask = Module }