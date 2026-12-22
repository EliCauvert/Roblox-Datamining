local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationChromeErrorsModule = require(Components.Parent.Generated.FoundationChromeErrors)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SignalsModule = require(Parent.Signals)
local ArtAtTravelFunction = require(Parent.AppChrome.deriveHeaderArt).artAtTravel
local BoundModule = require(Components.Parent.bound)
local ReturnAffordancePlaceModule = require(Components.Parent.returnAffordancePlace)
local FoundationChrome = require(Parent.Host.createLogger)("FoundationChrome")
local config = { position = UDim2.new(), size = UDim2.new() }

local function _()
	return nil
end

local _ = function()
	-- upvalues: config (copy)
	return config
end

local function fullyShown(): number
	return 1
end

local _ = function(p1, p2): boolean
	return if p1 == nil or p2 == nil then p1 == p2 else p1.position == p2.position and p1.size == p2.size and p1.isClose == p2.isClose
end

local function missingWidgets(p1, HasWidgets)
	if HasWidgets or not p1.visible then
		return nil
	end
	local List = {}
	
	if p1.titleWidget ~= nil then
		table.insert(List, `the title widget "{p2.titleWidget}"`)
	end
	for _, value in p1.trailing do
		if value.kind ~= "custom" then
			table.insert(List, `the app action "{value.id}"`)
		end
	end
	return if #List > 0 then table.concat(List, ", ") else nil
end

