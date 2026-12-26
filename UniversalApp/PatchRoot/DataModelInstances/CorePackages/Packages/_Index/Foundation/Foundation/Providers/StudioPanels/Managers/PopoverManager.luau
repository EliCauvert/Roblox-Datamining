-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 10.3ms ]]

local HttpService = game:GetService("HttpService")
local Foundation = script:FindFirstAncestor("Foundation")
local FlagsModule = require(Foundation.Utility.Flags)
local StudioUriModule = require(Foundation.Utility.Plugin.StudioUri)
local _ = require(script.Parent.Parent.Types)

local function bindToClose(PluginGui, Function) --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	if PluginGui:IsA("PluginGui") then
		PluginGui:BindToClose(Function)
	end
end

local function isStrictDescendantOf(Active, p1, p2): boolean --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	local ParentPopoverId = p2.parentPopoverId
	while ParentPopoverId do
		if ParentPopoverId == p1.id then
			return true
		end
		local ActiveEntry = Active[ParentPopoverId]
		
		if not ActiveEntry then break end
		ParentPopoverId = ActiveEntry.parentPopoverId
	end
	return false
end

local Module = {}
Module.__index = Module

function Module.new(_plugin, _uriScope)
	-- upvalues: Module (copy), StudioUriModule (copy), FlagsModule (copy)
	local Meta = setmetatable({}, Module)
	Meta._uriScope = _uriScope
	Meta._plugin = _plugin
	Meta._panels = _plugin:GetPluginComponent("Panels")
	Meta._pluginUri = StudioUriModule.wrap(_plugin:GetUri())
	Meta._active = {}
	Meta._pool = {}
	Meta._didPrewarm = false
	
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		Meta._destroyed = false
	end
	return Meta
end

