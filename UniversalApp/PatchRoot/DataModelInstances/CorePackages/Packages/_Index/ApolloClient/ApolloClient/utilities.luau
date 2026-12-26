-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Module = {}
local Parent = script.Parent
local Parent1 = Parent.Parent
local InvariantFunction: (any, any) -> () = require(Parent.jsutils.invariant).invariant
local Dev = require(script.globals).DEV
InvariantFunction(typeof(Dev) == "boolean", (tostring(Dev)))
Module.DEV = Dev
local Object = require(Parent1.LuauPolyfill).Object
Module.NULL = require(script.globals).NULL
local DirectivesModule = require(script.graphql.directives)
Module.shouldInclude = DirectivesModule.shouldInclude
Module.hasDirectives = DirectivesModule.hasDirectives
Module.hasClientExports = DirectivesModule.hasClientExports
Module.getDirectiveNames = DirectivesModule.getDirectiveNames
Module.getInclusionDirectives = DirectivesModule.getInclusionDirectives
local FragmentsModule = require(script.graphql.fragments)
Module.createFragmentMap = FragmentsModule.createFragmentMap
Module.getFragmentQueryDocument = FragmentsModule.getFragmentQueryDocument
Module.getFragmentFromSelection = FragmentsModule.getFragmentFromSelection
local GetFromASTModule = require(script.graphql.getFromAST)
Module.checkDocument = GetFromASTModule.checkDocument
Module.getOperationDefinition = GetFromASTModule.getOperationDefinition
Module.getOperationName = GetFromASTModule.getOperationName
Module.getFragmentDefinitions = GetFromASTModule.getFragmentDefinitions
Module.getQueryDefinition = GetFromASTModule.getQueryDefinition
Module.getFragmentDefinition = GetFromASTModule.getFragmentDefinition
Module.getMainDefinition = GetFromASTModule.getMainDefinition
Module.getDefaultValues = GetFromASTModule.getDefaultValues
local StoreUtilsModule = require(script.graphql.storeUtils)
Module.makeReference = StoreUtilsModule.makeReference
Module.isDocumentNode = StoreUtilsModule.isDocumentNode
Module.isReference = StoreUtilsModule.isReference
Module.isField = StoreUtilsModule.isField
Module.isInlineFragment = StoreUtilsModule.isInlineFragment
Module.valueToObjectRepresentation = StoreUtilsModule.valueToObjectRepresentation
Module.storeKeyNameFromField = StoreUtilsModule.storeKeyNameFromField
Module.argumentsObjectFromField = StoreUtilsModule.argumentsObjectFromField
Module.resultKeyNameFromField = StoreUtilsModule.resultKeyNameFromField
Module.getStoreKeyName = StoreUtilsModule.getStoreKeyName
Module.getTypenameFromResult = StoreUtilsModule.getTypenameFromResult
local TransformModule = require(script.graphql.transform)
Module.addTypenameToDocument = TransformModule.addTypenameToDocument
Module.buildQueryFromSelectionSet = TransformModule.buildQueryFromSelectionSet
Module.removeDirectivesFromDocument = TransformModule.removeDirectivesFromDocument
Module.removeConnectionDirectiveFromDocument = TransformModule.removeConnectionDirectiveFromDocument
Module.removeArgumentsFromDocument = TransformModule.removeArgumentsFromDocument
Module.removeFragmentSpreadFromDocument = TransformModule.removeFragmentSpreadFromDocument
Module.removeClientSetsFromDocument = TransformModule.removeClientSetsFromDocument
local PaginationModule = require(script.policies.pagination)
Module.concatPagination = PaginationModule.concatPagination
Module.offsetLimitPagination = PaginationModule.offsetLimitPagination
Module.relayStylePagination = PaginationModule.relayStylePagination
Module.Observable = require(script.observables.Observable).Observable
Object.assign(Module, require(script.common.mergeDeep))
Object.assign(Module, require(script.common.cloneDeep))
Object.assign(Module, require(script.common.maybeDeepFreeze))
Object.assign(Module, require(script.common.stringifyForDisplay))
Object.assign(Module, require(script.observables.iteration))
Object.assign(Module, require(script.observables.asyncMap))
Object.assign(Module, (require(script.observables.Concast)))
Object.assign(Module, require(script.observables.subclassing))
Object.assign(Module, require(script.common.arrays))
Object.assign(Module, require(script.common.objects))
Object.assign(Module, require(script.common.errorHandling))
Object.assign(Module, require(script.common.canUse))
Object.assign(Module, require(script.common.compact))
Object.assign(Module, require(script.common.makeUniqueId))

return Module