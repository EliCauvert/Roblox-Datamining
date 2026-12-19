local ImpressionsErrorsModule = require(script.Parent.Generated.ImpressionsErrors)
local ImpressionsConstantsModule = require(script.Parent.ImpressionsConstants)
local config = { __mode = "k" }
local ImpressionsImpressionFrames = require(script:FindFirstAncestor("Impressions").Parent.Host.hostScoped)("Impressions.impressionFrames", function(_)
	-- upvalues: config (copy)
	local self = setmetatable({}, config)
	local self1 = setmetatable({}, config)
	local self2 = setmetatable({}, config)
	local self3 = setmetatable({}, config)
	local RowCountByEntry = {}
	
	return {
		issued = self,
		retired = self1,
		ownerOf = self2,
		rowRoots = self3,
		rowCountByEntry = RowCountByEntry,
		dispose = function()
			-- upvalues: self (copy), self1 (copy), self2 (copy), self3 (copy), RowCountByEntry (copy)
			table.clear(self)
			table.clear(self1)
			table.clear(self2)
			table.clear(self3)
			table.clear(RowCountByEntry)
		end
	}
end)

local function tables()
	-- upvalues: ImpressionsImpressionFrames (copy)
	return ImpressionsImpressionFrames.get()
end

local function isCounted(First): boolean
	return not First.releasing and (First.isEnabled and First.stamp == First.surface.stamp)
end

local function _(First): boolean
	return First.previous ~= nil or First.surface.first == First
end

local _ = function(First)
	local Surface = First.surface
	local Last = Surface.last
	First.previous = Last
	First.next = nil
	
	if Last then
		Last.next = First
	else
		Surface.first = First
	end
	Surface.last = First
end

local _ = function(First)
	local Surface = First.surface
	local Previous = First.previous
	local Next = First.next
	
	if Previous then
		Previous.next = Next
	else
		Surface.first = Next
	end
	if Next then
		Next.previous = Previous
	else
		Surface.last = Previous
	end
	First.previous = nil
	First.next = nil
end

local _ = function(First, First1)
	local Surface = First.surface
	local Previous = First.previous
	local Next = First.next
	First1.previous = Previous
	First1.next = Next
	
	if Previous then
		Previous.next = First1
	else
		Surface.first = First1
	end
	if Next then
		Next.previous = First1
	else
		Surface.last = First1
	end
	First.previous = nil
	First.next = nil
end

local _ = function(First)
	if First.surface.last == First or First.previous == nil and First.surface.first ~= First then return end
	local Surface = First.surface
	local Previous = First.previous
	local Next = First.next
	
	if Previous then
		Previous.next = Next
	else
		Surface.first = Next
	end
	if Next then
		Next.previous = Previous
	else
		Surface.last = Previous
	end
	First.previous = nil
	First.next = nil
	local Surface1 = First.surface
	local Last = Surface1.last
	First.previous = Last
	First.next = nil
	
	if Last then
		Last.next = First
	else
		Surface1.first = First
	end
	Surface1.last = First
end

