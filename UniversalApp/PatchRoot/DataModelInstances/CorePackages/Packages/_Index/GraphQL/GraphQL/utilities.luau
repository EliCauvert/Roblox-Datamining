-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BuildASTSchemaModule = require(script.buildASTSchema)
local PrintSchemaModule = require(script.printSchema)
local TypeInfoModule = require(script.TypeInfo)
local TypeComparatorsModule = require(script.typeComparators)
local AssertValidNameModule = require(script.assertValidName)
local FindBreakingChangesModule = require(script.findBreakingChanges)

return {
	getIntrospectionQuery = require(script.getIntrospectionQuery).getIntrospectionQuery,
	getOperationAST = require(script.getOperationAST).getOperationAST,
	getOperationRootType = require(script.getOperationRootType).getOperationRootType,
	introspectionFromSchema = require(script.introspectionFromSchema).introspectionFromSchema,
	buildClientSchema = require(script.buildClientSchema).buildClientSchema,
	buildASTSchema = BuildASTSchemaModule.buildASTSchema,
	buildSchema = BuildASTSchemaModule.buildSchema,
	parse = BuildASTSchemaModule.parse,
	extendSchema = require(script.extendSchema).extendSchema,
	lexicographicSortSchema = require(script.lexicographicSortSchema).lexicographicSortSchema,
	printSchema = PrintSchemaModule.printSchema,
	printType = PrintSchemaModule.printType,
	printIntrospectionSchema = PrintSchemaModule.printIntrospectionSchema,
	typeFromAST = require(script.typeFromAST).typeFromAST,
	valueFromAST = require(script.valueFromAST).valueFromAST,
	valueFromASTUntyped = require(script.valueFromASTUntyped).valueFromASTUntyped,
	astFromValue = require(script.astFromValue).astFromValue,
	TypeInfo = TypeInfoModule.TypeInfo,
	visitWithTypeInfo = TypeInfoModule.visitWithTypeInfo,
	coerceInputValue = require(script.coerceInputValue).coerceInputValue,
	concatAST = require(script.concatAST).concatAST,
	separateOperations = require(script.separateOperations).separateOperations,
	stripIgnoredCharacters = require(script.stripIgnoredCharacters).stripIgnoredCharacters,
	isEqualType = TypeComparatorsModule.isEqualType,
	isTypeSubTypeOf = TypeComparatorsModule.isTypeSubTypeOf,
	doTypesOverlap = TypeComparatorsModule.doTypesOverlap,
	assertValidName = AssertValidNameModule.assertValidName,
	isValidNameError = AssertValidNameModule.isValidNameError,
	BreakingChangeType = FindBreakingChangesModule.BreakingChangeType,
	DangerousChangeType = FindBreakingChangesModule.DangerousChangeType,
	findBreakingChanges = FindBreakingChangesModule.findBreakingChanges,
	findDangerousChanges = FindBreakingChangesModule.findDangerousChanges
}