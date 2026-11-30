# MIT License
# Copyright (c) 2026 箱庭电子博物馆（Diorama Computer Museum）项目作者
extends Node
## 模拟器网关 TCP 客户端（M0 原型）。
##
## 连接 127.0.0.1:7331 的网关（先运行 `python gw/gateway.py`），自动启动 fake
## 后端，把帧投放到 Main/Room/Screen 墙壁屏幕上；空格键注入一次键盘输入事件。
## 协议见 repo/gw/PROTOCOL.md。

const HOST := "127.0.0.1"
const PORT := 7331
const DEVICE_ID := "demo"

## F-8（TASK-281-A）：真跑候选槽位标记——静态数据源 = 251-B 槽位预留登记
## （docs/第三批真跑候选槽位预留_v1.md：四台仅登记方案、未建 manifest）。
const RUN_CANDIDATE_SLOTS := ["hercules-s370", "openmsx-msx2", "mini-vmac-macplus", "86box-pcxt"]

var _tcp := StreamPeerTCP.new()
var _recv_buf := ""
var _screen_tex := ImageTexture.new()
var _screen_mat := StandardMaterial3D.new()
var _start_sent := false
var _started := false
var _space_held := false
var _msg_count := 0
var _frame_parts := {}  # frame_id -> {total, seqs:{seq:data_b64}, meta}（frame_chunk 重组缓冲）

var _status_label: Label
var _info_label: Label
var _audio_label: Label
var _candidate_label: Label
var _audio_player: AudioStreamPlayer
var _audio_chunks := 0        # 累计收到的 audio_chunk 数
var _audio_degraded := false  # 是否处于占位 WAV 降级路径


func _ready() -> void:
	_audio_player = AudioStreamPlayer.new()
	add_child(_audio_player)
	_build_hud()
	var screen := get_node_or_null("/root/Main/Room/Screen") as MeshInstance3D
	if screen != null:
		_screen_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		screen.material_override = _screen_mat
		# 初始黑屏占位（与 fake 后端默认 320x240 一致）
		var img := Image.create(320, 240, false, Image.FORMAT_RGB8)
		img.fill(Color(0.02, 0.02, 0.03))
		_screen_tex = ImageTexture.create_from_image(img)
		_screen_mat.albedo_texture = _screen_tex
	_set_status("未连接")
	_tcp.connect_to_host(HOST, PORT)


func _build_hud() -> void:
	var hud := get_node_or_null("/root/Main/HUD") as CanvasLayer
	if hud == null:
		return
	_status_label = Label.new()
	_status_label.position = Vector2(16, 16)
	hud.add_child(_status_label)
	_info_label = Label.new()
	_info_label.anchor_top = 1.0
	_info_label.anchor_bottom = 1.0
	_info_label.offset_top = -40.0
	_info_label.offset_bottom = -16.0
	hud.add_child(_info_label)
	_audio_label = Label.new()
	_audio_label.anchor_top = 1.0
	_audio_label.anchor_bottom = 1.0
	_audio_label.offset_top = -62.0
	_audio_label.offset_bottom = -42.0
	_audio_label.add_theme_color_override("font_color", Color(0.6, 0.9, 0.7))
	hud.add_child(_audio_label)
	_set_audio("音频：未收到 chunk")
	# F-8（TASK-281-A）：真跑候选槽位标记行（静态提示；真跑需用户编译二进制后验）
	_candidate_label = Label.new()
	_candidate_label.position = Vector2(16, 38)
	_candidate_label.add_theme_color_override("font_color", Color(0.95, 0.8, 0.4))
	hud.add_child(_candidate_label)
	_candidate_label.text = "真跑候选：%s（预留态，待产包定案+用户编译二进制）" % ", ".join(RUN_CANDIDATE_SLOTS)


func _set_status(text: String) -> void:
	if _status_label != null:
		_status_label.text = "[网关] " + text


