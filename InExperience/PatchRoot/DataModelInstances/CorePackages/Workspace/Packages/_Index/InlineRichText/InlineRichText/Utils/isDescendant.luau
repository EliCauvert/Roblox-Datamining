-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local NewResult = require(InlineRichText.Logger):new(script.Name)
local CryoModule = require(Parent.Cryo)
local T = {}

local function getMemoKey(Key, p1): string --[[ Line: 25 | Recovered 6 calls inlined by the compiler ]]
	return `${Key}___${p1}`
end

local function getMemo(Key, Key1, p1) --[[ Line: 29 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), getMemoKey (copy)
	local MemoKey: string = getMemoKey(Key1, p1)
	
	return T[Key][MemoKey]
end

local function setMemo(p1, p2, p3, p4)
	-- upvalues: T (copy), getMemoKey (copy)
	T[p1][getMemoKey(p2, p3)] = p4
end

return function(p1, Key, p2, p3)
	-- upvalues: T (copy), NewResult (copy), CryoModule (copy), getMemoKey (copy), getMemo (copy)
	if not T[Key] then
		T[Key] = {}
	end
	local T1 = {}
	
	local function dfs(Key1)
		-- upvalues: T1 (copy), Key (copy), p3 (copy), T (upval), p1 (copy), NewResult (upval), CryoModule (upval), dfs (copy), getMemoKey (upval), getMemo (upval)
		T1[Key1] = true
		local Memo = getMemo(Key, Key1, p3)
		
		if Memo ~= nil then
			return Memo
		end
		local v1 = p1[Key1]
		
		if not v1 then
			NewResult:error(`Node {Key1} not found in graph`)
			T[Key][getMemoKey(Key1, p3)] = false
			
			return false
		end
		if v1.children[p3] then
			T[Key][getMemoKey(Key1, p3)] = true
			
			return true
		end
		local Flag = false
		
		for _, Value in CryoModule.List.filter(CryoModule.Dictionary.keys(v1.children), function(p4)
			-- upvalues: T1 (upval), v1 (copy)
			return not T1[p4] and v1.children[p4]
		end) do
			if dfs(Value) then
				Flag = true
				break
			end
		end
		T[Key][getMemoKey(Key1, p3)] = Flag
		
		return Flag
	end
	
	return (dfs(p2))
end