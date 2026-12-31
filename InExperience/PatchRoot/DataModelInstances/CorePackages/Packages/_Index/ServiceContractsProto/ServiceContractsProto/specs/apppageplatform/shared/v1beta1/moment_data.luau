return {
	messages = {
		MomentData = "MomentData|1,moment_id,,s,,optional;2,asset_id,,s,,optional;3,creator_id,,s,,optional;4,status,,s,,optional;5,metadata,,m,MomentData_MomentMetadata,",
		MomentData_MomentMetadata = "MomentMetadata|1,asset_total_duration_seconds,,f,,optional;2,capture_type,,s,,optional;3,description,,s,,optional;4,capture_universe_id,,s,,optional;5,capture_place_id,,s,,optional;6,edits,,m,MomentData_MomentMetadata_MomentEdits,",
		MomentData_MomentMetadata_MomentEdits = "MomentEdits|1,music,,m,MomentData_MomentMetadata_MomentEdits_MusicEdit,;2,trim,,m,MomentData_MomentMetadata_MomentEdits_TrimEdit,;3,text_overlays,,m,MomentData_MomentMetadata_MomentEdits_TextOverlay,repeated",
		MomentData_MomentMetadata_MomentEdits_MusicEdit = "MusicEdit|1,asset_id,,s,,optional;2,start_time_seconds,,f,,optional",
		MomentData_MomentMetadata_MomentEdits_TrimEdit = "TrimEdit|1,start_time_seconds,,f,,optional;2,end_time_seconds,,f,,optional",
		MomentData_MomentMetadata_MomentEdits_TextOverlay = "TextOverlay|1,position,,f,,repeated;2,rotation,,f,,optional;3,scale,,f,,optional;4,text,,s,,optional;5,style,,m,MomentData_MomentMetadata_MomentEdits_TextOverlay_Style,;6,z_index,,i,,optional",
		MomentData_MomentMetadata_MomentEdits_TextOverlay_Style = "Style|1,font,,s,,optional;2,font_color,,f,,repeated;3,font_size,,f,,optional;4,text_x_alignment,,s,,optional"
	},
	enums = {},
	exports = {
		"MomentData", "MomentData_MomentMetadata",
		"MomentData_MomentMetadata_MomentEdits",
		"MomentData_MomentMetadata_MomentEdits_MusicEdit",
		"MomentData_MomentMetadata_MomentEdits_TrimEdit",
		"MomentData_MomentMetadata_MomentEdits_TextOverlay",
		"MomentData_MomentMetadata_MomentEdits_TextOverlay_Style"
	}
}