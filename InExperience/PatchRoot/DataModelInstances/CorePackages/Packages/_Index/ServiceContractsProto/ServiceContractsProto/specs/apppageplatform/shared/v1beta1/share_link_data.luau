return {
	messages = {
		GenericShareLinkData = "GenericShareLinkData|1,literal,,m,GenericShareLinkData_GenericShareLinkLiteralData,oneof:kind",
		GenericShareLinkData_GenericShareLinkLiteralData = "GenericShareLinkLiteralData|1,url,,m,prop_types.StringProp,;2,share_url_context,,m,prop_types.StringProp,",
		ShareLinkFetchData = "ShareLinkFetchData|1,literal,,m,ShareLinkFetchData_ShareLinkFetchLiteralData,oneof:kind",
		ShareLinkFetchData_ShareLinkFetchLiteralData = "ShareLinkFetchLiteralData|1,share_url_context,,m,prop_types.StringProp,;2,link_type,,m,prop_types.StringProp,;3,link_data,,m,ShareLinkPayload,",
		ShareLinkPayload = "ShareLinkPayload|1,experience_share_link_payload,,m,ExperienceShareLinkPayload,oneof:oneof_prop;2,event_share_link_payload,,m,EventShareLinkPayload,oneof:oneof_prop;3,landing_page_share_link_payload,,m,LandingPageShareLinkPayload,oneof:oneof_prop",
		ExperienceShareLinkPayload = "ExperienceShareLinkPayload|1,literal,,m,ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload,oneof:kind",
		ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload = "ExperienceShareLinkLiteralPayload|1,universe_id,,m,prop_types.StringProp,",
		EventShareLinkPayload = "EventShareLinkPayload|1,literal,,m,EventShareLinkPayload_EventShareLinkLiteralPayload,oneof:kind",
		EventShareLinkPayload_EventShareLinkLiteralPayload = "EventShareLinkLiteralPayload|1,event_id,,m,prop_types.StringProp,",
		LandingPageShareLinkPayload = "LandingPageShareLinkPayload|1,literal,,m,LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload,oneof:kind",
		LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload = "LandingPageShareLinkLiteralPayload|1,page,,m,prop_types.StringProp,"
	},
	enums = {},
	exports = {
		"GenericShareLinkData", "GenericShareLinkData_GenericShareLinkLiteralData",
		"ShareLinkFetchData", "ShareLinkFetchData_ShareLinkFetchLiteralData",
		"ShareLinkPayload", "ExperienceShareLinkPayload",
		"ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload",
		"EventShareLinkPayload", "EventShareLinkPayload_EventShareLinkLiteralPayload",
		"LandingPageShareLinkPayload",
		"LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload"
	}
}