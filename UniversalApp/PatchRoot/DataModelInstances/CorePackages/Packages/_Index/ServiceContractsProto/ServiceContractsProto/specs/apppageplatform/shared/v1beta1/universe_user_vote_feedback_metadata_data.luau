return {
	messages = {
		UniverseUserVoteFeedbackMetadataData = "UniverseUserVoteFeedbackMetadataData|1,capabilities,,m,UniverseUserVoteFeedbackMetadataData_Capabilities,;2,categories,,m,UniverseUserVoteFeedbackMetadataData_Category,repeated;3,comment,,m,UniverseUserVoteFeedbackMetadataData_Comment,;4,metadata,,m,UniverseUserVoteFeedbackMetadataData_Metadata,",
		UniverseUserVoteFeedbackMetadataData_Capabilities = "Capabilities|1,can_submit_review,,b,,;2,can_submit_comment,,b,,;3,can_submit_category_options,,b,,optional",
		UniverseUserVoteFeedbackMetadataData_Category = "Category|1,type,,s,,;2,label,,s,,;3,allows_multiple_selections,,b,,;4,options,,m,UniverseUserVoteFeedbackMetadataData_Category_Option,repeated",
		UniverseUserVoteFeedbackMetadataData_Category_Option = "Option|1,id,,s,,;2,label,,s,,",
		UniverseUserVoteFeedbackMetadataData_Comment = "Comment|1,label,,s,,;2,placeholder_text,,s,,;3,minimum_length,,i,,;4,maximum_length,,i,,",
		UniverseUserVoteFeedbackMetadataData_Metadata = "Metadata|1,disclaimer_label,,s,,;2,submit_button_label,,s,,;3,form_title_label,,s,,"
	},
	enums = {},
	exports = {
		"UniverseUserVoteFeedbackMetadataData",
		"UniverseUserVoteFeedbackMetadataData_Capabilities",
		"UniverseUserVoteFeedbackMetadataData_Category",
		"UniverseUserVoteFeedbackMetadataData_Category_Option",
		"UniverseUserVoteFeedbackMetadataData_Comment",
		"UniverseUserVoteFeedbackMetadataData_Metadata"
	}
}