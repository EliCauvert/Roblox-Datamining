-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Map = LuauPolyfillModule.Map
local _ = require(Parent.jsutils.ObjMap)
local Language = Parent.language
local Kind = require(Language.kinds).Kind
local VisitFunction = require(Language.visitor).visit
local _ = require(Language.ast)
local _ = require(Parent.error.GraphQLError)
local TypeInfoModule = require(Parent.utilities.TypeInfo)
local TypeInfo = TypeInfoModule.TypeInfo
local VisitWithTypeInfoFunction = TypeInfoModule.visitWithTypeInfo
local _ = require(Parent.type.schema)
local _ = require(Parent.type.directives)
local _ = require(Parent.type.definition)
local ASTValidationContext = {}
local Metatable = { __index = ASTValidationContext }

function ASTValidationContext.new(Ast, OnError)
	-- upvalues: Metatable (copy)
	return (setmetatable({
		_fragments = nil,
		_ast = Ast,
		_fragmentSpreads = {},
		_recursivelyReferencedFragments = {},
		_onError = OnError
	}, Metatable))
end

function ASTValidationContext.reportError(p1, p2)
	p1._onError(p2)
end

function ASTValidationContext.getDocument(p1)
	return p1._ast
end

function ASTValidationContext.getFragment(p1, p2)
	-- upvalues: Kind (copy)
	local Fragments = nil
	if p1._fragments then
		Fragments = p1._fragments
	else
		Fragments = {}
		
		for _, Definition in ipairs(p1:getDocument().definitions) do
			if Definition.kind == Kind.FRAGMENT_DEFINITION then
				Fragments[Definition.name.value] = Definition
			end
		end
		p1._fragments = Fragments
	end
	return Fragments[p2]
end

function ASTValidationContext.getFragmentSpreads(p3, Removed)
	-- upvalues: Kind (copy)
	local FragmentSpread = p3._fragmentSpreads[Removed] or {}
	
	if not p3._fragmentSpreads[Removed] then
		local List = { Removed }
		while #List ~= 0 do
			for _, Selection in ipairs(table.remove(List).selections) do
				if Selection.kind == Kind.FRAGMENT_SPREAD then
					table.insert(FragmentSpread, Selection)
				elseif Selection.selectionSet then
					table.insert(List, Selection.selectionSet)
				end
			end
		end
		p3._fragmentSpreads[Removed] = FragmentSpread
	end
	return FragmentSpread
end

function ASTValidationContext.getRecursivelyReferencedFragments(p4, p5)
	local RecursivelyReferencedFragment = p4._recursivelyReferencedFragments[p5] or {}
	
	if not p4._recursivelyReferencedFragments[p5] then
		local T = {}
		local List = { p5.selectionSet }
		while #List ~= 0 do
			for _, FragmentSpread in ipairs(p4:getFragmentSpreads((table.remove(List)))) do
				local Value = FragmentSpread.name.value
				
				if T[Value] ~= true then
					T[Value] = true
					local Fragment = p4:getFragment(Value)
					
					if Fragment then
						table.insert(RecursivelyReferencedFragment, Fragment)
						table.insert(List, Fragment.selectionSet)
					end
				end
			end
		end
		p4._recursivelyReferencedFragments[p5] = RecursivelyReferencedFragment
	end
	return RecursivelyReferencedFragment
end

local Meta = setmetatable({}, { __index = ASTValidationContext })
local Metatable1 = { __index = Meta }

function Meta.new(Ast, _schema, OnError)
	-- upvalues: ASTValidationContext (copy), Metatable1 (copy)
	local NewASTValidationContext = ASTValidationContext.new(Ast, OnError)
	NewASTValidationContext._schema = _schema
	
	return (setmetatable(NewASTValidationContext, Metatable1))
end

function Meta.getSchema(p6)
	return p6._schema
end

local Meta1 = setmetatable({}, { __index = ASTValidationContext })
local Metatable2 = { __index = Meta1 }

function Meta1.new(_schema, Ast, _typeInfo, OnError)
	-- upvalues: ASTValidationContext (copy), Map (copy), Metatable2 (copy)
	local NewASTValidationContext = ASTValidationContext.new(Ast, OnError)
	NewASTValidationContext._schema = _schema
	NewASTValidationContext._typeInfo = _typeInfo
	NewASTValidationContext._variableUsages = Map.new()
	NewASTValidationContext._recursiveVariableUsages = Map.new()
	
	return (setmetatable(NewASTValidationContext, Metatable2))
end

function Meta1.getSchema(p6)
	return p6._schema
end

function Meta1.getVariableUsages(p6, p7)
	-- upvalues: TypeInfo (copy), VisitFunction (copy), VisitWithTypeInfoFunction (copy)
	local VariableUsage = p6._variableUsages[p7]
	
	if not VariableUsage then
		local List = {}
		local NewTypeInfo = TypeInfo.new(p6._schema)
		VisitFunction(p7, VisitWithTypeInfoFunction(NewTypeInfo, {
			VariableDefinition = function(): boolean
				return false
			end,
			Variable = function(_, Node)
				-- upvalues: List (copy), NewTypeInfo (copy)
				table.insert(List, {
					node = Node,
					type = NewTypeInfo:getInputType(),
					defaultValue = NewTypeInfo:getDefaultValue()
				})
			end
		}))
		VariableUsage = List
		p6._variableUsages[p7] = VariableUsage
	end
	return VariableUsage
end

function Meta1.getRecursiveVariableUsages(p6, p7)
	-- upvalues: Array (copy)
	local RecursiveVariableUsage = p6._recursiveVariableUsages[p7]
	
	if not RecursiveVariableUsage then
		RecursiveVariableUsage = p6:getVariableUsages(p7)
		
		for _, RecursivelyReferencedFragment in ipairs(p6:getRecursivelyReferencedFragments(p7)) do
			RecursiveVariableUsage = Array.concat(RecursiveVariableUsage, p6:getVariableUsages(RecursivelyReferencedFragment))
		end
		p6._recursiveVariableUsages[p7] = RecursiveVariableUsage
	end
	return RecursiveVariableUsage
end

function Meta1.getType(p8)
	return p8._typeInfo:getType()
end

function Meta1.getParentType(p8)
	return p8._typeInfo:getParentType()
end

function Meta1.getInputType(p8)
	return p8._typeInfo:getInputType()
end

function Meta1.getParentInputType(p8)
	return p8._typeInfo:getParentInputType()
end

function Meta1.getFieldDef(p8)
	return p8._typeInfo:getFieldDef()
end

function Meta1.getDirective(p8)
	return p8._typeInfo:getDirective()
end

function Meta1.getArgument(p8)
	return p8._typeInfo:getArgument()
end

function Meta1.getEnumValue(p8)
	return p8._typeInfo:getEnumValue()
end

return {
	ASTValidationContext = ASTValidationContext,
	SDLValidationContext = Meta,
	ValidationContext = Meta1
}