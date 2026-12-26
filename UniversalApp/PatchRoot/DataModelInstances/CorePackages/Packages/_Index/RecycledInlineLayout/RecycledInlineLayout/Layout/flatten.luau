-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local _ = require(RecycledInlineLayout.Types)
local IsElementModule = require(RecycledInlineLayout.Definitions.isElement)
local WarnOnceModule = require(RecycledInlineLayout.Utils.warnOnce)

local function inheritProps(p1, Spans)
	local Copy = table.clone(p1.props)
	
	for i = #Spans, 1, -1 do
		local Span = Spans[i]
		
		for _, Value in Span.definition.inherit do
			if Copy[Value] == nil and p1.definition.props[Value] ~= nil then
				Copy[Value] = Span.props[Value]
			end
		end
	end
	return Copy
end

local function resolveLayoutProps(Definition, Props, Callback)
	for i, Prop in Definition.props do
		if Prop.layout ~= "none" and Props[i] ~= nil then
			Props[i] = Callback(Props[i])
		end
	end
end

return function(p2, p3)
	-- upvalues: IsElementModule (copy), WarnOnceModule (copy), inheritProps (copy), resolveLayoutProps (copy)
	local List = {}
	
	local function visit(Children, Key, Tbl)
		-- upvalues: IsElementModule (upval), WarnOnceModule (upval), List (copy), visit (copy), inheritProps (upval), resolveLayoutProps (upval), p3 (copy)
		for i, Child in Children do
			if not IsElementModule(Child) then
				WarnOnceModule(`RecycledInlineLayout: element {if Key then `{Key}.{i}` else tostring(i)} isn't a RecycledInlineLayout Element, so it's skipped. Build Elements with its Leaf and Span constructors, such as Text and Link: the old InlineLayout's elements can't be mixed in.`)
				continue
			end
			if Child.type == "HardBreak" then
				table.insert(List, Child)
			else
				local Key1 = Child.key or tostring(i)
				local Text = if Key then `{Key}.{Key1}` else Key1
				
				if Child.type == "Span" then
					local Copy = table.clone(Tbl)
					table.insert(Copy, table.freeze({
						key = Text,
						definition = Child.definition,
						props = Child.props
					}))
					visit(Child.children, Text, Copy)
				else
					local InheritPropsResult = inheritProps(Child, Tbl)
					resolveLayoutProps(Child.definition, InheritPropsResult, p3)
					table.insert(List, {
						type = "Leaf",
						key = Text,
						definition = Child.definition,
						props = InheritPropsResult,
						spans = Tbl
					})
				end
			end
		end
	end
	
	visit(p2, nil, {})
	
	return List
end