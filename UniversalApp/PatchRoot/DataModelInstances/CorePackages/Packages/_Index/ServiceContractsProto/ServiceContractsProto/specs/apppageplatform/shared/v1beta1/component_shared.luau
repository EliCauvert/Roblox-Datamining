return {
	messages = {
		AccessibilityProps = "AccessibilityProps|1,hidden,,m,prop_types.BoolProp,;2,label,,m,prop_types.StringProp,",
		ComponentShared = "ComponentShared|1,component_type,,e,ui_component_type.UiComponentType,;2,data,,m,hydration_data_spec.HydrationDataSpec,repeated;3,analytics_data,,m,analytics_data.AnalyticsDataField,map:ComponentShared_AnalyticsDataEntry;4,is_component_filtered,,m,prop_types.BoolProp,;5,accessibility,,m,AccessibilityProps,",
		ComponentShared_AnalyticsDataEntry = "AnalyticsDataEntry|1,key,,s,,;2,value,,m,analytics_data.AnalyticsDataField,"
	},
	enums = {},
	exports = { "AccessibilityProps", "ComponentShared" }
}