local function retag(First, Tag, Index)
	-- upvalues: ImpressionsConstantsModule (copy)
	local FirstInstance = First.instance
	local Tag1 = First.tag
	
	if Tag1 ~= Tag then
		local CollectionService = game:GetService("CollectionService")
		
		if Tag1 == nil then
			FirstInstance:SetAttribute(ImpressionsConstantsModule.ItemIndex, Index)
			
			if Tag ~= nil and not CollectionService:HasTag(FirstInstance, Tag) then
				CollectionService:AddTag(FirstInstance, Tag)
				
				if First.surface.last ~= First and (First.previous ~= nil or First.surface.first == First) then
					local Surface = First.surface
					local Previous = First.previous
					local Next = First.next
					
					if Previous then
						Previous.next = Next
					else
						Surface.first = Next
					end
					if Next then
						Next.previous = Previous
					else
						Surface.last = Previous
					end
					First.previous = nil
					First.next = nil
					local Surface1 = First.surface
					local Last = Surface1.last
					First.previous = Last
					First.next = nil
					
					if Last then
						Last.next = First
					else
						Surface1.first = First
					end
					Surface1.last = First
				end
			end
		else
			CollectionService:RemoveTag(FirstInstance, Tag1)
			
			if Tag == nil then
				FirstInstance:SetAttribute(ImpressionsConstantsModule.ItemIndex, nil)
			else
				if First.index ~= Index then
					FirstInstance:SetAttribute(ImpressionsConstantsModule.ItemIndex, Index)
				end
				CollectionService:AddTag(FirstInstance, Tag)
				
				if First.surface.last ~= First and (First.previous ~= nil or First.surface.first == First) then
					local Surface = First.surface
					local Previous = First.previous
					local Next = First.next
					
					if Previous then
						Previous.next = Next
					else
						Surface.first = Next
					end
					if Next then
						Next.previous = Previous
					else
						Surface.last = Previous
					end
					First.previous = nil
					First.next = nil
					local Surface2 = First.surface
					local Last = Surface2.last
					First.previous = Last
					First.next = nil
					
					if Last then
						Last.next = First
					else
						Surface2.first = First
					end
					Surface2.last = First
				end
			end
		end
		First.tag = Tag
		
		return
	elseif Tag ~= nil and First.index ~= Index then
		FirstInstance:SetAttribute(ImpressionsConstantsModule.ItemIndex, Index)
	end
end

local function untag(OwnerOfEntry)
	-- upvalues: ImpressionsImpressionFrames (copy), ImpressionsConstantsModule (copy)
	local GetResult = ImpressionsImpressionFrames.get()
	
	if OwnerOfEntry.tag ~= nil and GetResult.ownerOf[OwnerOfEntry.instance] == OwnerOfEntry then
		game:GetService("CollectionService"):RemoveTag(OwnerOfEntry.instance, OwnerOfEntry.tag)
		OwnerOfEntry.instance:SetAttribute(ImpressionsConstantsModule.ItemIndex, nil)
	end
	OwnerOfEntry.tag = nil
	
	if GetResult.ownerOf[OwnerOfEntry.instance] == OwnerOfEntry then
		GetResult.ownerOf[OwnerOfEntry.instance] = nil
	end
end

local _ = function(First)
	if First.releasing then return end
	local Surface = First.surface
	
	if not First.releasing and (First.isEnabled and First.stamp == First.surface.stamp) then
		Surface.currentCount -= 1
	end
	First.releasing = true
	table.insert(Surface.releaseQueue, First)
	
	if not Surface.isDisposed then
		Surface.frameEffect()
	end
end

local _ = function(First)
	First.releasing = false
	
	if not First.releasing and (First.isEnabled and First.stamp == First.surface.stamp) then
		local Surface = First.surface
		Surface.currentCount += 1
	end
end

local function newEntry(Surface, p1, Stamp)
	-- upvalues: ImpressionsImpressionFrames (copy)
	local GetResult = ImpressionsImpressionFrames.get()
	local OwnerOfEntry = GetResult.ownerOf[p1]
	local First = {
		isEnabled = false,
		releasing = false,
		row = nil,
		previous = nil,
		next = nil,
		instance = p1,
		surface = Surface,
		stamp = Stamp,
		index = if OwnerOfEntry then OwnerOfEntry.index else 0,
		tag = if OwnerOfEntry then OwnerOfEntry.tag else nil,
		effectFire = Surface.fires
	}
	
	if OwnerOfEntry then
		OwnerOfEntry.tag = nil
	end
	GetResult.ownerOf[p1] = First
	
	if OwnerOfEntry == nil or OwnerOfEntry.surface ~= Surface or OwnerOfEntry.previous == nil and OwnerOfEntry.surface.first ~= OwnerOfEntry then
		local Surface1 = First.surface
		local Last = Surface1.last
		First.previous = Last
		First.next = nil
		
		if Last then
			Last.next = First
		else
			Surface1.first = First
		end
		Surface1.last = First
		
		return First
	else
		local Surface2 = OwnerOfEntry.surface
		local Previous = OwnerOfEntry.previous
		local Next = OwnerOfEntry.next
		First.previous = Previous
		First.next = Next
		
		if Previous then
			Previous.next = First
		else
			Surface2.first = First
		end
		if Next then
			Next.previous = First
		else
			Surface2.last = First
		end
		OwnerOfEntry.previous = nil
		OwnerOfEntry.next = nil
		
		return First
	end
