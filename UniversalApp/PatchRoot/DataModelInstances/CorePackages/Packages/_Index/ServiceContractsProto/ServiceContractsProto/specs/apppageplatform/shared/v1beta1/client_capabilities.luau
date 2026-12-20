return {
	messages = {
		ClientCapabilities = "ClientCapabilities|1,enabled_capabilities,,e,capability.Capability,repeated;2,proto_version,,s,,;3,platform,,e,Platform,;4,registered_ui_component_types,,e,ui_component_type.UiComponentType,repeated;5,registered_action_types,,e,actions.ActionType,repeated;7,runtime_flag_values,,b,,map:ClientCapabilities_RuntimeFlagValuesEntry",
		ClientCapabilities_RuntimeFlagValuesEntry = "RuntimeFlagValuesEntry|1,key,,s,,;2,value,,b,,"
	},
	enums = {
		Platform = "PLATFORM_INVALID=0,PLATFORM_WEB=1,PLATFORM_APP=2"
	},
	exports = { "ClientCapabilities", "Platform" }
}