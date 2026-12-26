-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _ = require(script.Parent.ReactInternalTypes)
local ReactFiberStackNewModule = require(script.Parent["ReactFiberStack.new"])
local ReactFiberHostConfigModule = require(script.Parent.ReactFiberHostConfig)
local GetChildHostContextFunction = ReactFiberHostConfigModule.getChildHostContext
local GetRootHostContextFunction = ReactFiberHostConfigModule.getRootHostContext
local CreateCursorFunction = ReactFiberStackNewModule.createCursor
local PushFunction = ReactFiberStackNewModule.push
local PopFunction = ReactFiberStackNewModule.pop
local T = {}
local Cursor = CreateCursorFunction(T)
local Cursor1 = CreateCursorFunction(T)
local Cursor2 = CreateCursorFunction(T)

function requiredContext(p1)
	return p1
end

function getRootHostContainer()
	-- upvalues: Cursor2 (copy)
	return Cursor2.current
end

function pushHostContainer(p1, p2)
	-- upvalues: PushFunction (copy), Cursor2 (copy), Cursor1 (copy), Cursor (copy), T (copy), GetRootHostContextFunction (copy), PopFunction (copy)
	PushFunction(Cursor2, p2, p1)
	PushFunction(Cursor1, p1, p1)
	PushFunction(Cursor, T, p1)
	local RootHostContext = GetRootHostContextFunction(p2)
	PopFunction(Cursor, p1)
	PushFunction(Cursor, RootHostContext, p1)
end

function popHostContainer(p1)
	-- upvalues: PopFunction (copy), Cursor (copy), Cursor1 (copy), Cursor2 (copy)
	PopFunction(Cursor, p1)
	PopFunction(Cursor1, p1)
	PopFunction(Cursor2, p1)
end

function getHostContext()
	-- upvalues: Cursor (copy)
	return Cursor.current
end

function pushHostContext(p1)
	-- upvalues: Cursor2 (copy), Cursor (copy), GetChildHostContextFunction (copy), PushFunction (copy), Cursor1 (copy)
	local RequiredContextResult = requiredContext(Cursor2.current)
	local RequiredContextResult1 = requiredContext(Cursor.current)
	local ChildHostContext = GetChildHostContextFunction(RequiredContextResult1, p1.type, RequiredContextResult)
	
	if RequiredContextResult1 ~= ChildHostContext then
		PushFunction(Cursor1, p1, p1)
		PushFunction(Cursor, ChildHostContext, p1)
	end
end

function popHostContext(Current)
	-- upvalues: Cursor1 (copy), PopFunction (copy), Cursor (copy)
	if Cursor1.current == Current then
		PopFunction(Cursor, Current)
		PopFunction(Cursor1, Current)
	end
end

return {
	getHostContext = getHostContext,
	getRootHostContainer = getRootHostContainer,
	popHostContainer = popHostContainer,
	popHostContext = popHostContext,
	pushHostContainer = pushHostContainer,
	pushHostContext = pushHostContext
}