end

local _ = function()
	-- upvalues: ImpressionsErrorsModule (copy)
	ImpressionsErrorsModule.report("forgedStamp", "Impressions: an item frame got a stamp core did not issue; the frame is not counted", { source = "ImpressionsForgedStamp" })
end

local function bind(First)
	-- upvalues: ImpressionsImpressionFrames (copy), ImpressionsErrorsModule (copy), newEntry (copy), retag (copy)
	local FirstInstance = First.instance
	local Stamp = First.stamp
	local Entry = First.entry
	
	if FirstInstance == nil then return end
	if Stamp == nil then
		if Entry then
			if not Entry.releasing then
				local Surface = Entry.surface
				
				if not Entry.releasing and (Entry.isEnabled and Entry.stamp == Entry.surface.stamp) then
					Surface.currentCount -= 1
				end
				Entry.releasing = true
				table.insert(Surface.releaseQueue, Entry)
				
				if not Surface.isDisposed then
					Surface.frameEffect()
				end
			end
			First.entry = nil
		end
		return
	else
		local IssuedEntry = ImpressionsImpressionFrames.get().issued[Stamp]
		
		if IssuedEntry == nil or IssuedEntry.surface.isDisposed then
			if IssuedEntry == nil and not ImpressionsImpressionFrames.get().retired[Stamp] then
				ImpressionsErrorsModule.report("forgedStamp", "Impressions: an item frame got a stamp core did not issue; the frame is not counted", { source = "ImpressionsForgedStamp" })
			end
			if Entry then
				if not Entry.releasing then
					local Surface1 = Entry.surface
					
					if not Entry.releasing and (Entry.isEnabled and Entry.stamp == Entry.surface.stamp) then
						Surface1.currentCount -= 1
					end
					Entry.releasing = true
					table.insert(Surface1.releaseQueue, Entry)
					
					if not Surface1.isDisposed then
						Surface1.frameEffect()
					end
				end
				First.entry = nil
			end
			return
		else
			local Surface = IssuedEntry.surface
			
			if Entry ~= nil and (Entry.surface ~= Surface or Entry.instance ~= FirstInstance) then
				if not Entry.releasing then
					local Surface2 = Entry.surface
					
					if not Entry.releasing and (Entry.isEnabled and Entry.stamp == Entry.surface.stamp) then
						Surface2.currentCount -= 1
					end
					Entry.releasing = true
					table.insert(Surface2.releaseQueue, Entry)
					
					if not Surface2.isDisposed then
						Surface2.frameEffect()
					end
				end
				Entry = nil
			end
			local Entry1 = nil
			if Entry == nil then
				Entry1 = newEntry(Surface, FirstInstance, Stamp)
				First.entry = Entry1
			else
				Entry1 = Entry
				
				if Entry1.releasing then
					Entry1.releasing = false
					
					if not Entry1.releasing and (Entry1.isEnabled and Entry1.stamp == Entry1.surface.stamp) then
						local Surface3 = Entry1.surface
						Surface3.currentCount += 1
					end
				end
			end
			local IsStampMatch: boolean = not Entry1.releasing and (Entry1.isEnabled and Entry1.stamp == Entry1.surface.stamp)
			Entry1.stamp = Stamp
			retag(Entry1, if First.isEnabled then IssuedEntry.tag else nil, First.index)
			Entry1.index = First.index
			Entry1.isEnabled = First.isEnabled
			local IsStampMatch1: boolean = not Entry1.releasing and (Entry1.isEnabled and Entry1.stamp == Entry1.surface.stamp)
			
			if IsStampMatch1 ~= IsStampMatch then
				Surface.currentCount += if IsStampMatch1 then 1 else -1
			end
			Entry1.effectFire = Surface.fires
			Surface.frameEffect()
		end
	end
end

