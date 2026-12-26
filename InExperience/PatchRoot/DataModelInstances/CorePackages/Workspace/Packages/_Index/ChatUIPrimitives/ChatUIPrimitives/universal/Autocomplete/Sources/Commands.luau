-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local _ = require(script.Parent.Parent.AutocompleteTypes)
local Utf8RangeModule = require(script.Parent.Parent.utf8Range)

local function isWordBoundary(p1): boolean
	return p1 == " " or p1 == "\n"
end

local function matchCommandTrigger(Text, A: number)
	-- upvalues: Utf8RangeModule (copy)
	local Length = utf8.len(Text)
	
	if Length == nil or A < 2 or Length + 1 < A then
		return nil
	end
	local B = 1
	
	for i = A - 1, 1, -1 do
		local CharAtResult = Utf8RangeModule.charAt(Text, i)
		
		if CharAtResult == nil then
			return nil
		elseif CharAtResult ~= " " and CharAtResult ~= "\n" then
			continue
		else
			B = i + 1
			break
		end
	end
	if B == 1 and Utf8RangeModule.charAt(Text, 1) == "/" then
		local SliceResult = Utf8RangeModule.slice(Text, 1, A - 1)
		
		return if SliceResult == nil or SliceResult == "" then nil else {
			replaceStart = 1,
			query = SliceResult,
			replaceFinish = A - 1
		}
	else
		return nil
	end
end

local function buildSortedAliases(GetCommandSets, p1)
	local T = {}
	local List = {}
	
	for _, GetCommandSet in GetCommandSets do
		for _, Value in GetCommandSet(p1) do
			if Value.autocompleteVisible ~= false then
				for _, Alias in Value.aliases do
					local Lowered = string.lower(Alias)
					
					if not T[Lowered] then
						T[Lowered] = true
						table.insert(List, Lowered)
					end
				end
			end
		end
	end
	table.sort(List)
	
	return List
end

local function searchSortedAliases(IsNotIdMatch, Text: string)
	local Lowered = string.lower(Text)
	local CountLowered = #Lowered
	local A = 1
	local B = #IsNotIdMatch + 1
	while A < B do
		local C = (A + B) // 2
		
		if IsNotIdMatch[C] < Lowered then
			A = C + 1
		else
			B = C
		end
	end
	local List = {}
	
	for i = A, #IsNotIdMatch do
		local Text1: string = IsNotIdMatch[i]
		
		if string.sub(Text1, 1, CountLowered) ~= Lowered then break end
		table.insert(List, Text1)
	end
	return List
end

local function selectCommand(Text)
	return { kind = "insert", text = Text }
end

local function renderCommandEntry(Text, _)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.View, { tag = "row align-y-center size-full" }, {
		alias = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-medium content-emphasis",
			LayoutOrder = 1,
			Text = Text
		})
	})
end

return function(p2)
	-- upvalues: searchSortedAliases (copy), SignalsModule (copy), buildSortedAliases (copy), matchCommandTrigger (copy), selectCommand (copy), renderCommandEntry (copy)
	local T: boolean = type(p2.id) == "string" and p2.id ~= ""
	assert(T, "AutocompleteSources.commands requires an id")
	assert(type(p2.getCommandSets) == "table", "AutocompleteSources.commands requires getCommandSets")
	local GetCommandSets = p2.getCommandSets
	T = {}
	
	return {
		id = p2.id,
		matchTrigger = matchCommandTrigger,
		search = function(p3)
			-- upvalues: searchSortedAliases (upval), T (ref)
			return (searchSortedAliases(T, p3))
		end,
		select = selectCommand,
		renderEntry = renderCommandEntry,
		maxResults = p2.maxResults,
		subscribe = function(Callback)
			-- upvalues: SignalsModule (upval), T (ref), buildSortedAliases (upval), GetCommandSets (copy)
			local Flag = false
			local Flag1 = false
			local Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: T (upval), buildSortedAliases (upval), GetCommandSets (upval), Flag (ref), Flag1 (ref), Callback (copy)
				T = buildSortedAliases(GetCommandSets, p3)
				
				if Flag or not Flag1 then
					Flag1 = true
				else
					Callback()
				end
			end)
			
			return function()
				-- upvalues: Flag (ref), Effect (copy)
				Flag = true
				Effect()
			end
		end
	}
end