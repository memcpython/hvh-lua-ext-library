-- skadooshed by pompieru
-- deobfuscated and skadooshed by mr pompieru
local function __setlist(t, i, ...)
  for k = 1, select("#", ...) do t[i + k - 1] = (select(k, ...)) end
end
local SCRIPT_NAME = "angelwings"
local extra_features = false
local debug = false
local lab = false
local defer_ = defer or function(fn)
  client.set_event_callback("shutdown", fn)
end
local error_ = error
local setmetatable_ = setmetatable
local ipairs_ = ipairs
local pairs_ = pairs
local next_ = next
local rawset_ = rawset
local readfile_ = readfile
local writefile_ = writefile
local require_ = require
local tonumber_ = tonumber
local tostring_ = tostring
local totime_ = totime
local type_ = type
local unpack_ = unpack
local pcall_ = pcall
local function copy_table(arg1)
  local tbl = {}
  local v7 = next_
  local v8 = nil
  while true do
    local v9, v10 = v7(arg1, v8)
    if not v9 then
      break
    end
    tbl[v9] = v10
    v8 = v9
  end
  return tbl
end
local table_ = copy_table(table)
local math_ = copy_table(math)
-- deobfuscated and skadooshed by mr pompieru
local string_ = copy_table(string)
local ui_ = copy_table(ui)
local client_ = copy_table(client)
local database_ = copy_table(database)
local entity_ = copy_table(entity)
local ffi = copy_table(require_("ffi"))
local globals_ = copy_table(globals)
local panorama_ = copy_table(panorama)
local renderer_ = copy_table(renderer)
local bit_ = copy_table(bit)
local function try_require(arg1, arg2)
  local ok, result = pcall_(require_, arg1)
  if ok then
    return result
  end
  if arg2 then
    debug = false
  else
    assert(ok, "you are not subscribed to " .. arg1)
  end
