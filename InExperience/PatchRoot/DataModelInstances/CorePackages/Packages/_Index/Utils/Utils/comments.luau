-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.0ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local _ = require(script.Parent.types)
local GraphQLModule = require(Parent.GraphQL)
local VisitFunction = GraphQLModule.visit
local TokenKind = GraphQLModule.TokenKind
local _ = require(Parent.GraphQL)
local Callback = nil
local Callback1 = nil
local Callback2 = nil
local Callback3 = nil
local Callback4 = nil
local Callback5 = nil
local IsBlank = nil
local Callback6 = nil
local String = LuauPolyfillModule.String
local T = {}

local function collectComment(p1)
	-- upvalues: Callback (ref), Boolean (copy), Callback1 (ref)
	local Value = if typeof(p1.name) == "table" then p1.name.value else nil
	
	if Value == nil then return end
	Callback(p1, Value)
	local Kind = p1.kind
	
	if Kind == "EnumTypeDefinition" then
		if Boolean.toJSBoolean(p1.values) then
			for _, Value1 in p1.values do
				Callback(Value1, Value, Value1.name.value)
			end
		end
	elseif (Kind == "ObjectTypeDefinition" or Kind == "InputObjectTypeDefinition" or Kind == "InterfaceTypeDefinition") and Boolean.toJSBoolean(p1.fields) then
		for _, Field in p1.fields do
			Callback(Field, Value, Field.name.value)
			local ToJSBooleanFunction = Boolean.toJSBoolean
			local CallbackResult = Callback1(Field)
			
			if ToJSBooleanFunction(if Boolean.toJSBoolean(CallbackResult) then Field.arguments else CallbackResult) then
				for _, Argument in Field.arguments do
					Callback(Argument, Value, Field.name.value, Argument.name.value)
				end
			end
		end
	end
end

Callback = function(p2, p3, p4, p5)
	-- upvalues: Callback2 (ref), Boolean (copy), Array (copy), T (ref)
	local CallbackResult = Callback2(p2)
	
	if typeof(CallbackResult) ~= "string" or #CallbackResult == 0 then return end
	local List = { p3 }
	
	if Boolean.toJSBoolean(p4) then
		table.insert(List, p4)
		
		if Boolean.toJSBoolean(p5) then
			table.insert(List, p5)
		end
	end
	local v1 = Array.join(List, ".")
	
	if not Boolean.toJSBoolean(T[tostring(v1)]) then
		T[tostring(v1)] = {}
	end
	table.insert(T[v1], CallbackResult)
end

local function printComment(Text: string): string
	return "\n# " .. Text:gsub("\n", "\n# ")
end

local function join(Directives, p2)
	-- upvalues: Boolean (copy), Array (copy)
	return if Boolean.toJSBoolean(Directives) then Array.join(Array.filter(Directives, function(p3)
		-- upvalues: Boolean (upval)
		return Boolean.toJSBoolean(p3)
	end), Boolean.toJSBoolean(p2) and p2 or "") else ""
end

local function hasMultilineItems(p2)
	-- upvalues: Array (copy), String (copy)
	local SomeResult = if typeof(p2) == "table" then Array.some(p2, function(p3)
		-- upvalues: String (upval)
		return String.includes(p3, "\n")
	end) else nil
	
	return SomeResult ~= nil and SomeResult
end

local function addDescription(p2)
	-- upvalues: Array (copy), Object (copy), Boolean (copy), String (copy), T (ref), join (copy), printComment (copy)
	return function(p3, p4, p5, p6, p7, Entry)
		-- upvalues: Array (upval), Object (upval), Boolean (upval), String (upval), T (upval), join (upval), printComment (upval), p2 (copy)
		local List = {}
		local ReduceResult = Array.reduce(p7, function(None, None1)
			-- upvalues: Object (upval), Array (upval), Boolean (upval), List (copy)
			if None1 ~= Object.None and Array.includes({ "fields", "arguments", "values" }, None1) and Boolean.toJSBoolean(None.name) then
				table.insert(List, None.name.value)
			end
			return if None == Object.None then None1 else None[None1]
		end, Entry[1] or Object.None)
		local v1 = Array.join(Array.filter(Array.concat({}, List, {
			if typeof(if typeof(ReduceResult) == "table" then ReduceResult.name else nil) == "table" then (if typeof(ReduceResult) == "table" then ReduceResult.name else nil).value else nil
		}), Boolean.toJSBoolean), ".")
		local ConcatResult = {}
		
		if String.includes(p4.kind, "Definition") and Boolean.toJSBoolean(T[v1]) then
			ConcatResult = Array.concat(ConcatResult, T[v1])
		end
		return (join(Array.concat({}, Array.map(ConcatResult, printComment), {
			p4.description or "",
			(p2(p3, p4, p5, p6, p7, Entry))
		}), "\n"))
	end
