local SignalsModule = require(script:FindFirstAncestor("AppComposition").Parent.Signals)
local CompositionTagsModule = require(script.Parent.CompositionTags)
local GetCompositionLayoutModule = require(script.Parent.getCompositionLayout)
local Body = CompositionTagsModule.ContentRegion.Body
local Detail = CompositionTagsModule.Layout.Detail
local ClipAtMaxWidth = CompositionTagsModule.Utility.ClipAtMaxWidth
local config = {
	[`.{Body}::StyleQuery #CompositionAtMaxWidthDiscovery`] = { MinSize = "$CompositionClipThresholdDiscovery" },
	[`.{Body}::StyleQuery #CompositionNotAtMaxWidthDiscovery`] = { MaxSize = "$CompositionMaxWidthDiscovery" },
	[`@CompositionAtMaxWidthDiscovery >> .{ClipAtMaxWidth}`] = { ClipsDescendants = true },
	[`.{Detail} >> .{Body}::StyleQuery #CompositionAtMaxWidthDetail`] = { MinSize = "$CompositionClipThresholdDetail" },
	[`.{Detail} >> .{Body}::StyleQuery #CompositionNotAtMaxWidthDetail`] = { MaxSize = "$CompositionMaxWidthDetail" },
	[`@CompositionAtMaxWidthDetail >> .{ClipAtMaxWidth}`] = { ClipsDescendants = true }
}
local Text: string = `.{Detail} >> `

return function(Object)
	-- upvalues: config (copy), Text (copy), GetCompositionLayoutModule (copy), SignalsModule (copy)
	local List = {}
	
	for Name, value in config do
		local StyleRule = Instance.new("StyleRule")
		StyleRule.Selector = Name
		StyleRule.Name = Name
		
		if string.sub(Name, 1, #Text) == Text then
			StyleRule.Priority = 1
		end
		StyleRule:SetProperties(value)
		StyleRule.Parent = Object
		table.insert(List, StyleRule)
	end
	local CompositionLayoutModule = GetCompositionLayoutModule()
	local Effect = SignalsModule.createEffect(function(p1)
		-- upvalues: CompositionLayoutModule (copy), Object (copy)
		local MaxWidths = CompositionLayoutModule.getMaxWidths(p1)
		local Discovery = MaxWidths.discovery
		local Detail = MaxWidths.detail
		Object:SetAttribute("CompositionMaxWidthDiscovery", Vector2.new(Discovery, 1e999))
		Object:SetAttribute("CompositionClipThresholdDiscovery", Vector2.new(Discovery, 0))
		Object:SetAttribute("CompositionMaxWidthDetail", Vector2.new(Detail, 1e999))
		Object:SetAttribute("CompositionClipThresholdDetail", Vector2.new(Detail, 0))
	end)
	
	return function()
		-- upvalues: Effect (copy), List (copy)
		Effect()
		
		for _, value in List do
			value:Destroy()
		end
	end
end