## F-8（TASK-281-A）：launch_device 直起入口静态定义——真跑条件满足时才触发；
## 当前四台为预留槽位（未转正、二进制待用户编译）→ 一律 false + 提示，不实际启动。
func request_direct_launch(slot_id: String) -> bool:
	if slot_id in RUN_CANDIDATE_SLOTS:
		_set_status("直起拒绝：%s 为真跑候选预留槽位（待产包定案+用户编译二进制）" % slot_id)
		return false
	_set_status("直起拒绝：%s 未登记真跑槽位" % slot_id)
	return false


func _set_info(text: String) -> void:
	if _info_label != null:
		_info_label.text = text


func _reconnect() -> void:
	_tcp = StreamPeerTCP.new()
	_tcp.connect_to_host(HOST, PORT)
	_start_sent = false
	_started = false
	_recv_buf = ""
	_set_status("重连中…")


func _send(obj: Dictionary) -> void:
	if _tcp.get_status() != StreamPeerTCP.STATUS_CONNECTED:
		return
	_tcp.put_data((JSON.stringify(obj) + "\n").to_utf8_buffer())


func _process(_delta: float) -> void:
	var status := _tcp.get_status()
	match status:
		StreamPeerTCP.STATUS_CONNECTED:
			if not _start_sent:
				_start_sent = true
				_send({
					"type": "start_device",
					"emulator": "fake",
					"device_id": DEVICE_ID,
					"config": {"width": 320, "height": 240, "fps": 24},
				})
				_set_status("已连接，正在启动 fake…")
			_poll()
		StreamPeerTCP.STATUS_ERROR:
			_set_status("连接失败：请先运行 python gw/gateway.py（端口 %d），按 R 重连" % PORT)
		StreamPeerTCP.STATUS_NONE:
			_set_status("连接中…（网关未启动？按 R 重连）")
	# 演示输入注入：空格发送一次键盘事件
	var space_now := Input.is_physical_key_pressed(KEY_SPACE)
	if space_now and not _space_held and _started \
			and status == StreamPeerTCP.STATUS_CONNECTED:
		_send({"type": "input_event", "device_id": DEVICE_ID,
			   "map": "keyboard", "key": "space", "value": true})
	_space_held = space_now
	if Input.is_physical_key_pressed(KEY_R) \
			and status != StreamPeerTCP.STATUS_CONNECTED:
		_reconnect()


func _poll() -> void:
	var avail := _tcp.get_available_bytes()
	while avail > 0:
		var res := _tcp.get_data(avail)
		if res[0] != OK:
			break
		_recv_buf += res[1].get_string_from_utf8()
		avail = _tcp.get_available_bytes()
	_parse_lines()


func _parse_lines() -> void:
	while true:
		var idx := _recv_buf.find("\n")
		if idx < 0:
			break
		var line := _recv_buf.substr(0, idx)
		_recv_buf = _recv_buf.substr(idx + 1)
		if line.strip_edges() != "":
			_handle_line(line)


func _handle_line(line: String) -> void:
	var data = JSON.parse_string(line)
	if typeof(data) != TYPE_DICTIONARY:
		return
	_msg_count += 1
	match str(data.get("type")):
		"start_device_ack":
			_started = true
			_set_status("fake 已启动：%s" % str(data.get("info")))
		"frame_ready":
			_apply_frame(int(data.get("frame_id", 0)), int(data.get("width", 0)),
						int(data.get("height", 0)), str(data.get("data_b64", "")))
		"frame_chunk":
			_apply_chunk(data)
		"light_state":
			_set_info("[light_state] %s=%s（消息计数 %d，R=重连）"
					% [str(data.get("sink", "?")), str(data.get("on", false)), _msg_count])
		"audio_chunk":
			_apply_audio(data)
		"status":
			_handle_status(data)
		"stopped", "error", "input_ack":
			_set_info("[%s] %s（消息计数 %d，R=重连）"
					% [str(data.get("type")), str(data.get("message", data.get("state", data.get("code", "")))), _msg_count])
		_:
			_set_info("消息计数 %d（R=重连）" % _msg_count)


