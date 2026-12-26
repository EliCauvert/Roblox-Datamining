-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script:FindFirstAncestor("InGameAssetReporting").InGameAssetReportUI.Resources.Types)

return {
	AnalyticsActions = {
		SetPlaceId = "SetPlaceId",
		AccumulateForTimeSpent = "AccumulateForTimeSpent",
		SetReasonSelection = "SetReasonSelection",
		SetSurfaceSelection = "SetSurfaceSelection",
		SetPrefilledSurfaceSelection = "SetPrefilledSurfaceSelection",
		SetCommentAdded = "SetCommentAdded",
		IncrementNextCount = "IncrementNextCount",
		IncremementAnnotationCount = "IncremementAnnotationCount",
		IncremementAnnotationUndoCount = "IncremementAnnotationUndoCount",
		IncremementAnnotationRedoCount = "IncremementAnnotationRedoCount",
		SetExtractionResults = "SetExtractionResults",
		SetViewportInformation = "SetViewportInformation",
		SetDidUserResize = "SetDidUserResize",
		SetVariant = "SetVariant"
	},
	AnalyticsInitialState = {
		interaction_type = 0,
		context = "ReportViaDMC",
		event_type = "ReportViaDMC",
		place_id = 0,
		accumulated_time_ms = 0,
		reason_selection = "",
		reason_change_count = -1,
		surface_selection = "",
		prefilled_surface_selection = "",
		comment_added = false,
		next_count = 0,
		annotation_place_count = 0,
		annotation_undo_count = 0,
		annotation_redo_count = 0,
		annotation_final_count = 0,
		avatar_final_count = 0,
		image_asset_count = 0,
		mesh_asset_count = 0,
		model_asset_count = 0,
		package_asset_count = 0,
		final_raycast_target_count = 0,
		final_raycast_completed_count = 0,
		final_raycast_resumption_count = 0,
		final_raycast_computation_time_us = 0,
		hit_count_map_size = 0,
		top_level_objects_size = 0,
		instances_traversed_count = 0,
		traversal_task_list_size = 0,
		traversal_tasks_completed_count = 0,
		extraction_resumption_count = 0,
		extraction_computation_time_us = 0,
		extraction_wall_time_us = 0,
		viewport_size_x = -1,
		viewport_size_y = -1,
		is_portrait_mode = false,
		did_user_resize = false,
		variant = ""
	},
	IpErrorCodes = {
		ClientNoAssetsExtracted = "client_no_assets_extracted",
		NoEligibleContents = "no_eligible_contents",
		Unknown = "unknown"
	},
	HighlightModeVariants = { Default = "default", NoPreview = "no_preview" }
}