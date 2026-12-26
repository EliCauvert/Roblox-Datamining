-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Module = {}
Module.__index = Module

local function new(_newIndex, _newColumn, _finalize) --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Module (copy)
	return (setmetatable({
		_newIndex = _newIndex,
		_newColumn = _newColumn,
		_finalize = _finalize
	}, Module))
end

function Module.none()
	return nil
end

function Module.atIndex(_newIndex)
	-- upvalues: Module (copy)
	return (setmetatable({
		_newColumn = -1,
		_finalize = false,
		_newIndex = _newIndex
	}, Module))
end

function Module.atColumn(_newColumn)
	-- upvalues: Module (copy)
	return (setmetatable({
		_newIndex = -1,
		_finalize = false,
		_newColumn = _newColumn
	}, Module))
end

function Module.finished()
	-- upvalues: Module (copy), new (copy)
	return new(-1, -1, true)
end

function Module.getNewIndex(p1)
	return p1._newIndex
end

function Module.getNewColumn(p1)
	return p1._newColumn
end

function Module.isFinalize(p1)
	return p1._finalize
end

return Module