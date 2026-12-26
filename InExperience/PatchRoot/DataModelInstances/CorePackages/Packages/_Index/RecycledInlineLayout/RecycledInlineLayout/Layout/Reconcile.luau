-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local _ = require(RecycledInlineLayout.Types)
local _ = require(RecycledInlineLayout.Layout.flatten)

local function sameSpans(Spans, Spans1): boolean
	if #Spans ~= #Spans1 then
		return false
	end
	for i, Span in Spans do
		local Span1 = Spans1[i]
		
		if Span.key ~= Span1.key or Span.definition ~= Span1.definition then
			return false
		end
	end
	return true
end

local function leafNeedsRelayout(p1, p2): boolean
	-- upvalues: sameSpans (copy)
	if p1.key ~= p2.key or p1.definition ~= p2.definition or not sameSpans(p1.spans, p2.spans) then
		return true
	end
	for i, Prop in p2.definition.props do
		if Prop.layout ~= "none" and not Prop.equals(p1.props[i], p2.props[i]) then
			return true
		end
	end
	return false
end

local function needsRelayout(p3, List): boolean
	-- upvalues: leafNeedsRelayout (copy)
	if #p3 ~= #List then
		return true
	end
	for i, Value in List do
		local v1 = p3[i]
		
		if Value.type ~= v1.type then
			return true
		elseif Value.type == "Leaf" and leafNeedsRelayout(v1, Value) then
			return true
		end
	end
	return false
end

local function propsMatch(Props, Props1, Props2): boolean
	for i, Prop in Props do
		if Prop.delivery == "callback" then
			if (Props1[i] == nil) ~= (Props2[i] == nil) then
				return false
			end
		elseif not Prop.equals(Props1[i], Props2[i]) then
			return false
		end
	end
	return true
end

return {
	needsRelayout = needsRelayout,
	sameContent = function(p4, List): boolean
		-- upvalues: needsRelayout (copy), propsMatch (copy)
		if needsRelayout(p4, List) then
			return false
		end
		for i, Value in List do
			if Value.type == "Leaf" then
				local v2 = p4[i]
				
				if not propsMatch(Value.definition.props, v2.props, Value.props) then
					return false
				end
				for i1, Span in Value.spans do
					local Span1 = v2.spans[i1]
					
					if Span1.props ~= Span.props and not propsMatch(Span.definition.props, Span1.props, Span.props) then
						return false
					end
				end
			end
		end
		return true
	end,
	rebind = function(p5, List)
		local T = {}
		local T1 = {}
		
		for _, Value in List do
			if Value.type == "Leaf" then
				T[Value.key] = Value
				
				for _, Span in Value.spans do
					T1[Span.key] = Span
				end
			end
		end
		local Buffer = table.create(#p5.fragments)
		
		for i, Fragment in p5.fragments do
			local Entry = T[Fragment.leafKey]
			assert(Entry ~= nil, `Reconcile.rebind: no Leaf for Fragment {Fragment.key}; a merged layout can't be rebound`)
			local Copy = table.clone(Entry.props)
			
			for i1, Prop in Entry.definition.props do
				if Prop.layout == "split" then
					Copy[i1] = Fragment.props[i1]
				end
			end
			local Copy1 = table.clone(Fragment)
			Copy1.props = Copy
			Copy1.spans = Entry.spans
			Buffer[i] = Copy1
		end
		local Buffer1 = table.create(#p5.decorations)
		
		for i, Decoration in p5.decorations do
			local Copy = table.clone(Decoration)
			Copy.span = T1[Decoration.span.key]
			Buffer1[i] = Copy
		end
		return {
			fragments = Buffer,
			decorations = Buffer1,
			height = p5.height,
			contentWidth = p5.contentWidth,
			wrapped = p5.wrapped,
			naturalWidth = p5.naturalWidth
		}
	end
}