function Module:openAtAsync(Tbl, p3, p4, p5, Enabled, p6)
	-- upvalues: FlagsModule (copy), StudioUriModule (copy)
	local AcquirePanelAsyncResult = self:_acquirePanelAsync(p3, if p4 == nil then 0 else p4, p5, Enabled == true)
	AcquirePanelAsyncResult.panel.Enabled = false
	self._panels:SetAttachmentAsync(AcquirePanelAsyncResult.uri, {
		TargetWidgetUri = Tbl.targetWidgetUri,
		TargetAnchorPoint = Tbl.targetAnchorPoint,
		SubjectAnchorPoint = Tbl.subjectAnchorPoint,
		Offset = Tbl.offset
	})
	local v1: Vector2? = nil
	
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		local p7 = p6 or Vector2.new(0, 0)
		v1 = Vector2.new(math.ceil((math.min(3000, p7.X))), (math.ceil((math.min(3000, p7.Y)))))
		self._panels:SetSizeAsync(AcquirePanelAsyncResult.uri, v1)
	else
		self._panels:SetSizeAsync(AcquirePanelAsyncResult.uri, Vector2.new(0, 0))
	end
	AcquirePanelAsyncResult.panel.Enabled = true
	AcquirePanelAsyncResult.open = true
	
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		AcquirePanelAsyncResult.openingThread = nil
	end
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		local Generation = AcquirePanelAsyncResult.generation
		local Copy = table.clone(Tbl)
		local v2: Vector2 = v1
		local Count = 0
		local Count1 = 0
		
		return {
			container = AcquirePanelAsyncResult.panel,
			popoverId = AcquirePanelAsyncResult.id,
			setSizeAsync = function(Vector)
				-- upvalues: AcquirePanelAsyncResult (copy), Generation (copy), v2 (ref), Count1 (ref), self (copy)
				if AcquirePanelAsyncResult.generation ~= Generation or not AcquirePanelAsyncResult.open then return end
				local _Vector2 = Vector2.new(math.ceil((math.min(3000, Vector.X))), (math.ceil((math.min(3000, Vector.Y)))))
				
				if v2 == _Vector2 then return end
				v2 = nil
				Count1 += 1
				local Count: number = Count1
				self._panels:SetSizeAsync(AcquirePanelAsyncResult.uri, _Vector2)
				
				if Count1 == Count then
					v2 = _Vector2
				end
			end,
			updateAsync = function(Tbl)
				-- upvalues: AcquirePanelAsyncResult (copy), Generation (copy), Copy (ref), StudioUriModule (upval), Count (ref), self (copy)
				if AcquirePanelAsyncResult.generation ~= Generation or not AcquirePanelAsyncResult.open then return end
				if Copy and StudioUriModule.equals(Copy.targetWidgetUri, Tbl.targetWidgetUri) and Copy.targetAnchorPoint == Tbl.targetAnchorPoint and Copy.subjectAnchorPoint == Tbl.subjectAnchorPoint and Copy.offset == Tbl.offset then return end
				local Copy1 = table.clone(Tbl)
				Copy = nil
				Count += 1
				local Count1: number = Count
				self._panels:SetAttachmentAsync(AcquirePanelAsyncResult.uri, {
					TargetWidgetUri = Copy1.targetWidgetUri,
					TargetAnchorPoint = Copy1.targetAnchorPoint,
					SubjectAnchorPoint = Copy1.subjectAnchorPoint,
					Offset = Copy1.offset
				})
				
				if Count == Count1 then
					Copy = Copy1
				end
			end,
			close = function()
				-- upvalues: self (copy), AcquirePanelAsyncResult (copy), Generation (copy)
				self:_closePopover(AcquirePanelAsyncResult, true, Generation)
			end
		}
	else
		local Generation1 = AcquirePanelAsyncResult.generation
		
		return {
			container = AcquirePanelAsyncResult.panel,
			popoverId = AcquirePanelAsyncResult.id,
			setSizeAsync = function(Vector)
				-- upvalues: AcquirePanelAsyncResult (copy), Generation1 (copy), self (copy)
				if AcquirePanelAsyncResult.generation == Generation1 and AcquirePanelAsyncResult.open then
					self._panels:SetSizeAsync(AcquirePanelAsyncResult.uri, Vector2.new(math.ceil((math.min(3000, Vector.X))), (math.ceil((math.min(3000, Vector.Y))))))
				end
			end,
			updateAsync = function(p8)
				-- upvalues: AcquirePanelAsyncResult (copy), Generation1 (copy), self (copy)
				if AcquirePanelAsyncResult.generation == Generation1 and AcquirePanelAsyncResult.open and AcquirePanelAsyncResult.uri then
					self._panels:SetAttachmentAsync(AcquirePanelAsyncResult.uri, {
						TargetWidgetUri = p8.targetWidgetUri,
						TargetAnchorPoint = p8.targetAnchorPoint,
						SubjectAnchorPoint = p8.subjectAnchorPoint,
						Offset = p8.offset
					})
				end
			end,
			close = function()
				-- upvalues: self (copy), AcquirePanelAsyncResult (copy), Generation1 (copy)
				self:_closePopover(AcquirePanelAsyncResult, true, Generation1)
			end
		}
	end
end

function Module:_createPanelAsync(Id, Depth: number, Focusable)
	-- upvalues: FlagsModule (copy), StudioUriModule (copy)
	local QWidgetPluginGui = self._plugin:CreateQWidgetPluginGui(Id, {
		Tooltip = true,
		Transparent = true,
		Resizable = true,
		Id = Id,
		InitialEnabled = not FlagsModule.FoundationPopoverPluginPoolReclaim,
		Focusable = Focusable,
		Title = Id,
		ZIndex = Depth + 200
	})
	QWidgetPluginGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	
	return QWidgetPluginGui, StudioUriModule.join(self._pluginUri, { Category = "Panels", ItemId = Id })
end

function Module._makePopoverId(p3): string
	-- upvalues: HttpService (copy)
	return `Popovers{if p3._uriScope then `/{p3._uriScope}` else ""}/{HttpService:GenerateGUID(false)}`
end