## TASK-311-G：运行锁接线（depth_model §6 #4）——网关 status 消息驱动 ExplodeController
## 运行锁：state=running → set_device_running(true)，stopped/degraded → false。
## 节点缺失/方法缺失时静默（不崩）；真跑行为待 46 线 launch 后实机验证。
## TASK-326-H：device_id 过滤防御——仅当 data.device_id 为空或 == DEVICE_ID 时驱动
## 运行锁，多设备 status 广播不串扰；过滤不改变 running→true/其余→false 判定语义。
func _handle_status(data: Dictionary) -> void:
	var did := str(data.get("device_id", ""))
	if did != "" and did != DEVICE_ID:
		_set_info("[status] state=%s（device_id=%s 非本机，忽略）"
				% [str(data.get("state", "")), did])
		return
	var state := str(data.get("state", ""))
	var explode := get_node_or_null("/root/Main/DeviceRoot/ExplodeController")
	if explode != null and explode.has_method("set_device_running"):
		explode.set_device_running(state == "running")
	_set_info("[status] state=%s（消息计数 %d，R=重连）" % [state, _msg_count])


func _apply_frame(fid: int, w: int, h: int, b64: String) -> void:
	if w <= 0 or h <= 0 or fid < 1:
		return
	var raw := Marshalls.base64_to_raw(b64)
	# RGB8 每像素 3 字节，长度不匹配说明协议帧损坏，直接丢弃（有超时与日志兜底）
	if raw.size() != w * h * 3:
		_set_info("帧长度不符：%dx%d 但收到 %d 字节" % [w, h, raw.size()])
		return
	var img := Image.create_from_data(w, h, false, Image.FORMAT_RGB8, raw)
	_screen_tex.update(img)
	_set_info("frame_id=%d  %dx%d（消息计数 %d，R=重连）" % [fid, w, h, _msg_count])


func _set_audio(text: String) -> void:
	if _audio_label != null:
		_audio_label.text = text


## audio_chunk 播放（TASK-113）：s16le PCM → AudioStreamWAV 播放；
## PCM 非法/为空时降级播放磁盘占位 WAV（不崩溃）。HUD 音频状态行随 chunk 更新。
func _apply_audio(data: Dictionary) -> void:
	_audio_chunks += 1
	var seq := int(data.get("seq", -1))
	var rate := int(data.get("sample_rate", 8000))
	var channels := int(data.get("channels", 1))
	var raw := Marshalls.base64_to_raw(str(data.get("data_b64", "")))
	if raw.size() == 0:
		_audio_degraded = true
		var fallback: AudioStream = load("res://content/audio/demo/narr_hall_intro_placeholder.wav") as AudioStream
		if fallback != null and _audio_player != null:
			_audio_player.stream = fallback
			_audio_player.play()
		_set_audio("音频：chunk %d 播放中（降级:占位 wav · 共 %d）" % [_audio_chunks, _audio_chunks])
		return
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = rate
	wav.stereo = channels > 1
	wav.data = raw
	if _audio_player != null:
		_audio_player.stream = wav
		_audio_player.play()
	_set_audio("音频：chunk %d seq=%d（%dHz/%dch · 共 %d · 播放中）"
			% [_audio_chunks, seq, rate, channels, _audio_chunks])


func _apply_chunk(data: Dictionary) -> void:
	# 协议 v2 frame_chunk 重组（见 gw/PROTOCOL.md §10.2）；codec=rle 暂未在
	# Godot 侧实现（当前客户端默认请求 raw，rle 解码留给后续迭代）。
	var fid := int(data.get("frame_id", 0))
	var total := int(data.get("total", 1))
	var seq := int(data.get("seq", 0))
	if not _frame_parts.has(fid):
		_frame_parts[fid] = {"total": total, "seqs": {}, "meta": data}
	var bucket: Dictionary = _frame_parts[fid]
	if bucket["seqs"].has(seq):
		return  # 重复分片丢弃
	bucket["seqs"][seq] = str(data.get("data_b64", ""))
	bucket["meta"] = data
	if bucket["seqs"].size() >= int(bucket["total"]):
		_frame_parts.erase(fid)
		var joined := ""
		for i in range(int(bucket["total"])):
			joined += str(bucket["seqs"][i])
		_apply_frame(fid, int(bucket["meta"].get("width", 0)),
					int(bucket["meta"].get("height", 0)), joined)