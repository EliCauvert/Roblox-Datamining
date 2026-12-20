local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local DiffLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayout
local IsDrawnFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).isDrawn
local MissingLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).missingLayout
local SampleLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).sampleLayout
local LayoutCasesModule = require(script.Parent.Parent.LayoutCases)
local CollectionService = game:GetService("CollectionService")

local function drawnTopOf(Frame, ByKeyEntry): number
	-- upvalues: IsDrawnFunction (copy)
	local Smallest: number? = nil
	local Text: string = `{ByKeyEntry.path}/`
	
	for i, value in Frame.byPath do
		if string.sub(i, 1, #Text) == Text and IsDrawnFunction(value.instance) then
			local YDelta = value.rect.y - ByKeyEntry.rect.y
			
			if Smallest == nil then
				Smallest = YDelta
			else
				Smallest = math.min(Smallest, YDelta)
			end
		end
	end
	return Smallest
end

local AncestorTestIds = {}
local RecordedParent = {}

local function parentOf(p1)
	-- upvalues: RecordedParent (copy)
	return p1.Parent or RecordedParent[p1]
end

local function testIdOf(p1): string?
	-- upvalues: CollectionService (copy)
	for _, tag in CollectionService:GetTags(p1) do
		if string.sub(tag, 1, 12) == "data-testid=" then
			return (string.sub(tag, 13))
		end
	end
	return nil
end

local function isIn(Parent, TestId): boolean
	-- upvalues: AncestorTestIds (copy), CollectionService (copy), RecordedParent (copy)
	local AncestorTestId = if Parent.Parent == nil then AncestorTestIds[Parent] else nil
	
	if AncestorTestId ~= nil then
		return AncestorTestId[TestId] == true
	end
	local Parent1 = Parent
	local Segment = nil
	while Parent1 do
		Segment = nil
		
		for _, tag in CollectionService:GetTags(Parent1) do
			if string.sub(tag, 1, 12) == "data-testid=" then
				Segment = string.sub(tag, 13)
				break
			end
		end
		if Segment == TestId then
			return true
		end
		Parent1 = Parent1.Parent or RecordedParent[Parent1]
	end
	return false
end

local function versionParts(Text: string)
	local List = {}
	
	for i in string.gmatch(Text, "%d+") do
		table.insert(List, (tonumber(i)))
	end
	return List
end

local function releaseIncluded(Release, FoundationVersion): boolean
	-- upvalues: versionParts (copy)
	if Release == "unreleased" then
		return false
	end
	local VersionPartsResult = versionParts(Release)
	local VersionPartsResult1 = versionParts(FoundationVersion)
	local VersionPartsResultEntry = nil
	local VersionPartsResultEntry1 = nil
	
	for i = 1, math.max(#VersionPartsResult, #VersionPartsResult1) do
		VersionPartsResultEntry = VersionPartsResult[i] or 0
		VersionPartsResultEntry1 = VersionPartsResult1[i] or 0
		
		if VersionPartsResultEntry ~= VersionPartsResultEntry1 then
			return VersionPartsResultEntry < VersionPartsResultEntry1
		end
	end
	return true
end

local function tieIsOpen(p2): boolean
	-- upvalues: releaseIncluded (copy), LayoutCasesModule (copy)
	return not releaseIncluded(p2.release or "unreleased", LayoutCasesModule.foundationVersion)
end

local t = {}

for _, storyTy in LayoutCasesModule.storyTies do
	if storyTy.testId ~= nil and not releaseIncluded(storyTy.release or "unreleased", LayoutCasesModule.foundationVersion) then
		t[storyTy.testId] = true
	end
end
local function withoutUnfixedContainers(p2)
	-- upvalues: t (copy), CollectionService (copy), RecordedParent (copy)
	if next(t) == nil then
		return p2
	end
	local config = {
		count = 0,
		byPath = {},
		byKey = {},
		byInstance = {},
		unstable = p2.unstable
	}
	local t1 = {}
	
	local function isUnder(Parent): boolean
		-- upvalues: t1 (copy), CollectionService (upval), t (upval), RecordedParent (upval)
		local List = {}
		local Parent1 = Parent
		local Flag = false
		local Entry = nil
		local Segment = nil
		while Parent1 ~= nil do
			Entry = t1[Parent1]
			
			if Entry ~= nil then
				Flag = Entry
				break
			end
			table.insert(List, Parent1)
			Segment = nil
			
			for _, tag in CollectionService:GetTags(Parent1) do
				if string.sub(tag, 1, 12) == "data-testid=" then
					Segment = string.sub(tag, 13)
					break
				end
			end
			if Segment == nil or t[Segment] ~= true then
				Parent1 = Parent1.Parent or RecordedParent[Parent1]
				continue
			end
			Flag = true
			break
		end
		for _, value in List do
			t1[value] = Flag
		end
		return Flag
	end
	
	for i, value in p2.byPath do
		local _Instance = value.instance
		
		if not isUnder(_Instance.Parent or RecordedParent[_Instance]) then
			config.byPath[i] = value
			
			if value.key then
				config.byKey[value.key] = value
			end
			config.byInstance[value.instance] = value
			config.count += 1
		end
	end
	return config
end

local RecordedFrom = {}

local function recordAncestors(Object)
	-- upvalues: AncestorTestIds (copy), RecordedParent (copy), RecordedFrom (copy), CollectionService (copy)
	local Segment = nil
	local Segment1 = nil
	for _, descendant in Object:GetDescendants() do
		local Parent = descendant.Parent
		local AncestorTestId = if Parent then AncestorTestIds[Parent] else nil
		
		if AncestorTestIds[descendant] == nil or RecordedParent[descendant] ~= Parent or RecordedFrom[descendant] ~= AncestorTestId then
			RecordedFrom[descendant] = AncestorTestId
			local Copy = nil
			
			if AncestorTestId == nil then
				Copy = {}
				local Parent1 = descendant
				while Parent1 do
					Segment1 = nil
					
					for _, tag1 in CollectionService:GetTags(Parent1) do
						if string.sub(tag1, 1, 12) == "data-testid=" then
							Segment1 = string.sub(tag1, 13)
							break
						end
					end
					if Segment1 ~= nil then
						Copy[Segment1] = true
					end
					Parent1 = Parent1.Parent
				end
			else
				Copy = table.clone(AncestorTestId)
				Segment = nil
				
				for _, tag in CollectionService:GetTags(descendant) do
					if string.sub(tag, 1, 12) == "data-testid=" then
						Segment = string.sub(tag, 13)
						break
					end
				end
				if Segment ~= nil then
					Copy[Segment] = true
				end
			end
			AncestorTestIds[descendant] = Copy
			
			if Parent ~= nil then
				RecordedParent[descendant] = Parent
			end
		end
	end
end

local function filtered(Frame, Callback)
	local config = {
		count = 0,
		byPath = {},
		byKey = {},
		byInstance = {},
		unstable = {}
	}
	
	for i, value in Frame.byPath do
		if Callback(value) then
			config.byPath[i] = value
			
			if value.key then
				config.byKey[value.key] = value
			end
			config.byInstance[value.instance] = value
			config.count += 1
		end
	end
	return config
end

local function wrappedRegion(Object, p3, p4)
	-- upvalues: CollectionService (copy), wrappedRegion (copy)
	local v1 = nil
	
	for _, child in Object:GetChildren() do
		local ByInstanceEntry = p4.byInstance[child]
		
		if ByInstanceEntry ~= nil then
			if v1 ~= nil then
				return nil
			end
			v1 = ByInstanceEntry.instance
		end
	end
	if v1 == nil then
		return nil
	end
	local Segment: string? = nil
	
	for _, tag in CollectionService:GetTags(v1) do
		if string.sub(tag, 1, 12) == "data-testid=" then
			Segment = string.sub(tag, 13)
			break
		end
	end
	return if Segment == nil then wrappedRegion(v1, p3, p4) elseif p3[Segment] then p4.byInstance[v1] else nil
end

local function relativeToRegions(p5, List)
	-- upvalues: CollectionService (copy), RecordedParent (copy), wrappedRegion (copy)
	if #List == 0 then
		return p5
	end
	local t = {}
	
	for _, value in List do
		t[value.testId] = true
	end
	local config = {
		byPath = {},
		byKey = {},
		byInstance = {},
		count = p5.count,
		unstable = p5.unstable
	}
	local t2 = {}
	
	local function regionAbove(Parent)
		-- upvalues: t2 (copy), CollectionService (upval), t (copy), p5 (copy), RecordedParent (upval)
		local List = {}
		local ByInstanceEntry = nil
		local Parent1 = Parent
		local Entry = nil
		local Segment = nil
		while Parent1 ~= nil do
			Entry = t2[Parent1]
			
			if Entry ~= nil then
				ByInstanceEntry = Entry or nil
				break
			end
			table.insert(List, Parent1)
			Segment = nil
			
			for _, tag in CollectionService:GetTags(Parent1) do
				if string.sub(tag, 1, 12) == "data-testid=" then
					Segment = string.sub(tag, 13)
					break
				end
			end
			local NoSegment: boolean = Segment == nil or not t[Segment]
			
			if not NoSegment then
				ByInstanceEntry = p5.byInstance[Parent1]
				NoSegment = ByInstanceEntry == nil
			end
			if not NoSegment then break end
			Parent1 = Parent1.Parent or RecordedParent[Parent1]
		end
		for _, value in List do
			t2[value] = ByInstanceEntry or false
		end
		return ByInstanceEntry
	end
	local Segment = nil
	
	for i, value1 in p5.byPath do
		local v2 = value1
		local v3 = nil
		Segment = nil
		
		for _, tag in CollectionService:GetTags(value1.instance) do
			if string.sub(tag, 1, 12) == "data-testid=" then
				Segment = string.sub(tag, 13)
				break
			end
		end
		if Segment == nil then
			v3 = wrappedRegion(value1.instance, t, p5)
		end
		if v3 == nil then
			v3 = regionAbove(value1.instance)
		end
		if v3 then
			local ValueRect = value1.rect
			v2 = {
				path = value1.path,
				orderPath = value1.orderPath,
				key = value1.key,
				testId = value1.testId,
				instance = value1.instance,
				rect = {
					x = ValueRect.x - v3.rect.x,
					y = ValueRect.y - v3.rect.y,
					width = ValueRect.width,
					height = ValueRect.height
				},
				isOnScreen = value1.isOnScreen,
				isSelfDrawing = value1.isSelfDrawing
			}
		end
		config.byPath[i] = v2
		config.byInstance[v2.instance] = v2
		
		if v2.key then
			config.byKey[v2.key] = v2
		end
	end
	return config
end

local function fingerprintOf(Object): string
	local List = {}
	
	for _, descendant in Object:GetDescendants() do
		if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
			table.insert(List, descendant.Text)
		end
	end
	return table.concat(List, "\n")
end

local function stackOf(p6)
	-- upvalues: RecordedParent (copy)
	local v4 = nil
	local v5 = nil
	local v6 = p6
	while v6 ~= nil do
		local Parent = v6.Parent or RecordedParent[v6]
		
		if v6.Name == "ViewRecyclerStack" and Parent ~= nil and Parent:IsA("ScrollingFrame") then
			return v6, v4
		end
		v4 = v5
		v5 = v6
		v6 = Parent
	end
	return nil, nil
end

local function virtualizedByVisible(p7)
	-- upvalues: stackOf (copy), fingerprintOf (copy)
	local Flag = false
	
	for i in p7.byInstance do
		if i.Name == "ViewRecyclerStack" then
			Flag = true
			break
		end
	end
	if Flag then
		local config = {
			count = 0,
			byPath = {},
			byKey = {},
			byInstance = {},
			unstable = p7.unstable
		}
		local t3 = {}
		local t4 = {}
		local t5 = {}
		
		for _, Entry in p7.byInstance do
			local StackOfResult, StackOfResult2 = stackOf(Entry.instance)
			
			if StackOfResult ~= nil and StackOfResult2 == Entry.instance and Entry.isOnScreen and Entry.rect.height > 0 and Entry.rect.width > 0 then
				t4[StackOfResult] = t4[StackOfResult] or {}
				table.insert(t4[StackOfResult], {
					entry = Entry,
					fingerprint = fingerprintOf(Entry.instance)
				})
			end
		end
		for _, value1 in t4 do
			table.sort(value1, function(A, B): boolean
				local EntryRect = A.entry.rect
				local EntryRect1 = B.entry.rect
				
				return if EntryRect.y == EntryRect1.y then if EntryRect.x == EntryRect1.x then A.fingerprint < B.fingerprint else EntryRect.x < EntryRect1.x else EntryRect.y < EntryRect1.y
			end)
			
			for i1, value2 in value1 do
				t5[value2.entry.instance] = i1
			end
		end
		for _, value3 in p7.byInstance do
			local StackOfResult1, StackOfResult2_1 = stackOf(value3.instance)
			local ByInstanceEntry = if StackOfResult1 == nil then nil else p7.byInstance[StackOfResult1]
			
			if ByInstanceEntry ~= nil then
				local ByInstanceEntry1 = if StackOfResult2_1 == nil then nil else p7.byInstance[StackOfResult2_1]
				local Entry1 = if StackOfResult2_1 == nil then nil else t5[StackOfResult2_1]
				
				if ByInstanceEntry1 ~= nil and Entry1 ~= nil and value3.isOnScreen and value3.rect.height > 0 and value3.rect.width > 0 then
					local v7: string? = nil
					
					if ByInstanceEntry1.key ~= nil and value3.key ~= nil then
						local Match: string? = string.match(ByInstanceEntry1.key, "^(.*) > [^>]*$")
						v7 = `{if Match then `{Match} > ` else ""}{ByInstanceEntry1.testId}@{Entry1}`
					end
					local config1 = {
						path = `{ByInstanceEntry.path}/@{Entry1}{string.sub(value3.path, #ByInstanceEntry1.path + 1)}`,
						orderPath = `{ByInstanceEntry.orderPath}/@{Entry1}{string.sub(value3.orderPath, #ByInstanceEntry1.orderPath + 1)}`,
						key = if v7 == nil or value3.key == nil then nil else v7 .. string.sub(value3.key, #ByInstanceEntry1.key + 1),
						testId = value3.testId,
						instance = value3.instance,
						rect = value3.rect,
						isOnScreen = value3.isOnScreen,
						isSelfDrawing = value3.isSelfDrawing
					}
					config.byPath[config1.path] = config1
					config.byInstance[config1.instance] = config1
					
					if config1.key then
						config.byKey[config1.key] = config1
					end
					config.count += 1
				end
				continue
			end
			config.byPath[value3.path] = value3
			config.byInstance[value3.instance] = value3
			
			if value3.key then
				config.byKey[value3.key] = value3
			end
			config.count += 1
			
			if value3.instance:IsA("ScrollingFrame") and value3.instance:FindFirstChild("ViewRecyclerStack") ~= nil then
				t3[value3.path] = tostring(value3.instance.CanvasPosition)
			end
		end
		return config, t3
	else
		local t = {}
		
		for _, value in p7.byInstance do
			if value.instance:IsA("ScrollingFrame") and value.instance:FindFirstChild("ViewRecyclerStack") ~= nil then
				t[value.path] = tostring(value.instance.CanvasPosition)
			end
		end
		return p7, t
	end
end

local function add(List, ElementsName, List1)
	for i, value in List1 do
		if i > 12 then
			table.insert(List, `{ElementsName}: ... {#List1 - 12} more`)
			break
		end
		table.insert(List, `{ElementsName}: {value}`)
	end
end

local function changeLines(Key)
	local List = {}
	
	for _, value in Key do
		local From = value.from
		local To = value.to
		table.insert(List, `{value.name} {`({math.round(From.x)},{math.round(From.y)} {math.round(From.width)}x{math.round(From.height)})`} -> {`({math.round(To.x)},{math.round(To.y)} {math.round(To.width)}x{math.round(To.height)})`}`)
	end
	return List
end

local function holdSameEntries(p8, p9): boolean
	if p8 == p9 then
		return true
	end
	local Count = 0
	
	for i, value in p8.byPath do
		local ByPathEntry = p9.byPath[i]
		
		if ByPathEntry == nil or ByPathEntry.instance ~= value.instance or ByPathEntry.key ~= value.key or ByPathEntry.orderPath ~= value.orderPath or ByPathEntry.testId ~= value.testId or ByPathEntry.isOnScreen ~= value.isOnScreen or ByPathEntry.isSelfDrawing ~= value.isSelfDrawing or ByPathEntry.rect.x ~= value.rect.x or ByPathEntry.rect.y ~= value.rect.y or ByPathEntry.rect.width ~= value.rect.width or ByPathEntry.rect.height ~= value.rect.height then
			return false
		end
		Count += 1
	end
	for _ in p9.byPath do
		Count -= 1
	end
	return Count == 0
end

local function surfaceIdOf(Parent): string?
	-- upvalues: CollectionService (copy), RecordedParent (copy)
	local Parent1 = Parent
	local Text = nil
	while Parent1 do
		Text = nil
		
		for _, tag in CollectionService:GetTags(Parent1) do
			if string.sub(tag, 1, 12) == "data-testid=" then
				Text = string.sub(tag, 13)
				break
			end
		end
		if Text and string.sub(Text, 1, 8) == "Surface-" then
			return Text
		end
		Parent1 = Parent1.Parent or RecordedParent[Parent1]
	end
	return nil
end

return {
	drawnTopOf = drawnTopOf,
	ancestorTestIds = AncestorTestIds,
	recordedParent = RecordedParent,
	parentOf = parentOf,
	testIdOf = testIdOf,
	isIn = isIn,
	versionParts = versionParts,
	releaseIncluded = releaseIncluded,
	tieIsOpen = tieIsOpen,
	UNFIXED_CONTAINERS = t,
	withoutUnfixedContainers = withoutUnfixedContainers,
	recordedFrom = RecordedFrom,
	recordAncestors = recordAncestors,
	sampled = function(p10, p11)
		-- upvalues: withoutUnfixedContainers (copy), SampleLayoutFunction (copy), recordAncestors (copy)
		local WithoutUnfixedContainersResult = withoutUnfixedContainers(SampleLayoutFunction(p10, p11))
		recordAncestors(p10)
		
		return WithoutUnfixedContainersResult
	end,
	isSlot = function(p10): boolean
		return p10.testId == "PageBody"
	end,
	containsSlot = function(p10, p11)
		-- upvalues: RecordedParent (copy)
		local t = {}
		
		for _, value in { p10, p11 } do
			for _, value1 in value.byInstance do
				if value1.testId == "PageBody" then
					local ValueInstance = value1.instance
					local Parent = ValueInstance.Parent or RecordedParent[ValueInstance]
					while Parent ~= nil do
						t[Parent] = true
						Parent = Parent.Parent or RecordedParent[Parent]
					end
				end
			end
		end
		return function(p12): boolean
			-- upvalues: t (copy)
			return t[p12.instance] == true
		end
	end,
	filtered = filtered,
	notSlot = function(p12): boolean
		return not (p12.testId == "PageBody")
	end,
	wrappedRegion = wrappedRegion,
	relativeToRegions = relativeToRegions,
	VIRTUAL_STACK = "ViewRecyclerStack",
	fingerprintOf = fingerprintOf,
	stackOf = stackOf,
	virtualizedByVisible = virtualizedByVisible,
	within = function(p12)
		-- upvalues: isIn (copy)
		return function(p13)
			-- upvalues: isIn (upval), p12 (copy)
			return (isIn(p13.instance, p12))
		end
	end,
	both = function(p12, p13)
		return function(p14)
			-- upvalues: p12 (copy), p13 (copy)
			return p12(p14) and p13(p14)
		end
	end,
	rectText = function(Vector): string
		return `({math.round(Vector.x)},{math.round(Vector.y)} {math.round(Vector.width)}x{math.round(Vector.height)})`
	end,
	add = add,
	changeLines = changeLines,
	sameFrame = function(p12, p13, p14, p15, Callback, p16, Callback1)
		-- upvalues: holdSameEntries (copy), filtered (copy), relativeToRegions (copy), virtualizedByVisible (copy), add (copy), changeLines (copy), DiffLayoutFunction (copy)
		if holdSameEntries(p14, p15) then return end
		local function compare(p17, Callback1, p18)
			-- upvalues: filtered (upval), relativeToRegions (upval), virtualizedByVisible (upval), p14 (copy), p16 (copy), Callback (copy), p15 (copy), add (upval), p12 (copy), p13 (copy), changeLines (upval), DiffLayoutFunction (upval)
			local FilteredResult = filtered(relativeToRegions(virtualizedByVisible(p14), p16), function(p19)
				-- upvalues: Callback (copy), Callback1 (copy)
				return Callback(p19) and Callback1(p19)
			end)
			local FilteredResult1 = filtered(relativeToRegions(virtualizedByVisible(p15), p16), function(p19)
				-- upvalues: Callback (copy), Callback1 (copy)
				return Callback(p19) and Callback1(p19)
			end)
			add(p12, `{p13}{p17} (instance)`, (changeLines(DiffLayoutFunction(FilteredResult, FilteredResult1, "instance", p18))))
			add(p12, `{p13}{p17} (testId)`, (changeLines(DiffLayoutFunction(FilteredResult, FilteredResult1, "key", p18))))
		end
		
		if Callback1 == nil then
			compare("", function(): boolean
				return true
			end)
			
			return
		else
			compare("", function(p17): boolean
				-- upvalues: Callback1 (copy)
				return not Callback1(p17)
			end)
			compare(" (container of a loading slot)", Callback1, { isGrowingDown = true })
		end
	end,
	samePaths = function(p12, p13, p14, p15, p16)
		-- upvalues: add (copy), changeLines (copy), DiffLayoutFunction (copy), filtered (copy), virtualizedByVisible (copy)
		add(p12, `{p13} (path)`, (changeLines(DiffLayoutFunction(filtered(virtualizedByVisible(p14), p16), filtered(virtualizedByVisible(p15), p16), "path"))))
	end,
	remounted = function(p12, p13, p14, p15, p16)
		-- upvalues: MissingLayoutFunction (copy), filtered (copy), add (copy)
		local List = {}
		
		for _, value in MissingLayoutFunction(filtered(p14, p16), p15) do
			if p15.byPath[value] ~= nil then
				table.insert(List, value)
			end
		end
		add(p12, `{p13} remounted`, List)
	end,
	inMotion = function(p17, List): boolean
		-- upvalues: isIn (copy)
		for _, value in List do
			if isIn(p17.instance, value.testId) then
				return true
			end
		end
		return false
	end,
	checkSlot = function(List, p18, p19, List1, Callback)
		-- upvalues: isIn (copy), add (copy), changeLines (copy), DiffLayoutFunction (copy), filtered (copy), drawnTopOf (copy)
		local function isFixedSlot(p20)
			-- upvalues: List1 (copy), isIn (upval), Callback (copy)
			local IsPageBody = p20.testId == "PageBody"
			
			if IsPageBody then
				local Flag = false
				
				for _, value in List1 do
					if isIn(p20.instance, value.testId) then
						Flag = true
						break
					end
				end
				IsPageBody = not Flag and (Callback == nil or Callback(p20))
			end
			return IsPageBody
		end
		
		local Settled = p19.settled
		local Flag = nil
		
		for i = 1, #p19.frames - 1 do
			local Frame = p19.frames[i]
			add(List, `{p18} F{i} slot`, (changeLines(DiffLayoutFunction(filtered(Frame, isFixedSlot), filtered(Settled, isFixedSlot), "key", { isGrowingDown = true }))))
			
			for i1, value in Frame.byKey do
				local ByKeyEntry = Settled.byKey[i1]
				local IsPageBody = value.testId == "PageBody"
				
				if IsPageBody then
					Flag = false
					
					for _, value1 in List1 do
						if isIn(value.instance, value1.testId) then
							Flag = true
							break
						end
					end
					IsPageBody = not Flag and (Callback == nil or Callback(value))
				end
				if IsPageBody and ByKeyEntry then
					local DrawnTopOfResult = drawnTopOf(Frame, value)
					local DrawnTopOfResult1 = drawnTopOf(Settled, ByKeyEntry)
					
					if DrawnTopOfResult and DrawnTopOfResult1 and math.abs(DrawnTopOfResult - DrawnTopOfResult1) > 1 then
						table.insert(List, `{p18} F{i} slot {i1}: draws from {DrawnTopOfResult} down, settled content from {DrawnTopOfResult1}`)
					end
				end
			end
		end
	end,
	sameElements = function(p21, p22, p23, p24, Callback)
		-- upvalues: add (copy)
		local List = {}
		
		for i, value in p23.byPath do
			local ByPathEntry = p24.byPath[i]
			
			if Callback(value) and (ByPathEntry == nil or ByPathEntry.key ~= value.key) then
				table.insert(List, `only before: {i}`)
			end
		end
		for i1, value1 in p24.byPath do
			if Callback(value1) and p23.byPath[i1] == nil then
				table.insert(List, `only after: {i1}`)
			end
		end
		table.sort(List)
		add(p21, `{p22} elements`, List)
	end,
	restsAtTarget = function(p25, p26, p27, p28, List)
		-- upvalues: add (copy)
		local List1 = {}
		
		for _, value in List do
			for i, value1 in p27.byKey do
				local ByKeyEntry = p28.byKey[i]
				
				if value1.testId == value.testId and ByKeyEntry ~= nil and (value1.rect.x ~= ByKeyEntry.rect.x or value1.rect.y ~= ByKeyEntry.rect.y or value1.rect.width ~= ByKeyEntry.rect.width or value1.rect.height ~= ByKeyEntry.rect.height) then
					local ValueRect = value1.rect
					local ByKeyEntryRect = ByKeyEntry.rect
					table.insert(List1, `{i}: rests at {`({math.round(ValueRect.x)},{math.round(ValueRect.y)} {math.round(ValueRect.width)}x{math.round(ValueRect.height)})`}, target {`({math.round(ByKeyEntryRect.x)},{math.round(ByKeyEntryRect.y)} {math.round(ByKeyEntryRect.width)}x{math.round(ByKeyEntryRect.height)})`}`)
				end
			end
		end
		table.sort(List1)
		add(p25, `{p26} rest target`, List1)
	end,
	surfaceIdOf = surfaceIdOf,
	surfacesOf = function(p29, p30)
		-- upvalues: surfaceIdOf (copy)
		local SurfaceName: string = `Surface-{p30}`
		local t = {}
		local t6 = {}
		
		for i in p29.byInstance do
			local SurfaceIdOfResult = surfaceIdOf(i)
			local NoSurfaceIdOfResult = SurfaceIdOfResult == nil
			
			if not NoSurfaceIdOfResult then
				t6[i] = true
				NoSurfaceIdOfResult = SurfaceIdOfResult == SurfaceName
			end
			if not NoSurfaceIdOfResult then
				t[i] = true
			end
		end
		return {
			covered = function(p31): boolean
				-- upvalues: t6 (copy), t (copy), surfaceIdOf (upval), SurfaceName (copy)
				if t6[p31.instance] then
					return t[p31.instance] == true
				else
					local SurfaceIdOfResult = surfaceIdOf(p31.instance)
					
					return SurfaceIdOfResult ~= nil and SurfaceIdOfResult ~= SurfaceName
				end
			end,
			outside = function(p31): boolean
				-- upvalues: t6 (copy), surfaceIdOf (upval)
				return not t6[p31.instance] and surfaceIdOf(p31.instance) == nil
			end
		}
	end
}