end
local inspect = debug and try_require("lib.inspect", true)
local pui = try_require(debug and "lib.pui" or "gamesense/pui")
local base64 = try_require("gamesense/base64")
local msgpack = try_require("gamesense/msgpack")
local images = try_require("gamesense/images")
local csgo_weapons = try_require("gamesense/csgo_weapons")
local vector = require_("vector");
(function()
  math_.FLOAT_MAX = 3.4028234663852886e+38
  math_.radindeg, math_.deginrad = 180 / math_.pi, math_.pi / 180
  math_.randomseed((client_.unix_time and client_.unix_time()) or (os and os.time and os.time()) or 1234567)
  math_.sq3 = function(arg1, arg2, arg3)
    return arg1 * arg1 + arg2 * arg2 + (arg3 and arg3 * arg3 or 0)
  end
  math_.lerp = function(arg1, arg2, arg3)
    return arg1 + (arg2 - arg1) * arg3
  end
  math_.round = function(arg1)
    return math_.floor(arg1 + 0.5)
  end
  math_.sqrt3 = function(arg1, arg2, arg3)
    -- deobfuscated and skadooshed by mr pompieru
    return math_.sqrt(arg1 * arg1 + arg2 * arg2 + (arg3 and arg3 * arg3 or 0))
  end
  math_.clamp = function(arg1, arg2, arg3)
    return arg1 < arg2 and arg2 or arg1 > arg3 and arg3 or arg1
  end
  math_.cycle = function(arg1, arg2)
    local v7 = arg1 % arg2
    return v7 == 0 and arg2 or v7
  end
  math_.roundb = function(arg1, arg2)
    local scale = (arg2 and arg2 ~= 0) and arg2 or 1
    return math_.floor(arg1 * scale + 0.5) / scale
  end
  math_.average = function(arg1)
    local v8, v9 = 0, 0
    for i = 1, #arg1 do
      v9, v8 = i, v8 + arg1[i]
    end
    return v9 > 0 and v8 / v9 or 0
  end
  math_.tolerate = function(arg1, arg2)
    if arg2 > arg1 then
      return 0
    elseif 1 - arg2 < arg1 then
      return 1
    end
    return arg1
  end
  math_.angle_to = function(arg1, arg2)
    local v10, v11, v12 = arg2.x - arg1.x, arg2.y - arg1.y, arg2.z - arg1.z
    return math_.atan2(-v12, math_.sqrt(v10 * v10 + v11 * v11)) * math_.radindeg, math_.atan2(v11, v10) * math_.radindeg
  end
  math_.angle_vec = function(arg1, arg2, arg3)
    arg1, arg2, arg3 = arg1 * math_.deginrad, arg2 * math_.deginrad, arg3 * math_.deginrad
    local v13, v14, v15, v16, v17, v18 = math_.cos(arg1), math_.sin(arg1), math_.cos(arg2), math_.sin(arg2), math_.cos(arg3), math_.sin(arg3)
    return vector(v13 * v15, v13 * v16, -v14), vector(-1 * v18 * v14 * v15 + -1 * v17 * -v16, -1 * v18 * v14 * v16 + -1 * v17 * v15, -1 * v18 * v13)
  end
  math_.extend_vec = function(arg1, arg2, arg3, arg4, arg5)
    local v19 = arg2 * math_.deginrad
    return arg3 + math_.cos(v19) * arg1, arg4 + math_.sin(v19) * arg1, arg5
  end
  math_.angle_diff = function(arg1, arg2)
    return (arg1 - arg2 + 180) % 360 - 180
  -- deobfuscated and skadooshed by mr pompieru
  end
  math_.extrapolate = function(arg1, arg2, arg3)
    return arg1 + arg2 * globals_.tickinterval() * arg3
  end
  math_.dist_to_ray = function(arg1, arg2, arg3)
    return arg3:cross(arg1 - arg2):length()
  end
  math_.relative_yaw = function(arg1, arg2)
    return math_.atan2(arg1.y - arg2.y, arg1.x - arg2.x) * math_.radindeg
  end
  math_.normalize_yaw = function(arg1)
    return (arg1 + 180) % -360 + 180
  end
  math_.relative_pitch = function(arg1, arg2)
    return math_.atan2(-(arg2.z - arg1.z), math_.sqrt((arg2.x - arg1.x) * (arg2.x - arg1.x) + (arg2.y - arg1.y) * (arg2.y - arg1.y))) * math_.radindeg
  end
  math_.normalize_pitch = function(arg1)
    return math_.clamp(arg1, -89, 89)
  end
  math_.closest_ray_point = function(arg1, arg2, arg3)
    local v20, v21 = arg1 - arg2, arg3 - arg2
    local v22 = v21:length()
    v21 = v21 / v22
    local v23 = v21:dot(v20)
    if v23 < 0 then
      return arg2
    elseif v23 > v22 then
      return arg3
    end
    return arg2 + v21 * v23
  end
  table_.new, table_.clear = require_("table.new"), require_("table.clear")
  table_.has = function(arg1, arg2)
    for i2 = 1, #arg1 do
      if arg1[i2] == arg2 then
        return true
      end
    end
    return false
  end
  table_.find = function(arg1, arg2)
    for i3 = 1, #arg1 do
      -- deobfuscated and skadooshed by mr pompieru
      if arg1[i3] == arg2 then
        return i3
      end
    end
  end
  table_.copy = function(arg1)
    if type_(arg1) ~= "table" then
      return arg1
    end
    local tbl = {}
    for k2, v24 in pairs_(arg1) do
      tbl[table_.copy(k2)] = table_.copy(v24)
    end
    return tbl
  end
  table_.place = function(arg1, arg2, arg3)
    local v25 = arg1
    for k3, v26 in ipairs_(arg2) do
      if type_(v25[v26]) == "table" then
        v25 = v25[v26]
      else
        v25[v26] = k3 < #arg2 and {} or arg3
        v25 = v25[v26]
      end
    end
    return arg1
  end
  table_.filter = function(arg1)
    local tbl2, v27 = {}, 1
    for i4 = 1, table_.maxn(arg1) do
      if arg1[i4] ~= nil then
        tbl2[v27], v27 = arg1[i4], v27 + 1
      end
    end
    return tbl2
  end
  table_.distribute = function(arg1, arg2, arg3)
    local tbl3 = {}
    for k4, v28 in ipairs_(arg1) do
      local v29 = arg3 and v28[arg3] or k4
      tbl3[v29] = arg2 == nil and k4 or v28[arg2]
    end
    -- deobfuscated and skadooshed by mr pompieru
    return tbl3
  end
  string_.clean = function(arg1)
    return string_.gsub(string_.gsub(arg1, "^%s+", ""), "%s+$", "")
  end
  string_.limit = function(arg1, arg2, arg3)
    local tbl4, v30 = {}, 1
    for k5 in string_.gmatch(arg1, ".[\128-\191]*") do
      v30, tbl4[v30] = v30 + 1, k5
      if v30 > arg2 then
        if arg3 then
          tbl4[v30] = arg3 == true and "..." or arg3
        end
        break
      end
    end
    return table_.concat(tbl4)
  end
  string_.alphen = function(arg1, arg2)
    return string_.gsub(arg1, "(\7%x%x%x%x%x%x)(%x%x)", function(arg1, arg3)
      return string_.format("%s%02X", arg1, tonumber_(arg3, 16) * arg2)
    end)
  end
  string_.insert = function(arg1, arg2, arg3)
    return string_.sub(arg1, 1, arg3) .. arg2 .. string_.sub(arg1, arg3 + 1)
  end
  string_.disassemble = function(arg1)
    return table_.concat({string_.byte(arg1, 1, #arg1)}, ",")
  end
end)()
local function chars(...)
  return table_.concat({string_.char(...)})
end
local log = nil
local function debug_log(...)
  if debug then
    log(...)
  end
end
local function ternary(arg1, arg2, arg3)
  if not arg1 then
    return arg3
  -- deobfuscated and skadooshed by mr pompieru
  end
  return arg2
end
local function safe_call(arg1, ...)
  local ok, result = pcall_(arg1, ...)
  return ok and result
end
local game_mode = nil
local function read_local(path)
  if type_(readfile_) ~= "function" then
    return nil
  end
  local ok, content = pcall_(readfile_, path)
  return ok and type_(content) == "string" and content or nil
end
local contents = read_local("angelbase.json")
local user_from_file
if contents then
  local ok, decoded = pcall_(json.parse, contents)
  if ok and type_(decoded) == "table" and type_(decoded.username) == "string" then
    user_from_file = decoded.username
  end
end
local info = {
  user = "Pompieru",
  script = "angelwings",
  build = "stable",
  version = "2.5",
  level = 0,
  title = "angelwings"
}
local builds = {angelwings = {1, "stable"}, ["angelwings [debug]"] = {2, "debug"}}
local build_level = builds[info.script][1]
info.build = builds[info.script][2]
info.level = build_level
local level = info.level
local client_events = {set = client_.set_event_callback, unset = client_.unset_event_callback, fire = client_.fire_event}
local event_mt = nil
event_mt = {
  set = function(arg1, arg2)
    if type_(arg2) == "function" and arg1.proxy[arg2] == nil then
      local v7 = #arg1.callbacks + 1
      -- deobfuscated and skadooshed by mr pompieru
      local proxy = arg1.proxy
      arg1.callbacks[v7] = arg2
      proxy[arg2] = v7
    end
  end,
  unset = function(arg1, arg2)
    local v7 = arg1.proxy[arg2]
    if v7 == nil then
      return
    end
    table_.remove(arg1.callbacks, v7)
    arg1.proxy[arg2] = nil
    for k2, v8 in next_, arg1.proxy, nil do
      if v7 < v8 then
        arg1.proxy[k2] = v8 - 1
      end
    end
  end,
  __call = function(arg1, arg2, arg3)
    if arg2 then
      event_mt.set(arg1, arg3)
    else
      event_mt.unset(arg1, arg3)
    end
  end,
  fire = function(arg1, ...)
    return arg1.hook(...)
  end,
  gfire = function(arg1, ...)
    client_events.fire(arg1[0], ...)
  end,
  unhook = function(arg1)
    if arg1.registered then
      pcall_(client_events.unset, arg1[0], arg1.hook)
      arg1.registered = false
    end
  end
}
event_mt.__index = event_mt
local reported_callback_errors = setmetatable_({}, {__mode = "k"})
local events = setmetatable_({}, {
  __index = function(arg1, arg2)
    local obj = setmetatable_({[0] = arg2, proxy = {}, callbacks = {}, hook = nil}, event_mt)
    obj.hook = function(...)
      local v7
      for i = 1, #obj.callbacks do
        -- deobfuscated and skadooshed by mr pompieru
        if obj.callbacks[i] then
          local callback = obj.callbacks[i]
          local ok, v8 = pcall_(callback, ...)
          if ok then
            if v8 ~= nil then v7 = v8 end
          elseif not reported_callback_errors[callback] then
            reported_callback_errors[callback] = true
            client_.error_log("[angelwings/" .. tostring_(obj[0]) .. "] " .. tostring_(v8))
          end
        end
      end
      return v7
    end
    obj.registered = pcall_(client_events.set, obj[0], obj.hook)
    rawset_(arg1, arg2, obj)
    return obj
  end
})
local filesystem = {game_directory = ""}
filesystem.create_directory = function() return false end
local ctype = ffi.typeof("struct { uint8_t r; uint8_t g; uint8_t b; uint8_t a; }")
local function to_hex(arg1, arg2)
  return string_.format(arg2 and "%02X%02X%02X" or "%02X%02X%02X%02X", arg1.r, arg1.g, arg1.b, arg1.a)
end
local function hex_to_rgb(arg1)
  local v7 = string_.gsub(arg1, "^#", "")
  return tonumber_(string_.sub(v7, 1, 2), 16), tonumber_(string_.sub(v7, 3, 4), 16), tonumber_(string_.sub(v7, 5, 6), 16), tonumber_(string_.sub(v7, 7, 8), 16) or 255
end
local color_t = nil
local color_mt = {
  __eq = function(arg1, arg2)
    return arg1.r == arg2.r and arg1.g == arg2.g and arg1.b == arg2.b and arg1.a == arg2.a
  end,
  lerp = function(arg1, arg2, arg3)
    return color_t(arg1.r + (arg2.r - arg1.r) * arg3, arg1.g + (arg2.g - arg1.g) * arg3, arg1.b + (arg2.b - arg1.b) * arg3, arg1.a + (arg2.a - arg1.a) * arg3)
  end,
  to_hex = to_hex,
  alphen = function(arg1, arg2, arg3)
    -- deobfuscated and skadooshed by mr pompieru
    local v7 = color_t
    local r = arg1.r
    local g = arg1.g
    local b = arg1.b
    if arg3 then
      arg3 = arg2 * arg1.a
    end
    if not arg3 then
      arg3 = arg2
    end
    return v7(r, g, b, arg3)
  end,
  unpack = function(arg1)
    return arg1.r, arg1.g, arg1.b, arg1.a
  end
}
color_mt.__index = color_mt
color_t = ffi.metatype(ctype, color_mt)
local function rgb(arg1, arg2, arg3, arg4)
  arg1 = arg1 and math_.min(arg1, 255) or 255
  return color_t(arg1, arg2 and math_.min(arg2, 255) or arg1, arg3 and math_.min(arg3, 255) or arg1, arg4 and math_.min(arg4, 255) or 255)
end
local function hex(arg1)
  return color_t(hex_to_rgb(arg1))
end
local color = setmetatable_({rgb = rgb, hex = hex, rgb_to_hex = to_hex, hex_to_rgb = hex_to_rgb}, {
  __call = function(_, arg1, arg2, arg3, arg4)
    return type_(arg1) == "string" and hex(arg1) or rgb(arg1, arg2, arg3, arg4)
  end
})
local clipboard_library = try_require("gamesense/clipboard", true)
local clipboard = {
  get = function()
    if clipboard_library and type_(clipboard_library.get) == "function" then
      local ok, value = pcall_(clipboard_library.get)
      if ok then return value end
    end
    return nil
  end,
  set = function(value)
    if clipboard_library and type_(clipboard_library.set) == "function" then
      local ok = pcall_(clipboard_library.set, tostring_(value))
      if ok then return true end
    end
    client_.color_log(200, 160, 110, "[angelwings] Clipboard library unavailable")
    return false
  end
}
local rgb2 = color.rgb(217, 217, 217)
local color_codes = {["\r"] = "\7D9D9D9", ["\11"] = "\7A0F020"}
local code_pattern = "[\r\11]"
local hex_pattern = "\7(%x%x%x%x%x%x)([^\7]*)"
events.accent_recolor:set(function(arg1, arg2)
  color_codes["\11"] = arg2
end)
local function con_print(...)
  local tbl = {...}
  for i = 1, #tbl do
    local text = "\7D9D9D9" .. string_.gsub(tostring_(tbl[i]), code_pattern, color_codes)
    for k2, v7 in string_.gmatch(text, hex_pattern) do
      local r, g, b = color.hex_to_rgb(k2)
      client_.color_log(r or 217, g or 217, b or 217, v7 .. "\0")
    end
  end
  client_.color_log(217, 217, 217, "\n")
end
function log(...)
  con_print("\11[angelwings]\r ", ...)
end
local function color_print(...)
  local tbl = {...}
  for i = 1, #tbl do
    for k2, v7 in string_.gmatch("\7D9D9D9" .. string_.gsub(tostring_(tbl[i]), code_pattern, color_codes), hex_pattern) do
      local v8, v9, v10 = color.hex_to_rgb(k2)
      client_.color_log(v8, v9, v10, v7, "\0")
    end
  end
  client_.color_log(255, 255, 255, "\n\0")
end
local db = {key = SCRIPT_NAME .. "::db", version = 2}
local stored = database_.read(db.key)
if not stored then
  stored = {
    version = db.version,
    configs = {},
    servers = {},
    stats = {killed = 0, evaded = 0, hsed = 0, playtime = 0, loaded = 0}
  }
  db.first_time = true
  database_.write(db.key, stored)
-- deobfuscated and skadooshed by mr pompieru
end
if stored.version ~= db.version then
  stored.stats.candies = nil
  stored.version = db.version
end
if not stored.stats.killed then
  stored.stats.killed = 0
end
if not stored.stats.evaded then
  stored.stats.evaded = 0
end
if not stored.stats.playtime then
  stored.stats.playtime = 0
end
if not stored.stats.loaded then
  stored.stats.loaded = 1
end
stored.stats.loaded = stored.stats.loaded + 1
if stored[9921] then
  info.build = "lab"
  debug = true
  lab = true
  debug_log("Lab mode enabled")
end
db.stats = setmetatable_({}, {
  __index = function(arg1, arg2)
    local v7 = stored.stats[arg2]
    if not v7 then
      stored.stats[arg2] = 0
      return 0
    end
    return v7
  end,
  __newindex = function(arg1, arg2, arg3)
    stored.stats[arg2] = arg3
    events.stats_update:fire()
  -- deobfuscated and skadooshed by mr pompieru
  end
})
local function autosave()
  events.database_pre_save:fire()
  database_.write(db.key, stored)
  database_.flush()
  client_.delay_call(300, autosave)
end
client_.delay_call(300, autosave)
defer_(function()
  database_.write(db.key, stored)
  database_.flush()
end)
setmetatable_(db, {
  __index = stored,
  __call = function(arg1, arg2)
    database_.write(db.key, stored)
    if arg2 == true then
      database_.flush()
    end
  end
})
function ui_.is_active(arg1, arg2)
  return arg1.value == (arg2 == nil and true or arg2) and arg1.hotkey:get()
end
local panorama_2 = (panorama_.open and panorama_.open()) or {}
local function get_xuid()
  local api = panorama_2.GameStateAPI
  if not api or type_(api.GetLocalPlayerXuid) ~= "function" then return nil end
  local ok, xuid = pcall_(api.GetLocalPlayerXuid)
  if not ok or type_(xuid) ~= "string" then return nil end
  if tonumber_(string_.sub(xuid, 4, -1)) then return xuid end
end
info.xuid = get_xuid()
if not info.xuid then
  local function wait_xuid()
    info.xuid = get_xuid()
    if info.xuid then
      events.paint_ui:unset(wait_xuid)
    end
  -- deobfuscated and skadooshed by mr pompieru
  end
  events.paint_ui:set(wait_xuid)
end
function client_.extrapolate(arg1, arg2, arg3, arg4, arg5)
  local v7 = globals_.tickinterval() * arg5
  return arg1 + arg4.x * v7, arg2 + arg4.y * v7, arg3 + arg4.z * v7
end
local ctype3 = ffi.typeof("struct { char pad0[0x18]; float anim_update_timer; char pad1[0xC]; float started_moving_time; float last_move_time; char pad2[0x10]; float last_lby_time; char pad3[0x8]; float run_amount; char pad4[0x10]; void* entity; void* active_weapon; void* last_active_weapon; float last_client_side_animation_update_time; int\t last_client_side_animation_update_framecount; float eye_timer; float eye_angles_y; float eye_angles_x; float goal_feet_yaw; float current_feet_yaw; float torso_yaw; float last_move_yaw; float lean_amount; char pad5[0x4]; float feet_cycle; float feet_yaw_rate; char pad6[0x4]; float duck_amount; float landing_duck_amount; char pad7[0x4]; float current_origin[3]; float last_origin[3]; float velocity_x; float velocity_y; char pad8[0x4]; float unknown_float1; char pad9[0x8]; float unknown_float2; float unknown_float3; float unknown; float m_velocity; float jump_fall_velocity; float clamped_velocity; float feet_speed_forwards_or_sideways; float feet_speed_unknown_forwards_or_sideways; float last_time_started_moving; float last_time_stopped_moving; bool on_ground; bool hit_in_ground_animation; char pad10[0x4]; float time_since_in_air; float last_origin_z; float head_from_ground_distance_standing; float stop_to_full_running_fraction; char pad11[0x4]; float magic_fraction; char pad12[0x3C]; float world_force; char pad13[0x1CA]; float min_yaw; float max_yaw; } **")
local ctype4 = ffi.typeof("struct { char pad_0x0000[0x18]; uint32_t sequence; float prev_cycle; float weight; float weight_delta_rate; float playback_rate; float cycle;void *entity;char pad_0x0038[0x4]; } **")
function entity_.get_pointer(arg1)
  return nil
end
function entity_.get_animstate(arg1)
  return nil
end
function entity_.get_animlayer(arg1, arg2)
  return nil
end
function entity_.get_simtime(arg1)
  if not arg1 then return 0 end
  return entity_.get_prop(arg1, "m_flSimulationTime") or 0
end
function entity_.get_max_desync(arg1)
  local v7 = math_.clamp(arg1.feet_speed_forwards_or_sideways, 0, 1)
  local v8 = (arg1.stop_to_full_running_fraction * -0.3 - 0.2) * v7 + 1
  local duck_amount = arg1.duck_amount
  if 0 < duck_amount then
    v8 = v8 + duck_amount * v7 * (0.5 - v8)
  -- deobfuscated and skadooshed by mr pompieru
  end
  return math_.clamp(v8, 0.5, 1)
end
local colors = {
  hex = "\00774A6A9FF",
  hexs = "\00774A6A9",
  accent = color.hex("74A6A9"),
  back = color.rgb(23, 26, 28),
  dark = color.rgb(5, 6, 8),
  white = color.rgb(255),
  black = color.rgb(0),
  null = color.rgb(0, 0, 0, 0),
  text = color.rgb(240),
  panel = {
    l1 = color.rgb(5, 6, 8, 96),
    g1 = color.rgb(5, 6, 8, 140),
    l2 = color.rgb(23, 26, 28, 96),
    g2 = color.rgb(23, 26, 28, 140)
  }
}
local dpi = 1
local screen_w, screen_h = client_.screen_size()
local screen_center = {x = screen_w * 0.5, y = screen_h * 0.5}
local render_ = (function()
  local v7, tbl = 1, {}
  local v8 = ""
  local v9
  do
    local ref = ui_.reference("MISC", "Settings", "DPI scale")
    v9 = {scalable = false, callback = function()
      local v10 = dpi
      dpi = v9.scalable and tonumber_(string_.sub(ui_.get(ref), 1, -2)) * 0.01 or 1
      screen_w, screen_h = client_.screen_size()
      screen_w, screen_h = screen_w / dpi, screen_h / dpi
      screen_center.x, screen_center.y = screen_w * 0.5, screen_h * 0.5
      v8 = dpi ~= 1 and "d" or ""
      if v10 ~= dpi then
        events.dpi_change:fire(dpi, v10)
        v10 = dpi
      end
    end}
    v9.callback()
    ui_.set_callback(ref, v9.callback)
  -- deobfuscated and skadooshed by mr pompieru
  end
  do
    local function fn()
      if screen_w == 0 or screen_h == 0 then
        v9.callback()
      else
        events.paint_ui:unset(fn)
      end
    end
    events.paint_ui:set(fn)
  end
  local v11
  do
    v11 = setmetatable_({}, {__mode = "kv"})
    events.paint:set(function()
      for i = 1, #v11 do
        local v12 = v11[i]
        if v12 then
          if type_(renderer_.blur) == "function" then
            renderer_.blur(v12[1], v12[2], v12[3], v12[4])
          end
        end
      end
      table_.clear(v11)
    end)
    events.paint_ui:set(function()
      table_.clear(v11)
    end)
  end
  local floor = math_.floor
  render = setmetatable_({cheap = false, valid = false, dpi_t = v9, push_alpha = function(arg1)
    local v13 = #tbl
    if v13 > 255 then
      error_("alpha stack exceeded 255 objects, report to developers")
    end
    tbl[v13 + 1] = arg1
    v7 = v7 * tbl[v13 + 1] * (tbl[v13] or 1)
  end, pop_alpha = function()
    local v14 = #tbl
    tbl[v14], v14 = nil, v14 - 1
    v7 = v14 == 0 and 1 or tbl[v14] * (tbl[v14 - 1] or 1)
  end, get_alpha = function()
    -- deobfuscated and skadooshed by mr pompieru
    return v7
  end, blur = function(arg1, arg2, arg3, arg4, arg5, arg6)
    if not render.cheap and render.valid and (arg5 or 1) * v7 > 0.25 then
      v11[#v11 + 1] = {floor(arg1 * dpi), floor(arg2 * dpi), floor(arg3 * dpi), floor(arg4 * dpi)}
    end
  end, gradient = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    renderer_.gradient(floor(arg1 * dpi), floor(arg2 * dpi), floor(arg3 * dpi), floor(arg4 * dpi), arg5.r, arg5.g, arg5.b, arg5.a * v7, arg6.r, arg6.g, arg6.b, arg6.a * v7, arg7 or false)
  end, gradient_outline = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    arg1, arg2, arg3, arg4, arg8 = floor(arg1 * dpi), floor(arg2 * dpi), floor(arg3 * dpi), floor(arg4 * dpi), floor((arg8 or 1) * dpi)
    local r, g, b, v15 = arg5.r, arg5.g, arg5.b, arg5.a * v7
    local r2, g2, b2, v16 = arg6.r, arg6.g, arg6.b, arg6.a * v7
    if arg7 then
      renderer_.gradient(arg1, arg2, arg3 - arg8, arg8, r, g, b, v15, r2, g2, b2, v16, arg7)
      renderer_.rectangle(arg1, arg2 + arg8, arg8, arg4 - arg8, r, g, b, v15)
      renderer_.rectangle(arg1 + arg3 - arg8, arg2, arg8, arg4 - arg8, r2, g2, b2, v16)
      renderer_.gradient(arg1 + arg8, arg2 + arg4 - arg8, arg3 - arg8, arg8, r, g, b, v15, r2, g2, b2, v16, arg7)
    else
      renderer_.rectangle(arg1, arg2, arg3 - arg8, arg8, r, g, b, v15, arg7)
      renderer_.gradient(arg1, arg2 + arg8, arg8, arg4 - arg8, r, g, b, v15, r2, g2, b2, v16, arg7)
      renderer_.gradient(arg1 + arg3 - arg8, arg2, arg8, arg4 - arg8, r, g, b, v15, r2, g2, b2, v16, arg7)
      renderer_.rectangle(arg1 + arg8, arg2 + arg4 - arg8, arg3 - arg8, arg8, r2, g2, b2, v16, arg7)
    end
  end, line = function(arg1, arg2, arg3, arg4, arg5)
    renderer_.line(floor(arg1 * dpi), floor(arg2 * dpi), floor(arg3 * dpi), floor(arg4 * dpi), arg5.r, arg5.g, arg5.b, arg5.a * v7)
  end, rectangle = function(arg1, arg2, arg3, arg4, arg5, arg6)
    arg1, arg2, arg3, arg4, arg6 = floor(arg1 * dpi), floor(arg2 * dpi), floor(arg3 * dpi), floor(arg4 * dpi), arg6 and floor(arg6 * dpi) or 0
    local r3, g3, b3, v17 = arg5.r, arg5.g, arg5.b, arg5.a * v7
    if arg6 == 0 then
      renderer_.rectangle(arg1, arg2, arg3, arg4, r3, g3, b3, v17)
    else
      renderer_.circle(arg1 + arg6, arg2 + arg6, r3, g3, b3, v17, arg6, 180, 0.25)
      renderer_.rectangle(arg1 + arg6, arg2, arg3 - arg6 - arg6, arg6, r3, g3, b3, v17)
      renderer_.circle(arg1 + arg3 - arg6, arg2 + arg6, r3, g3, b3, v17, arg6, 90, 0.25)
      renderer_.rectangle(arg1, arg2 + arg6, arg3, arg4 - arg6 - arg6, r3, g3, b3, v17)
      renderer_.circle(arg1 + arg6, arg2 + arg4 - arg6, r3, g3, b3, v17, arg6, 270, 0.25)
      renderer_.rectangle(arg1 + arg6, arg2 + arg4 - arg6, arg3 - arg6 - arg6, arg6, r3, g3, b3, v17)
      renderer_.circle(arg1 + arg3 - arg6, arg2 + arg4 - arg6, r3, g3, b3, v17, arg6, 0, 0.25)
    end
  end, rect_outline = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    arg1, arg2, arg3, arg4, arg6, arg7 = floor(arg1 * dpi), floor(arg2 * dpi), floor(arg3 * dpi), floor(arg4 * dpi), arg6 and floor(arg6 * dpi) or 0, floor((arg7 or 1) * dpi)
    local r4, g4, b4, v18 = arg5.r, arg5.g, arg5.b, arg5.a * v7
    if arg6 == 0 then
      renderer_.rectangle(arg1, arg2, arg3 - arg7, arg7, r4, g4, b4, v18)
      renderer_.rectangle(arg1, arg2 + arg7, arg7, arg4 - arg7, r4, g4, b4, v18)
      renderer_.rectangle(arg1 + arg3 - arg7, arg2, arg7, arg4 - arg7, r4, g4, b4, v18)
      renderer_.rectangle(arg1 + arg7, arg2 + arg4 - arg7, arg3 - arg7, arg7, r4, g4, b4, v18)
    else
      renderer_.circle_outline(arg1 + arg6, arg2 + arg6, r4, g4, b4, v18, arg6, 180, 0.25, arg7)
      renderer_.rectangle(arg1 + arg6, arg2, arg3 - arg6 - arg6, arg7, r4, g4, b4, v18)
      renderer_.circle_outline(arg1 + arg3 - arg6, arg2 + arg6, r4, g4, b4, v18, arg6, 270, 0.25, arg7)
      renderer_.rectangle(arg1, arg2 + arg6, arg7, arg4 - arg6 - arg6, r4, g4, b4, v18)
      renderer_.circle_outline(arg1 + arg6, arg2 + arg4 - arg6, r4, g4, b4, v18, arg6, 90, 0.25, arg7)
      renderer_.rectangle(arg1 + arg6, arg2 + arg4 - arg7, arg3 - arg6 - arg6, arg7, r4, g4, b4, v18)
      renderer_.circle_outline(arg1 + arg3 - arg6, arg2 + arg4 - arg6, r4, g4, b4, v18, arg6, 0, 0.25, arg7)
      renderer_.rectangle(arg1 + arg3 - arg7, arg2 + arg6, arg7, arg4 - arg6 - arg6, r4, g4, b4, v18)
    -- deobfuscated and skadooshed by mr pompieru
    end
  end, triangle = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    arg1, arg2, arg3, arg4, arg5, arg6 = arg1 * dpi, arg2 * dpi, arg3 * dpi, arg4 * dpi, arg5 * dpi, arg6 * dpi
    renderer_.triangle(arg1, arg2, arg3, arg4, arg5, arg6, arg7.r, arg7.g, arg7.b, arg7.a * v7)
  end, circle = function(arg1, arg2, arg3, arg4, arg5, arg6)
    renderer_.circle(arg1 * dpi, arg2 * dpi, arg3.r, arg3.g, arg3.b, arg3.a * v7, arg4 * dpi, arg5 or 0, arg6 or 1)
  end, circle_outline = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    renderer_.circle_outline(arg1 * dpi, arg2 * dpi, arg3.r, arg3.g, arg3.b, arg3.a * v7, arg4 * dpi, arg5 or 0, arg6 or 1, (arg7 or 1) * dpi)
  end, screen_size = function(arg1)
    local screen_w2, screen_h2 = client_.screen_size()
    if arg1 then
      return screen_w2, screen_h2
    else
      return screen_w2 / dpi, screen_h2 / dpi
    end
  end, load_rgba = function(arg1, arg2, arg3)
    return renderer_.load_rgba(arg1, arg2, arg3)
  end, load_jpg = function(arg1, arg2, arg3)
    return renderer_.load_jpg(arg1, arg2, arg3)
  end, load_png = function(arg1, arg2, arg3)
    return renderer_.load_png(arg1, arg2, arg3)
  end, load_svg = function(arg1, arg2, arg3)
    return renderer_.load_svg(arg1, arg2, arg3)
  end, texture = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    if not arg1 then
      return
    end
    renderer_.texture(arg1, floor(arg2 * dpi), floor(arg3 * dpi), floor(arg4 * dpi), floor(arg5 * dpi), arg6.r, arg6.g, arg6.b, arg6.a * v7, arg7 or "f")
  end, text = function(arg1, arg2, arg3, arg4, arg5, ...)
    renderer_.text(arg1 * dpi, arg2 * dpi, arg3.r, arg3.g, arg3.b, arg3.a * v7, (arg4 or "") .. v8, arg5 or 0, ...)
  -- deobfuscated and skadooshed by mr pompieru
  end, measure_text = function(arg1, arg2)
    local text_w, text_h = renderer_.measure_text(arg1 .. v8, arg2)
    return text_w / dpi, text_h / dpi
  end}, {__index = renderer_})
  return render
end)()
local anima_ = (function()
  local obj = setmetatable_({}, {__mode = "kv"})
  local frametime, v7 = globals_.absoluteframetime(), 1
  local tbl = {pow = {function(arg1, arg2)
    return 1 - (1 - arg1) ^ (arg2 or 3)
  end, function(arg1, arg2)
    return arg1 ^ (arg2 or 3)
  end, function(arg1, arg2)
    return arg1 < 0.5 and 4 * math_.pow(arg1, arg2 or 3) or 1 - math_.pow(-2 * arg1 + 2, arg2 or 3) * 0.5
  end}}
  anima = {pulse = 0, easings = tbl, lerp = function(arg1, arg2, arg3, arg4)
    local v8 = arg1 + (arg2 - arg1) * frametime * (arg3 or 8) * v7
    return math_.abs(arg2 - v8) < (arg4 or 0.005) and arg2 or v8
  end, condition = function(arg1, arg2, arg3, arg4)
    local v9 = arg1[1] and arg1 or obj[arg1]
    if not v9 then
      obj[arg1] = {arg2 and 1 or 0, arg2}
      v9 = obj[arg1]
    end
    arg3 = arg3 or 4
    local v10 = arg3
    if type_(arg3) == "table" then
      v10 = arg2 and arg3[1] or arg3[2]
    end
    v9[1] = math_.clamp(v9[1] + frametime * math_.abs(v10) * v7 * (arg2 and 1 or -1), 0, 1)
    return (v9[1] % 1 == 0 or v10 < 0) and v9[1] or tbl.pow[arg4 and (arg2 and arg4[1][1] or arg4[2][1]) or (arg2 and 1 or 3)](v9[1], arg4 and (arg2 and arg4[1][2] or arg4[2][2]) or 3)
  end}
  events.paint_ui:set(function()
    anima.pulse = math_.sin(globals_.realtime()) * 0.5 + 0.5
    frametime = globals_.frametime()
  end)
  return anima
end)()
local textures = {}
for k, v in next_, {
  eva_small = {type = "png", w = 35, h = 35, path = "angelwings/eva_small.png"},
  billy = {type = "png", w = 131, h = 185, path = "angelwings/billy.png"},
  tulen = {type = "png", w = 401, h = 401, path = "angelwings/tulen.png"}
}, nil do
  -- deobfuscated and skadooshed by mr pompieru
  local contents2 = read_local(v.path)
  if contents2 then
    local ok, texture = pcall_(render_["load_" .. v.type], contents2, v.w, v.h)
    if ok then
      textures[k] = texture
    end
  end
end
local trashtalk = {phrases = {}}
do
  local local_phrases = read_local("angelwings/trashtalk.txt")
  if local_phrases then
    for phrase in string_.gmatch(local_phrases .. "\n", "([^\r\n]+)") do
      if #phrase > 0 and #phrase < 180 then
        trashtalk.phrases[#trashtalk.phrases + 1] = phrase
      end
    end
  end
end
local drag_ = (function()
  local v7
  local tbl = {}
  local tbl2 = {bg = color(255), line = color(255)}
  local v8, v9 = 0, 0
  local v10, v11, v12, v13 = 0, 0, 0, 0
  events.paint_ui:set(function()
    v8, v9 = ui_.mouse_position()
    v8, v9 = v8 / dpi, v9 / dpi
    v10, v11 = ui_.menu_position()
    v12, v13 = ui_.menu_size()
    v10, v11, v12, v13 = v10 / dpi, v11 / dpi, v12 / dpi, v13 / dpi
  end)
  local fn = function(arg1, arg2, arg3, arg4, arg5, arg6)
    return arg1 >= arg3 and arg2 >= arg4 and (arg1 <= arg5 and arg2 <= arg6)
  end
  local tbl3 = {menu = {0}, bg = {0}}
  events.paint_ui:set(function()
    local condition = anima_.condition(tbl3.bg, v7 ~= nil, 2)
    -- deobfuscated and skadooshed by mr pompieru
    if condition == 0 then
      return
    end
    render_.push_alpha(condition)
    render_.rectangle(0, 0, screen_w, screen_h, colors.panel.l1)
    render_.pop_alpha()
  end)
  local fn2 = function(arg1)
    local __drag = arg1.__drag
    if __drag.locked or not pui.menu_open then
      return
    end
    local key_down = client_.key_state(1)
    local v14 = fn(v8, v9, arg1.x, arg1.y, arg1.x + arg1.w, arg1.y + arg1.h) and not fn(v8, v9, v10, v11, v10 + v12, v11 + v13)
    if key_down and __drag.ready == nil then
      __drag.ready = v14
      __drag.ix, __drag.iy = arg1.x, arg1.y
      __drag.px, __drag.py = arg1.x - v8, arg1.y - v9
    end
    if key_down and __drag.ready then
      if v7 == nil and __drag.on_held then
        __drag.on_held(arg1, __drag)
      end
      v7 = __drag.ready and v7 == nil and arg1.id or v7
      __drag.active = v7 == arg1.id
    elseif not key_down then
      if __drag.active and __drag.on_release then
        __drag.on_release(arg1, __drag)
      end
      __drag.active = false
      v7, __drag.ready, __drag.aligning, __drag.px, __drag.py, __drag.ix, __drag.iy = nil, nil, nil, nil, nil, nil, nil
    end
    __drag.hovered = v14 or __drag.active
    local tbl4 = {nil, nil}
    local v15, v16, v17, v18 = arg1.x * dpi, arg1.y * dpi, arg1.w * dpi, arg1.h * dpi
    local v19, v20 = __drag.px and (__drag.px + v8) * dpi or v15, __drag.py and (__drag.py + v9) * dpi or v16
    local v21, v22 = v15 + v17 * 0.5, v16 + v18 * 0.5
    local condition2 = anima_.condition(__drag.progress[1], __drag.hovered, 4)
    local condition3 = anima_.condition(__drag.progress[2], __drag.active, 4)
    render_.rectangle(arg1.x - 3, arg1.y - 3, arg1.w + 6, arg1.h + 6, tbl2.bg:alphen(12 + 24 * condition2), 6)
    render_.push_alpha(condition3)
    if not client_.key_state(162) then
      -- deobfuscated and skadooshed by mr pompieru
      local v23, v24 = (v19 + v17 * 0.5) / dpi, (v20 + v18 * 0.5) / dpi
      for k2, v25 in ipairs_(__drag.rulers) do
        local v26, v27 = v25[2] / dpi, v25[3] / dpi
        local v28 = math_.abs(v25[1] and v23 - v26 or v24 - v27)
        local v29 = v28 < 10 * dpi
        local v30 = v25[1] and 1 or 2
        if not tbl4[v30] then
          tbl4[v30] = v29 and (v25[1] and v26 - arg1.w * 0.5 or v27 - arg1.h * 0.5) or nil
        end
        v25.p = v25.p or {0}
        local v31 = math_.abs(v25[1] and v21 - v26 or v22 - v27)
        local v32 = anima_.condition(v25.p, v29 or v31 < 10 * dpi, -8) * 0.35 + 0.1
        render_.rectangle(v26, v27, v25[1] and 1 or v25[4], v25[1] and v25[4] or 1, tbl2.line:alphen(v32, true))
      end
      if __drag.border[5] then
        local v33, v34, v35, v36 = __drag.border[1], __drag.border[2], __drag.border[3], __drag.border[4]
        local v37 = fn(arg1.x, arg1.y, v33, v34, v35 - arg1.w * 0.5 - 1, v36 - arg1.h * 0.5 - 1)
        local condition4 = anima_.condition(__drag.progress[3], not v37)
        render_.rect_outline(v33, v34, v35 - v33, v36 - v34, tbl2.line:alphen(condition4 * 0.75 + 0.25, true), 4)
      end
    end
    render_.pop_alpha()
    if __drag.active then
      local v38, v39 = tbl4[1] or v19 / dpi, tbl4[2] or v20 / dpi
      local v40, v41 = (__drag.border[1] - v17 * 0.5) / dpi, (__drag.border[2] - v18 * 0.5) / dpi
      local v42, v43 = (__drag.border[3] - v17 * 0.5) / dpi, (__drag.border[4] - v18 * 0.5) / dpi
      local v44, v45 = math_.clamp(v38, math_.max(v40, 0), math_.min(v42, screen_w - arg1.w)), math_.clamp(v39, math_.max(v41, 0), math_.min(v43, screen_h - arg1.h))
      arg1:set_position(v44, v45)
      if __drag.on_active then
        __drag.on_active(arg1, __drag, fin)
      end
    end
  end
  drag = {data = tbl, new = function(arg1, arg2)
    tbl[arg1.id] = {x = pui.slider("MISC", "Settings", string_.format("%s::%s-x", SCRIPT_NAME, arg1.id), 0, 10000, math_.floor(arg1.x / math_.max(screen_w, 1) * 10000 + 0.5)), y = pui.slider("MISC", "Settings", string_.format("%s::%s-y", SCRIPT_NAME, arg1.id), 0, 10000, math_.floor(arg1.y / math_.max(screen_h, 1) * 10000 + 0.5))}
    tbl[arg1.id].x:set_visible(false)
    tbl[arg1.id].y:set_visible(false)
    tbl[arg1.id].x:set_callback(function(arg2)
      arg1.x = math_.round(arg2.value * 0.0001 * screen_w)
    end, true)
    tbl[arg1.id].y:set_callback(function(arg2)
      arg1.y = math_.round(arg2.value * 0.0001 * screen_h)
    -- deobfuscated and skadooshed by mr pompieru
    end, true)
    arg2 = type_(arg2) == "table" and arg2 or {}
    arg1.__drag = {config = tbl[arg1.id], progress = {{0}, {0}, {0}}, px = nil, py = nil, ix = arg1.x, iy = arg1.y, locked = false, active = false, hovered = nil, aligning = nil, rulers = arg2.rulers or {}, border = arg2.border or {0, 0, screen_w, screen_h}, on_release = arg2.on_release, on_held = arg2.on_held, on_active = arg2.on_active, work = fn2}
    events.dpi_change:set(function()
      tbl[arg1.id].x:set(tbl[arg1.id].x.value)
      tbl[arg1.id].y:set(tbl[arg1.id].y.value)
      arg1.x, arg1.y = math_.round(tbl[arg1.id].x.value * 0.0001 * screen_w), math_.round(tbl[arg1.id].y.value * 0.0001 * screen_h)
    end)
    events.setup_command:set(function(arg2)
      if pui.menu_open and (arg1.__drag.hovered or arg1.__drag.active) then
        arg2.in_attack = 0
      end
    end)
  end}
  return drag
end)()
local widget_ = (function()
  local v7
  v7 = {update = function(arg1)
    return 1
  end, paint = function(_, _, _, _, arg1) end, set_position = function(arg1, arg2, arg3)
    if arg1.__drag then
      if arg2 then
        arg1.__drag.config.x:set(arg2 / screen_w * 10000)
        arg1.x = arg2
      end
      if arg3 then
        arg1.__drag.config.y:set(arg3 / screen_h * 10000)
        arg1.y = arg3
      end
    else
      arg1.x, arg1.y = arg2 or arg1.x, arg3 or arg1.y
    end
  end, get_position = function(arg1)
    local v8 = arg1.__drag and arg1.__drag.config
    if not v8 then
      return arg1.x, arg1.y
    end
    return v8.x.value * 0.0001 * screen_w, v8.y.value * 0.0001 * screen_h
  end, __call = function(arg1)
    local __list, __drag = arg1.__list, arg1.__drag
    if __list then
      __list.items, __list.active = __list.collect(), 0
      -- deobfuscated and skadooshed by mr pompieru
      for i = 1, #__list.items do
        if __list.items[i].active then
          __list.active = __list.active + 1
        end
      end
    end
    arg1.alpha = arg1:update()
    render_.push_alpha(arg1.alpha)
    if arg1.alpha > 0 then
      if __drag then
        __drag.work(arg1)
      end
      if __list then
        v7.traverse(arg1)
      end
      arg1:paint(arg1.x, arg1.y, arg1.w, arg1.h)
    end
    render_.pop_alpha()
  end, enlist = function(arg1, arg2, arg3)
    arg1.__list = {items = {}, progress = setmetatable_({}, {__mode = "k"}), longest = 0, active = 0, minwidth = arg1.w, collect = arg2, paint = arg3}
  end, traverse = function(arg1)
    local __list2, v9 = arg1.__list, 0
    local v10, v11 = 0, 0
    __list2.active, __list2.longest = 0, 0
    for i2 = 1, #__list2.items do
      local v12 = __list2.items[i2]
      local v13 = v12.name or i2
      __list2.progress[v13] = __list2.progress[v13] or {0}
      local condition = anima_.condition(__list2.progress[v13], v12.active)
      if condition > 0 then
        render_.push_alpha(condition)
        v10, v11 = __list2.paint(arg1, v12, v9, condition)
        render_.pop_alpha()
        __list2.active, v9 = __list2.active + 1, v9 + v11 * condition
        __list2.longest = math_.max(__list2.longest, v10)
      end
    end
    arg1.w = anima_.lerp(arg1.w, math_.max(__list2.longest, __list2.minwidth), 10, 0.5)
  end, lock = function(arg1, arg2)
    if not arg1.__drag then
      return
    -- deobfuscated and skadooshed by mr pompieru
    end
    arg1.__drag.locked = arg2 and true or false
  end}
  v7.__index = v7
  widget = {new = function(arg1, arg2, arg3, arg4, arg5, arg6)
    local tbl = {id = arg1, type = 0, x = arg2 or 0, y = arg3 or 0, w = arg4 or 0, h = arg5 or 0, alpha = 0, progress = {0}}
    if arg6 then
      drag_.new(tbl, arg6)
    end
    return setmetatable_(tbl, v7)
  end}
  return widget
end)()
local refs = nil
local aa_states = {
  states = {
    {"default", "Shared", "D"},
    {"stand", "Standing", "S"},
    {"run", "Running", "R"},
    {"walk", "Slow motion", "SW"},
    {"crouch", "Crouching", "C"},
    {"sneak", "Moving & Crouching", "MC"},
    {"air", "Air", "A"},
    {"airc", "Air & Crouch", "AC"},
    {"use", "On use", "U"},
    {"fakelag", "Fakelag", "FL"},
    {"freestand", "Freestanding", "FS"},
    {"safehead", "Safe head", "SH"},
    {"manual", "Manual yaw", "MY"}
  }
}
local enums = {
  hitgroups = {
    [0] = "generic",
    "head",
    "chest",
    "stomach",
    "left arm",
    "right arm",
    "left leg",
    "right leg",
    "neck",
    "generic",
    "gear"
  },
  states = table_.distribute(aa_states.states, nil, 1),
  kstates = table_.distribute(aa_states.states, 1),
  build = {stable = {"", ""}, beta = {"β", ""}, debug = {"♪", ""}},
  exploit = {OFF = nil, DT = 1, OS = 2},
  aipeek = {STANDBY = 0, MOVING = 1, COOLDOWN = 2, MOVE_BACK = 3},
  aspect_ratios = {{125, "5:4"}, {133, "4:3"}, {150, "3:2"}, {160, "16:10"}, {178, "16:9"}, {200, "2:1"}}
}
-- deobfuscated and skadooshed by mr pompieru
local aa_config = {builder = {custom = {}}, snap = {custom = {}}}
local players = {}
local lp = {
  self = entity_.get_local_player(),
  valid = false,
  peeking = false,
  vulnerable = false,
  origin = vector(),
  threat = client_.current_threat(),
  duck_amount = 0,
  velocity = 0,
  velocity_sqr = 0,
  side = 0,
  exploit = {active = nil, defensive = false, lagpeek = false, shifted = false, ready = false, lc_left = 0},
  predicted = {velocity = 0}
}
local postpone_fire_time = 0
local tickbase_max = 0
local last_command = nil
events.predict_command:set(function(cmd_2)
  if not lp.valid or last_command ~= cmd_2.command_number then
    return
  end
  postpone_fire_time = entity_.get_prop(lp.weapon, "m_flPostponeFireReadyTime")
  local tick_base = entity_.get_prop(lp.self, "m_nTickBase") or 0
  if 64 < math_.abs(tick_base - tickbase_max) then
    tickbase_max = 0
  end
  if tickbase_max < tick_base then
    tickbase_max = tick_base
  end
  lp.exploit.lc_left = math_.min(14, math_.max(0, tickbase_max - tick_base - 1))
  lp.exploit.defensive = lp.exploit.lc_left > 0
-- deobfuscated and skadooshed by mr pompieru
end)
events.pre_predict_command:set(function(cmd_2)
  last_command = cmd_2.command_number
end)
local function is_throwing()
  if not lp.weapon then
    return false
  end
  if entity_.get_prop(lp.weapon, "m_bPinPulled") then
    local f_throw_time = entity_.get_prop(lp.weapon, "m_fThrowTime")
    return f_throw_time and f_throw_time ~= 0
  end
end
local function can_fire()
  if not lp.valid or not lp.weapon or not lp.weapon_t then
    return
  end
  if lp.weapon_t.weapon_type_int == 9 or lp.weapon_t.name == "Medi-Shot" or lp.weapon_t.type == "c4" then
    return
  end
  if entity_.get_prop(lp.weapon, "m_iClip1") == 0 then
    return
  end
  local v7 = entity_.get_prop(lp.self, "m_nTickBase") * globals_.tickinterval()
  local next_attack = entity_.get_prop(lp.self, "m_flNextAttack")
  local next_primary_attack = entity_.get_prop(lp.weapon, "m_flNextPrimaryAttack")
  if not next_attack or not next_primary_attack then
    return
  end
  if entity_.get_prop(lp.weapon, "m_iItemDefinitionIndex") ~= 64 or postpone_fire_time < globals_.curtime() then
    return v7 >= next_attack and v7 >= next_primary_attack
  end
end
local function check_peek()
  local v7 = false
  local v8 = false
  local vec = vector(entity_.get_prop(lp.self, "m_vecVelocity"))
  local v9 = refs.misc.settings.maxshift.value - refs.rage.aimbot.dt_fl[1].value + 1
  local vec2 = vector(client_.eye_position())
  local vec3 = vector(client_.extrapolate(vec2.x, vec2.y, vec2.z, vec, v9))
  for i = 1, #players do
    -- deobfuscated and skadooshed by mr pompieru
    local v10 = players[i]
    if entity_.is_enemy(v10) then
      if bit_.band(entity_.get_esp_data(v10).flags or 0, bit_.lshift(1, 11)) == 0 then
        local tbl = {entity_.hitbox_position(v10, 0)}
        local tbl2 = {client_.extrapolate(tbl[1], tbl[2], tbl[3], vec, 4)}
        local tbl3 = {client_.trace_bullet(lp.self, vec3.x, vec3.y, vec3.z, tbl2[1], tbl2[2], tbl2[3])}
        if tbl3[2] then
          if 0 < tbl3[2] then
            v7 = true
            break
          end
        end
      else
        v8 = true
      end
    end
  end
  return v7, v8
end
local function update_local()
  lp.self = entity_.get_local_player()
  lp.valid = lp.self and entity_.is_alive(lp.self) and true or false
  lp.in_game = true
  render_.valid = lp.valid
  lp.threat = lp.valid and client_.current_threat() or nil
  lp.weapon = lp.valid and entity_.get_player_weapon(lp.self) or nil
  players = entity_.get_players()
  if lp.valid then
    lp.origin = vector(entity_.get_origin(lp.self))
    lp.duck_amount = entity_.get_prop(lp.self, "m_flDuckAmount")
    lp.movetype = entity_.get_prop(lp.self, "m_MoveType")
    local velocity_x, velocity_y, velocity_z = entity_.get_prop(lp.self, "m_vecVelocity")
    lp.velocity = math_.sqrt3(velocity_x, velocity_y, velocity_z)
  end
end
local function update_peek()
  if lp.valid then
    local v7, v8 = check_peek()
    lp.vulnerable = v8
    lp.peeking = v7
  end
end
-- deobfuscated and skadooshed by mr pompieru
local function update_rules()
  lp.self = entity_.get_local_player()
  lp.valid = lp.self and entity_.is_alive(lp.self) and true or false
  lp.gamerules = entity_.get_game_rules()
end
events.setup_command:set(function(cmd2)
  lp.self = entity_.get_local_player()
  lp.valid = lp.self and entity_.is_alive(lp.self) and true or false
  lp.threat = lp.valid and client_.current_threat() or nil
  lp.weapon = lp.valid and entity_.get_player_weapon(lp.self) or nil
  lp.weapon_t = lp.weapon and csgo_weapons(lp.weapon)
  if lp.valid then
    lp.exploit.active = refs.rage.aimbot.double_tap[1].value and refs.rage.aimbot.double_tap[1].hotkey:get() and enums.exploit.DT or refs.aa.other.onshot.value and refs.aa.other.onshot.hotkey:get() and enums.exploit.OS or enums.exploit.OFF
    if refs.rage.other.duck:get() then
      lp.exploit.active = nil
    end
    lp.origin = vector(entity_.get_origin(lp.self))
    lp.animstate = entity_.get_animstate(lp.self)
    if cmd2 then
      local f_flags = entity_.get_prop(lp.self, "m_fFlags")
      lp.throwing_nade = is_throwing(cmd2) or false
      lp.can_shoot = can_fire() or false
      lp.using = cmd2.in_use == 1
      lp.in_score = cmd2.in_score == 1
      lp.on_ground = bit_.band(f_flags, bit_.lshift(1, 0)) == 1
      lp.jumping = not lp.on_ground or cmd2.in_jump == 1
      lp.walking = lp.velocity > 5 and cmd2.in_speed == 1
      lp.crouching = cmd2.in_duck == 1
      lp.side = cmd2.in_moveright == 1 and -1 or cmd2.in_moveleft == 1 and 1 or 0
    end
  end
end)
events.run_command:set(update_local)
events.predict_command:set(update_peek)
events.net_update_end:set(update_rules)
events.player_death:set(function(e)
  local player = client_.userid_to_entindex(e.userid)
  local player2 = client_.userid_to_entindex(e.attacker)
  if player == lp.self then
    events.local_death:fire(e)
  elseif player ~= lp.self and player2 == lp.self then
    events.local_frag:fire(e)
  -- deobfuscated and skadooshed by mr pompieru
  end
end)
events.player_spawn:set(function(e)
  if client_.userid_to_entindex(e.userid) == lp.self then
    events.local_spawn:fire(e)
    return
  end
end)
events.player_connect_full:set(function(e)
  if client_.userid_to_entindex(e.userid) == lp.self then
    events.local_connect_full:fire(e)
    return
  end
end)
local was_in_game = nil
events.paint_ui:set(function()
  local v7 = globals_.mapname() ~= nil
  if was_in_game and not v7 then
    lp.valid = false
    lp.self = nil
    lp.in_game = false
    events.local_disconnect:fire()
    was_in_game = false
  end
  was_in_game = v7
end)
function entity_.is_lethal(arg1, arg2)
  if not lp.weapon_t or not arg1 or entity_.is_dormant(arg1) then
    return false
  end
  return math_.ceil(lp.weapon_t.armor_ratio * 0.5 * (lp.weapon_t.damage * (arg2 or 1.25))) > entity_.get_prop(arg1, "m_iHealth")
end
local menu = nil
local tabs = nil
local configs = nil;
(function()
  refs = {
    rage = {
      weapon = pui.reference("RAGE", "Weapon type", "Weapon type"),
      aimbot = {
        enable = pui.reference("RAGE", "Aimbot", "Enabled"),
        hitboxes = pui.reference("RAGE", "Aimbot", "Target hitbox"),
        force_baim = pui.reference("RAGE", "Aimbot", "Force body aim"),
        force_sp = pui.reference("RAGE", "Aimbot", "Force safe point"),
        hit_chance = pui.reference("RAGE", "Aimbot", "Minimum hit chance"),
        damage = pui.reference("RAGE", "Aimbot", "Minimum damage"),
        damage_ovr = {pui.reference("RAGE", "Aimbot", "Minimum damage override")},
        -- deobfuscated and skadooshed by mr pompieru
        double_tap = {pui.reference("RAGE", "Aimbot", "Double tap")},
        dt_fl = {pui.reference("RAGE", "Aimbot", "Double tap fake lag limit")}
      },
      other = {
        peek = pui.reference("RAGE", "Other", "Quick peek assist"),
        peek_mode = pui.reference("RAGE", "Other", "Quick peek assist mode"),
        duck = pui.reference("RAGE", "Other", "Duck peek assist"),
        log_misses = pui.reference("RAGE", "Other", "Log misses due to spread")
      }
    },
    aa = {
      angles = {
        enable = pui.reference("AA", "Anti-Aimbot angles", "Enabled"),
        pitch = {pui.reference("AA", "Anti-Aimbot angles", "Pitch")},
        yaw = {pui.reference("AA", "Anti-Aimbot angles", "Yaw")},
        base = pui.reference("AA", "Anti-Aimbot angles", "Yaw base"),
        jitter = {pui.reference("AA", "Anti-Aimbot angles", "Yaw jitter")},
        body = {pui.reference("AA", "Anti-Aimbot angles", "Body yaw")},
        edge = pui.reference("AA", "Anti-Aimbot angles", "Edge yaw"),
        fs_body = pui.reference("AA", "Anti-Aimbot angles", "Freestanding body yaw"),
        freestand = pui.reference("AA", "Anti-Aimbot angles", "Freestanding"),
        roll = pui.reference("AA", "Anti-Aimbot angles", "Roll")
      },
      fakelag = {
        enable = pui.reference("AA", "Fake lag", "Enabled"),
        amount = pui.reference("AA", "Fake lag", "Amount"),
        variance = pui.reference("AA", "Fake lag", "Variance"),
        limit = pui.reference("AA", "Fake lag", "Limit")
      },
      other = {
        slowmo = pui.reference("AA", "Other", "Slow motion"),
        legs = pui.reference("AA", "Other", "Leg movement"),
        onshot = pui.reference("AA", "Other", "On shot anti-aim"),
        fp = pui.reference("AA", "Other", "Fake peek")
      }
    },
    misc = {
      clantag = pui.reference("MISC", "Miscellaneous", "Clan tag spammer"),
      log_damage = pui.reference("MISC", "Miscellaneous", "Log damage dealt"),
      ping_spike = pui.reference("MISC", "Miscellaneous", "Ping spike"),
      settings = {
        dpi = pui.reference("MISC", "Settings", "DPI scale"),
        accent = pui.reference("MISC", "Settings", "Menu color"),
        maxshift = pui.reference("MISC", "Settings", "sv_maxusrcmdprocessticks2")
      },
      helper = safe_call(pui.reference, "VISUALS", "Other ESP", "Helper")
    }
  }
  -- deobfuscated and skadooshed by mr pompieru
  local group = nil
  local tbl = {}
  local function fn()
    client_.delay_call(0.5, function()
      for i = 1, #tbl do
        local v15 = tbl[i]
        v15[1]:set(v15[2])
      end
    end)
  end
  client_.delay_call(0.1, function()
    for i = 1, #tbl do
      local v15 = tbl[i]
      v15[1]:set_callback(function()
        v15[1]:set(v15[2])
        if v15[3] then
          v15[1]:set_visible(false)
        else
          v15[1]:set_enabled(false)
        end
      end, true)
    end
  end)
  events.post_config_load:set(fn)
  events.preset_loaded:set(fn)
  local tbl2 = {
    tabs = {{"home", "Home"}, {"settings", "Settings"}, {"antiaim", "Anti-aim"}},
    header = function(arg1)
      local label2
      if arg1 then
        label2 = group:label(string_.format("\12<silent>[ \11%s\12<silent> ]", arg1))
      else
        label2 = group:label("\007373737FF‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾")
      -- deobfuscated and skadooshed by mr pompieru
      end
      return label2
    end,
    feature = function(arg1, arg2)
      local v15 = arg1.__type == "pui::element" and {arg1} or arg1
      local v16, v17 = arg2(v15[1])
      if v17 ~= nil then
        for k3, v18 in pairs_(v16) do
          v18:depend({v15[1], v17})
        end
      end
      v16[v15.key or "on"] = v15[1]
      return v16
    end,
    space = function()
      return group:label("\n")
    end,
    private = function(arg1, arg2, arg3)
      local v15 = arg2 or 2
      if level < v15 then
        tbl[#tbl + 1] = {arg1, arg3 or false, v15 >= 3}
      end
      return arg1
    end
  }
  group = pui.group("AA", "Anti-aimbot angles")
  pui.macros.aw = "\7eda4b8ffangelwings\r"
  pui.macros.dot = "\11•\r  "
  pui.macros.p = "\11~  \r"
  pui.macros.silent = "\7CDCDCD50"
  pui.macros.insecure = "\7B6B665FF"
  local items = {
    title = group:label("angelwings"),
    selector = group:combobox("\nawselector", table_.distribute(tbl2.tabs, 2, nil))
  }
  local space = tbl2.space()
  local tbl3 = {
    info = {
      user = group:label(string_.format("User: \11%s", info.user)),
      version = group:label(string_.format("Version: \11%s", info.version)),
      tbl2.space()
    }
  }
  -- deobfuscated and skadooshed by mr pompieru
  local header = tbl2.header("Your configs")
  tbl3.config = {
    list = group:listbox("Presets", {"Default", "Alt"}),
    list_report = group:label("REPORT"),
    name = group:textbox("Config name"),
    load = group:button("Load"),
    save = group:button("Save"),
    delete = group:button("Delete"),
    import = group:button("Import from clipboard"),
    export = group:button("Export to clipboard"),
    header
  }
  items.home = tbl3
  items[1] = space
  tabs = items
  local header2 = tbl2.header("Ragebot")
  local tbl4 = {
    ba_on = tbl2.feature(tbl2.private(group:multiselect("Prefer body aim on", {"Higher than you", "Lethal", "After X misses", "HP lower than X"}), nil, {}), function(arg1)
      local slider = group:slider("\12<p>Misses\nba", 1, 10, 2)
      local tbl12 = {misses = slider:depend({arg1, "After X misses"})}
      local slider2 = group:slider("\12<p>HP\nba", 0, 100, 80)
      tbl12.hp = slider2:depend({arg1, "HP lower than X"})
      return tbl12
    end),
    sp_on = tbl2.feature(tbl2.private(group:multiselect("Force safe point on", {"Higher than you", "Lethal", "After X misses", "HP lower than X"}), nil, {}), function(arg1)
      local slider = group:slider("\12<p>Misses\nsp", 1, 10, 2)
      local tbl12 = {misses = slider:depend({arg1, "After X misses"})}
      local slider2 = group:slider("\12<p>HP\nsp", 0, 100, 80)
      tbl12.hp = slider2:depend({arg1, "HP lower than X"})
      return tbl12
    end),
    flag = group:checkbox("ESP flag", {255, 255, 255, 255}),
    peek = tbl2.feature(tbl2.private(group:checkbox("AI peek")), function()
      return {
        ticks = group:slider("\12<p>Safe ticks", 1, 32, 8),
        perf = group:slider("\12<p>Autowall frequency", 30, 100, 50)
      }, true
    end),
    logs = tbl2.feature(group:checkbox("Logs"), function()
      -- deobfuscated and skadooshed by mr pompieru
      return {}, true
    end),
    hsfix = group:checkbox("On shot anti-aim fix")
  }
  local space2 = tbl2.space()
  local header3 = tbl2.header("Visuals")
  tbl4.crosshair = tbl2.feature(group:checkbox("Screen indicators"), function()
    return {
      acc = group:color_picker("\nch_accent", 172, 167, 209),
      style = group:combobox("\nch_style", {"Stars", "Pixel"}),
      sec = group:color_picker("\nch_secondary", 255, 255, 255),
      off = group:slider("\12<p>Offset\nch", 0, 200, 32)
    }, true
  end)
  tbl4.damage = group:checkbox("Damage indicator")
  tbl4.arrows = tbl2.feature(group:checkbox("Manual arrows"), function()
    local items2 = {
      acc = group:color_picker("\nma_accent", 172, 167, 209),
      style = group:combobox("\nma_style", {"Invictus", "Teamskeet", "Modern", "Ambani"}),
      sec = group:color_picker("\nma_secondary", 255, 255, 255),
      dyn = group:checkbox("\12<p>Dynamic mode"),
      off = group:slider("\12<p>Offset\nma", 5, 150, 40, true, "px")
    }
    items2.dyn:depend({items2.style, "Invictus", "Ambani"})
    return items2, true
  end)
  tbl4.branded = group:checkbox("Branded watermark", {172, 167, 209})
  tbl4.corner = group:checkbox("Corner watermark", {172, 167, 209})
  tbl4.dpi = group:checkbox("DPI scaling")
  local space3 = tbl2.space()
  local header4 = tbl2.header("Miscellaneous")
  tbl4.ladder = group:checkbox("Fast ladder")
  tbl4.filter = group:checkbox("Console filter")
  tbl4.spammer = group:checkbox("Chat spammer")
  tbl4.breaker = tbl2.feature(group:checkbox("Animation breaker"), function()
    return {
      lg = group:combobox("\12<p>Legs on ground", {"Default", "Static", "Kangaroo", "Allah"}),
      la = group:combobox("\12<p>Legs in air", {"Default", "Static", "Kangaroo", "Haram"}),
      pitch = group:checkbox("\12<p>Pitch 0 on land")
    }, true
  end)
  local label = group:label("\n")
  tbl4.credits = group:label("\12<silent>enQ x isabel — 2024 | skadooshed by pompieru")
  tbl4[1] = header2
  tbl4[2] = space2
  tbl4[3] = header3
  tbl4[4] = space3
  tbl4[5] = header4
  tbl4[6] = label
  -- deobfuscated and skadooshed by mr pompieru
  local menu2 = {
    on = group:checkbox("Enable\naa"),
    tab = group:combobox("\naatab", {"Settings", "Builder"}, nil, false)
  }
  local space4 = tbl2.space()
  local header5 = tbl2.header("Settings")
  local tbl5 = {
    mode = group:combobox("Anti-aim mode", {"Optimal", "Experimental"}),
    ab = tbl2.feature(tbl2.private(group:checkbox("Anti-bruteforce")), function()
      return {
        newmod = group:combobox("\12<p>Refresh modifier\nab", {"Off", "Adaptive", "Increase", "Decrease"}),
        newoff = group:checkbox("\12<p>Refresh offset\nab"),
        newdel = group:checkbox("\12<p>Enforced delay period\nab"),
        time = group:slider("\12<p>Duration", 0, 100, 0, true, "s", 0.1, {[0] = "Inf."})
      }, true
    end),
    head = tbl2.feature(tbl2.private(group:checkbox("Safe head")), function()
      return {cases = group:multiselect("\nshcases", {"With knife", "Above enemy", "Far from enemy"})}, true
    end),
    stab = group:checkbox("Avoid backstab")
  }
  local space5 = tbl2.space()
  local header6 = tbl2.header("Binds")
  tbl5.edge = group:hotkey("Edge yaw", false, 0)
  tbl5.fs = tbl2.feature(group:checkbox("Freestanding", 0), function()
    return {
      dis = group:multiselect("\12<p>Disablers\nfs", {"Standing", "Moving", "Slow motion", "Crouching", "Air", "Air-crouching"})
    }, true
  end)
  tbl5.manual = tbl2.feature(group:checkbox("Manual yaw"), function()
    local items2 = {
      left = group:hotkey("\12<p>Left", false, 0),
      right = group:hotkey("\12<p>Right", false, 0),
      forward = group:hotkey("\12<p>Forward", false, 0),
      backward = group:hotkey("\12<p>Backward", false, 0),
      reset = group:hotkey("\12<p>Reset", false, 0)
    }
    -- deobfuscated and skadooshed by mr pompieru
    local v15 = next_
    local v16 = nil
    while true do
      local v17
      v16, v17 = v15(items2, v16)
      if not v16 then
        break
      end
      local v18, v19, v20 = v17:get()
      v17:set("Toggle", v20)
    end
    return items2, true
  end)
  tbl5.roll = tbl2.feature(group:checkbox("Roll mode", 0), function()
    return {deg = group:slider("\nrolldeg", -45, 45, 0)}, true
  end)
  tbl5.lab = lab and {
    tbl2.space(),
    tbl2.header("\7FFCD60FFлаборатория"),
    group:button("как собрать дробовик", function()
      client_.color_log(172, 167, 209, "angelwings: local mode")
    end)
  } or nil
  tbl5[1] = header5
  tbl5[2] = space5
  tbl5[3] = header6
  menu2.general = tbl5
  local header7 = tbl2.header("Builder")
  local tbl6 = {
    selector = group:combobox("\nstateselector", table_.distribute(aa_states.states, 2), nil, false),
    header7
  }
  __setlist(tbl6, 2, tbl2.space())
  menu2.state = tbl6
  menu2.builder = {}
  menu2[1] = space4
  menu = {settings = tbl4, antiaim = menu2, drag = drag_.data}
  local function bind_builder_item(arg1, arg2)
    arg2:set_callback(function(arg1_2)
      table_.place(aa_config.builder.custom, arg1, arg1_2.value)
    -- deobfuscated and skadooshed by mr pompieru
    end, true)
    return arg2
  end
  local tbl7 = {delay = {"Off"}, delayrnd = {[0] = "Off"}}
  for k2, v7 in ipairs_(aa_states.states) do
    local v8 = v7[1]
    local v9 = v7[2]
    local builder2 = menu.antiaim.builder
    pui.macros.z = "\n" .. v7[3]
    builder2[v8] = {}
    local v10 = menu.antiaim.builder[v8]
    local v11 = group
    if v8 ~= "default" then
      v10.override = bind_builder_item({v8, "override"}, v11:checkbox(string_.format("\11Allow %s condition", string_.lower(v9))))
    end
    if v8 ~= "use" then
      v10.pitch = bind_builder_item({v8, "pitch"}, v11:combobox("Pitch\12<z>", {"Down", "Up", "Random", "Off"}))
    end
    v10.off = bind_builder_item({v8, "off"}, v11:slider("Offset\12<z>", -90, 90, 0, true, "°"))
    v10.add = tbl2.feature(bind_builder_item({v8, "add", "on"}, v11:checkbox("Add yaw \12<silent>[L/R]\12<z>")), function()
      return {
        l = bind_builder_item({v8, "add", "l"}, v11:slider("\12<z>addyawl", -90, 90, 0, true, "°")),
        r = bind_builder_item({v8, "add", "r"}, v11:slider("\12<z>addyawr", -90, 90, 0, true, "°"))
      }, true
    end)
    v10.mod = tbl2.feature(bind_builder_item({v8, "mod", "type"}, v11:combobox("Yaw jitter\12<z>", {"Off", "Offset", "Center", "Skitter", "Custom ways", "Spin", "Random"})), function(arg1)
      local v15 = bind_builder_item({v8, "mod", "deg"}, v11:slider("\12<z>deg", -90, 90, 0, true, "°"))
      local tbl12 = {deg = v15:depend({arg1, "Custom ways", true})}
      local v16 = bind_builder_item({v8, "mod", 1}, v11:slider("\12<z>1", -90, 90, 0, true, "°"))
      tbl12[1] = v16:depend({arg1, "Custom ways"})
      local v17 = bind_builder_item({v8, "mod", 2}, v11:slider("\12<z>2", -90, 90, 0, true, "°"))
      tbl12[2] = v17:depend({arg1, "Custom ways"})
      local v18 = bind_builder_item({v8, "mod", 3}, v11:slider("\12<z>3", -90, 90, 0, true, "°"))
      tbl12[3] = v18:depend({arg1, "Custom ways"})
      return tbl12, function(arg1_2)
        return arg1_2.value ~= "Off"
      end
    end)
    v10.des = tbl2.feature(bind_builder_item({v8, "des", "mode"}, v11:combobox("Body yaw\12<z>", {"Off", "Static", "Jitter", "Random"})), function(arg1)
      local v15 = v11:label("\12<p>Limits \12<silent>[L/R]")
      local v16 = v15:depend({arg1, "Jitter", "Random"}, {menu.antiaim.general.mode, "Experimental"})
      local v17 = bind_builder_item({v8, "des", "s"}, v11:slider("\12<z>dess", -60, 60, 0, true, "°"))
      -- deobfuscated and skadooshed by mr pompieru
      local tbl12 = {s = v17:depend({arg1, "Static"})}
      local v18 = bind_builder_item({v8, "des", "l"}, v11:slider("\12<z>desl", 0, 60, 60, true, "°"))
      tbl12.l = v18:depend({arg1, "Jitter", "Random"}, {menu.antiaim.general.mode, "Experimental"})
      local v19 = bind_builder_item({v8, "des", "r"}, v11:slider("\12<z>desr", 0, 60, 60, true, "°"))
      tbl12.r = v19:depend({arg1, "Jitter", "Random"}, {menu.antiaim.general.mode, "Experimental"})
      tbl12[1] = v16
      return tbl12, function(arg1_2)
        return arg1_2.value ~= "Off"
      end
    end)
    v10.delay = bind_builder_item({v8, "delay", "ticks"}, v11:slider("Delay\12<z>", 1, 14, 1, true, "t", 1, tbl7.delay))
    v10.rdel = bind_builder_item({v8, "delay", "random"}, v11:slider("Randomize Delay\12<z>", 0, 14, 0, true, "t", 1, tbl7.delayrnd))
    v10.random = bind_builder_item({v8, "rand"}, v11:slider("Randomization\12<z>", 0, 100, 0, true, "%", 1, {[0] = "Off"}))
    if v8 ~= "fakelag" then
      v10[#v10 + 1] = tbl2.space()
      v10.lc = bind_builder_item({v8, "lc"}, v11:checkbox("Force break LC\12<z>"))
      v10.def = tbl2.feature(bind_builder_item({v8, "def", "on"}, v11:checkbox("\12<insecure>Defensive AA\12<z>")), function()
        local tbl12 = {
          x = bind_builder_item({v8, "def", "x"}, v11:combobox("Pitch\12<z>def", {"Off", "Static", "Jitter", "Spin", "Random"})),
          xa = bind_builder_item({v8, "def", "xa"}, v11:slider("\12<z>defxa", -89, 89, -89, true, "°")),
          xb = bind_builder_item({v8, "def", "xb"}, v11:slider("\12<z>defxb", -89, 89, 0, true, "°")),
          xs = bind_builder_item({v8, "def", "xs"}, v11:slider("\12<p>Speed\12<z>x", -50, 50, 20, true, "", 0.1)),
          y = bind_builder_item({v8, "def", "y"}, v11:combobox("Yaw\12<z>def", {"Off", "Static", "Jitter", "Spin", "Random", "Center (Mod)", "Skitter (Mod)", "Random (Mod)"})),
          ya = bind_builder_item({v8, "def", "ya"}, v11:slider("\12<z>defya", 0, 360, 180, true, "°")),
          ym = bind_builder_item({v8, "def", "ym"}, v11:slider("\12<z>defym", -90, 90, 0, true, "°")),
          yal = bind_builder_item({v8, "def", "yal"}, v11:slider("\12<p>Add yaw \12<silent>[L/R]\12<z>yl", -90, 90, 0, true, "°")),
          yar = bind_builder_item({v8, "def", "yar"}, v11:slider("\12<z>defyar", -90, 90, 0, true, "°")),
          ys = bind_builder_item({v8, "def", "ys"}, v11:slider("\12<p>Speed\12<z>y", -50, 50, 20, true, "", 0.1)),
          yd = bind_builder_item({v8, "def", "yd"}, v11:slider("\12<p>Delay\12<z>y", 1, 14, 1, true, "t", 1, tbl7.delay)),
          d = bind_builder_item({v8, "def", "d"}, v11:checkbox("\12<p>Adapt desync\12<z>"))
        }
        tbl12.xa:depend({tbl12.x, "Off", true})
        tbl12.xb:depend({tbl12.x, "Jitter", "Spin", "Random"})
        tbl12.xs:depend({tbl12.x, "Spin"})
        tbl12.d:depend({tbl12.y, "Off", true})
        tbl12.ya:depend({tbl12.y, "Static", "Jitter", "Spin", "Random"})
        tbl12.ys:depend({tbl12.y, "Spin"})
        tbl12.yd:depend({tbl12.y, "Jitter", "Center (Mod)", "Skitter (Mod)"})
        tbl12.ym:depend({tbl12.y, "Center (Mod)", "Skitter (Mod)", "Random (Mod)"})
        tbl12.yal:depend({tbl12.y, "Center (Mod)", "Skitter (Mod)", "Random (Mod)"})
        tbl12.yar:depend({tbl12.y, "Center (Mod)", "Skitter (Mod)", "Random (Mod)"})
        return tbl12, true
      -- deobfuscated and skadooshed by mr pompieru
      end)
    end
    pui.traverse(v10, function(arg1, arg2)
      arg1:depend({menu.antiaim.state.selector, v9}, arg2[1] ~= "override" and v10.override or nil)
    end)
  end
  pui.macros.z = nil
  pui.traverse(refs.aa.angles, function(arg1)
    arg1:set_visible(false)
  end)
  refs.misc.settings.accent:set_callback(function(arg1)
    local v15, v16, v17 = unpack_(arg1.value)
    local rgb3 = color.rgb(v15, v16, v17, 255)
    colors.accent = rgb3
    colors.hexs = string_.format("\7%02X%02X%02X", v15, v16, v17)
    colors.hex = colors.hexs .. "FF"
    events.accent_recolor:fire(rgb3, colors.hexs, colors.hex)
  end, true)
  refs.aa.angles.yaw[2]:depend({refs.aa.angles.yaw[1], 1})
  refs.aa.angles.pitch[2]:depend({refs.aa.angles.pitch[1], 1})
  refs.aa.angles.jitter[1]:depend({refs.aa.angles.yaw[1], 1})
  refs.aa.angles.jitter[2]:depend({refs.aa.angles.jitter[1], 1})
  refs.aa.angles.body[2]:depend({refs.aa.angles.body[1], 1})
  refs.aa.angles.fs_body:depend({refs.aa.angles.body[1], 1})
  events.shutdown:set(function()
    pui.traverse(refs.aa.angles, function(arg1)
      arg1:set_visible(true)
    end)
  end)
  pui.traverse(tabs.home, function(arg1)
    arg1:depend({tabs.selector, "Home"})
  end)
  pui.traverse(menu.settings, function(arg1)
    arg1:depend({tabs.selector, "Settings"})
  end)
  client_.delay_call(0, function()
    menu.settings.branded.color:depend({menu.settings.branded, true})
    menu.settings.corner.color:depend({menu.settings.corner, true})
  end)
  local tbl8 = {general = "Settings", builder = "Builder", state = "Builder"}
  pui.traverse(menu.antiaim, function(arg1, arg2)
    local v15 = tbl8[arg2[1]]
    arg1:depend({tabs.selector, "Anti-aim"}, arg2[1] ~= "on" and {menu.antiaim.on, true} or nil, v15 and {menu.antiaim.tab, v15})
  -- deobfuscated and skadooshed by mr pompieru
  end)
  tbl8 = nil
  menu.settings.dpi:set_callback(function(arg1)
    render_.dpi_t.scalable = arg1.value
    render_.dpi_t.callback()
  end, true)
  if not db.first_time then
    local checkbox = group:checkbox("Игра")
    checkbox:depend({tabs.selector, "Anti-aim"}, {menu.antiaim.on, true}, {menu.antiaim.tab, "Settings"})
    local tbl9 = {refs.misc.settings.accent:get()}
    client_.delay_call(0.1, function()
      local v15 = true
      checkbox:set(false)
      checkbox:set_callback(function(arg1)
        if not game_mode and not v15 then
          return checkbox:set(false)
        end
        if arg1.value == false then
          checkbox:set(true)
        end
        if not game_mode then
          game_mode = true
          tbl9 = {refs.misc.settings.accent:get()}
          refs.misc.settings.accent:set(255, 0, 0, 255)
          refs.misc.settings.accent:set_visible(false)
          events.the_game_started:fire()
        end
      end)
      events.pre_config_load:set(function()
        v15 = false
      end)
      events.post_config_load:set(function()
        v15 = true
      end)
    end)
    local tbl10 = {has_ost = false, latest = 0}
    function tbl10.play()
      client_.exec("stopsound")
      client_.delay_call(0.05, client_.exec, "play saw.wav")
      tbl10.latest = globals_.realtime()
    end
    -- deobfuscated and skadooshed by mr pompieru
    events.the_game_downloaded:set(function()
      tbl10.has_ost = true
      events.paint_ui:set(function()
        if game_mode and 144 < globals_.realtime() - tbl10.latest then
          tbl10.play()
        end
      end)
      if game_mode then
        tbl10.play()
      end
      events.round_start:set(function()
        if game_mode then
          tbl10.play()
        end
      end)
      events.local_spawn:set(function()
        if game_mode then
          tbl10.play()
        end
      end)
      events.local_disconnect:set(function()
        if game_mode then
          client_.delay_call(1, tbl10.play)
        end
      end)
    end)
    local contents3 = read_local("csgo/sound/saw.wav")
    if contents3 and #contents3 >= 240000 then
      events.the_game_downloaded:fire()
    end
    local refs2 = {
      esp_name = pui.reference("VISUALS", "Player ESP", "Name"),
      nightmode = pui.reference("VISUALS", "Effects", "Brightness adjustment")
    }
    local function fn2()
      refs2.esp_name:override(false)
      local tbl12 = {jsa = {0}}
      events.paint:set(function()
        if textures.billy then
          local rgb3 = color.rgb(refs2.esp_name.color:get())
          for i = 1, globals_.maxplayers() do
            local v15 = players[i]
            -- deobfuscated and skadooshed by mr pompieru
            if entity_.is_enemy(v15) then
              local x1, y1, x2, y2, alpha = entity_.get_bounding_box(v15)
              if 0 < alpha then
                render_.push_alpha(alpha)
                render_.texture(textures.billy, x1, y1, x2 - x1, y2 - y1, colors.white)
                render_.text((x1 + x2) * 0.5, y1 - 7, rgb3, "c", 0, "сват")
                render_.pop_alpha()
              end
            end
          end
          local condition = anima_.condition(tbl12.jsa, false, 1)
          if 0 < condition then
            render_.texture(textures.billy, 0, 0, screen_w, screen_h, colors.white:alphen(condition, true))
          end
        end
      end)
      events.local_death:set(function()
        tbl12.jsa[1] = 1
      end)
      events.paint_ui:set(function()
        if textures.tulen and ui_.is_menu_open() then
          local v15, v16 = ui_.menu_position()
          local v17, v18 = ui_.menu_size()
          render_.texture(textures.tulen, v15, v16, v17, v18, colors.white)
        end
      end)
      local float = cvar.mat_monitorgamma:get_float()
      cvar.mat_monitorgamma:set_raw_float(4)
      local tbl13 = {refs2.nightmode.color:get()}
      refs2.nightmode.color:set(120, 0, 0, 255)
      events.shutdown:set(function()
        cvar.mat_monitorgamma:set_float(float)
        refs2.nightmode.color:set(unpack_(tbl13))
      end)
    end
    events.the_game_started:set(function()
      info.build = "Пила"
      tabs.home.info.user:set("Игрок: \7FF0000FFValentin Semenov")
      tabs.home.info.version:set("Ведущий: \7FF0000FFтюленчик бро")
      local accent = pui.accent
      local rgb3 = color.rgb(255, 0, 0)
      local to_hex2 = rgb3:to_hex()
      pui.traverse({tabs, menu}, function(arg1)
        -- deobfuscated and skadooshed by mr pompieru
        if arg1.type == "label" then
          local v15 = arg1:get()
          local v16
          if string_.find(v15, "%[ ") then
            v16 = "[ \7FF0000FFИгра началась\r ]"
          else
            v16 = string_.gsub(v15, accent, to_hex2)
          end
          arg1:set(v16)
        end
      end)
      menu.settings.credits:set("\12<silent>Сват by тюленчик бро")
      refs.misc.settings.accent:invoke()
      fn2()
    end)
    events.shutdown:set(function()
      if game_mode then
        client_.exec("stopsound")
        refs.misc.settings.accent:set(tbl9)
        refs.misc.settings.accent:set_visible(true)
      end
    end)
  end
  events.paint_ui:set(function()
    if pui.menu_open then
      tabs.title:set(string_.format(level > 1 and not game_mode and "˜”*°• %s\r •°*”˜\12<silent> ~ %s" or "˜”*°• %s\r •°*”˜", info.title, info.build))
    end
  end)
  configs = {
    system = nil,
    default = "angelwings_gqdhbnRpYWltg6didWlsZGVyjaN1c2WIo2Rlc4ShcjyhcwChbDyib26mSml0dGVyo21vZIUBAAIAAwCjZGVnAKJvbqNPZmajb2ZmAKVkZWxheQGob3ZlcnJpZGXCo2FkZIOhcgChbACib27Co2RlZo2heKNPZmaieW0Ao3lhbACieGFZonlzFKN5YXIAom9uwqJ5ZAGieGIAonlhzLShZMKheaNPZmaieHMUomxjwqVzbmVha4mjZGVzhKFyPKFzAKFsPKJvbqZKaXR0ZXKlcGl0Y2ikRG93bqJsY8OjbW9khQEAAgADAKNkZWcSom9uo09mZqNvZmYApWRlbGF5BKNhZGSDoXIwoWzvom9uw6hvdmVycmlkZcOjZGVmjaF4plN0YXRpY6J5bQCjeWFsMKJ4YVmieXMUo3lhcuz113Zib27DonlkBKJ4YgCieWHMvqFkw6F5rVNraXR0ZXIgKE1vZCmieHMUpHdhbGuJo2Rlc4ShcjyhcwChbDyib26mSml0dGVypXBpdGNopERvd26ibGPDo21vZIUBAAIAAwCjZGVnSKJvbqZDZW50ZXKjb2ZmBaVkZWxheQGjYWRkg6FyAKFsAKJvbsKob3ZlcnJpZGXDo2RlZo2heKNPZmaieW0Ao3lhbACieGFZonlzFKN5YXIAom9uwqJ5ZAGieGIAonlhzLShZMKheaNPZmaieHMUpm1hbnVhbImjZGVzhKFyPKFzAKFsPKJvbqNPZmalcGl0Y2ikRG93bqJsY8KjbW9khQEAAgADAKNkZWcAom9uo09mZqNvZmYApWRlbGF5AaNhZGSDoXIAoWwAom9uwqhvdmVycmlkZcKjZGVmjaF4o09mZqJ5bQCjeWFsAKJ4YVmieXMUo3lhcgCib27ConlkAaJ4YgCieWHMtKFkwqF5o09mZqJ4cxSnZmFrZWxhZ4ejZGVzhKFyPKFzAKFsPKJvbqZKaXR0ZXKjbW9khQEAAgADAKNkZWchom9upkNlbnRlcqNvZmYApWRlbGF5AaNhZGSDoXINoWzzom9uw6hvdmVycmlkZcOlcGl0Y2ikRG93bqNydW6Jo2Rlc4ShcjyhcwChbDyib26mSml0dGVypXBpdGNopERvd26ibGPCo21vZIUBAAIAAwCjZGVnDqJvbqZSYW5kb22jb2ZmAKVkZWxheQGjYWRkg6FyLqFs8KJvbsOob3ZlcnJpZGXDo2RlZo2heKNPZmaieW0Ao3lhbACieGFZonlzFKN5YXIAom9uwqJ5ZAGieGIAonlhzLShZMKheaNPZmaieHMUqHNhZmVoZWFkiaNkZXOEoXI8oXMBoWwAom9uplN0YXRpY6VwaXRjaKREb3duomxjw6Ntb2SFAQACAAMAo2RlZwCib26jT2Zmo29mZgClZGVsYXkBo2FkZIOhcgChbACib27CqG92ZXJyaWRlw6NkZWaNoXijT2ZmonltAKN5YWwAonhhWaJ5czKjeWFyAKJvbsKieWQBonhiAKJ5Yc0BaKFkw6F5o09mZqJ4cxSjYWlyiaNkZXOEoXI8oXMAoWw8om9upkppdHRlcqVwaXRjaKREb3duomxjw6Ntb2SFAQACAAMAo2RlZyWib26mQ2VudGVyo29mZgClZGVsYXkBo2FkZIOhcg2hbPOib27DqG92ZXJyaWRlw6NkZWaNoXimU3RhdGljonlt0NujeWFsDaJ4YVmieXMUo3lhcvOib27DonlkAaJ4YgCieWHMtKFkw6F5rENlbnRlciAoTW9kKaJ4cxSkYWlyY4mjZGVzhKFyPKFzAKFsPKJvbqZKaXR0ZXKlcGl0Y2ikRG93bqJsY8OjbW9khQEAAgADAKNkZWcmom9upkNlbnRlcqNvZmYApWRlbGF5AaNhZGSDoXIMoWz0om9uw6hvdmVycmlkZcOjZGVmjaF4plN0YXRpY6J5bdDao3lhbAyieGFZonlzFKN5YXL0om9uw6J5ZAGieGIAonlhzLShZMOheaxDZW50ZXIgKE1vZCmieHMUpXN0YW5kiaNkZXOEoXI8oXMAoWw8om9upkppdHRlcqVwaXRjaKREb3duomxjw6Ntb2SFAQACAAMAo2RlZxuib26mQ2VudGVyo29mZgClZGVsYXkBo2FkZIOhcgyhbPSib27DqG92ZXJyaWRlw6NkZWaNoXijT2ZmonltAKN5YWwAonhhWaJ5cxSjeWFyAKJvbsKieWQBonhiAKJ5Ycy0oWTCoXmjT2ZmonhzFKZjcm91Y2iJo2Rlc4ShcjyhcwChbDyib26mSml0dGVypXBpdGNopERvd26ibGPDo21vZIUBAAIAAwCjZGVnKaJvbqZDZW50ZXKjb2ZmAKVkZWxheQGjYWRkg6FyC6Fsz113ZqJvbsOob3ZlcnJpZGXDo2RlZo2heKZTdGF0aWOieW3Q16N5YWwLonhhWaJ5cxSjeWFyz113ZqJvbsOieWQBonhiAKJ5Ycyz113ZoWTDoXmsQ2VudGVyIChNb2QponhzFKlmcmVlc3RhbmSJo2Rlc4ShcjyhcwChbDyib26mSml0dGVypXBpdGNopERvd26ibGPCo21vZIUBAAIAAwCjZGVnAKJvbqNPZmajb2ZmAKVkZWxheQajYWRkg6FyAKFsAKJvbsKob3ZlcnJpZGXDo2RlZo2heKZTdGF0aWOieW0Ao3lhbACieGEAonlzFKN5YXIAom9uwqJ5ZAGieGIAonlhzLShZMOheaZKaXR0ZXKieHMUp2RlZmF1bHSIo2Rlc4ShcjyhcwChbDyib26mUmFuZG9to21vZIUBAAIAAwCjZGVnBqJvbqZSYW5kb22lcGl0Y2ikRG93bqVkZWxheQGjb2ZmAKNhZGSDoXIsoWzqom9uw6NkZWaNoXijT2ZmonltAKN5YWwAonhhWaJ5cxSjeWFyAKJvbsKieWQBonhiAKJ5Ycy0oWTCoXmjT2ZmonhzFKJsY8OnZ2VuZXJhbIqiYWKDom9uw6ZuZXdtb2SoRGVjcmVhc2WmbmV3b2Zmw6dwZWVrZml4w6RoZWFkgqJvbsOlY2FzZXOUqldpdGgga25pZmWrQWJvdmUgZW5lbXmuRmFyIGZyb20gZW5lbXmhfqZtYW51YWyGpXJpZ2h0kwJYoX6kbGVmdJMCWqFz113ZqGJhY2t3YXJkkwEAoX6nZm9yd2FyZJMBAKFz113Zom9uw6VyZXNldJMBAKFz113ZpHJvbGyDo2RlZy2kb25faJMBAKFz113Zom9uwqRlZGdlkwEAoX6kbW9kZa1QcmVmZXIgY3VzdG9tomZzg6Rvbl9okwEGoX6ib27Do2Rpc5GhfqRnYW1lwqRzdGFiw6JvbsOoc2V0dGluZ3OPpHBlZWuDpHBlcmYeom9uwqV0aWNrcwGpY3Jvc3NoYWlyhaNhY2OpI0FDQTdEMUZGo29mZmSjc2VjqSNBQ0E3RDFGRqVzdHlsZaVTdGFyc6JvbsOkZmxhZ8OkbG9nc4Gib27DpXNwX29ug6JocBmmbWlzc2VzAqJvbpKvSFAgbG93ZXIgdGhhbiBYoX6jZHBpwqZsYWRkZXLDp2JyYW5kZWTCpmFycm93c4ajYWNjqSNBQ0E3RDFGRqNvZmYoom9uw6NzZWOpI0ZGRkZGRkZGpXN0eWxlqEludmljdHVzo2R5bsOmZmxhZ19jqSNGRkZGRkZGRqdicmVha2VyhKJsZ6dEZWZhdWx0omxhqEthbmdhcm9vpXBpdGNowqJvbsOlYmFfb26DomhwEaZtaXNzZXMCom9ukaFz113ZpmRhbWFnZcOpYnJhbmRlZF9jqSNBQ0E3RDFGRqdzcGFtbWVyg6RmcmFnwqJvbsKlZGVhdGjC",
    selected = 0,
    name = "",
    loaded = nil,
    list = {}
  }
  local config = tabs.home.config
  local tbl11 = {
    eval = function(arg1)
      if not arg1 then
        return "\12Preset not found."
      -- deobfuscated and skadooshed by mr pompieru
      end
      local v15, v16 = string_.match(arg1, "^angelwings_([%w%+%/]+)(_*)")
      if not v15 then
        return "\12Not a preset."
      end
      if v16 then
        v16 = string_.rep("=", #v16)
      end
      if not v16 then
        v16 = ""
      end
      local v17 = string_.gsub(v15, "z%d%d%dZ", {z113Z = "+", z143Z = "/"})
      local ok, result = pcall_(function()
        return msgpack.unpack(base64.decode(v17 .. v16))
      end)
      return ok and type_(result) == "table" and result or nil
    end,
    make = function()
      local pack = msgpack.pack(configs.system:save())
      local v15 = string_.gsub(base64.encode(pack), "[%+%/%=]", {["+"] = "z113Z", ["/"] = "z143Z", ["="] = "_"})
      return string_.format("angelwings_%s", v15)
    end
  }
  function tbl11.save(arg1)
    if arg1 == "Default" then
      return "\12Can't overwrite Default"
    end
    db.configs[arg1] = tbl11.make()
  end
  function tbl11.delete(arg1)
    if arg1 == "Default" then
      return "\12Can't delete Default"
    end
    db.configs[arg1] = nil
  end
  function tbl11.export()
    clipboard.set(tbl11.make())
  end
  function tbl11.import()
    local v15 = clipboard.get()
    if not v15 then
      return "\12Empty clipboard."
    -- deobfuscated and skadooshed by mr pompieru
    end
    local eval = tbl11.eval(v15)
    if not eval then
      return "\12Failed to parse."
    end
    configs.system:load(eval)
  end
  function tbl11.load(arg1)
    if not (arg1 and arg1 ~= "") then
      return "\12Not selected"
    end
    local v15 = arg1 == "Default" and configs.default or db.configs[arg1]
    if not v15 then
      return "\12Not found."
    end
    local eval = tbl11.eval(v15)
    if not eval then
      return "\12Failed to load."
    end
    configs.system:load(eval)
    configs.loaded = arg1
    events.preset_loaded:fire(arg1)
  end
  config.list_report:depend({config.list_report, 0})
  local v13 = 0
  local v14 = false
  local function hide_report()
    if v13 < globals_.realtime() then
      config.list_report:set_visible(false)
      events.paint_ui:unset(hide_report)
      v14 = false
    end
  end
  local function show_report(arg1)
    if not arg1 then
      return
    end
    v13 = globals_.realtime() + 1
    local v15 = arg1:gsub("[\12\7]", {["\12"] = "\7FF4040FF", ["\7"] = "\7B6DE47FF"})
    config.list_report:set(v15)
    if not v14 then
      config.list_report:set_visible(true)
      -- deobfuscated and skadooshed by mr pompieru
      events.paint_ui:set(hide_report)
      v14 = true
    end
  end
  local function refresh_configs(arg1)
    if arg1 ~= true then
      configs.list = {}
      for k3 in next_, db.configs, nil do
        configs.list[#configs.list + 1] = k3
      end
      table_.sort(configs.list)
      table_.insert(configs.list, 1, "Default")
      local v15 = table_.find(configs.list, configs.loaded)
      for k4, v16 in next_, configs.list, nil do
        local list = configs.list
        local format = pui.format
        local v17 = v15 == k4
        if v17 then
          v17 = "\11"
        end
        if not v17 then
          v17 = "\r"
        end
        list[k4] = format(v17) .. v16
      end
      if not v15 then
        configs.loaded = 0
      end
      config.list:update(configs.list)
    end
    configs.selected = (tonumber_(config.list.value) or 0) + 1
    local v18 = configs.list[configs.selected]
    local v19
    if v18 then
      local v20 = string_.gsub(v18, "^\7{.-}", "")
      local v21 = string_.gsub(v20, "^\7%x%x%x%x%x%x%x%x", "")
      v19 = string_.gsub(v21, "^\7DEFAULT", "")
    else
      v19 = "?"
    end
    configs.name = v19
    config.list:set(configs.selected - 1)
    -- deobfuscated and skadooshed by mr pompieru
    if arg1 then
      config.name:set(configs.name)
    end
  end
  local function config_action(arg1, ...)
    local ok, result, v15, v16 = pcall_(tbl11[arg1], ...)
    debug_log(arg1, ": ", ok, ", ", result, ", ", v15, ", ", v16)
    show_report(v15 or result)
    refresh_configs()
  end
  refresh_configs()
  config.list:set_callback(function()
    refresh_configs(true)
  end)
  config.load:set_callback(function()
    config_action("load", config.name:get())
  end)
  config.save:set_callback(function()
    config_action("save", config.name:get())
  end)
  config.delete:set_callback(function()
    config_action("delete", config.name:get())
  end)
  config.import:set_callback(function()
    config_action("import", config.name:get())
  end)
  config.export:set_callback(function()
    config_action("export", config.name:get())
  end)
end)()
local antiaim = nil
local cmd = nil
local builder = {[0] = nil, cur = nil}
local aa_state = {threat = nil, state = 1, stateb = 1, sent = 0, counter = 0, switch = false, send_packet = false}
local aa_angles = {pitch = 89, yaw = 0, mod = 0, des = 0, snap = nil}
local aa_ctx = {}
local aa_refs = {
  pitch = refs.aa.angles.pitch[2],
  base = refs.aa.angles.base,
  yaw = refs.aa.angles.yaw[2],
  body = refs.aa.angles.body[2],
  pitch_mode = refs.aa.angles.pitch[1],
  yaw_mode = refs.aa.angles.yaw[1],
  jitter_mode = refs.aa.angles.jitter[1],
  jitter = refs.aa.angles.jitter[2],
  body_mode = refs.aa.angles.body[1]
}
-- deobfuscated and skadooshed by mr pompieru
local function get_move_state()
  if lp.jumping then
    return cmd.in_duck == 1 and enums.states.airc or enums.states.air
  end
  if cmd.in_duck == 1 then
    return lp.velocity > 5 and enums.states.sneak or enums.states.crouch
  end
  if 5 < lp.velocity then
    return cmd.in_speed == 1 and enums.states.walk or enums.states.run
  end
  return enums.states.stand
end
local function update_builder()
  local state = aa_state.state
  local custom = aa_config.builder.custom
  if custom.fakelag.override and lp.exploit.active == enums.exploit.OFF then
    state = enums.states.fakelag
  elseif not (custom.airc.override or state ~= enums.states.airc) then
    state = enums.states.air
  elseif not (custom.sneak.override or state ~= enums.states.sneak) then
    state = enums.states.crouch
  end
  local v7 = custom[enums.kstates[state]].override and state or enums.states.default
  aa_state.stateb = v7
  builder.cur = custom[enums.kstates[v7]]
  builder[0] = custom
end
local function get_freestand_side()
  if not ui_.is_active(refs.aa.angles.freestand) or not aa_state.threat_ang or not aa_state.send_packet then
    return
  end
  local eye_yaw = lp.animstate and lp.animstate.eye_angles_y
  if type_(eye_yaw) ~= "number" then
    local _, camera_yaw = client_.camera_angles()
    eye_yaw = camera_yaw
  end
  if type_(eye_yaw) ~= "number" then return nil end
  local v7 = math_.normalize_yaw(eye_yaw - (aa_state.threat_ang[2] - 180))
  local v8 = nil
  if v7 < -89 and -91 < v7 then
    v8 = -1
  elseif 89 < v7 and v7 < 91 then
    v8 = 1
  -- deobfuscated and skadooshed by mr pompieru
  end
  return v8
end
local shot_tick = 0
local hurt_tick = 0
events.player_hurt:set(function(e)
  if client_.userid_to_entindex(e.userid) == lp.self then
    hurt_tick = globals_.tickcount()
  end
end)
events.bullet_impact:set(function(e)
  if not lp.valid or shot_tick == globals_.tickcount() then
    return
  end
  local player = client_.userid_to_entindex(e.userid)
  if not player or not entity_.is_enemy(player) or entity_.is_dormant(player) then
    return
  end
  local vec = vector(e.x, e.y, e.z)
  local vec2 = vector(entity_.get_origin(player))
  vec2.z = vec2.z + 64
  local tbl = {}
  for i = 1, #players do
    local v7 = players[i]
    if not entity_.is_enemy(v7) then
      local vec3 = vector(entity_.hitbox_position(v7, 0))
      local v8 = math_.closest_ray_point(vec3, vec2, vec)
      tbl[v7 == lp.self and 0 or #tbl + 1] = vec3:dist(v8)
    end
  end
  if tbl[0] and (#tbl == 0 or tbl[0] < math_.min(unpack_(tbl))) and tbl[0] < 80 then
    client_.delay_call(totime_(1), function()
      events.enemy_shot:fire({damaged = shot_tick == hurt_tick, dist = tbl[0], attacker = player, userid = e.userid})
    end)
    shot_tick = globals_.tickcount()
  end
end)
function builder.override(arg1, arg2)
  local v7 = builder[0][arg1]
  if not v7 or not (arg2 or v7.override) then
    return false
  end
  aa_state.stateb = enums.states[arg1]
  builder.cur = v7
  -- deobfuscated and skadooshed by mr pompieru
  return true
end
local function update_aa_state()
  aa_state.send_packet = cmd.chokedcommands == 0
  aa_state.state = get_move_state()
  aa_state.fs_side = get_freestand_side()
  update_builder()
end
local aa_modules = nil
aa_modules = {
  angles = {
    last_yaw = nil,
    manual_current = nil,
    manual_buttons = {
      {yaw = -90, item = menu.antiaim.general.manual.left, "left"},
      {yaw = 90, item = menu.antiaim.general.manual.right, "right"},
      {yaw = 0, item = menu.antiaim.general.manual.forward, "forward"},
      {yaw = 180, item = menu.antiaim.general.manual.backward, "backward"},
      {yaw = nil, item = menu.antiaim.general.manual.reset, "reset"}
    },
    manual = function(arg1)
      if not menu.antiaim.general.manual.on.value then
        return
      end
      for k2, v7 in ipairs_(arg1.manual_buttons) do
        local v8, v9 = v7.item:get()
        if v7.active == nil then
          v7.active = v8
        end
        if v7.active == v8 then
          goto continue
        end
        v7.active = v8
        if v7.yaw == nil then
          arg1.manual_current = nil
        end
        if v9 == 1 then
          arg1.manual_current = v8 and k2 or nil
          goto continue
        elseif v9 == 2 then
          arg1.manual_current = arg1.manual_current ~= k2 and k2 or nil
          goto continue
        -- deobfuscated and skadooshed by mr pompieru
        end
        ::continue::
      end
      local v10 = arg1.manual_current ~= nil and arg1.manual_buttons[arg1.manual_current].yaw or nil
      return type_(v10) == "number" and v10 or nil
    end,
    work = function(arg1)
      local v7, v8 = 89, 0
      aa_state.camera_ang = {client_.camera_angles()}
      v8 = aa_state.camera_ang[2]
      if lp.threat then
        local vec = vector(entity_.get_origin(lp.threat))
        aa_state.threat_ang = {math_.angle_to(lp.origin, vec)}
        aa_state.threat_dist = math_.sqrt3((lp.origin - vec):unpack())
        v8 = aa_state.threat_ang[2]
      else
        aa_state.threat_ang, aa_state.threat_dist = nil, nil
      end
      v8 = v8 - 180
      if not builder.cur.pitch or builder.cur.pitch == "Off" then
        v7 = aa_state.camera_ang[1]
      elseif builder.cur.pitch == "Down" then
        v7 = 88.9
      elseif builder.cur.pitch == "Up" then
        v7 = -88.9
      elseif builder.cur.pitch == "Random" then
        v7 = client_.random_float(-89, 89)
      end
      local v9 = arg1:manual()
      local edge = menu.antiaim.general.edge:get()
      local v10 = not edge and not v9 and ui_.is_active(menu.antiaim.general.fs.on)
      if v10 then
        local dis = menu.antiaim.general.fs.dis
        if lp.velocity < 5 and lp.on_ground and dis:get("Standing") or lp.velocity > 5 and lp.on_ground and lp.walking and dis:get("Slow motion") or lp.velocity > 5 and lp.on_ground and dis:get("Moving") or lp.crouching and lp.on_ground and dis:get("Crouching") or lp.jumping and lp.crouching and dis:get("Air-crouching") or lp.jumping and dis:get("Air") then
          v10 = false
        end
      end
      refs.aa.angles.freestand:override(v10)
      refs.aa.angles.edge:override(edge)
      if v9 then
        v8 = aa_state.camera_ang[2] - v9
        -- deobfuscated and skadooshed by mr pompieru
        if not builder.override("manual") then
          aa_ctx.force_desync, aa_ctx.no_modifier, aa_ctx.no_offset, aa_ctx.no_snap = v9 < 0 and 60 or -60, true, true, true
        end
      end
      if edge then
        aa_ctx.force_implicit = true
      elseif v10 then
        aa_ctx.force_implicit = true
        if aa_state.fs_side then
          builder.override("freestand")
        end
      end
      aa_state.manual_yaw, aa_state.edge_yaw, aa_state.freestanding = v9, edge, v10
      aa_angles.yaw, aa_angles.pitch = v8, v7
    end
  },
  modifier = {
    skitter_sequence = {-1, 1, 0, -1, 1, 0, -1, 0, 1, -1, 0, 1},
    Offset = function(arg1)
      return aa_state.switch and arg1 * 2 or 0
    end,
    Center = function(arg1)
      return aa_state.switch and arg1 or -arg1
    end,
    Skitter = function(arg1, arg2)
      local v7 = math_.cycle(aa_state.counter, #arg2.skitter_sequence)
      local v8 = arg2.skitter_sequence[v7]
      local v9 = v8 * arg1 * 2
      local des = builder.cur.des
      if des.mode == "Jitter" and aa_ctx.force_desync == nil then
        aa_ctx.force_desync = v8 > 0 and des.l or v8 < 0 and -des.r or v8 == 0 and 0
      end
      return v9
    end,
    ["Custom ways"] = function(_, _, arg1)
      return arg1[aa_state.counter % 3 + 1]
    end,
    Spin = function(arg1)
      return math_.lerp(-arg1, arg1, globals_.curtime() * 3 % 1)
    end,
    Random = function(arg1)
      -- deobfuscated and skadooshed by mr pompieru
      return client_.random_int(-arg1, arg1)
    end,
    work = function(arg1)
      aa_angles.mod = 0
      local mod = builder.cur.mod
      if mod.type ~= "Off" then
        aa_angles.mod = arg1[mod.type]((mod.deg + aa_modules.ab.mod) * 0.5, arg1, mod)
      end
      aa_angles.mod = aa_angles.mod + client_.random_float(-builder.cur.rand * 0.6, builder.cur.rand * 0.6)
      if not aa_ctx.no_offset then
        aa_angles.mod = aa_angles.mod + builder.cur.off + aa_modules.ab.off
      end
    end
  },
  desync = {
    Static = function(arg1)
      return arg1.s
    end,
    Jitter = function(arg1)
      return aa_state.switch and arg1.r or -arg1.l
    end,
    Random = function(arg1)
      return math_.random() > 0.5 and arg1.r or -arg1.l
    end,
    work = function(arg1)
      aa_angles.des = nil
      local des = builder.cur.des
      if des.mode ~= "Off" then
        aa_angles.des = arg1[des.mode](des)
      end
    end
  },
  roll = {
    movement_fix = function()
      local forwardmove = cmd.forwardmove
      local sidemove = cmd.sidemove
      local v7, v8 = math_.angle_vec(0, cmd.yaw, 0)
      local v9, v10 = math_.angle_vec(cmd.pitch, cmd.yaw, cmd.roll)
      v10.z = 0
      v9.z = 0
      v8.z = 0
      v7.z = 0
      -- deobfuscated and skadooshed by mr pompieru
      local v11 = v7 / math_.sqrt3(v7:unpack())
      local v12 = v8 / math_.sqrt3(v8:unpack())
      local v13 = v9 / math_.sqrt3(v9:unpack())
      local v14 = v10 / math_.sqrt3(v10:unpack())
      local v15 = v11 * forwardmove + v12 * sidemove
      cmd.sidemove = (v13.x * v15.y - v13.y * v15.x) / (v14.y * v13.x - v14.x * v13.y)
      cmd.forwardmove = (v14.y * v15.x - v14.x * v15.y) / (v14.y * v13.x - v14.x * v13.y)
    end,
    work = function(arg1)
      aa_state.roll_mode = nil
      if not ui_.is_active(menu.antiaim.general.roll.on) then
        return
      end
      cmd.roll = menu.antiaim.general.roll.deg.value
      aa_state.roll_mode = cmd.roll
      if lp.on_ground then
        arg1.movement_fix()
      end
      aa_ctx.no_snap = true
      aa_ctx.no_offset = true
      aa_ctx.no_modifier = true
      aa_ctx.force_desync = cmd.roll > 0 and 60 or -60
    end
  },
  defensive = {
    skitter_sequence = {-1, 1, 0, -1, 1, 0, -1, 0, 1, -1, 0, 1},
    pitch = {
      Static = function(_, arg1)
        return arg1
      end,
      Jitter = function(_, _, arg1)
        return (aa_state.switch and arg1.xa or arg1.xb)
      end,
      Random = function(_, _, arg1)
        local v7, v8 = math_.min(arg1.xa, arg1.xb), math_.max(arg1.xa, arg1.xb)
        return client_.random_int(v7, v8)
      end,
      Spin = function(_, _, arg1)
        return math_.lerp(arg1.xa, arg1.xb, globals_.curtime() * arg1.xs * 0.1 % 1)
      end
    },
    yaw = {
      Static = function(_, arg1)
        -- deobfuscated and skadooshed by mr pompieru
        return 360 - arg1
      end,
      ["Center (Mod)"] = function(arg1, _, arg2)
        local des = builder.cur.des
        return (arg1.once.switch and arg2.ym * -0.5 + arg2.yal or arg2.ym * 0.5 + arg2.yar), arg1.once.switch and des.l or -des.r
      end,
      ["Skitter (Mod)"] = function(arg1, _, arg2)
        local v7 = math_.cycle(aa_state.counter, #arg1.skitter_sequence)
        local v8 = arg1.skitter_sequence[v7]
        local v9 = v8 * -arg2.ym
        local v10
        local des = builder.cur.des
        if des.mode == "Jitter" then
          v10 = v8 > 0 and des.l or v8 < 0 and -des.r or v8 == 0 and 0
        end
        local v11 = 0
        if v10 then
          v11 = (v10 > 0 and arg2.yal or v10 < 0 and arg2.yar or 0)
        end
        return v9 + v11, v10
      end,
      ["Random (Mod)"] = function(_, _, arg1)
        local v7 = math_.abs(arg1.ym)
        local v8 = math_.random() > 0.5
        return client_.random_int(-v7, v7) + (aa_state.switch and arg1.yal or arg1.yar), v8
      end,
      Jitter = function(arg1, arg2)
        return 180 + arg2 * (arg1.once.switch and 0.5 or -0.5)
      end,
      Random = function(_, arg1)
        return 180 + client_.random_int(arg1 * -0.5, arg1 * 0.5)
      end,
      Spin = function(_, arg1, arg2)
        return 180 + math_.lerp(arg1 * -0.5, arg1 * 0.5, globals_.curtime() * arg2.ys * 0.1 % 1), nil, true
      end
    },
    counter = 0,
    once = {},
    crossing = false,
    snap = function(arg1)
      local def = builder.cur.def
      aa_angles.snap = nil
      aa_state.snapping = false
      aa_state.could_snap = def ~= nil and def.on
      -- deobfuscated and skadooshed by mr pompieru
      local v7 = aa_state.could_snap and lp.exploit.active and lp.exploit.lc_left > (aa_ctx.force_implicit and 1 or 0) and not aa_state.use_aa
      aa_state.crossing = arg1.might_cross and not aa_state.send_packet and not lp.exploit.active and lp.exploit.lc_left > 0
      if aa_state.crossing then
        aa_ctx.no_offset = true
        aa_ctx.no_modifier = true
        aa_ctx.force_send = true
        arg1.might_cross = false
      end
      if v7 then
        arg1.counter = arg1.counter + 1
      else
        arg1.counter = 0
      end
      if v7 then
        aa_angles.snap = {nil, nil}
        aa_state.snapping = true
        arg1.once.apex = arg1.once.apex or lp.exploit.lc_left
        arg1.once.delayed = arg1.once.delayed or 0
        if def.yd == builder.cur.delay then
          arg1.once.switch = aa_state.switch
        elseif def.yd <= arg1.once.delayed then
          arg1.once.switch = not arg1.once.switch
          arg1.once.delayed = 0
        elseif aa_state.send_packet then
          arg1.once.delayed = arg1.once.delayed + 1
        end
        if def.x ~= "Off" then
          local v8 = arg1.pitch[def.x](arg1, def.xa, def)
          if v8 then
            aa_angles.snap[1] = v8
          end
        end
        if def.y ~= "Off" then
          local v9, v10, v11 = arg1.yaw[def.y](arg1, def.ya, def)
          if v11 then
            aa_ctx.force_send = true
          end
          if v9 then
            aa_angles.snap[2] = aa_angles.yaw + v9
            -- deobfuscated and skadooshed by mr pompieru
            if def.d then
              aa_angles.des = v10 or (v9 < 180 and 60 or -60)
            end
            arg1.might_cross = true
          end
        end
      else
        table_.clear(arg1.once)
        arg1.might_cross = false
      end
    end,
    lc = function()
      if not menu.antiaim.general.peekfix or not menu.antiaim.general.peekfix.value or not lp.peeking then
        return builder.cur.lc
      end
      return true
    end,
    work = function(arg1)
      aa_angles.lc = arg1:lc() or false
      arg1:snap()
    end
  },
  head = {
    check = function()
      if not lp.threat or aa_state.manual_yaw or not (extra_features and menu.antiaim.general.head.on.value) then
        return false
      end
      local v7 = lp.weapon_t and lp.weapon_t.type == "knife"
      local x, y, z = entity_.get_origin(lp.threat)
      if not z then
        return
      end
      local v8 = lp.origin.z - z
      local v9, v10 = lp.exploit.active == nil, lp.on_ground and lp.velocity < 5
      if v7 and (lp.jumping and lp.crouching) and menu.antiaim.general.head.cases:get("With knife") or v8 > 50 and (lp.crouching or v10) and menu.antiaim.general.head.cases:get("Above enemy") or aa_state.threat_dist > 1200 and (lp.crouching and lp.velocity < 5) and menu.antiaim.general.head.cases:get("Far from enemy") then
        return true
      end
    end,
    work = function(arg1)
      aa_state.safe_head = arg1.check()
      if aa_state.safe_head then
        if not builder.override("safehead") then
          aa_ctx.no_modifier, aa_ctx.no_offset, aa_ctx.no_snap, aa_ctx.force_desync = true, true, true, false
        -- deobfuscated and skadooshed by mr pompieru
        end
      end
    end
  },
  stab = {
    work = function(arg1)
      local backstab = aa_state.backstab
      aa_state.backstab = false
      if menu.antiaim.general.stab.value and lp.threat then
        local threat_dist = aa_state.threat_dist
        local v7 = csgo_weapons(entity_.get_player_weapon(lp.threat))
        if threat_dist < 280 and (v7 and v7.type == "knife") then
          if not backstab then
            cmd.no_choke = true
            aa_ctx.force_send = true
          end
          aa_angles.yaw = aa_state.threat_ang[2]
          aa_ctx.no_snap = true
          aa_state.backstab = true
        end
      end
    end
  },
  use_aa = {
    wait = false,
    check = function()
      local team_num = entity_.get_prop(lp.self, "m_iTeamNum")
      local is_defusing, is_grabbing_hostage = entity_.get_prop(lp.self, "m_bIsDefusing") == 1, entity_.get_prop(lp.self, "m_bIsGrabbingHostage") == 1
      if is_defusing or is_grabbing_hostage then
        return false
      end
      if team_num == 3 and cmd.pitch > 15 then
        local entities = entity_.get_all("CC4")
        for i = 1, #entities do
          local x, y, z = entity_.get_origin(entities[i])
          if math_.sqrt3(lp.origin.x - x, lp.origin.y - y, lp.origin.z - z) then
            return false
          end
        end
      end
      return true
    -- deobfuscated and skadooshed by mr pompieru
    end,
    work = function(arg1)
      aa_state.use_aa = false
      if not builder[0].use.override then
        return
      end
      if lp.using then
        aa_state.use_aa = true
        aa_ctx.force_implicit = false
        if arg1.wait == false then
          cmd.no_choke = true
          aa_ctx.force_send = true
          aa_ctx.no_antiaim = true
          arg1.wait = true
        elseif arg1.wait == true then
          if arg1.check() then
            aa_angles.pitch, aa_angles.yaw = aa_state.camera_ang[1], aa_state.camera_ang[2]
            builder.override("use")
          else
            aa_ctx.no_antiaim = true
          end
        end
      else
        if arg1.wait then
          cmd.no_choke = true
          aa_ctx.force_send = true
          aa_ctx.no_offset, aa_ctx.no_modifier = true, true
          arg1.wait = false
        end
      end
    end
  },
  ab = {
    mod = 0,
    off = 0,
    deltimer = nil,
    trigger = function()
      local ab = aa_modules.ab
      local ab2 = menu.antiaim.general.ab
      if ab2.newmod.value == "Increase" then
        ab.mod = math_.random(0, 5)
      elseif ab2.newmod.value == "Decrease" then
        ab.mod = math_.random(-5, 0)
      elseif ab2.newmod.value == "Adaptive" then
        ab.mod = math_.random(-3, 5)
      else
        ab.mod = 0
      -- deobfuscated and skadooshed by mr pompieru
      end
      if ab2.newoff.value then
        ab.off = math_.random(-7, 13)
      end
      if ab2.newdel.value then
        aa_state.forced_delay = math_.random(1, 5)
      end
      ab.deltimer = globals_.curtime() + ab2.time.value * 0.1
    end,
    reset = function()
      local ab = aa_modules.ab
      ab.off = 0
      ab.mod = 0
      ab.deltimer = nil
      aa_state.forced_delay = nil
    end,
    work = function()
      local ab = aa_modules.ab
      local ab2 = menu.antiaim.general.ab
      if not (extra_features and ab2.on.value) and (ab.mod ~= 0 or ab.off ~= 0) then
        ab.reset()
      end
      if ab2.time.value > 0 and ab.deltimer and globals_.curtime() > ab.deltimer then
        ab.reset()
      end
    end
  }
}
local aa_pipeline = {
  work = function()
    aa_modules.angles:work()
    aa_modules.head:work()
    aa_modules.use_aa:work()
    aa_modules.modifier:work()
    aa_modules.desync:work()
    aa_modules.defensive:work()
    aa_modules.stab:work()
    aa_modules.roll:work()
    aa_modules.ab:work()
    -- deobfuscated and skadooshed by mr pompieru
    if aa_angles.lc then
      cmd.force_defensive = true
    end
    if aa_ctx.no_snap then
      aa_angles.snap = nil
    end
    if aa_ctx.no_modifier then
      aa_angles.mod = 0
    end
    if aa_ctx.force_desync ~= nil then
      aa_angles.des = aa_ctx.force_desync or nil
    end
    if not aa_ctx.no_offset and builder.cur.add.on and aa_angles.des and aa_angles.des ~= 0 then
      local l = builder.cur.add.l
      local r = builder.cur.add.r
      if aa_ctx.force_addyaw then
        l = aa_ctx.force_addyaw[1]
        r = aa_ctx.force_addyaw[2]
      end
      aa_angles.mod = aa_angles.mod + (aa_angles.des > 0 and r or l)
    end
  end
}
events.enemy_shot:set(aa_modules.ab.trigger)
events.local_death:set(aa_modules.ab.reset)
events.round_start:set(aa_modules.ab.reset)
local aa_main = nil
local movement = {
  direct = {
    micromove = function()
      if not lp.on_ground or lp.movetype == 9 then
        return
      end
      if refs.misc.helper and lp.weapon_t and lp.weapon_t.weapon_type_int == 9 and ui_.is_active(refs.misc.helper) then
        return
      end
      local v7 = lp.duck_amount > 0 and lp.on_ground and 3.3 or 1.1
      if cmd.in_forward ~= 1 and cmd.in_back ~= 1 and cmd.in_moveleft ~= 1 and cmd.in_moveright ~= 1 and lp.velocity < 20 and not cmd.quick_stop then
        cmd.sidemove = cmd.command_number % 2 == 0 and v7 or -v7
      end
    -- deobfuscated and skadooshed by mr pompieru
    end,
    allowed = function()
      if aa_ctx.no_antiaim or lp.using and not builder[0].use.override or lp.throwing_nade or lp.movetype == 9 or cmd.in_attack == 1 and lp.can_shoot or entity_.get_prop(lp.gamerules, "m_bFreezePeriod") == 1 then
        return false
      end
      return true
    end,
    yaw = 0,
    pitch = 0,
    negate = {
      work = function()
      end
    },
    work = function(arg1)
      arg1.micromove()
      if not arg1.allowed() then
        return
      end
      aa_ctx.merged_direct = false
      if not aa_ctx.merged_direct then
        refs.aa.angles.enable:override(false)
      end
      arg1.pitch = aa_angles.snap and aa_angles.snap[1] or aa_angles.pitch
      if aa_state.send_packet or aa_ctx.force_send then
        arg1.yaw = aa_angles.snap and aa_angles.snap[2] or aa_angles.yaw + aa_angles.mod
      end
      cmd.pitch = math_.normalize_pitch(arg1.pitch)
      cmd.yaw = math_.normalize_yaw(arg1.yaw)
      if aa_state.send_packet and aa_angles.des then
        local v7 = math_.clamp(aa_angles.des * (lp.on_ground and 2 or 1), -120, 120)
        cmd.yaw = cmd.yaw - v7
        cmd.allow_send_packet = false
      end
    end
  },
  implicit = {
    last_desync = 0,
    work = function()
      local v7 = math_.normalize_pitch(aa_angles.snap and aa_angles.snap[1] or aa_angles.pitch)
      local v8 = math_.normalize_yaw(aa_angles.snap and aa_angles.snap[2] or aa_angles.yaw + aa_angles.mod)
      refs.aa.angles.enable:override(true)
      if aa_state.send_packet or aa_ctx.force_send then
        aa_refs.yaw_mode:override("Static")
        aa_refs.yaw:override(v8)
        aa_refs.pitch_mode:override("Custom")
        aa_refs.pitch:override(v7)
        aa_refs.jitter_mode:override("Off")
        aa_refs.body_mode:override(aa_angles.des ~= nil and "Static" or "Off")
        -- deobfuscated and skadooshed by mr pompieru
        if aa_angles.des then
          aa_refs.body:override(aa_angles.des > 0 and 1 or aa_angles.des < 0 and -1 or 0)
        end
      end
    end
  }
}
local delay_ticks = 0
local function should_switch(arg1)
  if aa_state.forced_delay then
    return delay_ticks >= aa_state.forced_delay
  end
  if arg1.ticks ~= 15 then
    return delay_ticks >= arg1.ticks + client_.random_int(-arg1.random, arg1.random)
  end
  return math_.random() < 0.5
end
local function update_switch(arg1)
  if should_switch(builder.cur.delay) or lp.exploit.active == enums.exploit.OFF then
    if aa_state.send_packet then
      aa_state.counter = aa_state.counter >= 65535 and 0 or aa_state.counter + 1
      aa_state.switch = aa_state.counter % 2 == 0
      delay_ticks = 0
    end
  else
    delay_ticks = delay_ticks + 1
  end
end
local function post_aa_update()
  if aa_state.send_packet then
    aa_state.sent = aa_state.sent >= 65535 and 0 or aa_state.sent + 1
  end
  update_switch(builder.cur.delay)
  table_.clear(aa_ctx)
end
aa_main = {
  should_restore = false,
  work = function(arg1)
    cmd = arg1
    update_aa_state()
    -- deobfuscated and skadooshed by mr pompieru
    if menu.antiaim.general.mode.value == "Optimal" then
      aa_ctx.force_implicit = true
    end
    aa_pipeline:work()
    aa_ctx.force_implicit = aa_ctx.force_implicit or not ui_.is_active(refs.rage.aimbot.enable)
    if aa_ctx.force_implicit then
      movement.implicit:work()
    else
      movement.direct:work()
    end
    aa_main.should_restore = true
    post_aa_update()
  end
}
antiaim = {
  data = aa_state,
  ctx = aa_angles,
  restore = function()
    refs.aa.angles.enable:override()
    for k2, v7 in next_, aa_refs, nil do
      v7:override()
    end
    aa_refs.yaw:set(0)
    aa_main.should_restore = false
  end,
  run = function()
    menu.antiaim.on:set_callback(function(arg1)
      events.setup_command(arg1.value, aa_main.work)
      refs.aa.angles.freestand:override(ternary(arg1.value, false, nil))
      refs.aa.angles.freestand.hotkey:override(arg1.value and {"Always on", 0} or nil)
      refs.aa.angles.fs_body:override(ternary(arg1.value, false, nil))
      if not arg1.value and aa_main.should_restore then
        antiaim.restore()
      end
    end, true)
  end
}
antiaim:run();
(function()
  -- deobfuscated and skadooshed by mr pompieru
  local v7, v8 = {}
  do
    v7.filter = {callback = function(arg1)
      client_.delay_call(0, function()
        cvar.con_filter_enable:set_int(arg1.value and 1 or 0)
        cvar.con_filter_text:set_string(arg1.value and "angelwings" or "")
      end)
    end, run = function(arg1)
      menu.settings.filter:set_callback(arg1.callback, true)
      events.shutdown:set(function()
        cvar.con_filter_enable:set_int(0)
        cvar.con_filter_text:set_string("")
      end)
    end}
    v7.ladder = {start = false, work = function(arg1)
      if lp.movetype ~= 9 then
        v7.ladder.start = false
        return
      end
      if v7.ladder.start == false then
        v7.ladder.start = true
      else
        local pitch, yaw = client_.camera_angles()
        arg1.yaw = math_.round(arg1.yaw)
        arg1.roll = 0
        if arg1.forwardmove > 0 and pitch < 45 then
          arg1.pitch = 89
          arg1.in_moveright, arg1.in_moveleft, arg1.in_forward, arg1.in_back = 1, 0, 0, 1
          if arg1.sidemove == 0 then
            arg1.yaw = arg1.yaw + 90
          end
          if arg1.sidemove < 0 then
            arg1.yaw = arg1.yaw + 150
          end
          if arg1.sidemove > 0 then
            arg1.yaw = arg1.yaw + 30
          end
        elseif arg1.forwardmove < 0 then
          arg1.pitch = 89
          arg1.in_moveleft, arg1.in_moveright, arg1.in_forward, arg1.in_back = 1, 0, 1, 0
          if arg1.sidemove == 0 then
            arg1.yaw = arg1.yaw + 90
          -- deobfuscated and skadooshed by mr pompieru
          end
          if arg1.sidemove > 0 then
            arg1.yaw = arg1.yaw + 150
          end
          if arg1.sidemove < 0 then
            arg1.yaw = arg1.yaw + 30
          end
        end
      end
    end, run = function(arg1)
      menu.settings.ladder:set_callback(function(arg2)
        events.setup_command(arg2.value, arg1.work)
      end, true)
    end}
    v7.breaker = {work = function()
      if not lp.valid then
        return
      end
      local animstate = entity_.get_animstate(lp.self)
      local breaker = menu.settings.breaker
      if breaker.pitch.value and animstate and (not lp.jumping and animstate.hit_in_ground_animation) then
        entity_.set_prop(lp.self, "m_flPoseParameter", 0.5, 12)
      end
      local v9
      if not lp.jumping then
        if breaker.lg.value == "Static" then
          v9 = "Always slide"
          entity_.set_prop(lp.self, "m_flPoseParameter", 0, 0)
        elseif breaker.lg.value == "Kangaroo" then
          entity_.set_prop(lp.self, "m_flPoseParameter", math_.random(), 3)
          entity_.set_prop(lp.self, "m_flPoseParameter", math_.random(), 7)
          entity_.set_prop(lp.self, "m_flPoseParameter", math_.random(), 6)
        elseif breaker.lg.value == "Allah" then
          v9 = "Never slide"
          entity_.set_prop(lp.self, "m_flPoseParameter", 0, 7)
        elseif breaker.lg.value == "Blend" then
          entity_.set_prop(lp.self, "m_flPoseParameter", 0, 8)
          entity_.set_prop(lp.self, "m_flPoseParameter", 0, 9)
        elseif breaker.lg.value == "Jitter" then
          entity_.set_prop(lp.self, "m_flPoseParameter", 1, globals_.tickcount() % 4 > 1 and 0.5 or 1)
        -- deobfuscated and skadooshed by mr pompieru
        end
      else
        if breaker.la.value == "Static" then
          entity_.set_prop(lp.self, "m_flPoseParameter", 1, 6)
        elseif breaker.la.value == "Kangaroo" then
          entity_.set_prop(lp.self, "m_flPoseParameter", math_.random(), 3)
          entity_.set_prop(lp.self, "m_flPoseParameter", math_.random(), 7)
          entity_.set_prop(lp.self, "m_flPoseParameter", math_.random(), 6)
        elseif breaker.la.value == "Haram" and lp.velocity > 5 then
          local animlayer = entity_.get_animlayer(lp.self, 6)
          if animlayer then
            animlayer.weight = 1
          end
        end
      end
      refs.aa.other.legs:override(v9)
    end, run = function(arg1)
      menu.settings.breaker.on:set_callback(function(arg2)
        events.pre_render(arg2.value, arg1.work)
        if not arg2.value then
          refs.aa.other.legs:override()
        end
      end, true)
    end}
    v7.spammer = {latest = nil, work = function(arg1)
      local spammer = v7.spammer
      local phrases = trashtalk.phrases
      local player, player2 = client_.userid_to_entindex(arg1.attacker), client_.userid_to_entindex(arg1.userid)
      if not (player == lp.self and player2 ~= lp.self) then
        return
      end
      if phrases and #phrases > 0 then
        local v10 = #phrases
        local v11 = math_.random(1, v10)
        if v11 == spammer.latest then
          v11 = math_.cycle(v11 + 1, v10)
        end
        client_.exec("say ", phrases[v11])
        spammer.latest = v11
      end
    -- deobfuscated and skadooshed by mr pompieru
    end, run = function(arg1)
      menu.settings.spammer:set_callback(function(arg2)
        events.player_death(arg2.value, arg1.work)
      end, true)
    end}
    for k2, v12 in next_, v7 do
      v12:run()
    end
    do
      v8 = {data = {}, list = {}, generic_weapons = {"knife", "c4", "decoy", "flashbang", "hegrenade", "incgrenade", "molotov", "inferno", "smokegrenade"}, colors = {mismatch = {"\7D59A4D", "\7D59A4D\1", "\7", color.hex("D59A4D")}, hit = {"\7A3D350", "\7A3D350\1", "\6", color.hex("A3D350")}, miss = {"\7f0bf56", "\7f0bf56\1", "\3", color.hex("A67CCF")}, harm = {"\7d35050", "\7d35050\1", "\7", color.hex("d35050")}, brute = {"\7BFBFBF", "\7BFBFBF\1", "\1", color.hex("BFBFBF")}, evaded = {"\7B0C6FF", "\7B0C6FF\1", "\1", color.hex("AB0C6F")}}}
      v8.events = {evade = function(arg1)
        if arg1.damaged or not (extra_features and menu.antiaim.general.ab.on.value) then
          return
        end
        v8.invent("evaded", {{"ab active"}, {"  target: ", {entity_.get_player_name(arg1.attacker)}}})
      end, receive = function(arg1, arg2, arg3)
        local v13, v14 = arg2 == arg3 or arg3 == 0, arg1.health == 0
        local weapon, dmg_health, v15 = arg1.weapon, arg1.dmg_health, enums.hitgroups[arg1.hitgroup or 0] or "generic"
        local v16 = v14 and "Killed by" or "Harmed by"
        arg3 = arg3 ~= 0 and entity_.get_player_name(arg3) or "world"
        local tbl = {v13 and {{"You"}, v14 and " killed " or " harmed "} or {v16, " "}, {v13 and {"yourself"} or {arg3}}, not v13 and v15 ~= "generic" and {" in ", {v15}} or nil, not v14 and {" for ", {dmg_health, " hp"}} or nil}
        v8.invent("harm", tbl)
      end, harm = function(arg1, arg2, arg3)
        if not table_.find(v8.generic_weapons, arg1.weapon) and arg1.weapon ~= "knife" then
          return
        end
        local v17 = arg1.health == 0
        local player_name = entity_.get_player_name(arg2)
        local tbl2 = {{"harmed  ", {player_name}}, {"  dmg: ", {arg1.dmg_health}}, {"  rhp: ", {arg1.health}, v17 and " (dead)" or ""}, {"  wep: ", {arg1.weapon}}}
        v8.invent("hit", tbl2)
      end, damage = function(arg1)
        local player3, v18 = client_.userid_to_entindex(arg1.userid), arg1.attacker ~= 0 and client_.userid_to_entindex(arg1.attacker) or 0
        if player3 == lp.self then
        elseif v18 == lp.self and player3 ~= lp.self then
          v8.events.harm(arg1, player3, v18)
        end
      end, miss = function(arg1)
        local v19 = v8.list[arg1.id] or {}
        local player_name2 = entity_.get_player_name(arg1.target)
        local reason = arg1.reason
        local v20 = enums.hitgroups[arg1.hitgroup] or "?"
        local v21, v22 = {{"missed  ", {player_name2}}, {"  hb: ", {v20}}, {"  due: ", {reason}}, {"  dmg: ", {v19.damage}}, {"  bt: ", {v19.difference}}, {"  hc: ", {math_.round(arg1.hit_chance), "%"}}, v19.sp and {"  sp: ", {"on"}} or nil, v19.teleport and {{"  LC"}} or nil, (v19.interpolated or v19.extrapolated) and {{v19.interpolated and "  IN" or "", v19.extrapolated and "  EX" or ""}} or nil}
        v8.invent("miss", v21, v22)
        v8.list[arg1.id] = nil
      -- deobfuscated and skadooshed by mr pompieru
      end, hit = function(arg1)
        local v23 = v8.list[arg1.id] or {}
        local v24 = not entity_.is_alive(arg1.target)
        local player_name3 = entity_.get_player_name(arg1.target)
        local v25, v26 = enums.hitgroups[arg1.hitgroup or 0] or "?", enums.hitgroups[v23.hitgroup or 0]
        local v27, v28 = arg1.hitgroup ~= v23.hitgroup, (v23.damage or 0) - (arg1.damage or 0) > 10
        local v29, v30 = {{"hit  ", {player_name3}}, {"  hb: ", {v25}}, v27 and {"/", v26} or nil, {"  dmg: ", {arg1.damage}} or nil, v28 and {"/", v23.damage} or nil, {"  bt: ", {v23.difference}}, {"  hc: ", {math_.round(arg1.hit_chance), "%"}}, v23.sp and {"  sp: ", {"on"}} or nil, {"  rhp: ", {entity_.get_prop(arg1.target, "m_iHealth")}, v24 and " (dead)" or ""} or nil}
        v8.invent("hit", v29, v30)
        v8.list[arg1.id] = nil
      end, aim = function(arg1)
        arg1.difference = globals_.tickcount() - arg1.tick
        arg1.sp = plist.get(arg1.target, "Override safe point") == "On" or nil
        v8.list[arg1.id] = arg1
      end}
      v8.invent = function(arg1, arg2, arg3)
        local tbl3 = {console = {}, screen = {}, chat = {}}
        local v31 = v8.colors[arg1]
        local v32 = v31[1]
        for i = 1, table_.maxn(arg2) do
          local v33 = arg2[i]
          if not v33 then
            goto continue
          end
          if type_(v33) == "table" then
            local v34 = arg2[i][1] == true and 1 or arg2[i][1] == false and 2 or 0
            for k3, v35 in ipairs_(v33) do
              local kind = type_(v35)
              if not (kind == "boolean" and k3 == 1) then
                if v34 ~= 2 then
                  if kind == "table" then
                    table_.move(v35, 1, #v35, #tbl3.console + 1, tbl3.console)
                    table_.move(v35, 1, #v35, #tbl3.chat + 1, tbl3.chat)
                  else
                    local v36, v37 = #tbl3.console, #tbl3.chat
                    tbl3.console[v36 + 1], tbl3.console[v36 + 2], tbl3.console[v36 + 3] = "\r", kind == "string" and v35 or tostring_(v35), v32
                    tbl3.chat[v37 + 1], tbl3.chat[v37 + 2], tbl3.chat[v37 + 3] = "\8", kind == "string" and string_.gsub(v35, "\7%x%x%x%x%x%x", "") or tostring_(v35), "\1"
                  end
                end
                if v34 ~= 1 then
                  if kind == "table" then
                    -- deobfuscated and skadooshed by mr pompieru
                    local v38 = #tbl3.screen
                    for i2 = 1, #v35, 3 do
                      tbl3.screen[v38 + i2], tbl3.screen[v38 + i2 + 1], tbl3.screen[v38 + i2 + 2] = "\7E6E6E6\1", v35[i2], "\7E6E6E6\2"
                    end
                  else
                    local v39 = #tbl3.screen
                    tbl3.screen[v39 + 1], tbl3.screen[v39 + 2] = kind == "string" and string_.gsub(v35, "\7%x%x%x%x%x%x", function(arg1)
                      return arg1 .. "\1"
                    end) or tostring_(v35), "\11\2"
                  end
                end
              end
            end
          else
            local v40 = #tbl3.console
            tbl3.console[v40 + 1], tbl3.console[v40 + 2], tbl3.console[v40 + 3] = "\007808080", tostring_(v33), "\r"
            tbl3.screen[#tbl3.screen + 1] = type_(v33) == "string" and string_.gsub(v33, "\7%x%x%x%x%x%x", function(arg1)
              return arg1 .. "\2"
            end) or tostring_(v33)
          end
          ::continue::
        end
        arg3 = type_(arg3) == "table" and table_.filter(arg3) or nil
        if arg3 and #arg3 > 0 then
          tbl3.console[#tbl3.console + 1] = "  \007707070[ "
          for i3 = 1, #arg3 do
            if type_(arg3[i3]) == "table" then
              for k4, v41 in ipairs_(arg3[i3]) do
                local kind2 = type_(v41)
                if kind2 == "table" then
                  tbl3.console[#tbl3.console + 1] = v32
                  table_.move(v41, 1, #v41, #tbl3.console + 1, tbl3.console)
                else
                  local v42 = #tbl3.console
                  tbl3.console[v42 + 1], tbl3.console[v42 + 2] = "\r", kind2 == "string" and v41 or tostring_(v41)
                end
                tbl3.console[#tbl3.console + 1] = "\r"
              end
            else
              local v43 = #tbl3.console
              tbl3.console[v43 + 1], tbl3.console[v43 + 2], tbl3.console[v43 + 3] = "\007707070", tostring_(arg2[i3]), "\r"
            end
            -- deobfuscated and skadooshed by mr pompieru
            if i3 < #arg3 then
              tbl3.console[#tbl3.console + 1] = "\007707070, \r"
            end
          end
          tbl3.console[#tbl3.console + 1] = " \007707070]"
        end
        v8.push(arg1, table_.concat(tbl3.console), table_.concat(tbl3.screen), table_.concat(tbl3.chat))
      end
      v8.push = function(_, arg1, _, arg2)
        if arg1 then
          color_print("  ", arg1)
        end
      end
      v8.clear_stack = function()
        v8.list = {}
      end
      v8.run = function(arg1)
        menu.settings.logs.on:set_callback(function(arg2)
          events.aim_fire(arg2.value, arg1.events.aim)
          events.aim_hit(arg2.value, arg1.events.hit)
          events.aim_miss(arg2.value, arg1.events.miss)
          events.player_hurt(arg2.value, arg1.events.damage)
          events.enemy_shot(arg2.value, arg1.events.evade)
          events.local_spawned(arg2.value, arg1.clear_stack)
          local v44 = ternary(arg2.value, false, nil)
          refs.rage.other.log_misses:override(v44)
          refs.misc.log_damage:override(v44)
        end, true)
        refs.rage.other.log_misses:depend(true, {menu.settings.logs.on, false})
        refs.misc.log_damage:depend(true, {menu.settings.logs.on, false})
      end
      v8:run()
    end
    do
      events.enemy_shot:set(function(arg1)
        if entity_.get_prop(entity_.get_player_resource(), "m_iPing", arg1.attacker) == 0 then
          return
        end
        if arg1.damaged then
          db.stats.hsed = db.stats.hsed + 1
        else
          db.stats.evaded = db.stats.evaded + 1
        -- deobfuscated and skadooshed by mr pompieru
        end
      end)
      events.local_frag:set(function()
        db.stats.killed = db.stats.killed + 1
      end)
      events.database_pre_save:set(function()
        db.stats.playtime = db.stats.playtime + 0.08
      end)
    end
  end
  local tbl4 = {}
  do
    local v45 = table_.new(32, 0)
    local fn = function(arg1, arg2)
      v45[arg1] = arg2 == false and v45[arg1] or {misses = 0, ba = false, sp = false}
    end
    local tbl5 = {higher = function(arg1)
      local x, y, z = entity_.get_origin(arg1)
      return z - lp.origin.z > 85
    end, is_fast = function(arg1)
      return math_.sqrt3(entity_.get_prop(arg1, "m_vecVelocity")) > 300
    end, hp_less = function(arg1, arg2)
      return entity_.get_prop(arg1, "m_iHealth") < arg2
    end, missed_more = function(arg1, arg2)
      return v45[arg1].misses >= arg2
    end}
    tbl4.setup = {work = function()
      for i4 = 1, #players do
        local v46 = players[i4]
        if entity_.is_enemy(v46) then
          fn(v46)
          events.aw_plist_traverse:fire(v46, v45[v46])
        end
      end
    end, on_miss = function(arg1)
      local target = arg1.target
      fn(target)
      v45[target].misses = v45[target].misses + 1
    end, on_kill = function(arg1)
      local player4, player5 = client_.userid_to_entindex(arg1.attacker), client_.userid_to_entindex(arg1.userid)
      if player4 ~= lp.self then
        return
      -- deobfuscated and skadooshed by mr pompieru
      end
      fn(player5, true)
    end, reset = function()
      table_.clear(v45)
      for i5 = 1, 64 do
        plist.set(i5, "Override prefer body aim", "-")
        plist.set(i5, "Override safe point", "-")
      end
    end, run = function(arg1)
      events.run_command:set(arg1.work)
      events.aim_miss:set(arg1.on_miss)
      events.player_death:set(arg1.on_kill)
      events.round_start:set(arg1.reset)
      events.local_disconnect:set(arg1.reset)
    end}
    tbl4.prefer = {work = function(arg1, arg2)
      local ba_on, sp_on = menu.settings.ba_on, menu.settings.sp_on
      do
        local v47 = false
        local v48 = lp.weapon_t and (lp.weapon_t.name == "AWP" and 0.75 or lp.weapon_t.name == "SSG 08" and 1.15) or 1
        if #ba_on.on.value > 0 then
          if ba_on.on:get("Higher than you") and tbl5.higher(arg1) or ba_on.on:get("Lethal") and entity_.is_lethal(arg1, v48) or ba_on.on:get("After X misses") and tbl5.missed_more(arg1, ba_on.misses.value) or ba_on.on:get("HP lower than X") and tbl5.hp_less(arg1, ba_on.hp.value) or ba_on.on:get("High velocity") and tbl5.is_fast(arg1) then
            v47 = true
          end
        end
        arg2.ba = v47
        plist.set(arg1, "Override prefer body aim", v47 and "Force" or "-")
      end
      do
        local v49 = false
        if #sp_on.on.value > 0 then
          if sp_on.on:get("Higher than you") and tbl5.higher(arg1) or sp_on.on:get("Lethal") and entity_.is_lethal(arg1, 1) or sp_on.on:get("After X misses") and tbl5.missed_more(arg1, sp_on.misses.value) or sp_on.on:get("HP lower than X") and tbl5.hp_less(arg1, sp_on.hp.value) or sp_on.on:get("High velocity") and tbl5.is_fast(arg1) then
            v49 = true
          end
        end
        arg2.sp = v49
        plist.set(arg1, "Override safe point", v49 and "On" or "-")
      end
    end, esp = function()
      local ba_on2, sp_on2 = menu.settings.ba_on, menu.settings.sp_on
      if not (#ba_on2.on.value > 0 or #sp_on2.on.value > 0) or not menu.settings.flag.value then
        return
      -- deobfuscated and skadooshed by mr pompieru
      end
      local rgb3 = color.rgb(menu.settings.flag.color:get())
      for i6 = 1, globals_.maxplayers() do
        local v50 = v45[i6]
        if v50 and entity_.is_enemy(i6) then
          local x1, y1, x2, y2, alpha = entity_.get_bounding_box(i6)
          if alpha > 0 then
            local v51 = v50.ba and v50.sp and "BA+SP" or v50.ba and "BA" or v50.sp and "SP" or ""
            render_.push_alpha(alpha)
            render_.text((x1 + x2) * 0.5, y1 - 20, rgb3, "cb", 0, v51)
            render_.pop_alpha()
          end
        end
      end
    end, run = function(arg1)
      local ba_on3, sp_on3 = menu.settings.ba_on, menu.settings.sp_on
      local fn2 = function()
        local v52 = extra_features and (#ba_on3.on.value > 0 or #sp_on3.on.value > 0)
        events.aw_plist_traverse(v52, arg1.work)
        events.paint(v52, arg1.esp)
      end
      local fn3 = function()
        return #ba_on3.on.value > 0 or #sp_on3.on.value > 0
      end
      menu.settings.flag:depend({ba_on3.on, fn3}, {sp_on3.on, fn3})
      ba_on3.on:set_callback(fn2)
      sp_on3.on:set_callback(fn2)
      fn2()
    end}
    tbl4.hsfix = {ovr = false, work = function(_, arg1)
      local hsfix = tbl4.hsfix
      if lp.exploit.active == enums.exploit.OS then
        refs.aa.fakelag.enable:override(false)
        refs.aa.fakelag.enable:set_enabled(false)
        hsfix.ovr = true
      else
        if hsfix.ovr then
          refs.aa.fakelag.enable:override()
          refs.aa.fakelag.enable:set_enabled(true)
          hsfix.ovr = false
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
    end, run = function(arg1)
      menu.settings.hsfix:set_callback(function(arg2)
        events.setup_command(arg2.value, arg1.work)
        if arg1.ovr and not arg2.value then
          refs.aa.fakelag.enable:override()
          refs.aa.fakelag.enable:set_enabled(true)
        end
      end, true)
    end}
    tbl4.peek = {able = false, state = enums.aipeek.STANDBY, timestamp = 0, target = nil, ensure_safety = {}, hitbox_list = {Head = {1, {0}}, Chest = {2, {4, 5, 6}}, Stomach = {3, {2, 3}}, Arms = {4, {13, 14, 16, 18}}, Legs = {6, {7, 8, 9, 10}}}, check = function(arg1)
      if not ui_.is_active(refs.rage.other.peek) then
        return
      end
      if arg1.in_forward == 1 or arg1.in_back == 1 or arg1.in_moveleft == 1 or arg1.in_moveright == 1 or arg1.in_duck == 1 or lp.jumping then
        return
      end
      if not lp.weapon_t or lp.weapon_t.weapon_type_int == 0 or lp.weapon_t.weapon_type_int == 9 then
        return
      end
      if not lp.can_shoot or lp.exploit.active ~= enums.exploit.DT then
        return
      end
      return true
    end, min_damage = function(arg1)
      local v53 = ui_.is_active(refs.rage.aimbot.damage_ovr[1]) and refs.rage.aimbot.damage_ovr[2].value or refs.rage.aimbot.damage.value
      local health = entity_.get_prop(arg1, "m_iHealth")
      if v53 > 100 then
        return health + (v53 - 100)
      end
      return math_.min(health, math_.max(1, v53))
    end, peekable_distance = function()
      local v54 = entity_.get_prop(lp.self, "m_bIsScoped") == 1 and lp.weapon_t.max_player_speed_alt or lp.weapon_t.max_player_speed
      return v54 * 0.5, 0.25
    end, find_peekable = function(arg1)
      local tbl6 = {}
      local vec = vector(client_.eye_position())
      local vec2 = vector(client_.camera_angles())
      local vec3 = vector(entity_.get_origin(arg1))
      local v55 = lp.origin:to(vec3)
      local v56, v57 = tbl4.peek.peekable_distance()
      if not v56 then
        return tbl6
      -- deobfuscated and skadooshed by mr pompieru
      end
      for i7 = -90, 90, 180 do
        local v58 = vec2.y + i7
        local vec4 = vector(math_.extend_vec(v56, v58, vec:unpack()))
        local trace_line = client_.trace_line(lp.self, vec.x, vec.y, vec.z, vec4.x, vec4.y, vec4.z)
        if trace_line == 1 then
          local v59 = math_.acos(v55:dot(vec4)) * math_.radindeg
          tbl6[#tbl6 + 1] = {vec4, vec2.y + i7, v56, v59}
        end
      end
      table_.sort(tbl6, function(arg1, arg2)
        return math_.abs(90 - arg1[4]) < math_.abs(90 - arg2[4])
      end)
      return tbl6
    end, select = function()
      local vec5 = vector(client_.eye_position())
      local vec6 = vector(client_.camera_angles())
      local v60, v61 = math_.huge
      for i8 = 1, #players do
        local v62 = players[i8]
        if entity_.is_enemy(v62) and entity_.get_prop(v62, "m_bGunGameImmunity") == 0 then
          local vec7 = vector(entity_.hitbox_position(v62, 2))
          if not (vec7.x == 0 and vec7.y == 0 and vec7.z == 0) then
            local v63 = math_.dist_to_ray(vec7, vec5, vec6)
            if v60 > v63 then
              v60, v61 = v63, v62
            end
          end
        end
      end
      return v61
    end, aim = function(arg1, arg2)
      local hitbox_list = tbl4.peek.hitbox_list
      local tbl7 = {"Stomach", "Arms", "Legs", "Head", "Chest"}
      local tbl8 = {}
      for i9 = 1, #tbl7 do
        local v64 = tbl7[i9]
        repeat
          if not refs.rage.aimbot.hitboxes:get(v64) then
            break
          end
          local v65, v66 = unpack_(hitbox_list[v64])
          -- deobfuscated and skadooshed by mr pompieru
          if arg2 > client_.scale_damage(arg1, v65, lp.weapon_t.damage) then
            break
          end
          for i10 = 1, #v66 do
            tbl8[#tbl8 + 1] = v66[i10]
          end
        until true
      end
      return tbl8
    end, work = function(arg1)
      local peek = tbl4.peek
      local aipeek = enums.aipeek
      if not peek.check(arg1) then
        peek.able, peek.state = false, aipeek.STANDBY
        return
      end
      refs.rage.other.peek_mode:override({"Retreat on shot"})
      local timestamp = client_.timestamp()
      if peek.state == aipeek.COOLDOWN then
        if peek.timestamp > timestamp then
          peek.able = false
          return
        else
          peek.state = aipeek.STANDBY
        end
      end
      if peek.state == aipeek.MOVING or peek.state == aipeek.MOVE_BACK then
        if not peek.direction or not peek.distance then
          return
        end
        if peek.state == aipeek.MOVING and not (peek.target and entity_.is_alive(peek.target)) then
          peek.state = aipeek.STANDBY
          return
        end
        local v67 = lp.origin:dist(peek.original_position)
        local v68 = peek.distance * 1.1
        if v67 > v68 then
          arg1.discharge_pending = true
          peek.state = aipeek.MOVE_BACK
        elseif peek.state == aipeek.MOVE_BACK and v67 < 5 then
          peek.state = aipeek.COOLDOWN
          peek.timestamp = timestamp + menu.settings.peek.perf.value * 100 / 2
        -- deobfuscated and skadooshed by mr pompieru
        end
        arg1.move_yaw = peek.direction
        local v69, v70, v71 = 450, 1, 0
        if peek.state == aipeek.MOVE_BACK then
          v69, v70, v71 = 0, 0, 0
        end
        if peek.state == aipeek.MOVE_BACK then
          refs.rage.other.peek_mode:override({"Retreat on shot", "Retreat on key release"})
        end
        arg1.forwardmove, arg1.in_forward, arg1.in_back = v69, v70, v71
        arg1.sidemove, arg1.in_left, arg1.in_right, arg1.in_moveleft, arg1.in_moveright, arg1.in_jump = 0, 0, 0, 0, 0, 0
        return
      end
      local v72 = peek.select()
      if not v72 then
        peek.able = false
        return
      end
      peek.able = true
      local min_damage = peek.min_damage(v72)
      local aim = peek.aim(v72, min_damage)
      local find_peekable = peek.find_peekable(v72)
      local v73, v74, v75
      local v76 = false
      for i11 = 1, #find_peekable do
        local v77, v78, v79 = unpack_(find_peekable[i11])
        for i12 = 1, #aim do
          local v80 = aim[i12]
          repeat
            local vec8 = vector(entity_.hitbox_position(v72, v80))
            if vec8:length() <= 0 then
              break
            end
            local hit_ent, damage = client_.trace_bullet(lp.self, v77.x, v77.y, v77.z, vec8.x, vec8.y, vec8.z)
            if hit_ent and not entity_.is_enemy(hit_ent) then
              break
            end
            if damage >= min_damage then
              v73, v74, v75 = damage, v78, v79
              v76 = true
            end
          until true
          -- deobfuscated and skadooshed by mr pompieru
          if v76 then
            break
          end
        end
        if v76 then
          break
        end
      end
      if not v74 or not v75 or not v73 then
        peek.ensure_safety[v72] = 0
      end
      peek.ensure_safety[v72] = (peek.ensure_safety[v72] or -1) + 1
      if peek.ensure_safety[v72] < menu.settings.peek.ticks.value then
        return
      end
      peek.state = aipeek.MOVING
      peek.direction = v74
      peek.original_position = lp.origin
      peek.target = v72
      peek.distance = v75
    end, run = function(arg1)
      menu.settings.peek.on:set_callback(function(arg2)
        events.setup_command(arg2.value and extra_features, arg1.work)
      end, true)
    end}
    for k5, v81 in pairs_(tbl4) do
      if v81.run then
        v81:run()
      end
    end
  end
end)();
(function()
  local new = widget_.new("crosshair", screen_center.x - 24, screen_center.y, 48, 16)
  new.complex = {hitp = {0}, color = color.rgb(255, 255, 255), c1 = color.rgb(), c2 = color.rgb(), lcp = {0}}
  new.data, new.items = {scope = {side = 0, target = 0, reserved = false}}, {}
  new.flags = {ind = ""}
  new.names = {dt = {}}
  new.stylize = function(arg1)
    if new.flags.ind == "-" then
      return string_.upper(arg1)
    else
      -- deobfuscated and skadooshed by mr pompieru
      return arg1
    end
  end
  new.items = {{0, function(arg1, arg2, arg3)
    if not arg1.ready then
      arg1:setup()
      arg1.ready = true
    end
    local value = menu.settings.crosshair.style.value
    local v7 = game_mode and color.rgb(255, 0, 0) or new.data.c1
    local v8 = value == "Pixel" and arg1.stars2 or arg1.stars
    if arg1[1] > 0 then
      local curtime = globals_.curtime() or 0
      for i = 1, #v8 do
        local v9 = v8[i]
        v9[5] = (math_.sin(curtime * v9[6]) * 0.5 + 0.5) * 0.7 + 0.3
        render_.text(arg2 + v9[2], arg3 + v9[3], v7:alphen(v9[5], true), new.flags.ind, nil, v9[1])
      end
    end
    return v7.a > 0, value == "Pixel" and 52 or 60, 14
  end, x = 0, stars = {{"✦", 0, 12, {0}, 0, 0}, {"⋆", 4, 3, {0}, 0, 0}, {"★", 9, 8, {0}, 0, 0}, {"✨", 18, 6, {0}, 0, 0}, {"⋆", 27, 4, {0}, 0, 0}, {"★", 32, 7, {0}, 0, 0}, {"⋆", 40, 5, {0}, 0, 0}, {"✨", 46, 10, {0}, 0, 0}}, stars2 = {{"⋆", 4, 3, {0}, 0, 0}, {"★", 9, 8, {0}, 0, 0}, {"✨", 18, 6, {0}, 0, 0}, {"⋆", 27, 4, {0}, 0, 0}, {"⋆", 32, 5, {0}, 0, 0}, {"✨", 38, 8, {0}, 0, 0}}, setup = function(arg1)
    for i2 = 1, #arg1.stars do
      arg1.stars[i2][6] = client_.random_float(1, 1.5)
    end
    for i3 = 1, #arg1.stars2 do
      arg1.stars2[i3][6] = client_.random_float(1, 1.5)
    end
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local title = info.title
    if arg1[1] > 0 then
      local alpha = render_.get_alpha()
      if alpha ~= 1 and alpha ~= 0 then
        title = string_.alphen(title, alpha)
      end
      render_.text(arg2, arg3, colors.text, "b", nil, title)
    end
    return menu.settings.crosshair.style.value == "Stars", render_.measure_text("b", title), 12
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local upper = string_.upper(info.title)
    if arg1[1] > 0 then
      local alpha2 = render_.get_alpha()
      if alpha2 ~= 1 and alpha2 ~= 0 then
        upper = string_.alphen(upper, alpha2)
      -- deobfuscated and skadooshed by mr pompieru
      end
      render_.text(arg2, arg3, colors.text, "-", nil, upper)
    end
    return menu.settings.crosshair.style.value == "Pixel", render_.measure_text("-", upper), 10
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local stylize = new.stylize(enums.kstates[antiaim.data.stateb])
    if arg1[1] > 0 then
      if menu.settings.crosshair.style.value == "Pixel" then
        render_.text(arg2, arg3, colors.text:alphen(128), new.flags.ind, nil, stylize)
      else
        render_.text(arg2, arg3, colors.text, new.flags.ind, nil, stylize)
      end
    end
    return menu.settings.crosshair.style.value ~= "Complex", render_.measure_text(new.flags.ind, stylize)
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local is_active = ui_.is_active(refs.rage.aimbot.double_tap[1])
    local stylize2 = new.stylize("dt")
    if arg1[1] > 0 then
      local duck = refs.rage.other.duck:get()
      render_.text(arg2, arg3, duck and color.rgb(255, 0, 0) or colors.text, new.flags.ind, nil, stylize2)
    end
    return menu.settings.crosshair.style.value ~= "Complex" and is_active, render_.measure_text(new.flags.ind, stylize2)
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local v10 = not menu.settings.damage.value and (refs.rage.aimbot.damage_ovr[1].value and refs.rage.aimbot.damage_ovr[1].hotkey:get())
    local stylize3 = new.stylize("dmg")
    if arg1[1] > 0 then
      render_.text(arg2, arg3, colors.text, new.flags.ind, nil, stylize3)
    end
    return v10, render_.measure_text(new.flags.ind, stylize3)
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local v11 = refs.aa.other.onshot.value and refs.aa.other.onshot:get_hotkey()
    local stylize4 = new.stylize("osaa")
    if arg1[1] > 0 then
      local hotkey = refs.rage.aimbot.double_tap[1].value and refs.rage.aimbot.double_tap[1]:get_hotkey()
      local condition = anima_.condition(arg1.a1, not hotkey, 8)
      render_.text(arg2, arg3, colors.text:alphen(math_.lerp(96, 255, condition)), new.flags.ind, nil, stylize4)
    end
    return v11, render_.measure_text(new.flags.ind, stylize4)
  end, a1 = {0}}, {0, x = 0, function(arg1, arg2, arg3)
    local force_baim = refs.rage.aimbot.force_baim:get()
    local stylize5 = new.stylize("baim")
    -- deobfuscated and skadooshed by mr pompieru
    if arg1[1] > 0 then
      render_.text(arg2, arg3, colors.text, new.flags.ind, nil, stylize5)
    end
    return force_baim, render_.measure_text(new.flags.ind, stylize5)
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local force_sp = refs.rage.aimbot.force_sp:get()
    local stylize6 = new.stylize("safe")
    if arg1[1] > 0 then
      render_.text(arg2, arg3, colors.text, new.flags.ind, nil, stylize6)
    end
    return force_sp, render_.measure_text(new.flags.ind, stylize6)
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local v12 = refs.aa.angles.freestand.value and refs.aa.angles.freestand:get_hotkey()
    local stylize7 = new.stylize("fs")
    if arg1[1] > 0 then
      render_.text(arg2, arg3, colors.text, new.flags.ind, nil, stylize7)
    end
    return v12, render_.measure_text(new.flags.ind, stylize7)
  end}, {0, x = 0, function(arg1, arg2, arg3)
    local stylize8 = new.stylize("roll")
    if arg1[1] > 0 then
      render_.text(arg2, arg3, colors.text, new.flags.ind, nil, stylize8)
    end
    return antiaim.data.roll_mode, render_.measure_text(new.flags.ind, stylize8)
  end}}
  new.enum_ox = 0
  new.enumerate = function(arg1)
    local x, v13 = screen_center.x, screen_center.y + menu.settings.crosshair.off.value
    local v14 = anima_.condition("crosshair::yposition", arg1.y > screen_center.y, 3) * 2 - 1
    local side = new.data.scope.side
    local v15 = side * 0.5 + 0.5
    new.enum_ox = 0
    for k2, v16 in ipairs_(arg1.items) do
      v16[0] = v16[0] or {0}
      render_.push_alpha(v16[1])
      local v17, v18, v19 = v16[2](v16, x + v16.x, v13)
      render_.pop_alpha()
      v16[1] = anima_.condition(v16[0], v17, -8)
      v16.x = v18 * -v15 - side * (16 + new.enum_ox)
      v13 = v13 + v19 * v16[1] * v14
    end
    return math_.abs(v13 - arg1.y)
  -- deobfuscated and skadooshed by mr pompieru
  end
  new.update = function(arg1)
    arg1.x, arg1.y = screen_center.x - 24, screen_center.y + 32
    if lp.valid and entity_.get_prop(lp.self, "m_bIsScoped") == 1 then
      arg1.data.scope.target, arg1.data.scope.reserved = -1, true
    else
      arg1.data.scope.target, arg1.data.scope.reserved = 0, false
    end
    arg1.data.scope.side = anima_.lerp(new.data.scope.side, new.data.scope.target, 12, 0.01)
    if lp.in_score then
      return 0
    end
    return anima_.condition(new.progress, menu.settings.crosshair.on.value and lp.valid)
  end
  new.paint = function(arg1, _, _, _, arg2)
    local value2 = menu.settings.crosshair.style.value
    new.flags.ind = value2 == "Pixel" and "-" or ""
    local rgb3, rgb4 = color.rgb(menu.settings.crosshair.acc:get()), color.rgb(menu.settings.crosshair.sec:get())
    arg1.data.c1, arg1.data.c2 = rgb3, rgb4
    if value2 == "Complex" then
      local condition2 = anima_.condition(arg1.complex.hitp, lp.vulnerable, -6)
      arg1.complex.color = rgb3:lerp(rgb4, condition2)
    end
    new:enumerate()
  end
  local tbl = {}
  tbl.damage = widget_.new("damage", screen_center.x + 4, screen_center.y + 4, 6, 4)
  tbl.damage.dmg = refs.rage.aimbot.damage.value
  tbl.damage.ovr_alpha = 0
  tbl.damage.ovr_alpha_p = {0}
  tbl.damage.update = function(arg1)
    if not menu.settings.damage.value then
      return anima_.condition(arg1.progress, false, -4)
    end
    local hotkey2 = (refs.rage.aimbot.damage_ovr[1].value and refs.rage.aimbot.damage_ovr[1]:get_hotkey())
    local v20 = hotkey2 and refs.rage.aimbot.damage_ovr[2].value or refs.rage.aimbot.damage.value
    arg1.dmg = v20
    local weapon_t = lp.weapon_t
    local v21 = weapon_t and weapon_t.weapon_type_int ~= 9 and weapon_t.weapon_type_int ~= 0
    return lp.valid and (hotkey2 and v21 or pui.menu_open) and not lp.in_score and lp.in_game and 1 or 0
  end
  tbl.damage.paint = function(arg1, arg2, arg3, _, arg4)
    -- deobfuscated and skadooshed by mr pompieru
    local v22 = math_.round(arg1.dmg)
    v22 = v22 == 0 and "A" or v22 > 100 and "+" .. v22 - 100 or tostring_(v22)
    arg1.w, arg1.h = render_.measure_text("", v22)
    arg1.h, arg1.w = arg1.h - 3, arg1.w + 1
    render_.text(arg2, arg3 - 18, colors.text, "", nil, v22)
  end
  tbl.arrows = widget_.new("arrows", screen_center.x, screen_center.y, 10, 10)
  tbl.arrows.leftp, tbl.arrows.rightp = {0}, {0}
  tbl.arrows.update = function(arg1)
    arg1.x, arg1.y = screen_center.x, screen_center.y
    local v23 = menu.settings.arrows.on.value and lp.in_game and lp.valid
    if menu.settings.arrows.style.value ~= "Teamskeet" then
      v23 = v23 and (antiaim.data.manual_yaw ~= nil or tbl.arrows.peeking_side ~= 0)
    end
    return anima_.condition(arg1.progress, v23, 8)
  end
  tbl.arrows.paint = function(_, arg1, arg2, _, arg3)
    local value3, value4 = menu.settings.arrows.style.value, menu.settings.arrows.off.value
    local rgb5, rgb6 = color.rgb(menu.settings.arrows.acc:get()), color.rgb(menu.settings.arrows.sec:get())
    local peeking_side = tbl.arrows.peeking_side
    local condition3 = anima_.condition(tbl.arrows.leftp, antiaim.data.manual_yaw == -90 or peeking_side < 0, 8)
    local condition4 = anima_.condition(tbl.arrows.rightp, antiaim.data.manual_yaw == 90 or peeking_side > 0, 8)
    if value3 == "Invictus" then
      local v24, v25 = rgb6:lerp(rgb5, condition3), rgb6:lerp(rgb5, condition4)
      render_.text(arg1 - value4, arg2 - 16, v24, "+r", nil, peeking_side == -2 and "<<" or "<")
      render_.text(arg1 + value4, arg2 - 16, v25, "+", nil, peeking_side == 2 and ">>" or ">")
    elseif value3 == "Ambani" then
      local v26, v27 = rgb6:lerp(rgb5, condition3), rgb6:lerp(rgb5, condition4)
      render_.text(arg1 - value4, arg2 - 7, v26, "r", nil, peeking_side == -2 and "❮❮" or "❮")
      render_.text(arg1 + value4, arg2 - 7, v27, "", nil, peeking_side == 2 and "❯❯" or "❯")
    elseif value3 == "Modern" then
      local v28, v29 = rgb6:lerp(rgb5, condition3), rgb6:lerp(rgb5, condition4)
      render_.text(arg1 - value4, arg2 - 17, v28, "+r", nil, peeking_side == -2 and "⮜" or "⮜")
      render_.text(arg1 + value4, arg2 - 17, v29, "+", nil, peeking_side == 2 and "⮞" or "⮞")
    elseif value3 == "Teamskeet" then
      local rgb7 = color.rgb(35, 35, 35, 150)
      local v30, v31 = rgb7:lerp(rgb5, condition3), rgb7:lerp(rgb5, condition4)
      local v32, v33 = arg1 - value4 - 12, arg1 + value4 + 13
      render_.triangle(v32 - 13, arg2, v32, arg2 - 9, v32, arg2 + 9, v30)
      render_.triangle(v33 + 13, arg2, v33, arg2 - 9, v33, arg2 + 9, v31)
      render_.rectangle(v32 + 2, arg2 - 9, 2, 18, antiaim.ctx.des and antiaim.ctx.des < 0 and rgb6 or rgb7)
      render_.rectangle(v33 - 4, arg2 - 9, 2, 18, antiaim.ctx.des and antiaim.ctx.des > 0 and rgb6 or rgb7)
    -- deobfuscated and skadooshed by mr pompieru
    end
  end
  tbl.arrows.extend_vector = function(arg1, arg2, arg3)
    if arg3 == nil or arg1 == nil or arg2 == nil then
      return
    end
    local v34 = arg3 * math_.deginrad
    return {arg1[1] + math_.cos(v34) * arg2, arg1[2] + math_.sin(v34) * arg2, arg1[3]}
  end
  tbl.arrows.peeking_side = 0
  tbl.arrows.peeking_whom = function(arg1)
    tbl.arrows.peeking_side = 0
    local value5 = menu.settings.arrows.style.value
    if not lp.valid or (value5 == "Teamskeet" or value5 == "Modern") or not menu.settings.arrows.dyn.value then
      return
    end
    local self2 = lp.self
    local threat = lp.threat
    if not self2 or entity_.is_dormant(threat) then
      return
    end
    local pitch, yaw = client_.camera_angles(self2)
    local tbl2 = {lp.origin:unpack()}
    local extend_vector = tbl.arrows.extend_vector(tbl2, 50, yaw + 110)
    local extend_vector2 = tbl.arrows.extend_vector(tbl2, 30, yaw + 60)
    local extend_vector3 = tbl.arrows.extend_vector(tbl2, 50, yaw - 110)
    local extend_vector4 = tbl.arrows.extend_vector(tbl2, 30, yaw - 60)
    local eye_angles_x, eye_angles_y = entity_.get_prop(threat, "m_angEyeAngles")
    local tbl3 = {entity_.get_origin(threat)}
    local extend_vector5 = tbl.arrows.extend_vector(tbl3, 40, eye_angles_y - 115)
    local extend_vector6 = tbl.arrows.extend_vector(tbl3, 20, eye_angles_y - 35)
    local extend_vector7 = tbl.arrows.extend_vector(tbl3, 40, eye_angles_y + 115)
    local extend_vector8 = tbl.arrows.extend_vector(tbl3, 20, eye_angles_y + 35)
    if not extend_vector7 or not extend_vector5 or not extend_vector8 or not extend_vector6 or not extend_vector or not extend_vector3 or not extend_vector2 or not extend_vector4 then
      return
    end
    local hit_ent, damage = client_.trace_bullet(threat, extend_vector7[1], extend_vector7[2], extend_vector7[3] + 70, extend_vector[1], extend_vector[2], extend_vector[3], true)
    local hit_ent2, damage2 = client_.trace_bullet(threat, extend_vector5[1], extend_vector5[2], extend_vector5[3] + 70, extend_vector3[1], extend_vector3[2], extend_vector3[3], true)
    local hit_ent3, damage3 = client_.trace_bullet(threat, extend_vector8[1], extend_vector8[2], extend_vector8[3] + 30, extend_vector2[1], extend_vector2[2], extend_vector2[3], true)
    local hit_ent4, damage4 = client_.trace_bullet(threat, extend_vector6[1], extend_vector6[2], extend_vector6[3] + 30, extend_vector4[1], extend_vector4[2], extend_vector4[3], true)
    local v35
    if damage2 > 0 and damage > 0 then
      v35 = 0
    elseif damage4 > 0 and damage3 > 0 then
      v35 = 0
    elseif damage4 > 0 then
      v35 = 2
    elseif damage3 > 0 then
      v35 = -2
    elseif damage > 0 then
      v35 = -1
    elseif damage2 > 0 then
      v35 = 1
    else
      v35 = 0
    -- deobfuscated and skadooshed by mr pompieru
    end
    tbl.arrows.peeking_side = v35
  end
  menu.settings.arrows.on:set_callback(function(arg1)
    events.run_command(arg1.value, tbl.arrows.peeking_whom)
  end, true)
  tbl.logs = widget_.new("logs", 8, 8, 250, 120)
  tbl.logs.update = function(arg1)
    return anima_.condition(arg1.progress, not (menu.settings.branded.value or menu.settings.crosshair.on.value))
  end
  tbl.logs.part = function() end
  tbl.logs.paint = function(_, arg1, arg2, _, arg3)
    local v36
    local alpha3 = render_.get_alpha()
    for i4 = 1, #logger.list do
      local v37 = logger.list[i4]
      local v38 = 16 * (i4 - 1)
      local v39 = string_.gsub(v37.text, "[\1\2]", {["\1"] = string_.format("%02x", math_.max(0, math_.min(255, math_.floor(alpha3 * 255 + 0.5)))), ["\2"] = string_.format("%02x", math_.max(0, math_.min(255, math_.floor(alpha3 * 128 + 0.5))))})
      render_.text(arg1, arg2 + v38, colors.text, "", 0, v39)
    end
    if v36 then
      table_.remove(logger.list, v36)
    end
  end
  tbl.static = widget_.new("static", 8, screen_center.y, 80, 32)
  tbl.static.update = function(arg1)
    return anima_.condition(arg1.progress, not (menu.settings.branded.value or menu.settings.crosshair.on.value))
  end
  tbl.static.paint = function(_, _, _, _, arg1)
    render_.text(screen_center.x, screen_h - 24, colors.text, "cb", 0, "angelwings")
  -- deobfuscated and skadooshed by mr pompieru
  end
  tbl.branded = widget_.new("branded", 8, screen_center.y, 80, 32)
  tbl.branded.update = function(arg1)
    arg1.y = screen_center.y
    return anima_.condition(arg1.progress, menu.settings.branded.value and lp.in_game and lp.valid)
  end
  tbl.branded.paint = function(_, arg1, arg2, _, arg3)
    local r, g, b = menu.settings.branded.color:get()
    local v40 = math_.max(0, math_.min(255, math_.floor(render_.get_alpha() * 255 + 0.5)))
    local v41 = not game_mode and {string_.format("ANGELWINGS\7%02x%02x%02x%02x.PINK", r, g, b, v40), string_.format("USER - %s [\7%02x%02x%02x%02x%s\7E6E6E6%02x]", string_.upper(info.user), r, g, b, v40, string_.upper(info.build), v40)} or {string_.format("U7PA \7FF0000%02xHA4AJIACb", v40), string_.format("}|{EPTBA - \7FF0000%02x%s", v40, string_.upper(info.user))}
    render_.texture(game_mode and textures.tulen or textures.eva_small, arg1, arg2, 35, 35, colors.white)
    local v42, v43 = 30, 20
    render_.text(arg1 + v42, arg2 + v43, colors.text, "-", nil, v41[1])
    render_.text(arg1 + v42, arg2 + v43 + 7, colors.text, "-", nil, v41[2])
  end
  tbl.corner = widget_.new("corner", screen_w - 108, 0, 108, 40)
  tbl.corner.get_avatar = function()
    if not info.xuid or tbl.corner.avatar then
      return
    end
    if not images or type_(images.get_steam_avatar) ~= "function" then return end
    local ok_avatar, steam_avatar = pcall_(images.get_steam_avatar, info.xuid, tbl.corner.h)
    if not ok_avatar or type_(steam_avatar) ~= "table" then
      return
    end
    tbl.corner.avatar = render_.load_rgba(steam_avatar.contents, steam_avatar.width, steam_avatar.height)
    return true
  end
  tbl.corner.update = function(arg1)
    if tbl.corner.avatar == nil and arg1.get_avatar() then
      arg1.x, arg1.w = screen_w - 148, 148
    end
    return anima_.condition(arg1.progress, menu.settings.corner.value and lp.in_game and lp.valid)
  end
  tbl.corner.paint = function(arg1, arg2, arg3, arg4, arg5)
    local r2, g2, b2 = menu.settings.corner.color:get()
    if game_mode then
      r2, g2, b2 = 255, 0, 0
    end
    local v44 = math_.max(0, math_.min(255, math_.floor(render_.get_alpha() * 255 + 0.5)))
    local rgb8 = color.rgb(r2, g2, b2)
    local v45, v46, v47 = 3, 12, 34
    -- deobfuscated and skadooshed by mr pompieru
    local v48 = not game_mode and {string_.format("angelwings\7%02x%02x%02x%02x.pink", 255, 255, 255, v44), string_.format("build: \7%02x%02x%02x%02x%s", r2, g2, b2, v44, info.build), string_.format("user: \7%02x%02x%02x%02x%s", r2, g2, b2, v44, info.user)} or {string_.format("Новосибирская\7%02x%02x%02x%02x Игра", 255, 255, 255, v44), string_.format("ведущий: \7%02x%02x%02x%02x%s", r2, g2, b2, v44, "тюленчик бро"), string_.format("жертва: \7%02x%02x%02x%02x%s", r2, g2, b2, v44, info.user)}
    local measure_text = render_.measure_text("b", v48[1])
    local measure_text2 = render_.measure_text("", v48[2])
    local measure_text3 = render_.measure_text("", v48[3])
    local v49 = math_.max(measure_text, measure_text2, measure_text3) - (138 - v46 - v47)
    arg2, arg4 = arg2 - v49, arg4 + v49
    render_.gradient(arg2, arg3, arg4, arg5, rgb8:alphen(0), rgb8:alphen(220), true)
    render_.texture(arg1.avatar, screen_w - (v47 + v45), arg3 + v45, v47, v47, game_mode and rgb8 or colors.white)
    render_.text(arg2 + v46, 2, rgb8, "b", nil, v48[1])
    render_.text(arg2 + v46, 14, colors.white, "", nil, v48[2])
    render_.text(arg2 + v46, 25, colors.white, "", nil, v48[3])
  end
  do
    local fn = function()
      if menu.settings.damage.value or tbl.damage.alpha > 0 then
        tbl.damage()
      end
      if menu.settings.arrows.on.value or tbl.arrows.alpha > 0 then
        tbl.arrows()
      end
      if menu.settings.branded.value or tbl.branded.alpha > 0 then
        tbl.branded()
      end
      if menu.settings.corner.value or tbl.corner.alpha > 0 then
        tbl.corner()
      end
      if menu.settings.crosshair.on.value or new.alpha > 0 then
        new()
      end
      if not (menu.settings.branded.value or menu.settings.crosshair.on.value) or tbl.static.alpha > 0 then
        tbl.static()
      end
    end
    events.paint_ui:set(fn)
  end
  do
    local tbl4 = {}
    for k3 in string_.gmatch(SCRIPT_NAME, ".[\128-\191]*") do
      tbl4[#tbl4 + 1] = {w = k3, n = 0, d = false, p = {0}}
    end
    events.the_game_started:set(function()
      tbl4 = {}
      -- deobfuscated and skadooshed by mr pompieru
      for k4 in string_.gmatch("Новосибирская Игра", ".[\128-\191]*") do
        tbl4[#tbl4 + 1] = {w = k4, n = 0, d = false, p = {0}}
      end
    end)
    local fn2 = function(arg1, arg2)
      local tbl5 = {}
      local v50 = arg2 and color.rgb(unpack_(arg2)) or color.rgb(55, 55, 55, 255)
      local v51 = globals_.realtime() / 2 % 1.2 * 2 - 1.2
      for i5 = 1, #tbl4 do
        local v52 = tbl4[i5]
        local v53 = i5 / #tbl4
        local v54 = arg1 and color.rgb(unpack_(arg1)) or color.rgb(unpack_(refs.misc.settings.accent.value))
        local v55 = (v53 - v51)
        if v55 >= 0 and v55 <= 1.4 then
          if v55 > 0.7 then
            v55 = 1.4 - v55
          end
          v54.r = v54.r + (v50.r - v54.r) * v55 / 0.8
          v54.g = v54.g + (v50.g - v54.g) * v55 / 0.8
          v54.b = v54.b + (v50.b - v54.b) * v55 / 0.8
          v54.a = v54.a + (v50.a - v54.a) * v55 / 0.8
        end
        tbl5[#tbl5 + 1] = string_.format("\7%02x%02x%02x%02x%s", math_.floor(v54.r), math_.floor(v54.g), math_.floor(v54.b), math_.floor(v54.a), v52.w)
      end
      return table_.concat(tbl5)
    end
    switch_open = false
    events.paint_ui:set(function()
      if menu.settings.crosshair.on.value then
        if globals_.framecount() % 2 == 0 then
          if game_mode then
            info.title = fn2()
          else
            info.title = fn2(menu.settings.crosshair.acc.value, menu.settings.crosshair.sec.value)
          end
        end
      else
        if not pui.menu_open then
          if switch_open then
            collectgarbage()
            switch_open = false
          end
          return
        -- deobfuscated and skadooshed by mr pompieru
        end
        switch_open = true
        info.title = fn2()
      end
    end)
  end
end)()
configs.system = pui.setup(menu)
database_.write("!semirage", nil)