-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Const\\MusicianConst.lua

local MusicianConst = {
	MAX_MUSIC_ID_LENGTH = 128,
	REALTIME_PLAYBACK_INTERVAL = 0.05,
	REALTIME_SEND_INTERVAL = 1,
	REMOTE_PLAY_DELAY_SECONDS = 2,
	MAX_REALTIME_PACKET_BYTES = 2048,
	MAX_REALTIME_NOTE_BATCH = 64,
	MAX_MUSIC_PATH_LENGTH = 512
}

MusicianConst.PLAY_STATE = {
	READY = 1,
	IDLE = 0,
	PAUSED = 3,
	PLAYING = 2
}
MusicianConst.MUSIC_TYPE = {
	NONE = 0,
	REALTIME = 3,
	MML = 2,
	SYSTEM = 1
}

return MusicianConst