return function(p2)
	-- upvalues: fullyShown (copy), SignalsModule (copy), ArtAtTravelFunction (copy), config (copy), GetStoreModule (copy), ReturnAffordancePlaceModule (copy), missingWidgets (copy), FoundationChromeErrorsModule (copy), FoundationChrome (copy), BoundModule (copy)
	local PeekInputsResult = p2.peekInputs()
	local Chrome = PeekInputsResult.chrome
	local HeaderKey = PeekInputsResult.headerKey
	local FocusFrames = PeekInputsResult.focusFrames
	local HeaderBarOfResult = Chrome.headerBarOf(HeaderKey)
	local HeaderFrameOfResult = Chrome.headerFrameOf(HeaderKey)
	local HeaderFitOfResult = Chrome.headerFitOf(HeaderKey)
	local HeaderRatioOfResult = if PeekInputsResult.scrollAway then PeekInputsResult.scrollAway.headerRatioOf(HeaderKey) else fullyShown
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: HeaderFrameOfResult (copy)
		local HeaderFrameOfResultResult = HeaderFrameOfResult(p3)
		
		return {
			hasBelowRow = HeaderFrameOfResultResult.belowRow > 0,
			subtab = HeaderFrameOfResultResult.subtab > 0,
			hasInsetCover = HeaderFrameOfResultResult.hasInsetCover
		}
	end, function(p3, p4): boolean
		return p3.hasBelowRow == p4.hasBelowRow and p3.subtab == p4.subtab and p3.hasInsetCover == p4.hasInsetCover
	end)
	local t = {}
	
	local function formOf(Key)
		-- upvalues: t (copy), HeaderFitOfResult (copy)
		local Entry: (any) -> any = t[Key]
		
		if Entry == nil then
			Entry = function(p3)
				-- upvalues: HeaderFitOfResult (upval), Key (copy)
				return HeaderFitOfResult.formOf(Key, p3)
			end
			
			t[Key] = Entry
		end
		return Entry
	end
	
	local Computed1 = SignalsModule.createComputed(function(p3)
		-- upvalues: HeaderFrameOfResult (copy), HeaderRatioOfResult (copy)
		local HeaderFrameOfResultResult = HeaderFrameOfResult(p3)
		local HeaderRatioOfResultResult: number = HeaderRatioOfResult(p3)
		
		return {
			framePosition = UDim2.fromOffset(0, HeaderFrameOfResultResult.top + (HeaderRatioOfResultResult - 1) * HeaderFrameOfResultResult.travel),
			coverPosition = UDim2.fromOffset(0, (1 - HeaderRatioOfResultResult) * HeaderFrameOfResultResult.travel),
			coverTransparency = HeaderRatioOfResultResult
		}
	end)
	local v1 = nil
	
	local function makeArt()
		-- upvalues: Chrome (copy), HeaderKey (copy), SignalsModule (upval), ArtAtTravelFunction (upval), HeaderRatioOfResult (copy), HeaderFrameOfResult (copy)
		local HeaderArtOfResult = Chrome.headerArtOf(HeaderKey)
		
		return {
			art = SignalsModule.createComputed(function(p3)
				-- upvalues: HeaderArtOfResult (copy), Chrome (upval)
				local HeaderArtOfResultResult = HeaderArtOfResult(p3)
				
				return if HeaderArtOfResultResult == nil then nil else {
					image = HeaderArtOfResultResult.art.image,
					gradient = ColorSequence.new({
						ColorSequenceKeypoint.new(0, HeaderArtOfResultResult.art.gradientColor),
						ColorSequenceKeypoint.new(0.33, HeaderArtOfResultResult.art.gradientColor),
						ColorSequenceKeypoint.new(1, Chrome.backgroundFills(p3).surface.Color3)
					})
				}
			end, function(p3, p4): boolean
				return if p3 == nil or p4 == nil then p3 == p4 else p3.image == p4.image and p3.gradient == p4.gradient
			end),
			artMotion = SignalsModule.createComputed(function(p3)
				-- upvalues: HeaderArtOfResult (copy), ArtAtTravelFunction (upval), HeaderRatioOfResult (upval), HeaderFrameOfResult (upval)
				local HeaderArtOfResultResult = HeaderArtOfResult(p3)
				
				if HeaderArtOfResultResult == nil then
					return { position = UDim2.new(), size = UDim2.new() }
				else
					local ArtAtTravelResult = ArtAtTravelFunction(HeaderArtOfResultResult.frame, (1 - HeaderRatioOfResult(p3)) * HeaderFrameOfResult(p3).travel)
					
					return {
						position = UDim2.fromOffset(ArtAtTravelResult.x, ArtAtTravelResult.y),
						size = UDim2.fromOffset(ArtAtTravelResult.width, ArtAtTravelResult.height)
					}
				end
			end)
		}
	end
	
	local function _(p3)
		-- upvalues: HeaderBarOfResult (copy), Chrome (copy), v1 (ref), makeArt (copy)
		if not HeaderBarOfResult(p3).hasThemeArt or Chrome.themeArt(p3).header == nil then
			return nil
		end
		if v1 == nil then
			v1 = makeArt()
		end
		return v1
	end
	
	local function art(p3)
		-- upvalues: HeaderBarOfResult (copy), Chrome (copy), v1 (ref), makeArt (copy)
		local v2 = nil
		if HeaderBarOfResult(p3).hasThemeArt and Chrome.themeArt(p3).header ~= nil then
			if v1 == nil then
				v1 = makeArt()
			end
			v2 = v1
		else
			v2 = nil
		end
		return if v2 == nil then nil else v2.art(p3)
	end
	
	local function artMotion(p3)
		-- upvalues: HeaderBarOfResult (copy), Chrome (copy), v1 (ref), makeArt (copy), config (upval)
		local v2 = nil
		if HeaderBarOfResult(p3).hasThemeArt and Chrome.themeArt(p3).header ~= nil then
			if v1 == nil then
				v1 = makeArt()
			end
			v2 = v1
		else
			v2 = nil
		end
		return if v2 == nil then config else v2.artMotion(p3)
	end
	
	local IsReturnAffordanceShown = Chrome.isReturnAffordanceShown(HeaderKey)
	local IsReturnAffordanceClose = Chrome.isReturnAffordanceClose(HeaderKey)
	local StoreModule = GetStoreModule()
	local Computed2 = SignalsModule.createComputed(function(p3)
		-- upvalues: HeaderFrameOfResult (copy), IsReturnAffordanceShown (copy), ReturnAffordancePlaceModule (upval), StoreModule (copy), IsReturnAffordanceClose (copy), Chrome (copy), HeaderFitOfResult (copy)
		local HeaderFrameOfResultResult = HeaderFrameOfResult(p3)
		local ReturnPlace = nil
		
		if IsReturnAffordanceShown(p3) then
			local AffordancePlaceModule = ReturnAffordancePlaceModule(StoreModule.getTokens(p3))
			ReturnPlace = {
				position = UDim2.fromOffset(AffordancePlaceModule.inset, HeaderFrameOfResultResult.top + HeaderFrameOfResultResult.statusBar + AffordancePlaceModule.inset),
				size = UDim2.fromOffset(AffordancePlaceModule.size, AffordancePlaceModule.size),
				isClose = IsReturnAffordanceClose(p3)
			}
		end
		return {
			frameSize = UDim2.new(1, 0, 0, HeaderFrameOfResultResult.height),
			coverSize = UDim2.new(1, 0, 0, HeaderFrameOfResultResult.statusBar),
			insetCoverSize = UDim2.new(1, 0, 0, HeaderFrameOfResultResult.insetTop),
			insetCoverFill = if HeaderFrameOfResultResult.hasInsetCover then Chrome.backgroundFills(p3).surface else nil,
			barTop = HeaderFrameOfResultResult.statusBar,
			barSize = UDim2.new(1, 0, 0, HeaderFrameOfResultResult.barHeight),
			belowRowPosition = UDim2.fromOffset(0, HeaderFrameOfResultResult.belowRowTop),
			belowRowSize = UDim2.new(1, 0, 0, HeaderFrameOfResultResult.belowRow),
			subtabPosition = UDim2.fromOffset(0, HeaderFrameOfResultResult.subtabTop),
			subtabSize = UDim2.new(1, 0, 0, HeaderFrameOfResultResult.subtab),
			inlineSize = UDim2.new(0, math.max(0, HeaderFitOfResult.inlineWidth(p3)), 1, 0),
			titleCap = math.max(0, HeaderFitOfResult.titleCap(p3)),
			returnPlace = ReturnPlace,
			fills = if HeaderFrameOfResultResult.isContained then Chrome.backgroundFills(p3) else nil
		}
	end, function(p3, p4): boolean
		local Flag = false
		
		if p3.frameSize == p4.frameSize then
			Flag = false
			
			if p3.coverSize == p4.coverSize then
				Flag = false
				
				if p3.insetCoverSize == p4.insetCoverSize then
					Flag = false
					
					if p3.insetCoverFill == p4.insetCoverFill then
						Flag = false
						
						if p3.barTop == p4.barTop then
							Flag = false
							
							if p3.barSize == p4.barSize then
								Flag = false
								
								if p3.belowRowPosition == p4.belowRowPosition then
									Flag = false
									
									if p3.belowRowSize == p4.belowRowSize then
										Flag = false
										
										if p3.subtabPosition == p4.subtabPosition then
											Flag = false
											
											if p3.subtabSize == p4.subtabSize then
												Flag = false
												
												if p3.inlineSize == p4.inlineSize then
													Flag = false
													
													if p3.titleCap == p4.titleCap then
														local ReturnPlace = p3.returnPlace
														local ReturnPlace1 = p4.returnPlace
														Flag = if ReturnPlace == nil or ReturnPlace1 == nil then ReturnPlace == ReturnPlace1 and p3.fills == p4.fills else ReturnPlace.position == ReturnPlace1.position and (ReturnPlace.size == ReturnPlace1.size and ReturnPlace.isClose == ReturnPlace1.isClose) and p3.fills == p4.fills
													end
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end
		return Flag
	end)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local t1 = {}
	local Refs = {}
	local Flag = false
	p2.whileAttached(function(p3)
		-- upvalues: missingWidgets (upval), HeaderBarOfResult (copy), PeekInputsResult (copy), FoundationChromeErrorsModule (upval), FoundationChrome (upval), FocusFrames (copy), Signal (copy), HeaderKey (copy), Flag (ref), t1 (copy), HeaderFitOfResult (copy)
		local function registerFrame(Callback1, Callback2)
			-- upvalues: p3 (copy)
			local Callback: (() -> ())? = nil
			
			local function release()
				-- upvalues: Callback (ref)
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
			end
			
			p3.effect(function(p4)
				-- upvalues: Callback (ref), Callback1 (copy), Callback2 (copy)
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
				local CallbackResult = Callback1(p4)
				
				if CallbackResult ~= nil then
					Callback = Callback2(CallbackResult, p4)
				end
			end)
			p3.onDispose(release)
		end
		
		local v2 = nil
		p3.effect(function(p4)
			-- upvalues: missingWidgets (upval), HeaderBarOfResult (upval), PeekInputsResult (upval), v2 (ref), FoundationChromeErrorsModule (upval), FoundationChrome (upval)
			local MissingWidgetsResult = missingWidgets(HeaderBarOfResult(p4), PeekInputsResult.hasWidgets)
			
			if MissingWidgetsResult ~= nil and MissingWidgetsResult ~= v2 then
				local Message: string = `HeaderBar: {MissingWidgetsResult} resolved but the app passes no headerBarWidgets`
				FoundationChromeErrorsModule.report("headerBar", Message, { source = "FoundationChrome.HeaderBar" })
				FoundationChrome.warning(Message)
			end
			v2 = MissingWidgetsResult
		end)
		
		if FocusFrames ~= nil then
			registerFrame(Signal, function(p4)
				-- upvalues: FocusFrames (copy), HeaderKey (upval)
				return FocusFrames.setHeaderBar(HeaderKey, p4)
			end)
		end
		Flag = true
		
		for i, value in t1 do
			HeaderFitOfResult.setActionFrame(i, value)
		end
		p3.onDispose(function()
			-- upvalues: Flag (upval), t1 (upval), HeaderFitOfResult (upval)
			Flag = false
			
			for i in t1 do
				HeaderFitOfResult.setActionFrame(i, nil)
			end
		end)
	end)
	
	return {
		bar = HeaderBarOfResult,
		rows = Computed,
		titleText = HeaderFitOfResult.title,
		isFieldHidden = HeaderFitOfResult.isFieldHidden,
		iconHeld = HeaderFitOfResult.iconHeld,
		items = HeaderFitOfResult.items,
		formOf = function()
			-- upvalues: formOf (copy)
			return formOf
		end,
		headerKey = function()
			-- upvalues: HeaderKey (copy)
			return HeaderKey
		end,
		travel = BoundModule(Computed1),
		art = art,
		artMotion = BoundModule(artMotion),
		frame = Computed2,
		onLeading = function()
			-- upvalues: Chrome (copy), HeaderKey (copy)
			Chrome.activateLeading(HeaderKey)
		end,
		onReturn = function()
			-- upvalues: Chrome (copy), HeaderKey (copy)
			Chrome.activateReturn(HeaderKey)
		end,
		onFrameRef = function(p4)
			-- upvalues: Signal2 (copy)
			Signal2(p4)
		end,
		actionFrameRef = function(Key)
			-- upvalues: Refs (copy), t1 (copy), Flag (ref), HeaderFitOfResult (copy)
			local Ref = Refs[Key]
			
			if Ref == nil then
				local function ref(p4)
					-- upvalues: t1 (upval), Key (copy), Flag (upval), HeaderFitOfResult (upval)
					if t1[Key] == p4 then return end
					t1[Key] = p4
					
					if Flag then
						HeaderFitOfResult.setActionFrame(Key, p4)
					end
				end
				
				Refs[Key] = ref
				
				return ref
			else
				return Ref
			end
		end
	}
end