function Module:_createPopoverAsync(Id, Depth, IsFocusable)
	-- upvalues: FlagsModule (copy), bindToClose (copy)
	local PanelAsync, PanelAsync2 = self:_createPanelAsync(Id, Depth, IsFocusable)
	
	if FlagsModule.FoundationPopoverPluginPoolReclaim and self._destroyed then
		PanelAsync:Destroy()
		error("PopoverManager is destroyed")
	end
	local Data = {
		open = false,
		generation = 0,
		parentPopoverId = nil,
		onClose = nil,
		id = Id,
		uri = PanelAsync2,
		panel = PanelAsync,
		depth = Depth,
		isFocusable = IsFocusable
	}
	
	local function v27()
		-- upvalues: self (copy), Data (copy)
		self:_closePopover(Data, false, Data.generation)
	end
	
	
	bindToClose(PanelAsync, v27)
	if PanelAsync:IsA("PluginGui") then
		PanelAsync.InputBegan:Connect(function(Input)
			-- upvalues: Data (copy), self (copy)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 and Data.open then
				self:_closeChildPopovers(Data)
			end
		end)
	end
	return Data
end

function Module:_createTrackedPopoverAsync(PopoverId, p4, p5)
	local CurrentThread = coroutine.running()
	local Flag = false
	local Flag1 = false
	local v1 = false
	local v2 = nil
	task.spawn(function()
		-- upvalues: v1 (ref), v2 (ref), self (copy), PopoverId (copy), p4 (copy), p5 (copy), Flag (ref), CurrentThread (copy), Flag1 (ref)
		v1, v32 = pcall(self._createPopoverAsync, self, PopoverId, p4, p5)
		Flag = true
		
		if v1 then
			local v3 = v2
			v3.openingThread = CurrentThread
			self._active[PopoverId] = v3
			
			if coroutine.status(CurrentThread) == "dead" then
				self:_closePopover(v3, true, v3.generation)
			end
		end
		if Flag1 and coroutine.status(CurrentThread) == "suspended" then
			task.spawn(CurrentThread)
		end
	end)
	
	if not Flag then
		Flag1 = true
		coroutine.yield()
	end
	if not v1 then
		error(v2)
	end
	self._active[PopoverId] = nil
	v2.openingThread = nil
	
	return v2
end

function Module:_activatePopover(Removed, OnClose, ParentPopoverId)
	-- upvalues: FlagsModule (copy)
	Removed.generation += 1
	Removed.onClose = OnClose
	Removed.parentPopoverId = ParentPopoverId
	Removed.open = false
	
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		Removed.openingThread = coroutine.running()
	end
	self._active[Removed.id] = Removed
end

function Module:_reclaimAbandonedPopovers()
	local List = {}
	
	for _, Value in self._active do
		local OpeningThread = Value.openingThread
		
		if OpeningThread and coroutine.status(OpeningThread) == "dead" then
			table.insert(List, Value)
		end
	end
	for _, Value in List do
		self:_closePopover(Value, true, Value.generation)
	end
end

function Module:_tryAcquireFromPool(OnClose, p4, ParentPopoverId, IsFocusable)
	local PoolEntry = self._pool[p4]
	local Removed = nil
	
	if PoolEntry then
		for i = #PoolEntry, 1, -1 do
			if PoolEntry[i].isFocusable ~= IsFocusable then
				continue
			end
			Removed = table.remove(PoolEntry, i)
			break
		end
	end
	if Removed then
		self:_activatePopover(Removed, OnClose, ParentPopoverId)
		
		return Removed
	else
		return nil
	end
end

function Module:_acquirePanelAsync(OnClose, Depth, ParentPopoverId, IsFocusable)
	-- upvalues: FlagsModule (copy)
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		if self._destroyed then
			error("PopoverManager is destroyed")
		end
		self:_reclaimAbandonedPopovers()
	end
	local TryAcquireFromPoolResult = self:_tryAcquireFromPool(OnClose, Depth, ParentPopoverId, IsFocusable)
	
	if TryAcquireFromPoolResult then
		return TryAcquireFromPoolResult
	else
		local PopoverId = self:_makePopoverId()
		local TrackedPopoverAsync = if FlagsModule.FoundationPopoverPluginPoolReclaim then self:_createTrackedPopoverAsync(PopoverId, Depth, IsFocusable) else self:_createPopoverAsync(PopoverId, Depth, IsFocusable)
		self:_activatePopover(TrackedPopoverAsync, OnClose, ParentPopoverId)
		
		return TrackedPopoverAsync
	end
