-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local GetWhatsNewStoreModule = require(WhatsNew.store.GetWhatsNewStore)
local View = FoundationModule.View

local function isGuiObjectReady(Frame): boolean --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
	local AbsoluteSize = Frame.AbsoluteSize
	
	return AbsoluteSize.X > 0 and AbsoluteSize.Y > 0
end

return ReactModule.memo(function(Frame)
	-- upvalues: GetWhatsNewStoreModule (copy), ReactModule (copy), View (copy), isGuiObjectReady (copy)
	local WhatsNewStoreModule = GetWhatsNewStoreModule()
	local AnchorId = Frame.anchorId
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: WhatsNewStoreModule (copy), AnchorId (copy), isGuiObjectReady (upval)
		if Frame ~= nil then
			WhatsNewStoreModule.setAnchorReady(AnchorId, isGuiObjectReady(Frame), Frame)
		end
	end, { WhatsNewStoreModule, AnchorId })
	local UseResult1 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), WhatsNewStoreModule (copy), AnchorId (copy), UseResult (copy)
		if Current == nil then
			local Current1 = UseRefResult.current
			UseRefResult.current = nil
			
			if Current1 ~= nil then
				WhatsNewStoreModule.unregisterAnchor(AnchorId, Current1)
			end
		else
			UseRefResult.current = Current
			WhatsNewStoreModule.registerAnchor(AnchorId, Current)
			
			if WhatsNewStoreModule.getAnchorRef(AnchorId) == Current then
				UseResult(Current)
			end
		end
	end, { WhatsNewStoreModule, AnchorId, UseResult })
	ReactModule.useEffect(function()
		-- upvalues: WhatsNewStoreModule (copy), AnchorId (copy), UseRefResult (copy)
		return function()
			-- upvalues: WhatsNewStoreModule (upval), AnchorId (upval), UseRefResult (upval)
			WhatsNewStoreModule.unregisterAnchor(AnchorId, UseRefResult.current)
		end
	end, { WhatsNewStoreModule, AnchorId })
	
	return ReactModule.createElement(View, {
		ref = UseResult1,
		tag = Frame.tag or "size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder,
		onAbsoluteSizeChanged = ReactModule.useCallback(function(p1)
			-- upvalues: UseResult (copy)
			UseResult(p1)
		end, { UseResult })
	}, Frame.children)
end)