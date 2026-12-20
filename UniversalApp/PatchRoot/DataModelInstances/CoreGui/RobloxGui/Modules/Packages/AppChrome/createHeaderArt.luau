local Parent = script:FindFirstAncestor("AppChrome").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local DeriveHeaderArtModule = require(script.Parent.deriveHeaderArt)
local PerHeaderModule = require(script.Parent.perHeader)
local t = {}

local function sameLayer(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return if p1 == nil or p2 == nil then p1 == p2 else p1.art == p2.art and TypedTutilsModule.shallowEqual(p1.frame, p2.frame)
end

local function sameBackground(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return if p1 == nil or p2 == nil then p1 == p2 else p1.image == p2.image and TypedTutilsModule.shallowEqual(p1.box, p2.box)
end

return function(p1)
	-- upvalues: t (copy), PerHeaderModule (copy), SignalsModule (copy), DeriveHeaderArtModule (copy), sameLayer (copy), sameBackground (copy)
	local ThemeArt = p1.themeArt
	local Callback = if ThemeArt == nil then function(_)
		-- upvalues: t (upval)
		return t
	end else ThemeArt
	
	return Callback, PerHeaderModule(p1.contexts, function(p2)
		-- upvalues: p1 (copy), SignalsModule (upval), Callback (copy), DeriveHeaderArtModule (upval), sameLayer (upval)
		local IsWindowEntry = p1.isWindowEntry(p2)
		local HeaderBarOfResult = p1.headerBarOf(p2)
		local HeaderFrameOfResult = p1.headerFrameOf(p2)
		
		return SignalsModule.createComputed(function(p3)
			-- upvalues: p1 (upval), HeaderBarOfResult (copy), IsWindowEntry (copy), Callback (upval), p2 (copy), DeriveHeaderArtModule (upval), HeaderFrameOfResult (copy)
			local PaneRectOfFunction = p1.paneRectOf
			local BeyondAppAreaFunction = p1.beyondAppArea
			local HeaderBarOfResultResult = HeaderBarOfResult(p3)
			
			if IsWindowEntry or not HeaderBarOfResultResult.visible or not HeaderBarOfResultResult.hasThemeArt or PaneRectOfFunction == nil or BeyondAppAreaFunction == nil then
				return nil
			end
			local Header = Callback(p3).header
			local PaneRectOfResult = PaneRectOfFunction(p2, p3)
			
			if Header == nil or PaneRectOfResult == nil then
				return nil
			else
				local DeriveHeaderArtResult = DeriveHeaderArtModule.deriveHeaderArt({
					pane = PaneRectOfResult,
					area = p1.appArea(p3),
					beyond = BeyondAppAreaFunction(p3),
					header = HeaderFrameOfResult(p3)
				})
				
				return if DeriveHeaderArtResult == nil then nil else { art = Header, frame = DeriveHeaderArtResult }
			end
		end, sameLayer)
	end), (SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), Callback (copy), DeriveHeaderArtModule (upval)
		local BeyondAppAreaFunction = p1.beyondAppArea
		local PageImage = Callback(p2).pageImage
		
		if PageImage == nil or BeyondAppAreaFunction == nil or not p1.isThemeBackgroundPage(p2) then
			return nil
		end
		local CompositionResult = if p1.composition then p1.composition(p2) else nil
		
		if CompositionResult ~= nil and CompositionResult.supportExpanded then
			return nil
		end
		local AppAreaResult = p1.appArea(p2)
		local NewX = nil
		
		if CompositionResult ~= nil and CompositionResult.variant == "splitRight" then
			local Support = CompositionResult.regions.support
			
			if Support ~= nil and Support.width > 0 then
				NewX = CompositionResult.regions.content.x + CompositionResult.regions.content.width
			end
		end
		return {
			image = PageImage,
			box = DeriveHeaderArtModule.themeBackgroundBox(AppAreaResult, BeyondAppAreaFunction(p2), NewX)
		}
	end, sameBackground))
end