end

function Module:prewarmPoolAsync(p5: number)
	-- upvalues: FlagsModule (copy)
	if FlagsModule.FoundationPopoverPluginPoolReclaim and self._destroyed then return end
	if self._didPrewarm then return end
	for i = 0, math.max(0, p5) do
		if self._pool[i] == nil then
			self._pool[i] = {}
		end
		local PoolEntry = self._pool[i]
		
		if #PoolEntry == 0 then
			local TrackedPopoverAsync = if FlagsModule.FoundationPopoverPluginPoolReclaim then self:_createTrackedPopoverAsync(self:_makePopoverId(), i, false) else self:_createPopoverAsync(self:_makePopoverId(), i, false)
			TrackedPopoverAsync.panel.Enabled = false
			table.insert(PoolEntry, TrackedPopoverAsync)
		end
	end
	self._didPrewarm = true
end

function Module:_closeChildPopovers(p6)
	-- upvalues: isStrictDescendantOf (copy)
	local List = {}
	
	for _, Value in self._active do
		if Value.open and Value.id ~= p6.id then
			local Active = self._active
			local IsStrictDescendantOf: boolean = isStrictDescendantOf(Active, p6, Value)
			if IsStrictDescendantOf then
				table.insert(List, Value)
			end
		end
	end
	for _, Value in List do
		self:_closePopover(Value)
	end
end

function Module:_closePopover(AcquirePanelAsyncResult, p7, Generation)
	-- upvalues: FlagsModule (copy)
	if Generation ~= nil and AcquirePanelAsyncResult.generation ~= Generation then return end
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		if self._active[AcquirePanelAsyncResult.id] ~= AcquirePanelAsyncResult then return end
		local OpeningThread = AcquirePanelAsyncResult.openingThread
		
		if OpeningThread then
			if coroutine.status(OpeningThread) == "suspended" then
				task.cancel(OpeningThread)
			end
			AcquirePanelAsyncResult.openingThread = nil
		end
		AcquirePanelAsyncResult.open = false
		AcquirePanelAsyncResult.panel.Enabled = false
		self._active[AcquirePanelAsyncResult.id] = nil
		local OnCloseFunction: () -> () = AcquirePanelAsyncResult.onClose
		AcquirePanelAsyncResult.onClose = nil
		local Depth = AcquirePanelAsyncResult.depth
		
		if not self._pool[Depth] then
			self._pool[Depth] = {}
		end
		table.insert(self._pool[Depth], AcquirePanelAsyncResult)
		
		if not p7 and OnCloseFunction then
			OnCloseFunction()
		end
	else
		if not AcquirePanelAsyncResult.open then return end
		AcquirePanelAsyncResult.open = false
		AcquirePanelAsyncResult.panel.Enabled = false
		
		if not p7 and AcquirePanelAsyncResult.onClose then
			AcquirePanelAsyncResult.onClose()
		end
		self._active[AcquirePanelAsyncResult.id] = nil
		local Depth = AcquirePanelAsyncResult.depth
		
		if not self._pool[Depth] then
			self._pool[Depth] = {}
		end
		table.insert(self._pool[Depth], AcquirePanelAsyncResult)
	end
end

function Module:closeAll()
	local List = {}
	
	for _, Value in self._active do
		table.insert(List, Value)
	end
	for _, Value1 in List do
		self:_closePopover(Value1)
	end
end

function Module:destroy()
	-- upvalues: FlagsModule (copy)
	if FlagsModule.FoundationPopoverPluginPoolReclaim then
		self._destroyed = true
		self:_reclaimAbandonedPopovers()
	end
	self:closeAll()
	
	for _, Value in self._pool do
		for _, Value1 in Value do
			if Value1.panel then
				Value1.panel:Destroy()
			end
		end
	end
	self._pool = {}
end

return Module