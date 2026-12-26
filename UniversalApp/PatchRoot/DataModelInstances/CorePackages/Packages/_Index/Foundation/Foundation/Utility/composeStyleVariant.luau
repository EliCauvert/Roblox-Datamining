-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DashModule = require(Foundation.Parent.Dash)
local _ = require(Foundation.Components.Types)

local function tagToTable(p1) --[[ Line: 11 | Recovered 2 calls inlined by the compiler ]]
	return if type(p1) == "string" then { [p1] = true } else p1
end

local function mergeTags(Tag, Tag1)
	-- upvalues: DashModule (copy), tagToTable (copy)
	if not Tag then
		return Tag1
	elseif not Tag1 then
		return Tag
	elseif type(Tag) == "table" or type(Tag1) == "table" then
		return DashModule.join(tagToTable(Tag), tagToTable(Tag1))
	else
		return `{Tag} {Tag1}`
	end
end

local function mergeProps(p1, p2) --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: DashModule (copy), mergeTags (copy)
	local JoinResult = DashModule.join(p1, p2)
	JoinResult.tag = mergeTags(p1.tag, p2.tag)
	
	return JoinResult
end

function composeStyleVariant(p1, ...)
	-- upvalues: DashModule (copy), mergeTags (copy), mergeProps (copy)
	local CopyResult = DashModule.copy(p1)
	DashModule.forEachArgs(function(List)
		-- upvalues: CopyResult (copy), DashModule (upval), mergeTags (upval), mergeProps (upval)
		if List == nil then return end
		for i, Value in List do
			local CopyResultEntry = CopyResult[i] or {}
			CopyResult[i] = mergeProps(CopyResultEntry, Value)
		end
	end, ...)
	
	return CopyResult
end

return composeStyleVariant