end

local function indent(Text: string): string
	-- upvalues: Boolean (copy)
	if Boolean.toJSBoolean(Text) then
		return ("  %s"):format((Text:gsub("\n", "\n  ")))
	else
		return Text
	end
end

local function block(Fields): string --[[ Line: 344 | Recovered 7 calls inlined by the compiler ]]
	-- upvalues: indent (copy), join (copy)
	return if Fields and #Fields ~= 0 then ("{\n%s\n}"):format(indent((join(Fields, "\n")))) else ""
end

local function wrap(Text, p3, p4): string
	-- upvalues: Boolean (copy)
	return if Boolean.toJSBoolean(p3) then Text .. tostring(p3) .. (Boolean.toJSBoolean(p4) and p4 or "") else ""
end

local function printBlockString(Text: string, p3): string
	-- upvalues: String (copy), Boolean (copy)
	local p4 = p3 ~= nil and p3
	local Text1: string = Text:gsub("\"", "\\\"\"\"")
	
	if (Text:sub(1, 1) == " " or Text:sub(1, 1) == "\t") and String.indexOf(Text, "\n") == -1 then
		return ("\"\"\"%s\"\"\""):format((Text1:gsub("\"$", "\"\n")))
	else
		return ("\"\"\"\n%s\n\"\"\""):format(if Boolean.toJSBoolean(p4) then Text1 elseif Boolean.toJSBoolean(Text1) then ("  %s"):format((Text1:gsub("\n", "\n  "))) else Text1)
	end
end

