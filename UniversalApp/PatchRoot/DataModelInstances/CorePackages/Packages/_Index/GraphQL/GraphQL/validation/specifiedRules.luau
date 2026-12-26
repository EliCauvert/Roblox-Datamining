-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Rules = script.Parent.rules
local ExecutableDefinitionsRule = require(Rules.ExecutableDefinitionsRule).ExecutableDefinitionsRule
local UniqueOperationNamesRule = require(Rules.UniqueOperationNamesRule).UniqueOperationNamesRule
local LoneAnonymousOperationRule = require(Rules.LoneAnonymousOperationRule).LoneAnonymousOperationRule
local SingleFieldSubscriptionsRule = require(Rules.SingleFieldSubscriptionsRule).SingleFieldSubscriptionsRule
local KnownTypeNamesRule = require(Rules.KnownTypeNamesRule).KnownTypeNamesRule
local FragmentsOnCompositeTypesRule = require(Rules.FragmentsOnCompositeTypesRule).FragmentsOnCompositeTypesRule
local VariablesAreInputTypesRule = require(Rules.VariablesAreInputTypesRule).VariablesAreInputTypesRule
local ScalarLeafsRule = require(Rules.ScalarLeafsRule).ScalarLeafsRule
local FieldsOnCorrectTypeRule = require(Rules.FieldsOnCorrectTypeRule).FieldsOnCorrectTypeRule
local UniqueFragmentNamesRule = require(Rules.UniqueFragmentNamesRule).UniqueFragmentNamesRule
local KnownFragmentNamesRule = require(Rules.KnownFragmentNamesRule).KnownFragmentNamesRule
local NoUnusedFragmentsRule = require(Rules.NoUnusedFragmentsRule).NoUnusedFragmentsRule
local PossibleFragmentSpreadsRule = require(Rules.PossibleFragmentSpreadsRule).PossibleFragmentSpreadsRule
local NoFragmentCyclesRule = require(Rules.NoFragmentCyclesRule).NoFragmentCyclesRule
local UniqueVariableNamesRule = require(Rules.UniqueVariableNamesRule).UniqueVariableNamesRule
local NoUndefinedVariablesRule = require(Rules.NoUndefinedVariablesRule).NoUndefinedVariablesRule
local NoUnusedVariablesRule = require(Rules.NoUnusedVariablesRule).NoUnusedVariablesRule
local KnownDirectivesRule = require(Rules.KnownDirectivesRule).KnownDirectivesRule
local UniqueDirectivesPerLocationRule = require(Rules.UniqueDirectivesPerLocationRule).UniqueDirectivesPerLocationRule
local KnownArgumentNamesRuleModule = require(Rules.KnownArgumentNamesRule)
local KnownArgumentNamesRule = KnownArgumentNamesRuleModule.KnownArgumentNamesRule
local KnownArgumentNamesOnDirectivesRule = KnownArgumentNamesRuleModule.KnownArgumentNamesOnDirectivesRule
local UniqueArgumentNamesRule = require(Rules.UniqueArgumentNamesRule).UniqueArgumentNamesRule
local ValuesOfCorrectTypeRule = require(Rules.ValuesOfCorrectTypeRule).ValuesOfCorrectTypeRule
local ProvidedRequiredArgumentsRuleModule = require(Rules.ProvidedRequiredArgumentsRule)
local ProvidedRequiredArgumentsRule = ProvidedRequiredArgumentsRuleModule.ProvidedRequiredArgumentsRule
local ProvidedRequiredArgumentsOnDirectivesRule = ProvidedRequiredArgumentsRuleModule.ProvidedRequiredArgumentsOnDirectivesRule
local VariablesInAllowedPositionRule = require(Rules.VariablesInAllowedPositionRule).VariablesInAllowedPositionRule
local OverlappingFieldsCanBeMergedRule = require(Rules.OverlappingFieldsCanBeMergedRule).OverlappingFieldsCanBeMergedRule
local UniqueInputFieldNamesRule = require(Rules.UniqueInputFieldNamesRule).UniqueInputFieldNamesRule

return {
	specifiedRules = {
		ExecutableDefinitionsRule, UniqueOperationNamesRule,
		LoneAnonymousOperationRule, SingleFieldSubscriptionsRule, KnownTypeNamesRule,
		FragmentsOnCompositeTypesRule, VariablesAreInputTypesRule, ScalarLeafsRule,
		FieldsOnCorrectTypeRule, UniqueFragmentNamesRule, KnownFragmentNamesRule,
		NoUnusedFragmentsRule, PossibleFragmentSpreadsRule, NoFragmentCyclesRule,
		UniqueVariableNamesRule, NoUndefinedVariablesRule, NoUnusedVariablesRule,
		KnownDirectivesRule, UniqueDirectivesPerLocationRule, KnownArgumentNamesRule,
		UniqueArgumentNamesRule, ValuesOfCorrectTypeRule,
		ProvidedRequiredArgumentsRule, VariablesInAllowedPositionRule,
		OverlappingFieldsCanBeMergedRule, UniqueInputFieldNamesRule
	},
	specifiedSDLRules = {
		require(Rules.LoneSchemaDefinitionRule).LoneSchemaDefinitionRule,
		require(Rules.UniqueOperationTypesRule).UniqueOperationTypesRule,
		require(Rules.UniqueTypeNamesRule).UniqueTypeNamesRule,
		require(Rules.UniqueEnumValueNamesRule).UniqueEnumValueNamesRule,
		require(Rules.UniqueFieldDefinitionNamesRule).UniqueFieldDefinitionNamesRule,
		require(Rules.UniqueDirectiveNamesRule).UniqueDirectiveNamesRule,
		KnownTypeNamesRule, KnownDirectivesRule, UniqueDirectivesPerLocationRule,
		require(Rules.PossibleTypeExtensionsRule).PossibleTypeExtensionsRule,
		KnownArgumentNamesOnDirectivesRule, UniqueArgumentNamesRule,
		UniqueInputFieldNamesRule, ProvidedRequiredArgumentsOnDirectivesRule
	}
}