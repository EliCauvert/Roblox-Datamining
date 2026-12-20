local Parent = script:FindFirstAncestor("AppShell").Parent
local CreateMeasureBeforeShowModule = require(Parent.LayoutCore.MeasureBeforeShow.createMeasureBeforeShow)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), CreateMeasureBeforeShowModule (copy)
	local t = {}
	local t1 = {}
	local t2 = {}
	
	local function _(Key)
		-- upvalues: t (copy), t1 (copy), t2 (copy)
		local Entry = t[Key]
		
		if Entry ~= nil then
			Entry.reveal.dispose()
			t[Key] = nil
		end
		local Entry1 = t1[Key]
		
		if Entry1 ~= nil then
			Entry1.reveal.dispose()
			t1[Key] = nil
		end
		local Entry2 = t2[Key]
		
		if Entry2 ~= nil then
			Entry2.reveal.dispose()
			t2[Key] = nil
		end
	end
	
	local t3 = {}
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local t4 = {}
	
	local function createLayer(Key)
		-- upvalues: SignalsModule (upval), p1 (copy), Signal (copy), t (copy), t1 (copy), t2 (copy), t3 (copy)
		local config = {
			previous = nil,
			contextKey = "",
			pageKey = "",
			entries = nil,
			closing = {}
		}
		config.entries = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval), Key (copy), Signal (upval), config (copy), t (upval), t1 (upval), t2 (upval), t3 (upval)
			local SurfacesResult = p1.surfaces(p2)
			local AppTransients = if Key == "app" then SurfacesResult.appTransients else SurfacesResult.transients
			Signal(p2)
			local ActivePageKeyResult = p1.activePageKey(p2)
			local Previous = config.previous
			
			if ActivePageKeyResult ~= config.pageKey then
				config.pageKey = ActivePageKeyResult
				local Closing = {}
				local Flag = false
				
				for i, value in config.closing do
					if value.element ~= "spotlight" then
						Closing[i] = value
						continue
					end
					Flag = true
					local Entry = t[i]
					
					if Entry ~= nil then
						Entry.reveal.dispose()
						t[i] = nil
					end
					local Entry1 = t1[i]
					
					if Entry1 ~= nil then
						Entry1.reveal.dispose()
						t1[i] = nil
					end
					local Entry2 = t2[i]
					
					if Entry2 ~= nil then
						Entry2.reveal.dispose()
						t2[i] = nil
					end
				end
				if Flag then
					config.closing = Closing
				end
			end
			if Previous == nil then
				config.previous = AppTransients
				config.contextKey = p1.activeContextKey()
			elseif Previous ~= AppTransients then
				local ActiveContextKeyResult = p1.activeContextKey()
				local IsNotActiveContextKeyResultMatch: boolean = Key == "context" and ActiveContextKeyResult ~= config.contextKey
				local PromotedFromResult = if IsNotActiveContextKeyResultMatch then p1.promotedFrom() else nil
				local t5 = {}
				
				for _, appTransient in AppTransients do
					t5[appTransient.entry.key] = true
				end
				local Flag = false
				
				for _, appTransient1 in AppTransients do
					if appTransient1.element == "spotlight" then
						Flag = true
					end
				end
				local Closing = {}
				
				for i1, value2 in config.closing do
					if t5[i1] or value2.element == "spotlight" and (Flag or IsNotActiveContextKeyResultMatch) then
						if not t5[i1] then
							local Entry1 = t[i1]
							
							if Entry1 ~= nil then
								Entry1.reveal.dispose()
								t[i1] = nil
							end
							local Entry2 = t1[i1]
							
							if Entry2 ~= nil then
								Entry2.reveal.dispose()
								t1[i1] = nil
							end
							local Entry3 = t2[i1]
							
							if Entry3 ~= nil then
								Entry3.reveal.dispose()
								t2[i1] = nil
							end
						end
					else
						Closing[i1] = value2
					end
				end
				for _, value1 in Previous do
					local Key2 = value1.entry.key
					
					if value1.element ~= "sheet" or t5[Key2] then
						if value1.element == "spotlight" and not t5[Key2] and (not IsNotActiveContextKeyResultMatch and not Flag) then
							Closing[Key2] = value1
							continue
						end
						continue
					end
					if t3[Key2] then
						t3[Key2] = nil
					elseif not IsNotActiveContextKeyResultMatch or Key2 == PromotedFromResult then
						Closing[Key2] = value1
					end
				end
				for _, value3 in Previous do
					local Key1 = value3.entry.key
					
					if not t5[Key1] and Closing[Key1] == nil then
						local Entry4 = t[Key1]
						
						if Entry4 ~= nil then
							Entry4.reveal.dispose()
							t[Key1] = nil
						end
						local Entry5 = t1[Key1]
						
						if Entry5 ~= nil then
							Entry5.reveal.dispose()
							t1[Key1] = nil
						end
						local Entry = t2[Key1]
						
						if Entry ~= nil then
							Entry.reveal.dispose()
							t2[Key1] = nil
						end
					end
				end
				config.previous = AppTransients
				config.contextKey = ActiveContextKeyResult
				config.closing = Closing
			end
			return { surfaces = AppTransients, closing = config.closing }
		end, function(p3, p4): boolean
			return p3.surfaces == p4.surfaces and p3.closing == p4.closing
		end)
		
		return config
	end
	
	local _ = function(Key)
		-- upvalues: t5 (copy), createLayer (copy)
		local Entry = t5[Key]
		
		if Entry == nil then
			Entry = createLayer(Key)
			t5[Key] = Entry
		end
		return Entry
	end
	
	local Overlay = nil
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Computed = SignalsModule.createComputed(function(p3): number
		-- upvalues: Signal1 (copy), p1 (copy)
		return if Signal1(p3) then math.max(0, p1.viewportHeight(p3)) else 0
	end)
	local Computed1 = SignalsModule.createComputed(function(p3): number
		-- upvalues: Computed (copy), p1 (copy)
		local ComputedResult: number = Computed(p3)
		
		return if ComputedResult <= 0 then 0 else math.max(0, ComputedResult - math.max(0, p1.keyboardHeight(p3) - p1.safeArea(p3).bottom))
	end)
	
	local function createSheetPresentation(Key)
		-- upvalues: SignalsModule (upval), p1 (copy), CreateMeasureBeforeShowModule (upval), Computed1 (copy)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
		
		local function hasRouteSnapPoints(): boolean?
			-- upvalues: p1 (upval), Key (copy)
			local SurfacesResult = p1.surfaces(false)
			
			for _, value in { SurfacesResult.transients, SurfacesResult.appTransients } do
				for _, value1 in value do
					if value1.entry.key == Key then
						return value1.props.snapPoints ~= nil
					end
				end
			end
			return nil
		end
		
		return {
			scrollingFrame = Signal,
			setScrollingFrame = function(p3)
				-- upvalues: Signal2 (copy)
				Signal2(p3)
			end,
			contentHeight = Signal1,
			setContentHeight = function(p3)
				-- upvalues: Signal2_1 (copy)
				Signal2_1(p3)
			end,
			reveal = CreateMeasureBeforeShowModule({
				shouldHideWatchedRoot = false,
				name = `sheet {Key}`,
				ready = function(): boolean
					-- upvalues: Computed1 (upval), p1 (upval), Key (copy), Signal1 (copy), hasRouteSnapPoints (copy)
					return Computed1(false) > 0 and (if p1.isRevealReady(Key) then Signal1(false) ~= nil or hasRouteSnapPoints() ~= false or not p1.isBottomSheet() else false)
				end
			})
		}
	end
	
	local function closed(Key)
		-- upvalues: t5 (copy), t (copy), t1 (copy), t2 (copy), Signal2 (copy), Signal (copy)
		for _, value in t5 do
			if value.closing[Key] ~= nil then
				local Copy = table.clone(value.closing)
				Copy[Key] = nil
				value.closing = Copy
				local Entry = t[Key]
				
				if Entry ~= nil then
					Entry.reveal.dispose()
					t[Key] = nil
				end
				local Entry1 = t1[Key]
				
				if Entry1 ~= nil then
					Entry1.reveal.dispose()
					t1[Key] = nil
				end
				local Entry2 = t2[Key]
				
				if Entry2 ~= nil then
					Entry2.reveal.dispose()
					t2[Key] = nil
				end
				Signal2(Signal(false) + 1)
			end
		end
	end
	
	return {
		entries = function(Key)
			-- upvalues: t5 (copy), createLayer (copy)
			local Entry = t5[Key]
			
			if Entry == nil then
				Entry = createLayer(Key)
				t5[Key] = Entry
			end
			return Entry.entries
		end,
		markSelfClosed = function(Key)
			-- upvalues: t3 (copy)
			t3[Key] = true
		end,
		sheetClosed = function(Key)
			-- upvalues: closed (copy)
			closed(Key)
		end,
		spotlightClosed = function(Key)
			-- upvalues: closed (copy)
			closed(Key)
		end,
		closingSpotlights = SignalsModule.createComputed(function(p3)
			-- upvalues: t5 (copy), createLayer (copy)
			local List = {}
			
			for _, value in { "context", "app" } do
				local Entry = t5[value]
				
				if Entry == nil then
					Entry = createLayer(value)
					t5[value] = Entry
				end
				for _, value1 in Entry.entries(p3).closing do
					if value1.element == "spotlight" then
						table.insert(List, value1.entry)
					end
				end
			end
			return List
		end, function(List, p4): boolean
			if #List ~= #p4 then
				return false
			end
			for i, value in List do
				if p4[i] ~= value then
					return false
				end
			end
			return true
		end),
		sheet = function(Key)
			-- upvalues: t (copy), createSheetPresentation (copy)
			local Entry = t[Key]
			
			if Entry == nil then
				Entry = createSheetPresentation(Key)
				t[Key] = Entry
			end
			return Entry
		end,
		dialog = function(Key)
			-- upvalues: t1 (copy), CreateMeasureBeforeShowModule (upval), p1 (copy)
			local Entry = t1[Key]
			
			if Entry == nil then
				Entry = {
					reveal = CreateMeasureBeforeShowModule({
						shouldHideWatchedRoot = false,
						name = `dialog {Key}`,
						ready = function()
							-- upvalues: p1 (upval), Key (copy)
							return p1.isRevealReady(Key)
						end
					})
				}
				t1[Key] = Entry
			end
			return Entry
		end,
		spotlight = function(Key, p5)
			-- upvalues: t2 (copy), CreateMeasureBeforeShowModule (upval), p1 (copy)
			local Entry = t2[Key]
			
			if Entry == nil then
				Entry = {
					reveal = CreateMeasureBeforeShowModule({
						followsSizeAfterRest = true,
						name = `spotlight {Key}`,
						anchor = p1.spotlightAnchor(p5),
						ready = function()
							-- upvalues: p1 (upval), Key (copy)
							return p1.isRevealReady(Key)
						end
					})
				}
				t2[Key] = Entry
			end
			return Entry
		end,
		discardUnshownSpotlight = function(Key)
			-- upvalues: t5 (copy), t2 (copy)
			for _, value in t5 do
				if value.closing[Key] ~= nil then return end
				local Previous = value.previous or {}
				for _, value1 in Previous do
					if value1.entry.key == Key then return end
				end
			end
			local Entry = t2[Key]
			
			if Entry ~= nil then
				Entry.reveal.dispose()
				t2[Key] = nil
			end
		end,
		overlayHeight = Computed1,
		screenHeight = Computed,
		setOverlay = function(Value)
			-- upvalues: Overlay (ref), Signal2_1 (copy)
			Overlay = Value
			Signal2_1(true)
			
			return function()
				-- upvalues: Overlay (upval), Value (copy), Signal2_1 (upval)
				if Overlay == Value then
					Overlay = nil
					Signal2_1(false)
				end
			end
		end,
		destroy = function()
			-- upvalues: Overlay (ref), t (copy), t1 (copy), t2 (copy)
			Overlay = nil
			
			for i in t do
				local Entry = t[i]
				
				if Entry ~= nil then
					Entry.reveal.dispose()
					t[i] = nil
				end
				local Entry1 = t1[i]
				
				if Entry1 ~= nil then
					Entry1.reveal.dispose()
					t1[i] = nil
				end
				local Entry2 = t2[i]
				
				if Entry2 ~= nil then
					Entry2.reveal.dispose()
					t2[i] = nil
				end
			end
			for i1 in t1 do
				local Entry = t[i1]
				
				if Entry ~= nil then
					Entry.reveal.dispose()
					t[i1] = nil
				end
				local Entry3 = t1[i1]
				
				if Entry3 ~= nil then
					Entry3.reveal.dispose()
					t1[i1] = nil
				end
				local Entry4 = t2[i1]
				
				if Entry4 ~= nil then
					Entry4.reveal.dispose()
					t2[i1] = nil
				end
			end
			for i2 in t2 do
				local Entry = t[i2]
				
				if Entry ~= nil then
					Entry.reveal.dispose()
					t[i2] = nil
				end
				local Entry5 = t1[i2]
				
				if Entry5 ~= nil then
					Entry5.reveal.dispose()
					t1[i2] = nil
				end
				local Entry6 = t2[i2]
				
				if Entry6 ~= nil then
					Entry6.reveal.dispose()
					t2[i2] = nil
				end
			end
		end
	}
end