local Data = {
	Name = {
		leave = function(_, p3)
			return p3.value
		end
	},
	Variable = {
		leave = function(_, p3): string
			return "$" .. tostring(p3.name)
		end
	},
	Document = {
		leave = function(_, p3)
			-- upvalues: join (copy)
			return (join(p3.definitions, "\n\n"))
		end
	},
	OperationDefinition = {
		leave = function(_, p3): string
			-- upvalues: join (copy), Boolean (copy)
			local v1 = join(p3.variableDefinitions, ", ")
			
			return tostring((join({
				p3.operation,
				join({
					p3.name,
					if Boolean.toJSBoolean(v1) then "(" .. tostring(v1) .. (if Boolean.toJSBoolean(")") then ")" else "") else ""
				}),
				(join(p3.directives, " "))
			}, " "))) .. " " .. tostring(p3.selectionSet)
		end
	},
	VariableDefinition = {
		leave = function(_, p3): string
			-- upvalues: Boolean (copy), join (copy)
			local Type = p3.type
			local DefaultValue = p3.defaultValue
			local Directives = p3.directives
			local Text = tostring(p3.variable)
			local Str = ": "
			local Text1 = tostring(Type)
			local Text2 = nil
			
			if Boolean.toJSBoolean(DefaultValue) then
				local _ = Boolean.toJSBoolean(nil)
				Text2 = " = " .. tostring(DefaultValue) .. ""
			else
				Text2 = ""
			end
			local Text3 = tostring(Text2)
			local v1 = join(Directives, " ")
			local Text4 = nil
			
			if Boolean.toJSBoolean(v1) then
				local _ = Boolean.toJSBoolean(nil)
				Text4 = " " .. tostring(v1) .. ""
			else
				Text4 = ""
			end
			return Text .. Str .. Text1 .. Text3 .. tostring(Text4)
		end
	},
	SelectionSet = {
		leave = function(_, p3): string
			-- upvalues: indent (copy), join (copy), block (copy)
			local Selections = p3.selections
			
			return block(Selections)
		end
	},
	Field = {
		leave = function(_, p3)
			-- upvalues: Boolean (copy), join (copy)
			local Alias = p3.alias
			local Arguments = p3.arguments
			local Directives = p3.directives
			local SelectionSet = p3.selectionSet
			local Text = (if Boolean.toJSBoolean(Alias) then "" .. tostring(Alias) .. (if Boolean.toJSBoolean(": ") then ": " else "") else "") .. p3.name
			local v1 = join(Arguments, ", ")
			local Text1 = Text .. (if Boolean.toJSBoolean(v1) then "(" .. tostring(v1) .. (if Boolean.toJSBoolean(")") then ")" else "") else "")
			
			if Text1.length > 80 then
				local Text2: string = join(Arguments, "\n")
				local Text3 = if Boolean.toJSBoolean(Text2) then ("  %s"):format((Text2:gsub("\n", "\n  "))) else Text2
				Text1 = Text .. (if Boolean.toJSBoolean(Text3) then "(\n" .. tostring(Text3) .. (if Boolean.toJSBoolean("\n)") then "\n)" else "") else "")
			end
			return (join({ Text1, join(Directives, " "), SelectionSet }, " "))
		end
	},
	Argument = {
		leave = function(_, p3): string
			return tostring(p3.name) .. ": " .. tostring(p3.value)
		end
	},
	FragmentSpread = {
		leave = function(_, p3): string
			-- upvalues: join (copy), Boolean (copy)
			local Directives = p3.directives
			local Str = "..."
			local Text = tostring(p3.name)
			local v1 = join(Directives, " ")
			local Text1 = nil
			
			if Boolean.toJSBoolean(v1) then
				local _ = Boolean.toJSBoolean(nil)
				Text1 = " " .. tostring(v1) .. ""
			else
				Text1 = ""
			end
			return Str .. Text .. tostring(Text1)
		end
	},
	InlineFragment = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy)
			local TypeCondition = p3.typeCondition
			local Directives = p3.directives
			local SelectionSet = p3.selectionSet
			local SelectionSets = {}
			local Str = "..."
			local Text = nil
			
			if Boolean.toJSBoolean(TypeCondition) then
				local _ = Boolean.toJSBoolean(nil)
				Text = "on " .. tostring(TypeCondition) .. ""
			else
				Text = ""
			end
			SelectionSets[1] = Str
			SelectionSets[2] = Text
			SelectionSets[3] = join(Directives, " ")
			SelectionSets[4] = SelectionSet
			
			return (join(SelectionSets, " "))
		end
	},
	FragmentDefinition = {
		leave = function(_, p3): string
			-- upvalues: join (copy), Boolean (copy)
			local TypeCondition = p3.typeCondition
			local VariableDefinitions = p3.variableDefinitions
			local Directives = p3.directives
			local SelectionSet = p3.selectionSet
			local Text = tostring(p3.name)
			local v1 = join(VariableDefinitions, ", ")
			local FragmentName: string = ("fragment %s%s "):format(Text, if Boolean.toJSBoolean(v1) then "(" .. tostring(v1) .. (if Boolean.toJSBoolean(")") then ")" else "") else "")
			local Text1 = tostring(TypeCondition)
			local v2 = join(Directives, " ")
			
			return FragmentName .. ("on %s %s"):format(Text1, (tostring(if Boolean.toJSBoolean(v2) then "" .. tostring(v2) .. (if Boolean.toJSBoolean(" ") then " " else "") else ""))) .. tostring(SelectionSet)
		end
	},
	IntValue = {
		leave = function(_, p3)
			return p3.value
		end
	},
	FloatValue = {
		leave = function(_, p3)
			return p3.value
		end
	},
	StringValue = {
		leave = function(_, p3)
			-- upvalues: Boolean (copy), printBlockString (copy)
			local Value: string = p3.value
			
			if Boolean.toJSBoolean(p3.block) then
				return printBlockString(Value)
			else
				return "'" .. Value:gsub("'", "\\'") .. "'"
			end
		end
	},
	BooleanValue = {
		leave = function(_, p3): string
			-- upvalues: Boolean (copy)
			return if Boolean.toJSBoolean(p3.value) then "true" else "false"
		end
	},
	NullValue = {
		leave = function(): string
			return "null"
		end
	},
	EnumValue = {
		leave = function(_, p3)
			return p3.value
		end
	},
	ListValue = {
		leave = function(_, p3): string
			-- upvalues: join (copy)
			return "[" .. tostring((join(p3.values, ", "))) .. "]"
		end
	},
	ObjectValue = {
		leave = function(_, p3): string
			-- upvalues: join (copy)
			return "{" .. tostring((join(p3.fields, ", "))) .. "}"
		end
	},
	ObjectField = {
		leave = function(_, p3): string
			return tostring(p3.name) .. ": " .. tostring(p3.value)
		end
	},
	Directive = {
		leave = function(_, p3): string
			-- upvalues: join (copy), Boolean (copy)
			local Arguments = p3.arguments
			local Text = tostring(p3.name)
			local v1 = join(Arguments, ", ")
			
			return "@" .. Text .. tostring(if Boolean.toJSBoolean(v1) then "(" .. tostring(v1) .. (if Boolean.toJSBoolean(")") then ")" else "") else "")
		end
	},
	NamedType = {
		leave = function(_, p3)
			return p3.name
		end
	},
	ListType = {
		leave = function(_, p3): string
			return "[" .. tostring(p3.type) .. "]"
		end
	},
	NonNullType = {
		leave = function(_, p3): string
			return tostring(p3.type) .. "!"
		end
	},
	SchemaDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy), indent (copy), block (copy)
			local OperationTypes = p3.operationTypes
			
			return (join({
				"schema",
				join(p3.directives, " "),
				block(OperationTypes)
			}, " "))
		end
	},
	OperationTypeDefinition = {
		leave = function(_, p3): string
			return tostring(p3.operation) .. ": " .. tostring(p3.type)
		end
	},
	ScalarTypeDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy)
			return (join({ "scalar", p3.name, (join(p3.directives, " ")) }, " "))
		end
	},
	ObjectTypeDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy), indent (copy)
			local Directives = p3.directives
			local Fields = p3.fields
			local Names = {}
			local Str = "type"
			local Name = p3.name
			local v1 = join(p3.interfaces, " & ")
			local Text = nil
			
			if Boolean.toJSBoolean(v1) then
				local _ = Boolean.toJSBoolean(nil)
				Text = "implements " .. tostring(v1) .. ""
			else
				Text = ""
			end
			Names[1] = Str
			Names[2] = Name
			Names[3] = Text
			Names[4] = join(Directives, " ")
			Names[5] = if Fields and #Fields ~= 0 then ("{\n%s\n}"):format(indent((join(Fields, "\n")))) else ""
			
			return (join(Names, " "))
		end
	},
	FieldDefinition = {
		leave = function(_, p3): string
			-- upvalues: Array (copy), String (copy), join (copy), Boolean (copy)
			local Arguments = p3.arguments
			local Type = p3.type
			local Directives = p3.directives
			local Text = tostring(p3.name)
			local SomeResult = if typeof(Arguments) == "table" then Array.some(Arguments, function(p4)
				-- upvalues: String (upval)
				return String.includes(p4, "\n")
			end) else nil
			local Text3 = nil
			
			if SomeResult ~= nil and SomeResult then
				local Text1: string = join(Arguments, "\n")
				local Text2 = if Boolean.toJSBoolean(Text1) then ("  %s"):format((Text1:gsub("\n", "\n  "))) else Text1
				Text3 = if Boolean.toJSBoolean(Text2) then "(\n" .. tostring(Text2) .. (if Boolean.toJSBoolean("\n)") then "\n)" else "") else ""
			else
				local v1 = join(Arguments, ", ")
				Text3 = if Boolean.toJSBoolean(v1) then "(" .. tostring(v1) .. (if Boolean.toJSBoolean(")") then ")" else "") else ""
			end
			local Str = ": "
			local Text4 = tostring(Type)
			local v2 = join(Directives, " ")
			local Text5 = nil
			
			if Boolean.toJSBoolean(v2) then
				local _ = Boolean.toJSBoolean(nil)
				Text5 = " " .. tostring(v2) .. ""
			else
				Text5 = ""
			end
			return Text .. Text3 .. Str .. Text4 .. Text5
		end
	},
	InputValueDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy)
			local DefaultValue = p3.defaultValue
			local Directives = p3.directives
			local T = {}
			local Text = tostring(p3.name) .. ": " .. tostring(p3.type)
			local Text1 = nil
			
			if Boolean.toJSBoolean(DefaultValue) then
				local _ = Boolean.toJSBoolean(nil)
				Text1 = "= " .. tostring(DefaultValue) .. ""
			else
				Text1 = ""
			end
			T[1] = Text
			T[2] = Text1
			T[3] = join(Directives, " ")
			
			return (join(T, " "))
		end
	},
	InterfaceTypeDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy), indent (copy)
			local Directives = p3.directives
			local Fields = p3.fields
			local Names = {}
			local Str = "interface"
			local Name = p3.name
			local v1 = join(p3.interfaces, " & ")
			local Text = nil
			
			if Boolean.toJSBoolean(v1) then
				local _ = Boolean.toJSBoolean(nil)
				Text = "implements " .. tostring(v1) .. ""
			else
				Text = ""
			end
			Names[1] = Str
			Names[2] = Name
			Names[3] = Text
			Names[4] = join(Directives, " ")
			Names[5] = if Fields and #Fields ~= 0 then ("{\n%s\n}"):format(indent((join(Fields, "\n")))) else ""
			
			return (join(Names, " "))
		end
	},
	UnionTypeDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy)
			local Types = p3.types
			local Names = {}
			local Str = "union"
			local Name = p3.name
			local v1 = join(p3.directives, " ")
			local v2 = join(Types, " | ")
			local Text = nil
			
			if Boolean.toJSBoolean(v2) then
				local _ = Boolean.toJSBoolean(nil)
				Text = "= " .. tostring(v2) .. ""
			else
				Text = ""
			end
			Names[1] = Str
			Names[2] = Name
			Names[3] = v1
			Names[4] = Text
			
			return (join(Names, " "))
		end
	},
	EnumTypeDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy), indent (copy), block (copy)
			local Values = p3.values
			
			return (join({
				"enum",
				p3.name,
				join(p3.directives, " "),
				block(Values)
			}, " "))
		end
	},
	EnumValueDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy)
			return (join({ p3.name, (join(p3.directives, " ")) }, " "))
		end
	},
	InputObjectTypeDefinition = {
		leave = function(_, p3)
			-- upvalues: join (copy), indent (copy), block (copy)
			local Fields = p3.fields
			
			return (join({
				"input",
				p3.name,
				join(p3.directives, " "),
				block(Fields)
			}, " "))
		end
	},
	DirectiveDefinition = {
		leave = function(_, p3): string
			-- upvalues: Boolean (copy), Array (copy), String (copy), join (copy)
			local Arguments = p3.arguments
			local Repeatable = p3.repeatable
			local Locations = p3.locations
			local Str = "directive @"
			local Text = tostring(p3.name)
			local ToJSBooleanFunction = Boolean.toJSBoolean
			local SomeResult = if typeof(Arguments) == "table" then Array.some(Arguments, function(p4)
				-- upvalues: String (upval)
				return String.includes(p4, "\n")
			end) else nil
			local Text3 = nil
			
			if ToJSBooleanFunction(SomeResult ~= nil and SomeResult) then
				local Text1: string = join(Arguments, "\n")
				local Text2 = if Boolean.toJSBoolean(Text1) then ("  %s"):format((Text1:gsub("\n", "\n  "))) else Text1
				Text3 = if Boolean.toJSBoolean(Text2) then "(\n" .. tostring(Text2) .. (if Boolean.toJSBoolean("\n)") then "\n)" else "") else ""
			else
				local v1 = join(Arguments, ", ")
				Text3 = if Boolean.toJSBoolean(v1) then "(" .. tostring(v1) .. (if Boolean.toJSBoolean(")") then ")" else "") else ""
			end
			return Str .. Text .. tostring(Text3) .. (if Boolean.toJSBoolean(Repeatable) then " repeatable" else "") .. " on " .. tostring((join(Locations, " | ")))
		end
	},
	SchemaExtension = {
		leave = function(_, p3)
			-- upvalues: join (copy), indent (copy), block (copy)
			local OperationTypes = p3.operationTypes
			
			return (join({
				"extend schema",
				join(p3.directives, " "),
				block(OperationTypes)
			}, " "))
		end
	},
	ScalarTypeExtension = {
		leave = function(_, p3)
			-- upvalues: join (copy)
			return (join({ "extend scalar", p3.name, (join(p3.directives, " ")) }, " "))
		end
	},
	ObjectTypeExtension = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy), indent (copy)
			local Directives = p3.directives
			local Fields = p3.fields
			local Names = {}
			local Str = "extend type"
			local Name = p3.name
			local v1 = join(p3.interfaces, " & ")
			local Text = nil
			
			if Boolean.toJSBoolean(v1) then
				local _ = Boolean.toJSBoolean(nil)
				Text = "implements " .. tostring(v1) .. ""
			else
				Text = ""
			end
			Names[1] = Str
			Names[2] = Name
			Names[3] = Text
			Names[4] = join(Directives, " ")
			Names[5] = if Fields and #Fields ~= 0 then ("{\n%s\n}"):format(indent((join(Fields, "\n")))) else ""
			
			return (join(Names, " "))
		end
	},
	InterfaceTypeExtension = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy), indent (copy)
			local Directives = p3.directives
			local Fields = p3.fields
			local Names = {}
			local Str = "extend interface"
			local Name = p3.name
			local v1 = join(p3.interfaces, " & ")
			local Text = nil
			
			if Boolean.toJSBoolean(v1) then
				local _ = Boolean.toJSBoolean(nil)
				Text = "implements " .. tostring(v1) .. ""
			else
				Text = ""
			end
			Names[1] = Str
			Names[2] = Name
			Names[3] = Text
			Names[4] = join(Directives, " ")
			Names[5] = if Fields and #Fields ~= 0 then ("{\n%s\n}"):format(indent((join(Fields, "\n")))) else ""
			
			return (join(Names, " "))
		end
	},
	UnionTypeExtension = {
		leave = function(_, p3)
			-- upvalues: join (copy), Boolean (copy)
			local Types = p3.types
			local Names = {}
			local Str = "extend union"
			local Name = p3.name
			local v1 = join(p3.directives, " ")
			local v2 = join(Types, " | ")
			local Text = nil
			
			if Boolean.toJSBoolean(v2) then
				local _ = Boolean.toJSBoolean(nil)
				Text = "= " .. tostring(v2) .. ""
			else
				Text = ""
			end
			Names[1] = Str
			Names[2] = Name
			Names[3] = v1
			Names[4] = Text
			
			return (join(Names, " "))
		end
	},
	EnumTypeExtension = {
		leave = function(_, p3)
			-- upvalues: join (copy), indent (copy), block (copy)
			local Values = p3.values
			
			return (join({
				"extend enum",
				p3.name,
				join(p3.directives, " "),
				block(Values)
			}, " "))
		end
	},
	InputObjectTypeExtension = {
		leave = function(_, p3)
			-- upvalues: join (copy), indent (copy), block (copy)
			local Fields = p3.fields
			
			return (join({
				"extend input",
				p3.name,
				join(p3.directives, " "),
				block(Fields)
			}, " "))
		end
	}
}
local ReduceResult = Array.reduce(Object.keys(Data), function(p3, p4)
	-- upvalues: Object (copy), Data (copy), Array (copy), Boolean (copy), String (copy), T (ref), join (copy), printComment (copy)
	local LeaveFunction = Data[p4].leave
	
	return (Object.assign({}, p3, {
		[p4] = {
			leave = function(p5, p6, p7, p8, p9, Entry)
				-- upvalues: Array (upval), Object (upval), Boolean (upval), String (upval), T (upval), join (upval), printComment (upval), LeaveFunction (copy)
				local List = {}
				local ReduceResult = Array.reduce(p9, function(None, None1)
					-- upvalues: Object (upval), Array (upval), Boolean (upval), List (copy)
					if None1 ~= Object.None and Array.includes({ "fields", "arguments", "values" }, None1) and Boolean.toJSBoolean(None.name) then
						table.insert(List, None.name.value)
					end
					return if None == Object.None then None1 else None[None1]
				end, Entry[1] or Object.None)
				local v1 = Array.join(Array.filter(Array.concat({}, List, {
					if typeof(if typeof(ReduceResult) == "table" then ReduceResult.name else nil) == "table" then (if typeof(ReduceResult) == "table" then ReduceResult.name else nil).value else nil
				}), Boolean.toJSBoolean), ".")
				local ConcatResult = {}
				
				if String.includes(p6.kind, "Definition") and Boolean.toJSBoolean(T[v1]) then
					ConcatResult = Array.concat(ConcatResult, T[v1])
				end
				return (join(Array.concat({}, Array.map(ConcatResult, printComment), {
					p6.description or "",
					(LeaveFunction(p5, p6, p7, p8, p9, Entry))
				}), "\n"))
			end
		}
	}))
end, {})

