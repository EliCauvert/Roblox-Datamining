-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.3ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local _ = require(script.Parent.Parent.AutocompleteTypes)
local _ = require(ChatUIPrimitives.UniversalMessage.Types)
local _ = require(ChatUIPrimitives.createExpressionCatalogResource)
local EscapeRichTextModule = require(ChatUIPrimitives.Utils.escapeRichText)
local GetPresetIconRichTextModule = require(ChatUIPrimitives.universal.ContentKinds.Preset.getPresetIconRichText)
local MessageDraftFromExpressionContentModule = require(ChatUIPrimitives.universal.messageDraftFromExpressionContent)

local function resolveMinQueryLength(SearchVariant) --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
	local MinQueryLength = if SearchVariant == nil then nil else SearchVariant.minQueryLength
	
	return if type(MinQueryLength) == "number" and MinQueryLength > 0 then MinQueryLength else 2
end

local function getWordStartRank(Text: string, Pattern): number?
	local FoundAt: number? = string.find(Text, Pattern, 1, true)
	while FoundAt ~= nil do
		if FoundAt == 1 then
			return 1
		end
		if string.match(string.sub(Text, FoundAt - 1, FoundAt - 1), "%w") == nil then
			return 2
		end
		FoundAt = string.find(Text, Pattern, FoundAt + 1, true)
	end
	return nil
end

local function presetText(ExpressionItem) --[[ Line: 74 | Recovered 3 calls inlined by the compiler ]]
	local Content = ExpressionItem.content
	
	return if Content.kind == "preset" then Content.text else nil
end

local function buildIndex(p1)
	-- upvalues: presetText (copy)
	if p1 == nil or p1.status ~= "enabled" then
		return {}
	end
	local T = {}
	local List = {}
	local CatalogIndex = 0
	
	for _, CategoryGroup in p1.categoryGroups do
		for _, Category in CategoryGroup.categories do
			for _, Item in Category.items do
				CatalogIndex += 1
				local PresetTextResult = presetText(Item)
				
				if PresetTextResult ~= nil and PresetTextResult ~= "" and T[PresetTextResult] ~= true then
					T[PresetTextResult] = true
					table.insert(List, {
						expressionItem = Item,
						catalogIndex = CatalogIndex,
						lowerText = string.lower(PresetTextResult)
					})
				end
			end
		end
	end
	return List
end

local function presetDisplayText(p2)
	-- upvalues: presetText (copy)
	local PresetTextResult = presetText(p2.expressionItem)
	
	return if PresetTextResult == nil then "" else PresetTextResult
end

local function selectPreset(p2)
	-- upvalues: MessageDraftFromExpressionContentModule (copy)
	local MessageDraftFromExpressionContentModuleResult = MessageDraftFromExpressionContentModule(p2.expressionItem.content)
	
	return if MessageDraftFromExpressionContentModuleResult == nil then nil else {
		kind = "sendDraft",
		draft = MessageDraftFromExpressionContentModuleResult
	}
end

local function PresetAutocompleteEntry(p2)
	-- upvalues: FoundationModule (copy), GetPresetIconRichTextModule (copy), ReactModule (copy), EscapeRichTextModule (copy)
	local PresetIconRichTextModule = GetPresetIconRichTextModule(FoundationModule.Hooks.useTokens().Typography.BodyMedium.FontSize)
	
	return ReactModule.createElement(FoundationModule.View, { tag = "row align-y-center size-full" }, {
		label = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-body-medium content-emphasis",
			RichText = true,
			LayoutOrder = 1,
			Text = `{EscapeRichTextModule(p2.text)} {PresetIconRichTextModule}`
		})
	})
end

local function renderPresetEntry(p2, _)
	-- upvalues: ReactModule (copy), PresetAutocompleteEntry (copy), presetText (copy)
	local PresetTextResult = presetText(p2.expressionItem)
	
	return ReactModule.createElement(PresetAutocompleteEntry, {
		text = if PresetTextResult == nil then "" else PresetTextResult
	})
end

return function(p2)
	-- upvalues: buildIndex (copy), getWordStartRank (copy), SignalsModule (copy), selectPreset (copy), renderPresetEntry (copy), resolveMinQueryLength (copy)
	assert(type(p2.id) == "string" and p2.id ~= "", "AutocompleteSources.presetChat requires an id")
	assert(type(p2.catalogResource) == "table", "AutocompleteSources.presetChat requires a catalogResource")
	assert(type(p2.getIsAvailable) == "function", "AutocompleteSources.presetChat requires getIsAvailable")
	local CatalogResource = p2.catalogResource
	local GetIsAvailableFunction = p2.getIsAvailable
	local SearchVariant = p2.searchVariant
	local ResolveMinQueryLengthResult = resolveMinQueryLength(SearchVariant)
	local Enabled = false
	local Flag = false
	local v1 = nil
	local T = {}
	
	local function updateIndex(Catalog) --[[ Line: 170 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), v1 (ref), T (ref), buildIndex (upval)
		if not Flag or v1 ~= Catalog then
			Flag = true
			v1 = Catalog
			T = buildIndex(Catalog)
		end
	end
	
	return {
		id = p2.id,
		matchTrigger = function(Text, p3)
			-- upvalues: ResolveMinQueryLengthResult (copy)
			local Length = utf8.len(Text)
			
			return if Length == nil or p3 ~= Length + 1 or Length < ResolveMinQueryLengthResult then nil else { replaceStart = 1, query = Text, replaceFinish = Length }
		end,
		search = function(Text: string)
			-- upvalues: Enabled (ref), T (ref), getWordStartRank (upval)
			if not Enabled then
				return {}
			end
			local Lowered = string.lower(Text)
			local List = {}
			
			for _, Entry in T do
				local WordStartRank = getWordStartRank(Entry.lowerText, Lowered)
				
				if WordStartRank ~= nil then
					table.insert(List, { rank = WordStartRank, entry = Entry })
				end
			end
			table.sort(List, function(A, B): boolean
				return if A.rank == B.rank then A.entry.catalogIndex < B.entry.catalogIndex else A.rank < B.rank
			end)
			local Buffer = table.create(#List)
			
			for _, Value in List do
				table.insert(Buffer, {
					expressionItem = Value.entry.expressionItem,
					catalogIndex = Value.entry.catalogIndex
				})
			end
			return Buffer
		end,
		select = selectPreset,
		renderEntry = renderPresetEntry,
		maxResults = p2.maxResults,
		subscribe = function(Callback)
			-- upvalues: CatalogResource (copy), SignalsModule (upval), Enabled (ref), GetIsAvailableFunction (copy), Flag (ref), v1 (ref), T (ref), buildIndex (upval), updateIndex (copy)
			CatalogResource.acquire()
			local Flag1 = false
			local Flag2 = false
			local Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: Enabled (upval), GetIsAvailableFunction (upval), CatalogResource (upval), Flag (upval), v1 (upval), T (upval), buildIndex (upval), Flag1 (ref), Flag2 (ref), Callback (copy), updateIndex (upval)
				Enabled = GetIsAvailableFunction(p3) == true
				local Catalog = CatalogResource.getCatalog(p3)
				updateIndex(Catalog)
				if Flag1 or not Flag2 then
					Flag2 = true
				else
					Callback()
				end
			end)
			
			return function()
				-- upvalues: Flag1 (ref), Effect (copy), CatalogResource (upval)
				Flag1 = true
				Effect()
				CatalogResource.release()
			end
		end
	}
end