return {
	messages = {
		Post = "Post|1,metadata,,m,PostMetadata,;2,tracks,,m,Track,repeated",
		PostMetadata = "PostMetadata|1,origin,,e,PostOrigin,;2,caption,,s,,;3,total_duration,,m,duration.Duration,;4,content_language,,s,,",
		Track = "Track|1,type,,e,TrackType,;2,slots,,m,Slot,repeated",
		Slot = "Slot|1,slot_id,,s,,;2,time_range,,m,TimeRange,;10,visual,,m,VisualSlot,oneof:content;11,audio,,m,AudioSlot,oneof:content;12,experience_annotation,,m,ExperienceAnnotationSlot,oneof:content;13,avatar_annotation,,m,AvatarAnnotationSlot,oneof:content",
		VisualSlot = "VisualSlot|1,z_index,,i,,;2,transform,,m,Transform,;10,video,,m,VideoSlot,oneof:content;11,image,,m,ImageSlot,oneof:content;12,text_label,,m,TextLabelSlot,oneof:content;13,scene,,m,SceneSlot,oneof:content",
		VideoSlot = "VideoSlot|1,asset_id,,l,,;2,trim,,m,TimeRange,",
		ImageSlot = "ImageSlot|1,asset_id,,l,,",
		TextLabelSlot = "TextLabelSlot|1,text,,s,,;2,font,,m,FontInfo,;3,text_x_alignment,,e,TextXAlignment,;4,font_color,,m,Color3,;5,font_size,,f,,",
		SceneSlot = "SceneSlot|1,asset_id,,l,,;2,rbxm_data,,y,,;3,scene_type,,e,SceneType,",
		AudioSlot = "AudioSlot|1,asset_id,,l,,;2,trim,,m,TimeRange,;3,audio_type,,e,AudioType,;4,source_trim,,m,TimeRange,;10,tts,,m,TtsAudioContext,oneof:context",
		TtsAudioContext = "TtsAudioContext|1,text,,s,,;2,voice_id,,l,,;3,pitch,,d,,;4,speed,,d,,",
		ExperienceAnnotationSlot = "ExperienceAnnotationSlot|1,universe_id,,l,,;2,place_id,,l,,",
		AvatarAnnotationSlot = "AvatarAnnotationSlot|1,outfit_id,,l,,",
		TimeRange = "TimeRange|1,offset_duration,,m,duration.Duration,;2,duration,,m,duration.Duration,",
		Transform = "Transform|1,position,,m,Vec2,;2,rotation,,f,,;3,scale,,f,,",
		Vec2 = "Vec2|1,x,,f,,;2,y,,f,,",
		Color3 = "Color3|1,r,,f,,;2,g,,f,,;3,b,,f,,",
		FontInfo = "FontInfo|1,enumerated_font,,e,EnumeratedFont,oneof:font_source;2,family_asset_id,,l,,oneof:font_source"
	},
	enums = {
		PostOrigin = "POST_ORIGIN_INVALID=0,POST_ORIGIN_CAPTURE_VIDEO=1,POST_ORIGIN_CAPTURE_SCREENSHOT=2,POST_ORIGIN_INFLUENCER_UPLOAD=3,POST_ORIGIN_AVATAR=4,POST_ORIGIN_3D_SNAPSHOT_SCENE=5",
		TrackType = "TRACK_TYPE_INVALID=0,TRACK_TYPE_VISUAL=1,TRACK_TYPE_AUDIO=2,TRACK_TYPE_ANNOTATION=3",
		SceneType = "SCENE_TYPE_INVALID=0,SCENE_TYPE_AVATAR=1,SCENE_TYPE_SCENE3D=2",
		AudioType = "AUDIO_TYPE_INVALID=0,AUDIO_TYPE_MUSIC=1,AUDIO_TYPE_TTS=2,AUDIO_TYPE_VOICE_OVER=3",
		EnumeratedFont = "ENUMERATED_FONT_INVALID=0,ENUMERATED_FONT_GOTHAM_BOLD=1,ENUMERATED_FONT_GOTHAM_BLACK=2,ENUMERATED_FONT_SOURCE_SANS=3,ENUMERATED_FONT_SOURCE_SANS_BOLD=4,ENUMERATED_FONT_FREDOKA_ONE=5,ENUMERATED_FONT_BANGERS=6,ENUMERATED_FONT_BUILDER_SANS_MEDIUM=7,ENUMERATED_FONT_LUCKIEST_GUY=8,ENUMERATED_FONT_PERMANENT_MARKER=9,ENUMERATED_FONT_CREEPSTER=10,ENUMERATED_FONT_ARCADE=11,ENUMERATED_FONT_SCI_FI=12,ENUMERATED_FONT_INDIE_FLOWER=13,ENUMERATED_FONT_GRENZE_GOTISCH=14,ENUMERATED_FONT_SPECIAL_ELITE=15",
		TextXAlignment = "TEXT_X_ALIGNMENT_INVALID=0,TEXT_X_ALIGNMENT_LEFT=1,TEXT_X_ALIGNMENT_CENTER=2,TEXT_X_ALIGNMENT_RIGHT=3"
	},
	exports = {
		"Post", "PostMetadata", "Track", "Slot", "VisualSlot", "VideoSlot",
		"ImageSlot", "TextLabelSlot", "SceneSlot", "AudioSlot", "TtsAudioContext",
		"ExperienceAnnotationSlot", "AvatarAnnotationSlot", "TimeRange", "Transform",
		"Vec2", "Color3", "FontInfo", "PostOrigin", "TrackType", "SceneType",
		"AudioType", "EnumeratedFont", "TextXAlignment"
	}
}