Callback1 = function(p5): boolean
	return p5.kind == "FieldDefinition"
end

Callback2 = function(p5)
	-- upvalues: Callback3 (ref), Callback4 (ref)
	local CallbackResult = Callback3(p5)
	
	if CallbackResult == nil then
		return nil
	else
		return Callback4(("\n%s"):format((tostring(CallbackResult))))
	end
end

Callback3 = function(p5)
	-- upvalues: Boolean (copy), TokenKind (copy), Array (copy)
	local Loc = p5.loc
	
	if not Boolean.toJSBoolean(Loc) then return end
	local List = {}
	local Prev = Loc.startToken.prev
	while Prev ~= nil and (Prev.kind == TokenKind.COMMENT and Prev.next ~= nil and Prev.prev ~= nil and Prev.line + 1 == Prev.next.line and Prev.line ~= Prev.prev.line) do
		table.insert(List, (tostring(Prev.value)))
		Prev = Prev.prev
	end
	return if #List > 0 then Array.join(Array.reverse(List), "\n") else nil
end

Callback4 = function(p6)
	-- upvalues: String (copy), Callback5 (ref), IsBlank (ref), Array (copy)
	local SplitResult = String.split(p6, { "\r\n", "\n", "\r" })
	local CallbackResult: number = Callback5(SplitResult)
	
	if CallbackResult ~= 0 then
		local Index = 2
		while Index <= #SplitResult do
			SplitResult[Index] = String.slice(SplitResult[Index], CallbackResult + 1)
			Index += 1
		end
	end
	while #SplitResult > 0 and IsBlank(SplitResult[1]) do
		table.remove(SplitResult, 1)
	end
	while #SplitResult > 0 and IsBlank(SplitResult[#SplitResult]) do
		table.remove(SplitResult)
	end
	return Array.join(SplitResult, "\n")
