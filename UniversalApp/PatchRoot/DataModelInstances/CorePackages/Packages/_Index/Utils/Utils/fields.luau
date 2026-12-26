-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Object = LuauPolyfillModule.Object
local GraphQLObjectType = require(Parent.GraphQL).GraphQLObjectType
local MapperKind = require(script.Parent.Interfaces).MapperKind
local MapSchemaModule = require(script.Parent.mapSchema)
local MapSchemaFunction = MapSchemaModule.mapSchema
local CorrectASTNodesFunction = MapSchemaModule.correctASTNodes
local AddTypesFunction = require(script.Parent.addTypes).addTypes
local Map = LuauPolyfillModule.Map

return {
	appendObjectFields = function(p1, Name, Fields)
		-- upvalues: AddTypesFunction (copy), GraphQLObjectType (copy), MapSchemaFunction (copy), MapperKind (copy), Map (copy), CorrectASTNodesFunction (copy), Object (copy)
		if p1:getType(Name) == nil then
			return AddTypesFunction(p1, { GraphQLObjectType.new({ name = Name, fields = Fields }) })
		else
			return MapSchemaFunction(p1, {
				[MapperKind.OBJECT_TYPE] = function(p2)
					-- upvalues: Name (copy), Map (upval), Fields (copy), CorrectASTNodesFunction (upval), GraphQLObjectType (upval), Object (upval)
					if p2.name ~= Name then
						return nil
					end
					local Config = p2:toConfig()
					local Fields1 = Config.fields
					local NewMap = Map.new()
					
					for _, Value in Fields1 do
						local v1 = Value[1]
						NewMap:set(v1, Fields1:get(v1))
					end
					for _, Field in Fields do
						local v2 = Field[1]
						NewMap:set(v2, Fields:get(v2))
					end
					return (CorrectASTNodesFunction(GraphQLObjectType.new(Object.assign({}, Config, { fields = NewMap }))))
				end
			})
		end
	end,
	removeObjectFields = function(p2, Name, Callback)
		-- upvalues: Map (copy), MapSchemaFunction (copy), MapperKind (copy), Boolean (copy), CorrectASTNodesFunction (copy), GraphQLObjectType (copy), Object (copy)
		local NewMap = Map.new()
		
		return {
			MapSchemaFunction(p2, {
				[MapperKind.OBJECT_TYPE] = function(p3)
					-- upvalues: Name (copy), Map (upval), Boolean (upval), Callback (copy), NewMap (copy), CorrectASTNodesFunction (upval), GraphQLObjectType (upval), Object (upval)
					if p3.name ~= Name then
						return nil
					end
					local Config = p3:toConfig()
					local Fields = Config.fields
					local NewMap1 = Map.new()
					
					for _, Field in Fields do
						local Unpacked = table.unpack(Field)
						local GetResult = Fields:get(Unpacked)
						
						if Boolean.toJSBoolean(Callback(Unpacked, GetResult)) then
							NewMap:set(Unpacked, GetResult)
						else
							NewMap1:set(Unpacked, GetResult)
						end
					end
					return (CorrectASTNodesFunction(GraphQLObjectType.new(Object.assign({}, Config, { fields = NewMap1 }))))
				end
			}),
			NewMap
		}
	end,
	selectObjectFields = function(p3, Name, Callback)
		-- upvalues: Map (copy), MapSchemaFunction (copy), MapperKind (copy), Boolean (copy)
		local NewMap = Map.new()
		MapSchemaFunction(p3, {
			[tostring(MapperKind.OBJECT_TYPE)] = function(p4)
				-- upvalues: Name (copy), Boolean (upval), Callback (copy), NewMap (copy)
				if p4.name == Name then
					local Fields = p4:toConfig().fields
					
					for _, Field in Fields do
						local v1 = Field[1]
						local GetResult = Fields:get(v1)
						
						if Boolean.toJSBoolean(Callback(v1, GetResult)) then
							NewMap:set(v1, GetResult)
						end
					end
				end
				return nil
			end
		})
		
		return NewMap
	end,
	modifyObjectFields = function(p4, Name, Callback, p5)
		-- upvalues: Map (copy), MapSchemaFunction (copy), MapperKind (copy), Boolean (copy), CorrectASTNodesFunction (copy), GraphQLObjectType (copy), Object (copy)
		local NewMap = Map.new()
		
		return {
			MapSchemaFunction(p4, {
				[MapperKind.OBJECT_TYPE] = function(p6)
					-- upvalues: Name (copy), Map (upval), Boolean (upval), Callback (copy), NewMap (copy), p5 (copy), CorrectASTNodesFunction (upval), GraphQLObjectType (upval), Object (upval)
					if p6.name ~= Name then
						return nil
					end
					local Config = p6:toConfig()
					local Fields = Config.fields
					local NewMap1 = Map.new()
					
					for _, Field in Fields do
						local v1 = Field[1]
						local GetResult = Fields:get(v1)
						
						if Boolean.toJSBoolean(Callback(v1, GetResult)) then
							NewMap:set(v1, GetResult)
						else
							NewMap1:set(v1, GetResult)
						end
					end
					for _, Value in p5 do
						local v2 = Value[1]
						NewMap1:set(v2, (p5:get(v2)))
					end
					return (CorrectASTNodesFunction(GraphQLObjectType.new(Object.assign({}, Config, { fields = NewMap1 }))))
				end
			}),
			NewMap
		}
	end
}