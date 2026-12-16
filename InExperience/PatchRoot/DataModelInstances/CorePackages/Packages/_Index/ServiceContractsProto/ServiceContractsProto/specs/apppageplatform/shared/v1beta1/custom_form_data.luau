return {
	messages = {
		CustomFormData = "CustomFormData|1,form_definition,,m,CustomFormDefinitionData,;2,viewer_response,,m,CustomFormResponseData,;3,results,,m,CustomFormResultsData,;4,is_editable,,b,,optional;5,disabled_message,,s,,optional",
		CustomFormDefinitionData = "CustomFormDefinitionData|1,form_id,,s,,;2,title,,s,,optional;3,description,,s,,optional;4,sections,,m,CustomFormSectionData,repeated",
		CustomFormSectionData = "CustomFormSectionData|1,id,,s,,;2,header,,s,,optional;3,fields,,m,CustomFormFieldData,repeated",
		CustomFormFieldData = "CustomFormFieldData|1,field_id,,s,,;2,field_type,,e,CustomFormFieldType,;3,label,,s,,optional;4,options,,m,CustomFormOptionData,repeated",
		CustomFormOptionData = "CustomFormOptionData|1,option_id,,s,,;2,label,,s,,",
		CustomFormResponseData = "CustomFormResponseData|1,answers,,m,CustomFormAnswerData,repeated",
		CustomFormAnswerData = "CustomFormAnswerData|1,field_id,,s,,;2,option_ids,,s,,repeated",
		CustomFormResultsData = "CustomFormResultsData|1,total_responses,,l,,;2,field_results,,m,CustomFormFieldResultData,repeated",
		CustomFormFieldResultData = "CustomFormFieldResultData|1,field_id,,s,,;2,option_results,,m,CustomFormOptionResultData,repeated",
		CustomFormOptionResultData = "CustomFormOptionResultData|1,option_id,,s,,;2,vote_count,,l,,;3,percentage,,i,,"
	},
	enums = {
		CustomFormFieldType = "CUSTOM_FORM_FIELD_TYPE_INVALID=0,CUSTOM_FORM_FIELD_TYPE_RADIO=1,CUSTOM_FORM_FIELD_TYPE_CHECKBOX=2"
	},
	exports = {
		"CustomFormData", "CustomFormDefinitionData", "CustomFormSectionData",
		"CustomFormFieldData", "CustomFormOptionData", "CustomFormResponseData",
		"CustomFormAnswerData", "CustomFormResultsData", "CustomFormFieldResultData",
		"CustomFormOptionResultData", "CustomFormFieldType"
	}
}