end

Callback5 = function(SplitResult)
	-- upvalues: Callback6 (ref)
	local v1 = nil
	local Index = 2
	while Index <= #SplitResult do
		local SplitResultEntry = SplitResult[Index]
		local CallbackResult = Callback6(SplitResultEntry)
		
		if CallbackResult == #SplitResultEntry then
			Index += 1
		else
			if v1 == nil or CallbackResult < v1 then
				v1 = CallbackResult
				
				if v1 == 0 then break end
			end
			Index += 1
		end
	end
	return if v1 == nil then 0 else v1
end

Callback6 = function(Text): number
	local Count = 0
	while Count < #Text and (Text:sub(Count + 1, Count + 1) == " " or Text:sub(Count + 1, Count + 1) == "\t") do
		Count += 1
	end
	return Count
end

IsBlank = function(p7): boolean
	-- upvalues: Callback6 (ref)
	return Callback6(p7) == #p7
end

return {
	resetComments = function()
		-- upvalues: T (ref)
		T = {}
	end,
	collectComment = collectComment,
	pushComment = Callback,
	printComment = printComment,
	printWithComments = function(p7)
		-- upvalues: VisitFunction (copy), ReduceResult (copy)
		return (VisitFunction(p7, ReduceResult))
	end,
	getDescription = function(p7, p8)
		-- upvalues: Boolean (copy), Callback2 (ref)
		if p7.description ~= nil then
			return p7.description.value
		elseif Boolean.toJSBoolean(if typeof(p8) == "table" then p8.commentDescriptions else nil) then
			return Callback2(p7)
		else
			return nil
		end
	end,
	getComment = Callback2,
	getLeadingCommentBlock = Callback3,
	dedentBlockStringValue = Callback4,
	getBlockStringIndentation = Callback5
}