local function setInstance(First, p1)
	-- upvalues: bind (copy)
	local Entry = First.entry
	
	if p1 == nil then
		First.instance = nil
		
		if Entry then
			if Entry.releasing then return end
			local Surface = Entry.surface
			
			if not Entry.releasing and (Entry.isEnabled and Entry.stamp == Entry.surface.stamp) then
				Surface.currentCount -= 1
			end
			Entry.releasing = true
			table.insert(Surface.releaseQueue, Entry)
			
			if not Surface.isDisposed then
				Surface.frameEffect()
			end
		end
		return
	else
		First.instance = p1
		
		if Entry == nil or Entry.instance ~= p1 then
			if Entry ~= nil then
				if not Entry.releasing then
					local Surface = Entry.surface
					
					if not Entry.releasing and (Entry.isEnabled and Entry.stamp == Entry.surface.stamp) then
						Surface.currentCount -= 1
					end
					Entry.releasing = true
					table.insert(Surface.releaseQueue, Entry)
					
					if not Surface.isDisposed then
						Surface.frameEffect()
					end
				end
				First.entry = nil
			end
			if First.stamp ~= nil then
				bind(First)
			end
			return
		elseif Entry.releasing then
			Entry.releasing = false
			
			if not Entry.releasing and (Entry.isEnabled and Entry.stamp == Entry.surface.stamp) then
				local Surface = Entry.surface
				Surface.currentCount += 1
			end
		end
	end
end

local ImpressionFramesModule = {
	setInstance = setInstance,
	newSlot = function()
		-- upvalues: setInstance (copy)
		local v1 = nil
		v1 = {
			__frameSlot = true,
			instance = nil,
			stamp = nil,
			index = 0,
			isEnabled = false,
			entry = nil,
			ref = function(p1)
				-- upvalues: setInstance (upval), v1 (ref)
				setInstance(v1, p1)
			end
		}
		
		return v1
	end,
	noopRef = function(_) end,
	write = function(First, Stamp, Index, IsEnabled)
		-- upvalues: bind (copy)
		First.stamp = Stamp
		First.index = Index
		First.isEnabled = IsEnabled
		bind(First)
	end,
	issueStamp = function(First, Tag)
		-- upvalues: ImpressionsImpressionFrames (copy)
		local Stamp = { __impressionStamp = true }
		ImpressionsImpressionFrames.get().issued[Stamp] = { surface = First, tag = Tag }
		First.stamp = Stamp
		First.tag = Tag
		First.currentCount = 0
		
		return Stamp
	end,
	clearStamp = function(First)
		First.stamp = nil
		First.tag = nil
		First.currentCount = 0
	end
}

function ImpressionFramesModule.retireStamp(p1)
	-- upvalues: ImpressionsImpressionFrames (copy), ImpressionFramesModule (copy)
	local Stamp = p1.stamp
	
	if Stamp ~= nil then
		local GetResult = ImpressionsImpressionFrames.get()
		GetResult.issued[Stamp] = nil
		GetResult.retired[Stamp] = true
	end
	ImpressionFramesModule.clearStamp(p1)
end

function ImpressionFramesModule.processReleases(p1)
	-- upvalues: untag (copy)
	local ReleaseQueue = p1.releaseQueue
	
	for _, First in ReleaseQueue do
		if First.releasing then
			untag(First)
			
			if First.previous ~= nil or First.surface.first == First then
				local Surface = First.surface
				local Previous = First.previous
				local Next = First.next
				
				if Previous then
					Previous.next = Next
				else
					Surface.first = Next
				end
				if Next then
					Next.previous = Previous
				else
					Surface.last = Previous
				end
				First.previous = nil
				First.next = nil
			end
		end
	end
	table.clear(ReleaseQueue)
end

function ImpressionFramesModule.releaseAll(p2)
	-- upvalues: ImpressionFramesModule (copy)
	local First = p2.first
	while First ~= nil do
		if not First.releasing then
			First.releasing = true
			table.insert(p2.releaseQueue, First)
		end
		First = First.next
	end
	p2.currentCount = 0
	ImpressionFramesModule.processReleases(p2)
end

ImpressionFramesModule.tables = tables
ImpressionFramesModule.isCounted = isCounted

return ImpressionFramesModule