return {
	messages = {
		AnalyticsDataField = "AnalyticsDataField|1,binding_path,,s,,oneof:kind;2,literal,,s,,oneof:kind;3,conditional,,m,AnalyticsDataField_ConditionalOptions,oneof:kind",
		AnalyticsDataField_ConditionalOption = "ConditionalOption|1,condition,,m,prop_condition.PropCondition,;2,literal,,s,,oneof:kind;3,binding_path,,s,,oneof:kind",
		AnalyticsDataField_ConditionalOptions = "ConditionalOptions|1,options,,m,AnalyticsDataField_ConditionalOption,repeated"
	},
	enums = {},
	exports = {
		"AnalyticsDataField",
		"AnalyticsDataField_ConditionalOption",
		"AnalyticsDataField_ConditionalOptions"
	}
}