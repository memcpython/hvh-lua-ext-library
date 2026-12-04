-- skadooshed by pompieru
-- deobfuscated and skadooshed by mr pompieru

local function log(message)
  if type(client) == "table" and type(client.color_log) == "function" then
    client.color_log(174, 255, 80, "[Andromeda/Pompieru] " .. tostring(message))
  else
    print("[Andromeda/Pompieru] " .. tostring(message))
  end
end

local offline_deferred = {}
local function offline_defer(fn)
  offline_deferred[#offline_deferred + 1] = fn
end

local function build_game_api()
  local api = {}
  api[19] = globals.frametime
  api[23] = globals.realtime
  api[26] = globals.curtime
  api[28] = globals.tickinterval
  api[29] = globals.framecount
  api[30] = globals.realtime
  api[31] = globals.maxplayers
  api[32] = entity.get_local_player
  api[33] = entity.is_enemy
  api[36] = entity.set_prop
  api[37] = entity.get_player_weapon
  api[39] = entity.hitbox_position
  api[40] = entity.get_player_resource
  api[41] = entity.get_esp_data
  api[42] = entity.is_dormant
  api[43] = entity.get_player_name
  api[44] = entity.get_game_rules
  api[45] = entity.get_classname
  api[46] = entity.get_origin
  api[47] = entity.get_prop
  api[49] = entity.get_players
  api[50] = entity.is_alive
  api[52] = client.current_threat
  api[54] = client.userid_to_entindex
  api[56] = client.set_event_callback
  api[57] = client.screen_size
  api[58] = client.trace_bullet
  api[60] = client.color_log
  api[66] = client.random_int
  api[67] = client.latency
  api[70] = client.log
  api[78] = client.trace_line
  api[81] = client.register_esp_flag
  api[86] = client.exec
  api[87] = client.random_float
  api[91] = client.eye_position
  api[93] = client.camera_angles
  api[95] = client.unset_event_callback
  api[96] = client.system_time
  api[99] = ui.reference
  api[108] = ui.is_menu_open
  api[110] = ui.set
  api[117] = ui.type
  api[120] = ui.get
  api[121] = database.read
  api[122] = database.write
  api[125] = renderer.load_svg
  api[127] = renderer.circle_outline
  api[128] = renderer.rectangle
  api[129] = renderer.gradient
  api[130] = renderer.circle_outline
  api[131] = renderer.text
  api[135] = renderer.triangle
  api[136] = renderer.measure_text
  api[138] = renderer.indicator
  api[139] = renderer.texture
  api[141] = plist.set
  api[144] = math.ceil
  api[148] = math.cos
  api[150] = math.random
  api[151] = math.max
  api[152] = math.atan2
  api[154] = math.floor
  api[155] = math.sqrt
  api[157] = math.atan
  api[160] = math.pow
  api[161] = math.abs
  api[162] = math.min
  api[163] = math.sin
  api[171] = math.rad
  return api
end

local function andromeda_main(arg1)
  local pui_original = require("gamesense/pui")
  local pui = setmetatable({macros = pui_original.macros}, {__index = pui_original})
  local native_pui_reference = pui_original.reference
  local function set_traversed_visible(control, visible)
    local control_type = type(control)
    if control_type == "table" or control_type == "userdata" or control_type == "cdata" then
      local ok, method = pcall(function() return control.set_visible end)
      if ok and type(method) == "function" then
        return method(control, visible)
      end
    elseif control_type == "number" and type(ui.set_visible) == "function" then
      return ui.set_visible(control, visible)
    end
  end
  local missing_reference_count = 0
  local function unavailable_reference()
    local function inert()
      local o = {_value = false}
      function o:get() return self._value end
      function o:set(value) self._value = value; return self end
      function o:override() return self end
      function o:set_visible() return self end
      function o:set_callback() return self end
      function o:depend() return self end
      function o:reset() return self end
      return o
    end
    local o = inert()
    o.hotkey = inert()
    return o
  end
  pui.reference = function(tab, section, name)
    local ok, ref, extra, third = pcall(native_pui_reference, tab, section, name)
    if ok and ref ~= nil then return ref, extra or unavailable_reference(), third or unavailable_reference() end
    missing_reference_count = missing_reference_count + 1
    if type(client.error_log) == "function" then
      client.error_log("[Andromeda/Pompieru] missing built-in: " .. tostring(tab) .. "/" .. tostring(section) .. "/" .. tostring(name))
    end
    return unavailable_reference(), unavailable_reference(), unavailable_reference()
  end
  local vector2 = require("vector")
  local entity_available, entity_ = pcall(require, "gamesense/entity")
  if not entity_available then entity_ = function() return nil end end
  local csgo_weapons = require("gamesense/csgo_weapons")
  local base64 = require("gamesense/base64")
  local clipboard = require("gamesense/clipboard")
  local msgpack = require("gamesense/msgpack")
  pcall(function() vector2(arg1[57]()) end)
  local v11 = nil
  local tbl3 = {
    ragebot = {
      enabled = {pui.reference("rage", "aimbot", "enabled")},
      weapon_type = pui.reference("rage", "weapon type", "weapon type"),
      stop = {pui.reference("rage", "aimbot", "quick stop")},
      target_selection = pui.reference("rage", "aimbot", "target selection"),
      target_hitbox = pui.reference("rage", "aimbot", "target hitbox"),
      pointscale = pui.reference("rage", "aimbot", "multi-point scale"),
      minimum_damage = pui.reference("rage", "aimbot", "minimum damage"),
      minimum_damage_override = {pui.reference("rage", "aimbot", "minimum damage override")},
      minimum_hitchance = pui.reference("rage", "aimbot", "minimum hit chance"),
      double_tap = {pui.reference("rage", "aimbot", "double tap")},
      body_aim = pui.reference("rage", "aimbot", "force body aim"),
      body_aim_on_peek = pui.reference("rage", "aimbot", "force body aim on peek"),
      prefer_body_aim_disablers = pui.reference("rage", "aimbot", "prefer body aim disablers"),
      safe_point = pui.reference("rage", "aimbot", "force safe point"),
      double_tap_fl = pui.reference("rage", "aimbot", "double tap fake lag limit"),
      double_tap_stop = pui.reference("rage", "aimbot", "double tap quick stop"),
      quickpeek = {pui.reference("rage", "other", "quick peek assist")},
      quickpeekm = {pui.reference("rage", "other", "quick peek assist mode")},
      fakeduck = pui.reference("rage", "other", "duck peek assist"),
      log_spread = pui.reference("rage", "other", "log misses due to spread"),
      delay_shot = pui.reference("rage", "other", "delay shot"),
      avoid_unsafe_hitboxes = pui.reference("rage", "aimbot", "avoid unsafe hitboxes")
    },
    antiaim = {
      angles = {
        enabled = pui.reference("aa", "anti-aimbot angles", "enabled"),
        pitch = {pui.reference("aa", "anti-aimbot angles", "pitch")},
        roll = pui.reference("aa", "anti-aimbot angles", "roll"),
        yaw_base = pui.reference("aa", "anti-aimbot angles", "yaw base"),
        yaw = {pui.reference("aa", "anti-aimbot angles", "yaw")},
        freestanding_body_yaw = pui.reference("aa", "anti-aimbot angles", "freestanding body yaw"),
        edge_yaw = pui.reference("aa", "anti-aimbot angles", "edge yaw"),
        yaw_jitter = {pui.reference("aa", "anti-aimbot angles", "yaw jitter")},
        body_yaw = {pui.reference("aa", "anti-aimbot angles", "body yaw")},
        freestanding = pui.reference("aa", "anti-aimbot angles", "freestanding")
      },
      fakelag = {
        on = pui.reference("aa", "fake lag", "enabled"),
        amount = pui.reference("aa", "fake lag", "amount"),
        variance = pui.reference("aa", "fake lag", "variance"),
        limit = pui.reference("aa", "fake lag", "limit")
      },
      other = {
        on_shot_antiaim = {pui.reference("aa", "other", "on shot anti-aim")},
        slow_motion = {pui.reference("aa", "other", "slow motion")},
        fake_peek = {pui.reference("aa", "other", "fake peek")},
        leg_movement = pui.reference("aa", "other", "leg movement")
      }
    },
    visuals = {
      thirdperson = {pui.reference("visuals", "effects", "force third person (alive)")},
      local_chams = pui.reference("visuals", "colored models", "local player"),
      scope = pui.reference("visuals", "effects", "remove scope overlay"),
      dpi = pui.reference("misc", "settings", "dpi scale"),
      clrmenu = pui.reference("misc", "settings", "menu color"),
      name = {pui.reference("visuals", "player esp", "name")},
      ping = {pui.reference("misc", "miscellaneous", "ping spike")},
    -- deobfuscated and skadooshed by mr pompieru
      fov = pui.reference("misc", "miscellaneous", "override fov"),
      clantag = pui.reference("misc", "miscellaneous", "clan tag spammer"),
      dormantesp = pui.reference("visuals", "player esp", "dormant"),
      zfov = pui.reference("misc", "miscellaneous", "override zoom fov"),
      edge_jump = {pui.reference("misc", "movement", "jump at edge")}
    },
    misc = {
      air_strafe = pui.reference("misc", "movement", "air strafe"),
      anti_untrusted = pui.reference("misc", "settings", "anti-untrusted"),
      usercmd = pui.reference("MISC", "Settings", "sv_maxusrcmdprocessticks2")
    }
  }
  function tbl3.is_fake_duck()
    return tbl3.ragebot.fakeduck:get() == true
  end
  function tbl3.is_slow_motion()
    return tbl3.antiaim.other.slow_motion[1]:get() and tbl3.antiaim.other.slow_motion[1].hotkey:get()
  end
  function tbl3.is_double_tap(arg1_2)
    if arg1_2 ~= "key" then
      return tbl3.ragebot.double_tap[1].hotkey:get() and tbl3.ragebot.double_tap[1]:get() and not tbl3.is_fake_duck()
    end
    return tbl3.ragebot.double_tap[1].hotkey:get() and not tbl3.is_fake_duck()
  end
  function tbl3.is_on_shot_antiaim(arg1_2)
    if arg1_2 ~= "no dt" then
      return tbl3.antiaim.other.on_shot_antiaim[1].hotkey:get() and tbl3.antiaim.other.on_shot_antiaim[1]:get() and not tbl3.is_double_tap() and not tbl3.is_fake_duck()
    end
    return tbl3.antiaim.other.on_shot_antiaim[1].hotkey:get() and tbl3.antiaim.other.on_shot_antiaim[1]:get() and not tbl3.is_fake_duck()
  end
  function tbl3.is_minimum_damage()
    return tbl3.ragebot.minimum_damage_override[1]:get() and tbl3.ragebot.minimum_damage_override[1].hotkey:get()
  end
  function tbl3.is_force_baim()
    return tbl3.ragebot.body_aim:get() == true
  end
  function tbl3.is_force_safe_point()
    return tbl3.ragebot.safe_point:get() == true
  end
  function tbl3.is_ping_spike()
    return tbl3.visuals.ping[1]:get() and tbl3.visuals.ping[1].hotkey:get()
  end
  function tbl3.is_quick_peek()
    return tbl3.ragebot.quickpeek[1]:get() and tbl3.ragebot.quickpeek[1].hotkey:get()
  end
  offline_defer(function()
    pui.traverse(tbl3.ragebot, function(arg12)
      if type(arg12) ~= "table" or arg12.override == nil then
        return
      end
      arg12:override()
      if arg12.hotkey ~= nil then
        arg12.hotkey:override()
      end
    end)
    pui.traverse(tbl3.antiaim, function(arg12)
      if type(arg12) ~= "table" or arg12.override == nil then
        return
      end
      arg12:override()
      if arg12.hotkey ~= nil then
        arg12.hotkey:override()
      end
    end)
    pui.traverse(tbl3.visuals, function(arg12)
      if type(arg12) ~= "table" or arg12.override == nil then
        return
      end
      arg12:override()
      if arg12.hotkey ~= nil then
        arg12.hotkey:override()
      end
    end)
  end)
  local tbl4 = {
    closest_enemy = function()
      local v51 = arg1[32]()
      local v52 = math.huge
      local v53 = nil
      for k5, v54 in ipairs(entity.get_entities()) do
        if not arg1[42](v54) then
          local v55 = vector2(arg1[46](v54))
          local v56 = v55:dist(vector2(arg1[46](v51)))
          if v56 < v52 then
            v52 = v56
            v53 = v54
          end
        end
      end
      return v52, v53
    end,
    clamp = function(arg1_2, arg2, arg3)
      return arg1[151](arg2, arg1[162](arg1_2, arg3))
    end,
    round = function(arg12)
      return arg12 >= 0 and arg1[154](arg12 + 0.5) or arg1[144](arg12 - 0.5)
    end,
    -- deobfuscated and skadooshed by mr pompieru
    normalize = function(arg12, arg2, arg3)
      if arg2 == nil then
        arg2 = -180
      end
      if arg3 == nil then
        arg3 = 180
      end
      local v51 = arg3 - arg2
      while arg3 < arg12 do
        arg12 = arg12 - v51
      end
      while arg12 < arg2 do
        arg12 = arg12 + v51
      end
      return arg12
    end,
    lerp = function(arg12, arg2, arg3)
      if type(arg2) == "boolean" then
        arg2 = arg2 and 1 or 0
      end
      local v51 = arg12 + (arg2 - arg12) * arg3
      return arg1[161](arg2 - v51) < 0.01 and arg2 or v51
    end,
    set_callback = function(arg1_2, arg2, arg3)
      ((arg3 or arg3 == nil) and arg1[56] or arg1[95])(arg1_2, arg2)
    end,
    random_int = function(arg12, arg2)
      if arg2 < arg12 then
        arg12, arg2 = arg2, arg12
      end
      return arg1[66](arg12, arg2)
    end,
    random_float = function(arg12, arg2)
      if arg2 < arg12 then
        arg12, arg2 = arg2, arg12
      end
      return arg1[87](arg12, arg2)
    end
  }
  local tbl5 = {quit_requested = false}
  function tbl5.is_quit()
    return tbl5.quit_requested == true
  end
  function tbl5.skip_native_cleanup()
    return tbl5.quit_requested == true
  end
  local tbl6 = {}
  local function fn19(arg12, arg2, arg3, arg4, arg5)
    if tbl6[arg12] == nil then
      tbl6[arg12] = arg2
    end
    local v51 = arg4 or 0.005
    local v52 = arg5 or "linear"
    local v53 = tbl6[arg12]
    local v54 = arg1[19]() * (arg3 or 8)
    local v55
    if v52 == "linear" then
      v55 = v53 + (arg2 - v53) * v54
    elseif v52 == "smooth" then
      v55 = v53 + (arg2 - v53) * v54 * v54 * (3 - 2 * v54)
    elseif v52 == "ease_in" then
      v55 = v53 + (arg2 - v53) * v54 * v54
    elseif v52 == "ease_out" then
      v55 = v53 + (arg2 - v53) * (1 - (1 - v54) * (1 - v54))
    elseif v52 == "ease_in_out" then
      v55 = v53 + (arg2 - v53) * (v54 < 0.5 and 2 * v54 * v54 or 1 - arg1[160](-2 * v54 + 2, 2) / 2)
    else
      v55 = v53 + (arg2 - v53) * v54
    end
    if arg1[161](arg2 - v55) <= v51 then
      tbl6[arg12] = arg2
    else
      tbl6[arg12] = v55
    end
    return tbl6[arg12]
  end
  local tbl7 = {}
  local function fn20(arg12)
    local v51 = arg1[29]()
    if type(v51) ~= "number" then
      return true
    end
    if tbl7[arg12] ~= v51 then
      tbl7[arg12] = v51
      return true
    end
    return false
  end
  function entity.get_weapon_reload(arg1_2)
    local v51 = entity_(arg1_2)
    if not v51 then
      return -1
    end
    local anim_overlay = v51:get_anim_overlay(1)
    if not anim_overlay then
      return -1
    end
    -- deobfuscated and skadooshed by mr pompieru
    if v51:get_sequence_activity(anim_overlay.sequence) ~= 967 or anim_overlay.weight == 0 then
      return -1
    end
    return anim_overlay.cycle
  end
  function entity.get_flag(arg12, arg2)
    if not arg12 or not arg1[50](arg12) then
      return false
    end
    local tbl61 = {
      "Helmet",
      "Kevlar",
      [4] = "Helmet + Kevlar",
      [8] = "Zoom",
      [16] = "Blind",
      [32] = "Reload",
      [64] = "Bomb",
      [128] = "Vip",
      [256] = "Defuse",
      [512] = "Fakeduck",
      [1024] = "Pin pulled",
      [2048] = "Hit",
      [4096] = "Occluded",
      [8192] = "Exploiter"
    }
    local v51 = arg1[41](arg12)
    if v51 == nil then
      return false
    end
    local v52 = false
    for k5, v53 in pairs(tbl61) do
      if bit.band(v51.flags, k5) == k5 and v53 == arg2 then
        v52 = true
        break
      end
    end
    return v52
  end
  function entity.lethal(arg12, arg2, arg3)
    if not arg12 or not arg2 then
      return false, nil
    end
    local v51 = arg1[37](arg12)
    if not v51 then
      return false, nil
    end
    local v52 = csgo_weapons(v51)
    if not v52 then
      return false, nil
    end
    if v52.weapon_type_int == 9 or v52.weapon_type_int == 0 then
      return false, nil
    end
    local v53 = vector2(arg1[46](arg12))
    local v54 = v53:dist(vector2(arg1[46](arg2)))
    local v55 = arg1[47](arg2, "m_iHealth")
    local v56 = v52.damage * arg1[160](v52.range_modifier, v54 * 0.002) * 1.25
    local v57 = arg1[47](arg2, "m_ArmorValue")
    local v58 = v56 * v52.armor_ratio * 0.5
    if v57 < v56 - v56 * v52.armor_ratio * 0.5 * 0.5 then
      v58 = v56 - v57 / 0.5
    end
    return not arg3 and v58 * 0.5 >= v55 or v58 >= v55, v58
  end
  function entity.extrapolate_position(arg12, arg2, arg3)
    local v51 = cvar.sv_gravity:get_float() * arg1[28]()
    local v52 = cvar.sv_jump_impulse:get_float() * arg1[28]()
    local v53 = vector2(arg1[47](arg3, "m_vecVelocity"))
    local v54 = v53.z > 0 and -v51 or v52
    for i10 = 1, arg2 do
      arg12 = arg12 + vector2(v53.x * arg1[28](), v53.y * arg1[28](), (v53.z + v54) * arg1[28]())
      if arg1[78](-1, arg12.x, arg12.y, arg12.z, arg12.x, arg12.y, arg12.z) <= 0.99 then
        return arg12
      end
    end
    return arg12
  end
  function entity.get_peeking(arg1_2, arg2, arg3, arg4)
    if not arg1_2 or not arg4 or not arg2 then
      return false
    end
    if entity.get_flag(arg2, "Occluded") then
      return false
    end
    if not entity.get_flag(arg2, "Hit") then
      peeking_time = nil
      latest_time_peek = nil
      return false
    end
    if latest_time_peek == nil then
      peeking_time = arg1[23]()
      latest_time_peek = arg1[23]()
    end
    if arg3 <= arg1[161](arg1[23]() - peeking_time) then
      return false
    end
    return true
  end
  function entity.get_entities(arg1_2)
    local v51 = arg1[31]() or 64
    local tbl61 = {}
    if arg1_2 then
      for i10 = 1, v51 do
        if arg1[45](i10) == "CCSPlayer" then
          if arg1[33](i10) then
            tbl61[#tbl61 + 1] = i10
          end
        end
      end
    else
      for i11 = 1, v51 do
        if arg1[45](i11) == "CCSPlayer" then
          if arg1[50](i11) then
            if arg1[33](i11) then
              tbl61[#tbl61 + 1] = i11
            end
          end
        end
      end
    end
    return tbl61
  end
  do
    local tbl8 = {}
    function entity.get_simtime(arg1_2)
      local v51 = arg1_2 or arg1[32]()
      if v51 == nil then
        return 0, 0
      end
      local v52 = arg1[47](v51, "m_flSimulationTime")
      if type(v52) ~= "number" then
        tbl8[v51] = nil
        return 0, 0
      end
      local v53 = tbl8[v51] or v52
      tbl8[v51] = v52
      return v52, v53
    end
  end
  local tbl9 = {}
  function tbl9.new(arg12, arg2, arg3, arg4)
    if type(arg12) == "string" then
      local v51 = arg12:gsub("#", "")
      if #v51 == 6 then
        arg12 = tonumber(v51:sub(1, 2), 16)
        arg2 = tonumber(v51:sub(3, 4), 16)
        arg3 = tonumber(v51:sub(5, 6), 16)
        arg4 = 255
      elseif #v51 == 8 then
        arg12 = tonumber(v51:sub(1, 2), 16)
        arg2 = tonumber(v51:sub(3, 4), 16)
        arg3 = tonumber(v51:sub(5, 6), 16)
        arg4 = tonumber(v51:sub(7, 8), 16)
      else
        error("HEX error, report this and wait fix!", 2)
      end
    elseif type(arg12) == "table" then
      if #arg12 == 3 then
        local num = tonumber(arg12[1])
        arg2 = tonumber(arg12[2])
        arg3 = tonumber(arg12[3])
        arg4 = 255
        arg12 = num
      elseif #arg12 == 4 then
        local num2 = tonumber(arg12[1])
        arg2 = tonumber(arg12[2])
        arg3 = tonumber(arg12[3])
        arg4 = tonumber(arg12[4])
        arg12 = num2
      else
        error("Table convert color error, report this and wait fix!", 2)
      end
    end
    local tbl61 = {arg12, arg2, arg3, arg4, r = tbl4.clamp(tonumber(arg12) or 255, 0, 255)}
    tbl61.g = tbl4.clamp(arg3 == nil and tbl61.r or tonumber(arg2) or arg2 ~= nil and arg3 == nil and tbl61.r or 255, 0, 255)
    tbl61.b = tbl4.clamp(tonumber(arg3) or arg2 ~= nil and tbl61.r or 255, 0, 255)
    tbl61.a = tbl4.clamp(tonumber(arg4) or arg2 ~= nil and arg3 == nil and arg2 or 255, 0, 255)
    setmetatable(tbl61, {__index = tbl9})
    return tbl61
  end
  function tbl9.clone(arg12)
    return tbl9.new(arg12.r, arg12.g, arg12.b, arg12.a)
  end
  function tbl9.to_hex(arg12)
    return string.format("%02X%02X%02X%02X", arg12.r, arg12.g, arg12.b, arg12.a)
  end
  function tbl9.lerp(arg12, arg2, arg3)
    if type(arg3) == "boolean" then
      arg3 = arg3 and 1 or 0
    end
    local v51 = tbl4.clamp(arg3, 0, 1)
    return tbl9.new(tbl4.round(tbl4.lerp(arg12.r, arg2.r, v51)), tbl4.round(tbl4.lerp(arg12.g, arg2.g, v51)), tbl4.round(tbl4.lerp(arg12.b, arg2.b, v51)), tbl4.round(tbl4.lerp(arg12.a, arg2.a, v51)))
  end
  function tbl9.alpha_modulate(arg12, arg2)
    -- deobfuscated and skadooshed by mr pompieru
    return tbl9.new(arg12.r, arg12.g, arg12.b, tbl4.clamp(arg2, 0, 255))
  end
  local tbl10 = {
    "Stand",
    "Move",
    "Slow-motion",
    "Air",
    "Air-crouch",
    "Crouch",
    "Crouch-move",
    "Manual",
    "Freestanding"
  }
  local tbl11 = {}
  for k, v in ipairs(tbl10) do
    tbl11[v] = k
  end
  local group = pui.group("AA", "Anti-aimbot angles")
  local group2 = pui.group("AA", "Fake lag")
  local group3 = pui.group("AA", "Other")
  do
    local macros = pui.macros
    local new = tbl9.new("9FCA2BFF")
    macros.gray = "\7" .. new:to_hex()
  end
  do
    local macros2 = pui.macros
    local new2 = tbl9.new("9FCA2BFF")
    macros2.gamesense = "\7" .. new2:to_hex()
  end
  pui.macros.dot = "•"
  pui.macros.func = "»"
  local tbl12 = {
    config = {},
    ragebot = {},
    antiaim = {},
    visuals = {},
    esp = {},
    switch_title = group:label("Andro\11meda\r Exclu\11sive"),
    pompieru_credit = group:label("BOOFED BY POMPIERU"),
    switch = group:combobox("\nmenu_switch", {"Configs", "Ragebot", "Anti-Aim", "Other"}),
    switch_type = group:combobox("\nswitch_type", {"Builder", "Gamesense", "Defensive"})
  }
  local tbl13 = {
    builder = {tbl12.switch_type, "Builder"},
    gamesense = {tbl12.switch_type, "Gamesense"},
    defensive = {tbl12.switch_type, "Defensive"},
    builder_or_defensive = {
      tbl12.switch_type,
      function()
        local switch_type = tbl12.switch_type:get()
        return switch_type == "Builder" or switch_type == "Defensive"
      end
    },
    cfg = {tbl12.switch, "Configs"},
    ragebot = {tbl12.switch, "Ragebot"},
    antiaim = {tbl12.switch, "Anti-Aim"},
    visuals = {tbl12.switch, "Other"}
  }
  tbl12.switch_type:depend(tbl13.antiaim)
  local v12 = false
  local function fn21()
    local switch_type = tbl12.switch_type:get()
    if type(switch_type) ~= "number" then
      return switch_type == "Builder"
    end
    return switch_type == 0
  end
  local function fn22()
    local switch_type = tbl12.switch_type:get()
    if type(switch_type) ~= "number" then
      return switch_type == "Defensive"
    end
    return switch_type == 2
  end
  local tbl14 = {}
  local function fn23(arg12)
    local v51 = fn22()
    local v52 = tbl12.antiaim ~= nil and tbl12.antiaim.conditions ~= nil and tbl12.antiaim.conditions:get() or nil
    local function fn149(arg13, arg2, arg3)
      if arg3 == nil then
        return
      end
      local v55 = arg13 == v52 and tbl12.switch:get() == "Anti-Aim" and (fn21() or fn22())
      if v51 then
        tbl14[arg13] = tbl14[arg13] or {}
        if tbl14[arg13][arg2] == nil then
          tbl14[arg13][arg2] = arg3:get()
        end
        if arg3:get() ~= "Default" then
          arg3:set("Default")
        end
        if arg12 and v55 and arg3.set_visible ~= nil then
          arg3:set_visible(false)
        end
        return
      end
    -- deobfuscated and skadooshed by mr pompieru
      local v56 = tbl14[arg13]
      if v56 ~= nil and v56[arg2] ~= nil then
        if arg3:get() ~= v56[arg2] then
          arg3:set(v56[arg2])
        end
        v56[arg2] = nil
        if next(v56) == nil then
          tbl14[arg13] = nil
        end
      end
      if arg12 and v55 and arg3.set_visible ~= nil then
        arg3:set_visible(true)
      end
    end
    for i10 = 1, #tbl10 do
      local v53 = tbl10[i10]
      local v54 = tbl12.builder ~= nil and tbl12.builder[v53] or nil
      if v54 ~= nil then
        if v54.yaw ~= nil and v54.yaw.builder_type ~= nil then
          fn149(v53, "yaw", v54.yaw.builder_type)
        end
        if v54.yaw_modifiers ~= nil then
          if v54.yaw_modifiers.builder_type ~= nil then
            fn149(v53, "yaw_modifiers", v54.yaw_modifiers.builder_type)
          end
        end
      end
    end
  end
  local function fn24()
    for i10 = 1, #tbl10 do
      local v51 = tbl10[i10]
      local v52 = tbl12.builder ~= nil
      if v52 then
        v52 = tbl12.builder[v51]
      end
      if not v52 then
        v52 = nil
      end
      local v53 = tbl12.defensive ~= nil
      if v53 then
        v53 = tbl12.defensive[v51]
      end
      if not v53 then
        v53 = nil
      end
      if v52 ~= nil then
        if v53 ~= nil then
          if v53.toggle_builder ~= nil then
            if v53.toggle_builder:get() then
              if v52.yaw ~= nil then
                if v52.yaw.builder_type ~= nil then
                  if v52.yaw.builder_type:get() == "Hidden" then
                    v52.yaw.builder_type:set("Default")
                  end
                end
              end
              if v52.yaw_modifiers ~= nil then
                if v52.yaw_modifiers.builder_type ~= nil then
                  if v52.yaw_modifiers.builder_type:get() == "Hidden" then
                    v52.yaw_modifiers.builder_type:set("Default")
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  do
    local function fn25()
      if type((tbl12.switch_type:get())) == "number" then
        tbl12.switch_type:set(0)
      else
        tbl12.switch_type:set("Builder")
      end
    end
    local function fn26()
      if v12 then
        return
      end
      local switch = tbl12.switch:get()
      if switch == "Visuals" then
        v12 = true
        tbl12.switch:set("Other")
        v12 = false
        switch = "Other"
      end
      if switch ~= "Anti-Aim" and not fn21() then
        v12 = true
        fn25()
        v12 = false
      end
      fn23()
      fn24()
    end
    -- deobfuscated and skadooshed by mr pompieru
    tbl12.switch:set_callback(fn26)
    tbl12.switch_type:set_callback(fn26)
    fn26()
  end
  local tbl15 = {}
  local tbl16 = {}
  local tbl17 = {}
  local tbl18 = {}
  local tbl19 = {"Off", "Default", "Smart", "Fluctuate", "Random", "Timing"}
  local tbl20 = {"Solo", "Double", "Custom"}
  local tbl21 = {"Jitter"}
  for i = 2, 16 do
    tbl21[i] = tostring(i) .. " t"
  end
  do
    local config = tbl12.config
    config.handlers = {
      load = function()
      end,
      save = function()
      end,
      delete = function()
      end,
      export = function()
      end,
      import = function()
      end
    }
    local listbox = group:listbox("\12<gray>\12<func> \rConfigs\nandromeda_config_list", {"No configs"})
    config.list = listbox:depend(tbl13.cfg)
    local textbox = group:textbox("\12<gray>\12<dot> \rConfig name\nandromeda_config_name")
    config.name = textbox:depend(tbl13.cfg)
    local button = group2:button("Warmup Config", function()
      arg1[86]("play ui/armsrace_level_up.wav")
      arg1[86]("sv_cheats 1;mp_roundtime_defuse 99999;mp_warmup_end;mp_buytime 99999999;mp_buy_anywhere 1;sv_infinite_ammo 1;impulse 101;sv_airaccelerate 100;sv_regeneration_force_on 1;mp_respawn_on_death_ct 1;mp_respawn_on_death_t 1;bot_stop 1;mp_roundtime_hostage 10000")
    end)
    config.warmup_config = button:depend(tbl13.cfg)
    local button2 = group:button("Load", function()
      config.handlers.load()
    end)
    config.load = button2:depend(tbl13.cfg)
    local button3 = group:button("Save", function()
      config.handlers.save()
    end)
    config.save = button3:depend(tbl13.cfg)
    local button4 = group:button("Delete", function()
      config.handlers.delete()
    end)
    config.delete = button4:depend(tbl13.cfg)
    local button5 = group:button("Export", function()
      config.handlers.export()
    end)
    config.export = button5:depend(tbl13.cfg)
    local button6 = group:button("Import", function()
      config.handlers.import()
    end)
    config.import = button6:depend(tbl13.cfg)
  end
  do
    local ragebot = tbl12.ragebot
    local checkbox = group3:checkbox("\12<gray>\12<func> \rDisable Delay After Shot")
    ragebot.hold_aim_ticks = checkbox:depend(tbl13.ragebot)
    local slider = group:slider("\12<gray>\12<func> \rExtrapolation\nragebot_extrapolation", 0, 5, 0, true, "t", 1, {[0] = "Default"})
    ragebot.extrapolation = slider:depend(tbl13.ragebot)
    local slider2 = group:slider("\12<gray>\12<func> \rOverpredict\nragebot_extrapolation_overpredict", 0, 200, 125, true, "%", 1, {[0] = "Off"})
    ragebot.overpredict = slider2:depend(tbl13.ragebot)
    local checkbox2 = group3:checkbox("\12<gray>\12<func> \rResolver")
    ragebot.enemy_resolver = checkbox2:depend(tbl13.ragebot)
    local combobox = group3:combobox("\nenemy_resolver_mode", {"Custom", "Auto"})
    ragebot.enemy_resolver_mode = combobox:depend(tbl13.ragebot, ragebot.enemy_resolver)
    local combobox2 = group3:combobox("\nenemy_resolver_generate", {"Adaptive", "Freestanding"})
    ragebot.enemy_resolver_generate = combobox2:depend(tbl13.ragebot, ragebot.enemy_resolver, {ragebot.enemy_resolver_mode, "Custom"})
    local multiselect = group3:multiselect("\nenemy_resolver_output", {"Flags", "Logging"})
    ragebot.enemy_resolver_output = multiselect:depend(tbl13.ragebot, ragebot.enemy_resolver)
    ragebot.hitchance = {}
    local hitchance = ragebot.hitchance
    local tbl22 = {"Auto Snipers", "Desert Eagle", "Revolver R8", "Pistols", "Scout", "AWP"}
    local tbl23 = {"In Air", "No Scope", "Hotkey", "Crouch", "Peek Assist"}
    local checkbox3 = group2:checkbox("\12<gray>\12<func> \rHitchance Override")
    hitchance.enabled = checkbox3:depend(tbl13.ragebot)
    local combobox3 = group2:combobox("\nweapon_hitchance", tbl22)
    hitchance.weapon = combobox3:depend(tbl13.ragebot, hitchance.enabled)
    local hotkey = group2:hotkey("\12<gray>\12<dot> \rHotkey")
    hitchance.hotkey = hotkey:depend(tbl13.ragebot, hitchance.enabled)
    hitchance.option_list = tbl23
    hitchance.weapon_list = tbl22
    for i2 = 1, #tbl22 do
      local v13 = tbl22[i2]
      local v14 = v13 == "Auto Snipers" or v13 == "Scout" or v13 == "AWP"
      local tbl24 = {hitchance.weapon, v13}
      local tbl25 = {}
      for i3 = 1, #tbl23 do
        local v15 = tbl23[i3]
        if v14 or v15 ~= "No Scope" then
          tbl25[#tbl25 + 1] = v15
        end
      end
    -- deobfuscated and skadooshed by mr pompieru
      local multiselect2 = group2:multiselect("\nhitchance_options_" .. v13, tbl25)
      local tbl26 = {options = multiselect2:depend(tbl13.ragebot, hitchance.enabled, tbl24)}
      for i4 = 1, #tbl25 do
        local v16 = tbl25[i4]
        local slider3 = group2:slider("\12<gray>\12<dot> \r" .. v16 .. "\nhitchance_" .. v16 .. "_" .. v13, 0, 100, 0, true, "%", 1)
        local tbl27 = {value = slider3:depend(tbl13.ragebot, hitchance.enabled, tbl24, {tbl26.options, v16})}
        if v16 == "No Scope" then
          local slider4 = group2:slider("\12<gray>\12<dot> \rDistance\nhitchance_no_scope_distance_" .. v13, 5, 101, 35, true, "u", 1, {[101] = "Inf"})
          tbl27.distance = slider4:depend(tbl13.ragebot, hitchance.enabled, tbl24, {tbl26.options, v16})
        end
        tbl26[v16] = tbl27
      end
      hitchance[v13] = tbl26
    end
  end
  tbl12.antiaim.features = {}
  do
    local features = tbl12.antiaim.features
    local checkbox4 = group2:checkbox("\12<gray>\12<dot> \rAvoid Backstab")
    features.anti_backstab = checkbox4:depend(tbl13.antiaim, tbl13.builder)
    features.safe_head = {}
    local safe_head = features.safe_head
    local checkbox5 = group2:checkbox("\12<gray>\12<dot> \rSafe Head")
    safe_head.enabled = checkbox5:depend(tbl13.antiaim, tbl13.builder)
    local multiselect3 = group2:multiselect("\nsafe_head_states", {"Knife", "Zeus"})
    safe_head.states = multiselect3:depend(tbl13.antiaim, tbl13.builder, safe_head.enabled)
    local multiselect4 = group2:multiselect("\12<gray>\12<dot> \rDisable Fakelag\nantiaim_disable_fakelag", {"Double Tap", "Hide Shots", "Standing"})
    features.disable_fakelag = multiselect4:depend(tbl13.antiaim, tbl13.builder)
    local usercmd = tbl3.misc.usercmd:get()
    if type(usercmd) ~= "number" then
      usercmd = 21
    end
    local clamp = tbl4.clamp(arg1[154](usercmd + 0.5), 16, 30)
    local checkbox6 = group2:checkbox("\12<gray>\12<dot> \rFakelag Exploit Tick")
    features.fakelag_exploit_enabled = checkbox6:depend(tbl13.antiaim, tbl13.builder)
    local slider5 = group2:slider("\nantiaim_fakelag_exploit_tick", 16, 30, clamp, true, "", 1)
    features.fakelag_exploit_tick = slider5:depend(tbl13.antiaim, tbl13.builder, features.fakelag_exploit_enabled)
    local button7 = group2:button("Force fakelag to value", function()
      if not features.fakelag_exploit_enabled:get() then
        return
      end
      local fakelag_exploit_tick = features.fakelag_exploit_tick:get()
      if type(fakelag_exploit_tick) ~= "number" then
        return
      end
      tbl3.misc.usercmd:set(fakelag_exploit_tick)
      tbl3.antiaim.fakelag.limit:set(fakelag_exploit_tick - 2)
    end)
    features.fakelag_exploit_force = button7:depend(tbl13.antiaim, tbl13.builder, features.fakelag_exploit_enabled)
    features.hotkeys = {}
    local hotkeys = features.hotkeys
    local hotkey2 = group3:hotkey("\12<gray>\12<func> \rLeft")
    hotkeys.left = hotkey2:depend(tbl13.antiaim, tbl13.builder)
    local hotkey3 = group3:hotkey("\12<gray>\12<func> \rRight")
    hotkeys.right = hotkey3:depend(tbl13.antiaim, tbl13.builder)
    local hotkey4 = group3:hotkey("\12<gray>\12<func> \rForward")
    hotkeys.forward = hotkey4:depend(tbl13.antiaim, tbl13.builder)
    local hotkey5 = group3:hotkey("\12<gray>\12<func> \rReset")
    hotkeys.reset = hotkey5:depend(tbl13.antiaim, tbl13.builder)
    local hotkey6 = group3:hotkey("\12<gray>\12<func> \rFreestanding")
    hotkeys.freestanding = hotkey6:depend(tbl13.antiaim, tbl13.builder)
    local hotkey7 = group3:hotkey("\12<gray>\12<func> \rEdge yaw")
    hotkeys.edgeyaw = hotkey7:depend(tbl13.antiaim, tbl13.builder)
  end
  tbl12.visuals.stubs = tbl12.visuals.stubs or {}
  do
    local stubs = tbl12.visuals.stubs
    local checkbox7 = group3:checkbox("\12<gray>\12<func> \rManual Arrows")
    stubs.manual_arrows = checkbox7:depend(tbl13.antiaim, tbl13.builder)
    local combobox4 = group3:combobox("\nmanual_arrows_style", {"First", "Second", "Third", "Fourth", "Fifth", "CS2"})
    stubs.manual_arrows_style = combobox4:depend(tbl13.antiaim, tbl13.builder, stubs.manual_arrows)
    local slider6 = group3:slider("\nmanual_arrows_offset", 30, 140, 55, true, "px", 1)
    stubs.manual_arrows_offset = slider6:depend(tbl13.antiaim, tbl13.builder, stubs.manual_arrows)
    local color_picker = group3:color_picker("\12<gray>\12<dot> \rColor\nmanual_arrows_color", 0, 200, 255, 255)
    stubs.manual_arrows_color = color_picker:depend(tbl13.antiaim, tbl13.builder, stubs.manual_arrows)
    local color_picker2 = group3:color_picker("\12<gray>\12<dot> \rColor\nmanual_arrows_cs2_color", 235, 90, 170, 255)
    stubs.manual_arrows_cs2_color = color_picker2:depend(tbl13.antiaim, tbl13.builder, stubs.manual_arrows)
    local color_picker3 = group3:color_picker("\12<gray>\12<dot> \rAccent Color\nmanual_arrows_ts_cl1", 175, 255, 0, 255)
    stubs.manual_arrows_ts_cl1 = color_picker3:depend(tbl13.antiaim, tbl13.builder, stubs.manual_arrows)
    local color_picker4 = group3:color_picker("\12<gray>\12<dot> \rDesync Color\nmanual_arrows_ts_cl2", 0, 200, 255, 255)
    stubs.manual_arrows_ts_cl2 = color_picker4:depend(tbl13.antiaim, tbl13.builder, stubs.manual_arrows)
  end
  tbl12.antiaim.gamesense = {}
  do
    local antiaim = tbl12.antiaim
    local combobox5 = group:combobox("\nantiaim_preset_condition", {unpack(tbl10)}, nil, false)
    antiaim.conditions = combobox5:depend(tbl13.antiaim, tbl13.builder_or_defensive)
  end
  if tbl11[tbl12.antiaim.conditions:get()] == nil then
    tbl12.antiaim.conditions:set(tbl10[1])
  end
  tbl12.builder = {}
  for k2, v17 in ipairs(tbl10) do
    local tbl28 = {tbl12.antiaim.conditions, v17}
    local tbl29 = {tbl13.antiaim, tbl13.builder, tbl28}
    local tbl30 = {spacers = {}}
    local spacers = tbl30.spacers
    -- deobfuscated and skadooshed by mr pompieru
    local label = group:label("\nspacer_yaw_" .. v17)
    spacers.yaw = label:depend(unpack(tbl29))
    tbl30.yaw = {}
    local yaw = tbl30.yaw
    local combobox6 = group:combobox("\12<gray>\12<func> \rYaw \nyaw_builder_type_" .. v17, {"Default", "Hidden"})
    yaw.builder_type = combobox6:depend(unpack(tbl29))
    local combobox7 = group:combobox("\nyaw_type_" .. v17, {"Solo", "Double"})
    yaw.type = combobox7:depend({yaw.builder_type, "Default"}, unpack(tbl29))
    local slider7 = group:slider("\nyaw_global_" .. v17, -180, 180, 0, true, "°", 1)
    yaw.global = slider7:depend({yaw.builder_type, "Default"}, {yaw.type, "Solo"}, unpack(tbl29))
    local slider8 = group:slider("\nyaw_left_" .. v17, -180, 180, 0, true, "°", 1)
    yaw.left = slider8:depend({yaw.builder_type, "Default"}, {yaw.type, "Double"}, unpack(tbl29))
    local slider9 = group:slider("\nyaw_left_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    yaw.left_randomize = slider9:depend({yaw.builder_type, "Default"}, {yaw.type, "Double"}, unpack(tbl29))
    local slider10 = group:slider("\nyaw_right_" .. v17, -180, 180, 0, true, "°", 1)
    yaw.right = slider10:depend({yaw.builder_type, "Default"}, {yaw.type, "Double"}, unpack(tbl29))
    local slider11 = group:slider("\nyaw_right_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    yaw.right_randomize = slider11:depend({yaw.builder_type, "Default"}, {yaw.type, "Double"}, unpack(tbl29))
    yaw.hidden = {}
    local hidden = yaw.hidden
    local combobox8 = group:combobox("\nhidden_yaw_mode_" .. v17, {"Static", "Side", "Side Reworked"})
    hidden.type = combobox8:depend({yaw.builder_type, "Hidden"}, unpack(tbl29))
    local slider12 = group:slider("\nhidden_yaw_static_" .. v17, -180, 180, 0, true, "°", 1)
    hidden.static = slider12:depend({yaw.builder_type, "Hidden"}, {hidden.type, "Static"}, unpack(tbl29))
    local slider13 = group:slider("\nhidden_yaw_left_" .. v17, -180, 180, 0, true, "°", 1)
    hidden.left = slider13:depend({yaw.builder_type, "Hidden"}, {hidden.type, "Side", "Side Reworked"}, unpack(tbl29))
    local slider14 = group:slider("\nhidden_yaw_right_" .. v17, -180, 180, 0, true, "°", 1)
    hidden.right = slider14:depend({yaw.builder_type, "Hidden"}, {hidden.type, "Side", "Side Reworked"}, unpack(tbl29))
    local spacers2 = tbl30.spacers
    local label2 = group:label("\nspacer_modifiers_" .. v17)
    spacers2.modifiers = label2:depend(unpack(tbl29))
    tbl30.yaw_modifiers = {}
    local yaw_modifiers = tbl30.yaw_modifiers
    local combobox9 = group:combobox("\12<gray>\12<func> \rModifiers \nyaw_modifier_builder_type_" .. v17, {"Default", "Hidden"})
    yaw_modifiers.builder_type = combobox9:depend(unpack(tbl29))
    local combobox10 = group:combobox("\nyaw_modifier_type_" .. v17, {"Off", "Center", "Random", "Spin", "Skitter"})
    yaw_modifiers.type = combobox10:depend({yaw_modifiers.builder_type, "Default"}, unpack(tbl29))
    local slider15 = group:slider("\nyaw_modifier_skitter_" .. v17, -180, 180, 0, true, "°", 1)
    yaw_modifiers.global = slider15:depend({yaw_modifiers.builder_type, "Default"}, {yaw_modifiers.type, "Skitter"}, unpack(tbl29))
    local combobox11 = group:combobox("\nyaw_modifier_values_" .. v17, {"Solo", "Double", "Custom"})
    yaw_modifiers.values = combobox11:depend({yaw_modifiers.builder_type, "Default"}, {yaw_modifiers.type, "Center", "Random", "Spin"}, unpack(tbl29))
    yaw_modifiers.switch = yaw_modifiers.values
    local slider16 = group:slider("\nyaw_modifier_solo_value_" .. v17, -180, 180, 0, true, "°", 1)
    yaw_modifiers.offset = slider16:depend({yaw_modifiers.builder_type, "Default"}, {yaw_modifiers.type, "Center", "Random", "Spin"}, {yaw_modifiers.values, "Solo"}, unpack(tbl29))
    local slider17 = group:slider("\nyaw_modifier_left_" .. v17, -180, 180, 0, true, "°", 1)
    yaw_modifiers.left = slider17:depend({yaw_modifiers.builder_type, "Default"}, {yaw_modifiers.type, "Center", "Random", "Spin"}, {yaw_modifiers.values, "Double"}, unpack(tbl29))
    local slider18 = group:slider("\nyaw_modifier_right_" .. v17, -180, 180, 0, true, "°", 1)
    yaw_modifiers.right = slider18:depend({yaw_modifiers.builder_type, "Default"}, {yaw_modifiers.type, "Center", "Random", "Spin"}, {yaw_modifiers.values, "Double"}, unpack(tbl29))
    yaw_modifiers.custom = {}
    local custom = yaw_modifiers.custom
    local slider19 = group:slider("\nyaw_modifier_custom_sliders_" .. v17, 2, 10, 3, true, "", 1)
    custom.count = slider19:depend({yaw_modifiers.builder_type, "Default"}, {yaw_modifiers.type, "Center", "Random", "Spin"}, {yaw_modifiers.values, "Custom"}, unpack(tbl29))
    custom.slots = {}
    for i5 = 1, 10 do
      custom.slots[i5] = group:slider("\12<gray>\12<dot> \r[" .. i5 .. "] \nyaw_modifier_custom_" .. i5 .. "_" .. v17, -180, 180, 0, true, "°", 1)
    end
    local slider20 = group:slider("\nyaw_modifier_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    yaw_modifiers.randomize = slider20:depend({yaw_modifiers.builder_type, "Default"}, {yaw_modifiers.type, "Center", "Random", "Spin"}, unpack(tbl29))
    yaw_modifiers.hidden = {}
    local hidden2 = yaw_modifiers.hidden
    local combobox12 = group:combobox("\nhidden_yaw_modifier_type_" .. v17, {"Center", "Random", "Spin", "Skitter", "Meta"})
    hidden2.type = combobox12:depend({yaw_modifiers.builder_type, "Hidden"}, unpack(tbl29))
    local slider21 = group:slider("\nhidden_yaw_modifier_skitter_" .. v17, -180, 180, 0, true, "°", 1)
    hidden2.global = slider21:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Skitter"}, unpack(tbl29))
    local combobox13 = group:combobox("\nhidden_yaw_modifier_values_" .. v17, {"Solo", "Double", "Custom"})
    hidden2.values = combobox13:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Center", "Random", "Spin"}, unpack(tbl29))
    local slider22 = group:slider("\nhidden_yaw_modifier_solo_value_" .. v17, -180, 180, 0, true, "°", 1)
    hidden2.offset = slider22:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Center", "Random", "Spin"}, {hidden2.values, "Solo"}, unpack(tbl29))
    local slider23 = group:slider("\nhidden_yaw_modifier_left_" .. v17, -180, 180, 0, true, "°", 1)
    hidden2.left = slider23:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Center", "Random", "Spin"}, {hidden2.values, "Double"}, unpack(tbl29))
    local slider24 = group:slider("\nhidden_yaw_modifier_right_" .. v17, -180, 180, 0, true, "°", 1)
    hidden2.right = slider24:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Center", "Random", "Spin"}, {hidden2.values, "Double"}, unpack(tbl29))
    hidden2.custom = {}
    local custom2 = hidden2.custom
    local slider25 = group:slider("\nhidden_yaw_modifier_custom_sliders_" .. v17, 2, 10, 3, true, "", 1)
    custom2.count = slider25:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Center", "Random", "Spin"}, {hidden2.values, "Custom"}, unpack(tbl29))
    custom2.slots = {}
    for i6 = 1, 10 do
      custom2.slots[i6] = group:slider("\12<gray>\12<dot> \r[" .. i6 .. "] \nhidden_yaw_modifier_custom_" .. i6 .. "_" .. v17, -180, 180, 0, true, "°", 1)
    end
    local combobox14 = group:combobox("\nhidden_yaw_modifier_meta_mode_" .. v17, {"2-Way", "3-Way", "5-Way"})
    hidden2.meta_mode = combobox14:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Meta"}, unpack(tbl29))
    local slider26 = group:slider("\nhidden_yaw_modifier_meta_offset_" .. v17, -180, 180, 0, true, "°", 1)
    hidden2.meta_offset = slider26:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Meta"}, unpack(tbl29))
    local slider27 = group:slider("\12<gray>\12<dot> \rCycle \nhidden_yaw_modifier_meta_delay_cycle_" .. v17, 0, 200, 12, true, "t", 1, {[0] = "Off"})
    hidden2.meta_delay_cycle = slider27:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Meta"}, unpack(tbl29))
    local slider28 = group:slider("\12<gray>\12<dot> \rTime \nhidden_yaw_modifier_meta_delay_time_" .. v17, 5, 30, 15, true, "t", 1)
    hidden2.meta_delay_time = slider28:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Meta"}, unpack(tbl29))
    local checkbox8 = group:checkbox("\12<gray>\12<dot> \rSafe Yaw \nhidden_yaw_modifier_meta_safe_yaw_" .. v17)
    hidden2.meta_safe_yaw = checkbox8:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Meta"}, unpack(tbl29))
    hidden2.meta_safe_yaw:set(true)
    local slider29 = group:slider("\nhidden_yaw_modifier_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    hidden2.randomize = slider29:depend({yaw_modifiers.builder_type, "Hidden"}, {hidden2.type, "Center", "Random", "Spin"}, unpack(tbl29))
    local spacers3 = tbl30.spacers
    local label3 = group:label("\nspacer_body_yaw_" .. v17)
    spacers3.body_yaw = label3:depend(unpack(tbl29))
    tbl30.body_yaw = {}
    -- deobfuscated and skadooshed by mr pompieru
    local body_yaw = tbl30.body_yaw
    local combobox15 = group:combobox("\12<gray>\12<func> \rBody Yaw \nbody_yaw_type_" .. v17, {"Off", "Static", "Opposite", "Jitter"})
    body_yaw.type = combobox15:depend(unpack(tbl29))
    body_yaw.value = group:slider("\nbody_yaw_value_" .. v17, -180, 180, 0, true, "°", 1)
    body_yaw.value:set_visible(false)
    tbl30.delay = {}
    local delay = tbl30.delay
    local tbl31 = {}
    for i7 = 1, #tbl29 do
      tbl31[i7] = tbl29[i7]
    end
    tbl31[#tbl31 + 1] = {tbl30.body_yaw.type, "Off", "Jitter"}
    local combobox16 = group:combobox("\ndelay_builder_type_" .. v17, {"Default", "Hidden"})
    delay.builder_type = combobox16:depend(unpack(tbl31))
    local combobox17 = group:combobox("\ndelay_mode_" .. v17, tbl19)
    delay.type = combobox17:depend({delay.builder_type, "Default"}, unpack(tbl31))
    delay.type:set("Default")
    local combobox18 = group:combobox("\ndelay_values_" .. v17, tbl20)
    delay.values = combobox18:depend({delay.builder_type, "Default"}, {delay.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, unpack(tbl31))
    local slider30 = group:slider("\ndelay_solo_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    delay.solo = slider30:depend({delay.builder_type, "Default"}, {delay.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {delay.values, "Solo"}, unpack(tbl31))
    delay.double = {}
    local double = delay.double
    local slider31 = group:slider("\ndelay_double_left_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    double.left = slider31:depend({delay.builder_type, "Default"}, {delay.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {delay.values, "Double"}, unpack(tbl31))
    local slider32 = group:slider("\ndelay_double_right_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    double.right = slider32:depend({delay.builder_type, "Default"}, {delay.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {delay.values, "Double"}, unpack(tbl31))
    local slider33 = group:slider("\ndelay_double_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    double.randomize = slider33:depend({delay.builder_type, "Default"}, {delay.type, "Default", "Smart", "Fluctuate", "Random"}, {delay.values, "Double"}, unpack(tbl31))
    delay.custom = {}
    local custom3 = delay.custom
    local slider34 = group:slider("\ndelay_custom_sliders_" .. v17, 2, 10, 3, true, "", 1)
    custom3.count = slider34:depend({delay.builder_type, "Default"}, {delay.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {delay.values, "Custom"}, unpack(tbl31))
    custom3.slots = {}
    for i8 = 1, 10 do
      custom3.slots[i8] = group:slider("\12<gray>\12<dot> \r[" .. i8 .. "] \ndelay_custom_" .. i8 .. "_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    end
    local slider35 = group:slider("\12<gray>\12<dot> \rRandomize \ndelay_custom_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    custom3.randomize = slider35:depend({delay.builder_type, "Default"}, {delay.type, "Default", "Smart", "Fluctuate", "Random"}, {delay.values, "Custom"}, unpack(tbl31))
    delay.hidden = {}
    local hidden3 = delay.hidden
    local combobox19 = group:combobox("\nhidden_delay_mode_" .. v17, tbl19)
    hidden3.type = combobox19:depend({delay.builder_type, "Hidden"}, unpack(tbl31))
    hidden3.type:set("Default")
    local combobox20 = group:combobox("\nhidden_delay_values_" .. v17, tbl20)
    hidden3.values = combobox20:depend({delay.builder_type, "Hidden"}, {hidden3.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, unpack(tbl31))
    local slider36 = group:slider("\nhidden_delay_solo_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    hidden3.solo = slider36:depend({delay.builder_type, "Hidden"}, {hidden3.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {hidden3.values, "Solo"}, unpack(tbl31))
    hidden3.double = {}
    local double2 = hidden3.double
    local slider37 = group:slider("\nhidden_delay_double_left_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    double2.left = slider37:depend({delay.builder_type, "Hidden"}, {hidden3.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {hidden3.values, "Double"}, unpack(tbl31))
    local slider38 = group:slider("\nhidden_delay_double_right_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    double2.right = slider38:depend({delay.builder_type, "Hidden"}, {hidden3.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {hidden3.values, "Double"}, unpack(tbl31))
    local slider39 = group:slider("\nhidden_delay_double_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    double2.randomize = slider39:depend({delay.builder_type, "Hidden"}, {hidden3.type, "Default", "Smart", "Fluctuate", "Random"}, {hidden3.values, "Double"}, unpack(tbl31))
    hidden3.custom = {}
    local custom4 = hidden3.custom
    local slider40 = group:slider("\nhidden_delay_custom_sliders_" .. v17, 2, 10, 3, true, "", 1)
    custom4.count = slider40:depend({delay.builder_type, "Hidden"}, {hidden3.type, "Default", "Smart", "Fluctuate", "Random", "Timing"}, {hidden3.values, "Custom"}, unpack(tbl31))
    custom4.slots = {}
    for i9 = 1, 10 do
      custom4.slots[i9] = group:slider("\12<gray>\12<dot> \r[" .. i9 .. "] \nhidden_delay_custom_" .. i9 .. "_" .. v17, 1, 16, 1, true, "", 1, tbl21)
    end
    local slider41 = group:slider("\12<gray>\12<dot> \rRandomize \nhidden_delay_custom_randomize_" .. v17, 0, 100, 0, true, "%", 1)
    custom4.randomize = slider41:depend({delay.builder_type, "Hidden"}, {hidden3.type, "Default", "Smart", "Fluctuate", "Random"}, {hidden3.values, "Custom"}, unpack(tbl31))
    tbl15[#tbl15 + 1] = {state_name = v17, delay = tbl30.delay, builder_type = tbl30.delay.builder_type}
    tbl16[#tbl16 + 1] = {state_name = v17, delay = tbl30.delay.hidden, builder_type = tbl30.delay.builder_type}
    tbl17[#tbl17 + 1] = {state_name = v17, modifiers = tbl30.yaw_modifiers}
    tbl18[#tbl18 + 1] = {
      state_name = v17,
      modifiers = tbl30.yaw_modifiers.hidden,
      builder_type = tbl30.yaw_modifiers.builder_type
    }
    local spacers4 = tbl30.spacers
    local label4 = group:label("\nspacer_force_defensive_" .. v17)
    spacers4.force_defensive = label4:depend(unpack(tbl29))
    local multiselect5 = group:multiselect("\12<gray>\12<func>\r Force Defensive\nforce_defensive_" .. v17, {"Double tap", "On shot anti-aim"})
    tbl30.force_defensive = multiselect5:depend(tbl13.antiaim, tbl13.builder_or_defensive, tbl28)
    local combobox21 = group:combobox("\ninvalid_tick_cleaner_" .. v17, {"Skeet", "Remove Backtrack"})
    tbl30.invalid_tick_cleaner = combobox21:depend(tbl13.antiaim, tbl13.builder_or_defensive, tbl28)
    tbl12.builder[v17] = tbl30
  end
  tbl12.defensive = {}
  for k3, v18 in ipairs(tbl10) do
    local tbl32 = {tbl13.antiaim, tbl13.defensive, {tbl12.antiaim.conditions, v18}}
    local checkbox9 = group:checkbox("\nToggle Builder \nD_" .. v18)
    local slider42 = group:slider("\ndefensive_duration" .. v18, 1, 15, 15, true, "t", 1, {[15] = "Maximum"})
    local combobox22 = group2:combobox("\11Pitch\ndefensive_pitch_mode" .. v18, {"Disabled", "Custom", "Double", "Spin", "Sway", "Fluctuate", "Refraction", "Up Switch"})
    local slider43 = group2:slider("\nPitch value\ndefensive_pitch_static_value" .. v18, -89, 89, 0, true, "°")
    local slider44 = group2:slider("\nPitch left\ndefensive_pitch_left_value" .. v18, -89, 89, 0, true, "°")
    local slider45 = group2:slider("\nPitch right\ndefensive_pitch_right_value" .. v18, -89, 89, 0, true, "°")
    local slider46 = group2:slider("\nPitch left delay\ndefensive_pitch_left_delay_value" .. v18, -89, 89, 0, true, "°")
    local slider47 = group2:slider("\nPitch right delay\ndefensive_pitch_right_delay_value" .. v18, -89, 89, 0, true, "°")
    local slider48 = group2:slider("\nPitch double delay\ndefensive_pitch_delay" .. v18, 1, 16, 1, true, "t")
    local slider49 = group2:slider("\nPitch spin left\ndefensive_pitch_spin_left_value" .. v18, -89, 89, -89, true, "°")
    local slider50 = group2:slider("\nPitch spin right\ndefensive_pitch_spin_right_value" .. v18, -89, 89, 89, true, "°")
    -- deobfuscated and skadooshed by mr pompieru
    local slider51 = group2:slider("\nPitch spin speed\ndefensive_pitch_spin_speed" .. v18, 1, 15, 6, true, "t")
    local slider52 = group2:slider("\nPitch sway left\ndefensive_pitch_sway_left_value" .. v18, -89, 89, -89, true, "°")
    local slider53 = group2:slider("\nPitch sway right\ndefensive_pitch_sway_right_value" .. v18, -89, 89, 89, true, "°")
    local slider54 = group2:slider("\nPitch sway speed\ndefensive_pitch_sway_speed" .. v18, 1, 15, 6, true, "t")
    local slider55 = group2:slider("\nFluctuate value 1\ndefensive_pitch_fluctuate_value1" .. v18, -89, 89, 0, true, "°", 1, {[0] = "Off"})
    local slider56 = group2:slider("\nFluctuate value 2\ndefensive_pitch_fluctuate_value2" .. v18, -89, 89, 0, true, "°", 1, {[0] = "Off"})
    local slider57 = group2:slider("\nPer tick\ndefensive_pitch_fluctuate_speed" .. v18, 0, 14, 0, true, "t", 1, {[0] = "Off"})
    local combobox23 = group2:combobox("\nFluctuate mode\ndefensive_pitch_fluctuate_mode" .. v18, {"Sinus", "Lerp"})
    local slider58 = group2:slider("\nDEFENSIVE_PITCHUPREFRACTION" .. v18, -89, 89, 0, true, "°")
    local slider59 = group2:slider("\nDEFENSIVE_PITCHDOWNREFRACTION" .. v18, -89, 89, 0, true, "°")
    local slider60 = group2:slider("\nDEFENSIVE_SPINREFRACTION" .. v18, -89, 89, 0, true, "°")
    local slider61 = group2:slider("\nDEFENSIVE_PITCHTIMER" .. v18, 1, 20, 1, true, "sec", 0.1)
    local combobox24 = group3:combobox("\11Yaw\ndefensive_yaw_mode" .. v18, {"Disabled", "Custom", "Double", "Spin", "Sway", "Zurab", "Distortion", "Refraction", "Delayed"})
    local slider62 = group3:slider("\nYaw value\ndefensive_yaw_static_value" .. v18, -180, 180, 0, true, "°")
    local slider63 = group3:slider("\nYaw left\ndefensive_yaw_left_value" .. v18, -180, 180, 0, true, "°")
    local slider64 = group3:slider("\nYaw right\ndefensive_yaw_right_value" .. v18, -180, 180, 0, true, "°")
    local slider65 = group3:slider("\nYaw double delay\ndefensive_yaw_delay" .. v18, 1, 16, 1, true, "", 1, tbl21)
    local slider66 = group3:slider("\nYaw speed\ndefensive_yaw_spin_speed" .. v18, 1, 15, 6, true, "t")
    local slider67 = group3:slider("\nYaw spin left\ndefensive_yaw_spin_left_value" .. v18, -180, 180, -180, true, "°")
    local slider68 = group3:slider("\nYaw spin right\ndefensive_yaw_spin_right_value" .. v18, -180, 180, 180, true, "°")
    local slider69 = group3:slider("\nYaw sway speed\ndefensive_yaw_sway_speed" .. v18, 1, 15, 6, true, "t")
    local slider70 = group3:slider("\nYaw sway left\ndefensive_yaw_sway_left_value" .. v18, -180, 180, -180, true, "°")
    local slider71 = group3:slider("\nYaw sway right\ndefensive_yaw_sway_right_value" .. v18, -180, 180, 180, true, "°")
    local slider72 = group3:slider("\nYaw zurab range\ndefensive_yaw_zurab_range" .. v18, 0, 180, 60, true, "°")
    local slider73 = group3:slider("\nYaw zurab speed\ndefensive_yaw_zurab_speed" .. v18, 1, 20, 8, true, "t")
    local slider74 = group3:slider("\nDistortion yaw\ndefensive_yaw_distortion" .. v18, -180, 180, 0, true, "°", 1, {[0] = "Off"})
    local slider75 = group3:slider("\nDistortion randomize\ndefensive_yaw_distortion_randomize" .. v18, 0, 100, 0, true, "%", 1, {[0] = "Off"})
    local slider76 = group3:slider("\nDistortion +\ndefensive_yaw_distortion_plus" .. v18, 0, 90, 0, true, "+°", 1, {[0] = "Off"})
    local slider77 = group3:slider("\nDistortion -\ndefensive_yaw_distortion_minus" .. v18, -90, 0, 0, true, "-°", 1, {[0] = "Off"})
    local slider78 = group3:slider("\nDEFENSIVE_LEFTREFRACTION" .. v18, -180, 180, 0, true, "°")
    local slider79 = group3:slider("\nDEFENSIVE_RIGHTREFRACTION" .. v18, -180, 180, 0, true, "°")
    local slider80 = group3:slider("\nDEFENSIVE_SPINREFRACTION" .. v18, -180, 180, 0, true, "°")
    local slider81 = group3:slider("\nDEFENSIVE_YAWTIMER" .. v18, 1, 20, 1, true, "sec", 0.1)
    local slider82 = group3:slider("\nYaw delayed left\ndefensive_yaw_delayed_left" .. v18, -180, 180, 0, true, "°", 1)
    local slider83 = group3:slider("\nYaw delayed right\ndefensive_yaw_delayed_right" .. v18, -180, 180, 0, true, "°", 1)
    local slider84 = group3:slider("\nYaw delayed delay\ndefensive_yaw_delayed_delay" .. v18, 1, 8, 6, true, "t", 1)
    local slider85 = group3:slider("\nYaw delayed randomize\ndefensive_yaw_delayed_randomize" .. v18, 0, 180, 0, true, "°", 1, {[0] = "Off"})
    local tbl33 = {
      toggle_builder = checkbox9:depend(unpack(tbl32)),
      duration = slider42:depend(unpack(tbl32)),
      def_pitch = combobox22:depend(unpack(tbl32)),
      def_pitch_static_value = slider43:depend(unpack(tbl32)),
      def_pitch_left_value = slider44:depend(unpack(tbl32)),
      def_pitch_right_value = slider45:depend(unpack(tbl32)),
      def_pitch_left_delay_value = slider46:depend(unpack(tbl32)),
      def_pitch_right_delay_value = slider47:depend(unpack(tbl32)),
      def_pitch_delay = slider48:depend(unpack(tbl32)),
      def_pitch_spin_left_value = slider49:depend(unpack(tbl32)),
      def_pitch_spin_right_value = slider50:depend(unpack(tbl32)),
      def_pitch_spin_speed = slider51:depend(unpack(tbl32)),
      def_pitch_sway_left_value = slider52:depend(unpack(tbl32)),
      def_pitch_sway_right_value = slider53:depend(unpack(tbl32)),
      def_pitch_sway_speed = slider54:depend(unpack(tbl32)),
      def_pitch_fluctuate_value1 = slider55:depend(unpack(tbl32)),
      def_pitch_fluctuate_value2 = slider56:depend(unpack(tbl32)),
      def_pitch_fluctuate_speed = slider57:depend(unpack(tbl32)),
      def_pitch_fluctuate_mode = combobox23:depend(unpack(tbl32)),
      def_pitch_refraction_up = slider58:depend(unpack(tbl32)),
      def_pitch_refraction_down = slider59:depend(unpack(tbl32)),
      def_pitch_refraction_spin = slider60:depend(unpack(tbl32)),
      def_pitch_refraction_timer = slider61:depend(unpack(tbl32)),
      def_pitch_separator = group:label("\n"),
      def_yaw = combobox24:depend(unpack(tbl32)),
      def_yaw_static_value = slider62:depend(unpack(tbl32)),
      def_yaw_left_value = slider63:depend(unpack(tbl32)),
      def_yaw_right_value = slider64:depend(unpack(tbl32)),
      def_yaw_delay = slider65:depend(unpack(tbl32)),
      def_yaw_spin_speed = slider66:depend(unpack(tbl32)),
      def_yaw_spin_left_value = slider67:depend(unpack(tbl32)),
      def_yaw_spin_right_value = slider68:depend(unpack(tbl32)),
      def_yaw_sway_speed = slider69:depend(unpack(tbl32)),
      def_yaw_sway_left_value = slider70:depend(unpack(tbl32)),
      def_yaw_sway_right_value = slider71:depend(unpack(tbl32)),
      def_yaw_zurab_range = slider72:depend(unpack(tbl32)),
      def_yaw_zurab_speed = slider73:depend(unpack(tbl32)),
      def_yaw_distortion = slider74:depend(unpack(tbl32)),
      def_yaw_distortion_randomize = slider75:depend(unpack(tbl32)),
      def_yaw_distortion_plus = slider76:depend(unpack(tbl32)),
      def_yaw_distortion_minus = slider77:depend(unpack(tbl32)),
      def_yaw_refraction_left = slider78:depend(unpack(tbl32)),
      def_yaw_refraction_right = slider79:depend(unpack(tbl32)),
      def_yaw_refraction_spin = slider80:depend(unpack(tbl32)),
      def_yaw_refraction_timer = slider81:depend(unpack(tbl32)),
      def_yaw_delayed_left = slider82:depend(unpack(tbl32)),
      def_yaw_delayed_right = slider83:depend(unpack(tbl32)),
      def_yaw_delayed_delay = slider84:depend(unpack(tbl32)),
      def_yaw_delayed_randomize = slider85:depend(unpack(tbl32))
    }
    tbl12.defensive[v18] = tbl33
  end
  for k4, v19 in ipairs(tbl10) do
    local v20 = tbl12.defensive[v19]
    local tbl34 = {tbl12.antiaim.conditions, v19}
    if v20.def_pitch:get() == "Left ~ Right" then
      v20.def_pitch:set("Double")
    end
    if v20.def_pitch:get() == "Delay" then
    -- deobfuscated and skadooshed by mr pompieru
      v20.def_pitch:set("Double")
    end
    if v20.def_yaw:get() == "Left ~ Right" then
      v20.def_yaw:set("Double")
    end
    if v20.def_yaw:get() == "Delay" then
      v20.def_yaw:set("Delayed")
    end
    v20.toggle_builder:depend(tbl13.antiaim, tbl13.defensive, tbl34)
    v20.duration:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true})
    v20.def_pitch:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true})
    v20.def_pitch_static_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Custom"})
    v20.def_pitch_left_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Double"})
    v20.def_pitch_right_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Double"})
    v20.def_pitch_left_delay_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Delay"})
    v20.def_pitch_right_delay_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Delay"})
    v20.def_pitch_delay:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Delay"})
    v20.def_pitch_spin_left_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Spin"})
    v20.def_pitch_spin_right_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Spin"})
    v20.def_pitch_spin_speed:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Spin"})
    v20.def_pitch_sway_left_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Sway"})
    v20.def_pitch_sway_right_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Sway"})
    v20.def_pitch_sway_speed:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Sway"})
    v20.def_pitch_fluctuate_value1:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Fluctuate"})
    v20.def_pitch_fluctuate_value2:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Fluctuate"})
    v20.def_pitch_fluctuate_speed:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Fluctuate"})
    v20.def_pitch_fluctuate_mode:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Fluctuate"})
    v20.def_pitch_refraction_up:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Refraction"})
    v20.def_pitch_refraction_down:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Refraction"})
    v20.def_pitch_refraction_spin:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Refraction"})
    v20.def_pitch_refraction_timer:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_pitch, "Refraction"})
    v20.def_pitch_separator:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true})
    v20.def_yaw:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true})
    v20.def_yaw_static_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Custom"})
    v20.def_yaw_left_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Double"})
    v20.def_yaw_right_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Double"})
    v20.def_yaw_delay:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Double"})
    v20.def_yaw_spin_speed:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Spin"})
    v20.def_yaw_spin_left_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Spin"})
    v20.def_yaw_spin_right_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Spin"})
    v20.def_yaw_sway_speed:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Sway"})
    v20.def_yaw_sway_left_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Sway"})
    v20.def_yaw_sway_right_value:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Sway"})
    v20.def_yaw_zurab_range:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Zurab"})
    v20.def_yaw_zurab_speed:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Zurab"})
    v20.def_yaw_distortion:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Distortion"})
    v20.def_yaw_distortion_randomize:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Distortion"})
    v20.def_yaw_distortion_plus:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Distortion"})
    v20.def_yaw_distortion_minus:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Distortion"})
    v20.def_yaw_refraction_left:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Refraction"})
    v20.def_yaw_refraction_right:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Refraction"})
    v20.def_yaw_refraction_spin:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Refraction"})
    v20.def_yaw_refraction_timer:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Refraction"})
    v20.def_yaw_delayed_left:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Delayed"})
    v20.def_yaw_delayed_right:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Delayed"})
    v20.def_yaw_delayed_delay:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Delayed"})
    v20.def_yaw_delayed_randomize:depend(tbl13.antiaim, tbl13.defensive, tbl34, {v20.toggle_builder, true}, {v20.def_yaw, "Delayed"})
  end
  tbl12.visuals.stubs = tbl12.visuals.stubs or {}
  do
    local stubs2 = tbl12.visuals.stubs
    local checkbox10 = group2:checkbox("\12<gray>\12<func> \rWatermark")
    stubs2.watermark = checkbox10:depend(tbl13.visuals)
    local combobox25 = group2:combobox("\nwatermark_style", {"CS2", "Supremacy"})
    stubs2.watermark_style = combobox25:depend(tbl13.visuals, stubs2.watermark)
    local multiselect6 = group2:multiselect("\nwatermark_display", {"FPS", "Ping", "K/D ratio", "Clock"})
    stubs2.watermark_display = multiselect6:depend(tbl13.visuals, stubs2.watermark, {stubs2.watermark_style, "CS2"})
    local color_picker5 = group2:color_picker("\12<gray>\12<dot> \rAccent Color\nwatermark_accent_color", 186, 255, 15, 255)
    stubs2.watermark_accent_color = color_picker5:depend(tbl13.visuals, stubs2.watermark, {stubs2.watermark_style, "CS2"})
    local combobox26 = group2:combobox("\nwatermark_position", {"Top Left", "Top Center", "Top Right", "Bottom Left", "Bottom Center", "Bottom Right"})
    stubs2.watermark_position = combobox26:depend(tbl13.visuals, stubs2.watermark)
    local slider86 = group2:slider("\nwatermark_cs2_gradient", 0, 255, 110, true, "", 1)
    stubs2.watermark_cs2_gradient = slider86:depend(tbl13.visuals, stubs2.watermark, {stubs2.watermark_style, "CS2"})
    local checkbox11 = group2:checkbox("\12<gray>\12<func> \rCrosshair Indicators")
    stubs2.feature_indicators = checkbox11:depend(tbl13.visuals)
    local slider87 = group2:slider("\nfeature_indicators_offset", -120, 120, 25, true, "px", 1)
    stubs2.feature_indicators_offset = slider87:depend(tbl13.visuals, stubs2.feature_indicators)
    local checkbox12 = group2:checkbox("\12<gray>\12<func> \rDamage Indicator", {255, 255, 255, 255})
    stubs2.damage_indicator = checkbox12:depend(tbl13.visuals)
    local checkbox13 = group2:checkbox("\12<gray>\12<func> \rFeature Indicators")
    stubs2.native_indicators = checkbox13:depend(tbl13.visuals)
    local slider88 = group2:slider("\nnative_indicators_gradient", 0, 255, 110, true, "", 1)
    stubs2.native_indicators_gradient = slider88:depend(tbl13.visuals, stubs2.native_indicators)
    local checkbox14 = group2:checkbox("\12<gray>\12<func> \rAimbot Logs")
    stubs2.aimbot_logs = checkbox14:depend(tbl13.visuals)
    local label5 = group2:label("\12<gray>\12<dot> \rHit")
    stubs2.aimbot_logs_hit_label = label5:depend(tbl13.visuals, stubs2.aimbot_logs)
    local color_picker6 = group2:color_picker("\naimbot_logs_hit_color", 186, 255, 15, 255)
    stubs2.aimbot_logs_hit_color = color_picker6:depend(tbl13.visuals, stubs2.aimbot_logs)
    local label6 = group2:label("\12<gray>\12<dot> \rMiss")
    stubs2.aimbot_logs_miss_label = label6:depend(tbl13.visuals, stubs2.aimbot_logs)
    local color_picker7 = group2:color_picker("\naimbot_logs_miss_color", 228, 83, 78, 255)
    stubs2.aimbot_logs_miss_color = color_picker7:depend(tbl13.visuals, stubs2.aimbot_logs)
    local label7 = group2:label("\12<gray>\12<dot> \rGot Hit")
    stubs2.aimbot_logs_got_label = label7:depend(tbl13.visuals, stubs2.aimbot_logs)
    local color_picker8 = group2:color_picker("\naimbot_logs_got_color", 201, 178, 88, 255)
    stubs2.aimbot_logs_got_color = color_picker8:depend(tbl13.visuals, stubs2.aimbot_logs)
    -- deobfuscated and skadooshed by mr pompieru
    local slider89 = group2:slider("\naimbot_logs_gradient", 0, 255, 95, true, "", 1)
    stubs2.aimbot_logs_gradient = slider89:depend(tbl13.visuals, stubs2.aimbot_logs)
  end
  tbl12.visuals.animations = {}
  do
    local animations = tbl12.visuals.animations
    local checkbox15 = group:checkbox("\12<gray>\12<func> \rAnimations\n")
    animations.enabled = checkbox15:depend(tbl13.visuals)
    local label8 = group:label("\nanimations_enabled_spacer")
    animations.enabled_spacer = label8:depend(tbl13.visuals, animations.enabled)
    local combobox27 = group:combobox("\12<gray>\12<dot> \rAir legs\nanimations_air_legs", {"Off", "Static", "Moonwalk", "Kangaroo"})
    animations.air_legs = combobox27:depend(tbl13.visuals, animations.enabled)
    local slider90 = group:slider("\nanimations_air_legs_weight", 0, 100, 100, true, "%", 1)
    animations.air_legs_weight = slider90:depend(tbl13.visuals, animations.enabled, {animations.air_legs, "Static"})
    local label9 = group:label("\nanimations_air_legs_spacer")
    animations.air_legs_spacer = label9:depend(tbl13.visuals, animations.enabled)
    local combobox28 = group:combobox("\12<gray>\12<dot> \rGround legs\nanimations_ground_legs", {"Off", "Static", "Jitter", "Moonwalk", "Kangaroo", "Jitter[2]"})
    animations.ground_legs = combobox28:depend(tbl13.visuals, animations.enabled)
    local slider91 = group:slider("\nanimations_legs_offset_1", 0, 100, 100, true, "", 1)
    animations.legs_offset_1 = slider91:depend(tbl13.visuals, animations.enabled, {animations.ground_legs, "Jitter", "Jitter[2]"})
    local slider92 = group:slider("\nanimations_legs_offset_2", 0, 100, 100, true, "", 1)
    animations.legs_offset_2 = slider92:depend(tbl13.visuals, animations.enabled, {animations.ground_legs, "Jitter", "Jitter[2]"})
    local slider93 = group:slider("\nanimations_legs_jitter_time", 1, 8, 2, true, "t", 1)
    animations.legs_jitter_time = slider93:depend(tbl13.visuals, animations.enabled, {animations.ground_legs, "Jitter"})
    local label10 = group:label("\nanimations_legs_jitter_time_spacer")
    animations.legs_jitter_time_spacer = label10:depend(tbl13.visuals, animations.enabled, {animations.ground_legs, "Jitter"})
    local multiselect7 = group:multiselect("\nanimations_options", {"Lean", "Smooth"})
    animations.options = multiselect7:depend(tbl13.visuals, animations.enabled)
    local slider94 = group:slider("\nanimations_move_lean", -1, 100, -1, true, "%", 1, {[-1] = "Off"})
    animations.move_lean = slider94:depend(tbl13.visuals, animations.enabled, {animations.options, "Lean"})
  end
  do
    local visuals = tbl12.visuals
    local checkbox16 = group3:checkbox("\12<gray>\12<func> \rFast Ladder")
    visuals.fast_ladder = checkbox16:depend(tbl13.visuals)
  end
  do
    local visuals2 = tbl12.visuals
    local checkbox17 = group3:checkbox("\12<gray>\12<func> \rFPS Optimization")
    visuals2.fps_optimization = checkbox17:depend(tbl13.visuals)
  end
  do
    local visuals3 = tbl12.visuals
    local multiselect8 = group3:multiselect("\nfps_optimization_options", {"3D Sky", "Fog", "Shadows", "Blood", "Decals", "Bloom", "Other"})
    visuals3.fps_optimization_options = multiselect8:depend(tbl13.visuals, tbl12.visuals.fps_optimization)
  end
  tbl12.visuals.widgets = {}
  do
    local widgets = tbl12.visuals.widgets
    local checkbox18 = group3:checkbox("\12<gray>\12<func> \rAspect Ratio")
    widgets.aspect_ratio = checkbox18:depend(tbl13.visuals)
    local slider95 = group3:slider("\naspect_ratio_value", 49, 200, 49, true, "", 0.01, {
      [49] = "Off",
      [160] = "16:10",
      [180] = "16:9",
      [125] = "5:4",
      [133] = "4:3",
      [150] = "3:2",
      [200] = "21:9"
    })
    widgets.aspect_ratio_value = slider95:depend(tbl13.visuals, widgets.aspect_ratio)
    local checkbox19 = group3:checkbox("\12<gray>\12<func> \rThirdperson")
    widgets.thirdperson = checkbox19:depend(tbl13.visuals)
    local slider96 = group3:slider("\nthirdperson_distance", 10, 200, 100, true, "ft", 1)
    widgets.thirdperson_distance = slider96:depend(tbl13.visuals, widgets.thirdperson)
    local checkbox20 = group3:checkbox("\12<gray>\12<func> \rViewmodel")
    widgets.viewmodel = checkbox20:depend(tbl13.visuals)
    local slider97 = group3:slider("\12<gray>\12<dot> \rFov", 0, 1000, 680, true, "°", 0.1)
    widgets.viewmodel_fov = slider97:depend(tbl13.visuals, widgets.viewmodel)
    local slider98 = group3:slider("\12<gray>\12<dot> \rX", -100, 100, 0, true, "", 0.1)
    widgets.viewmodel_offset_x = slider98:depend(tbl13.visuals, widgets.viewmodel)
    local slider99 = group3:slider("\12<gray>\12<dot> \rY", -100, 100, 0, true, "", 0.1)
    widgets.viewmodel_offset_y = slider99:depend(tbl13.visuals, widgets.viewmodel)
    local slider100 = group3:slider("\12<gray>\12<dot> \rZ", -100, 100, 0, true, "", 0.1)
    widgets.viewmodel_offset_z = slider100:depend(tbl13.visuals, widgets.viewmodel)
    local multiselect9 = group3:multiselect("\nviewmodel_options", {"CSS Animation", "CS2 Viewmodel Scope", "Opposite Knife"})
    widgets.viewmodel_options = multiselect9:depend(tbl13.visuals, widgets.viewmodel)
    local v21 = cvar.r_aspectratio and (cvar.r_aspectratio:get_float() or 0) or 0
    local v22 = cvar.cam_idealdist and (cvar.cam_idealdist:get_int() or 150) or 150
    local v23 = cvar.c_mindistance and (cvar.c_mindistance:get_int() or 10) or 10
    local v24 = cvar.c_maxdistance and (cvar.c_maxdistance:get_int() or 200) or 200
    local cl_bobup = cvar.cl_bobup
    local cl_bobamt_lat = cvar.cl_bobamt_lat
    local cl_bobamt_vert = cvar.cl_bobamt_vert
    local cl_righthand = cvar.cl_righthand
    local v25 = 0
    local tbl35 = {}
    local v26 = false
    local v27 = false
    local v28 = false
    local function fn27()
      if cvar.r_aspectratio == nil then
        return
      end
      if not widgets.aspect_ratio:get() or not (49 < widgets.aspect_ratio_value:get()) then
        cvar.r_aspectratio:set_float(v21)
      else
    -- deobfuscated and skadooshed by mr pompieru
        cvar.r_aspectratio:set_float(widgets.aspect_ratio_value:get() * 0.01)
      end
    end
    local function fn28()
      if cvar.cam_idealdist == nil then
        return
      end
      if widgets.thirdperson:get() then
        cvar.cam_idealdist:set_int(widgets.thirdperson_distance:get())
        if cvar.c_mindistance ~= nil then
          cvar.c_mindistance:set_int(10)
        end
        if cvar.c_maxdistance ~= nil then
          cvar.c_maxdistance:set_int(200)
        end
      else
        cvar.cam_idealdist:set_int(v22)
        if cvar.c_mindistance ~= nil then
          cvar.c_mindistance:set_int(v23)
        end
        if cvar.c_maxdistance ~= nil then
          cvar.c_maxdistance:set_int(v24)
        end
      end
    end
    local function fn29(arg12, arg2)
      if arg12 ~= nil then
        return tonumber(arg12:get_string()) or arg12:get_float() or arg2
      end
      return arg2
    end
    local function fn30(arg1_2)
      local v51 = arg1_2:get()
      if type(v51) ~= "number" then
        return 0
      end
      return tbl4.round(v51 / 10) * 10
    end
    local function fn31(arg12)
      local v51 = fn30(arg12)
      if arg12:get() == v51 then
        return false
      end
      arg12:set(v51)
      return true
    end
    local function fn32()
      for i10 = 1, #tbl35 do
        local v51 = csgo_weapons[tbl35[i10]]
        if v51 ~= nil then
          if v51.raw ~= nil then
            v51.raw.hide_view_model_zoomed = true
          end
        end
      end
      for i11 = #tbl35, 1, -1 do
        tbl35[i11] = nil
      end
    end
    local function fn33(arg12)
      if arg12 == nil or arg12.raw == nil then
        return
      end
      if arg12.raw.hide_view_model_zoomed then
        arg12.raw.hide_view_model_zoomed = false
        tbl35[#tbl35 + 1] = arg12.idx
        return
      end
    end
    local function fn34()
      local v51 = arg1[32]()
      if v51 == nil or not arg1[50](v51) then
        return nil
      end
      local v52 = arg1[37](v51)
      if v52 ~= nil then
        return csgo_weapons(v52)
      end
      return nil
    end
    local function fn35(arg12)
      if cl_righthand == nil then
        return
      end
      if widgets.viewmodel_options:get("Opposite Knife") and arg12 ~= nil then
        local is_string = cl_righthand:get_string() == "1"
        local v51 = arg12.type == "knife"
        if is_string then
          cl_righthand:set_raw_int(v51 and 0 or 1)
        else
          cl_righthand:set_raw_int(v51 and 1 or 0)
        end
        v28 = true
      elseif v28 then
        cl_righthand:set_int(cl_righthand:get_string() == "1" and 1 or 0)
        v28 = false
      end
    end
    local function fn36(arg12)
      local v51 = arg1[32]()
      if v51 == nil or not arg1[50](v51) then
        fn32()
        v25 = 0
        return nil, nil, nil
      end
      local v52 = fn30(widgets.viewmodel_offset_x) * 0.1
      local v53 = fn30(widgets.viewmodel_offset_y) * 0.1
      local v54 = fn30(widgets.viewmodel_offset_z) * 0.1
      local viewmodel_options = widgets.viewmodel_options:get("CSS Animation")
      local viewmodel_options2 = widgets.viewmodel_options:get("CS2 Viewmodel Scope")
      if viewmodel_options then
        local v55 = vector2(arg1[47](v51, "m_vecVelocity"))
        local v56 = arg1[162](1, v55:length() / 300)
        if cl_bobup ~= nil then
          cl_bobup:set_raw_int(0)
        end
        if cl_bobamt_lat ~= nil then
          cl_bobamt_lat:set_raw_float(0)
        end
        if cl_bobamt_vert ~= nil then
          cl_bobamt_vert:set_raw_float(0)
        end
        if cvar.viewmodel_offset_y ~= nil then
          cvar.viewmodel_offset_y:set_raw_float(v53)
        end
        if cvar.viewmodel_offset_z ~= nil then
          cvar.viewmodel_offset_z:set_raw_float(v54)
        end
        v53 = v53 + arg1[163](arg1[30]() * 6) * v56 * 0.8
        v54 = v54 + arg1[163](arg1[30]() * 3) * v56 * 0.2
        v27 = true
      elseif v27 then
        if cl_bobup ~= nil then
          cl_bobup:set_float(fn29(cl_bobup, 0))
        end
        if cl_bobamt_lat ~= nil then
          cl_bobamt_lat:set_float(fn29(cl_bobamt_lat, 0))
        end
        if cl_bobamt_vert ~= nil then
          cl_bobamt_vert:set_float(fn29(cl_bobamt_vert, 0))
        end
        v27 = false
      end
      if viewmodel_options2 then
        local v57 = arg1[47](v51, "m_bIsScoped") == 1
        v25 = tbl4.lerp(v25, v57 and 1 or 0, 0.05)
        v52 = tbl4.lerp(v52, -4.75, v25)
        v53 = tbl4.lerp(v53, -5, v25)
        v54 = tbl4.lerp(v54, -2, v25)
      else
        v25 = 0
      end
      if not viewmodel_options2 or arg12 == nil then
        fn32()
      else
        fn33(arg12)
      end
      return v52, v53, v54
    end
    local function fn37()
      fn32()
      v25 = 0
      if v27 then
        if cl_bobup ~= nil then
          cl_bobup:set_float(fn29(cl_bobup, 0))
        end
        if cl_bobamt_lat ~= nil then
          cl_bobamt_lat:set_float(fn29(cl_bobamt_lat, 0))
        end
        if cl_bobamt_vert ~= nil then
          cl_bobamt_vert:set_float(fn29(cl_bobamt_vert, 0))
        end
        v27 = false
      end
      if v28 and cl_righthand ~= nil then
        cl_righthand:set_int(cl_righthand:get_string() == "1" and 1 or 0)
        v28 = false
      end
      if cvar.viewmodel_fov ~= nil then
        cvar.viewmodel_fov:set_float(tonumber(cvar.viewmodel_fov:get_string()) or cvar.viewmodel_fov:get_float() or 68)
      end
      if cvar.viewmodel_offset_x ~= nil then
        cvar.viewmodel_offset_x:set_float(tonumber(cvar.viewmodel_offset_x:get_string()) or cvar.viewmodel_offset_x:get_float() or 0)
      end
      if cvar.viewmodel_offset_y ~= nil then
        cvar.viewmodel_offset_y:set_float(tonumber(cvar.viewmodel_offset_y:get_string()) or cvar.viewmodel_offset_y:get_float() or 0)
      end
      if cvar.viewmodel_offset_z ~= nil then
        cvar.viewmodel_offset_z:set_float(tonumber(cvar.viewmodel_offset_z:get_string()) or cvar.viewmodel_offset_z:get_float() or 0)
      end
    end
    local function fn38()
      if cvar.viewmodel_fov == nil or cvar.viewmodel_offset_x == nil or cvar.viewmodel_offset_y == nil or cvar.viewmodel_offset_z == nil then
        return
      end
      if widgets.viewmodel:get() then
        local v51 = fn34()
        local v52, v53, v54 = fn36(v51)
        fn35(v51)
        cvar.viewmodel_fov:set_raw_float(fn30(widgets.viewmodel_fov) * 0.1)
        if v52 ~= nil and v53 ~= nil and v54 ~= nil then
          cvar.viewmodel_offset_x:set_raw_float(v52)
          cvar.viewmodel_offset_y:set_raw_float(v53)
          cvar.viewmodel_offset_z:set_raw_float(v54)
        end
        v26 = true
      elseif v26 then
        fn37()
        v26 = false
      end
    end
    local function fn39()
      if not fn31(widgets.viewmodel_fov) then
        fn38()
        return
      end
    end
    local function fn40()
      if not fn31(widgets.viewmodel_offset_x) then
        fn38()
        return
      end
    end
    local function fn41()
      if not fn31(widgets.viewmodel_offset_y) then
        fn38()
        return
      end
    end
    local function fn42()
      if not fn31(widgets.viewmodel_offset_z) then
        fn38()
        return
      end
    end
    fn31(widgets.viewmodel_fov)
    fn31(widgets.viewmodel_offset_x)
    fn31(widgets.viewmodel_offset_y)
    fn31(widgets.viewmodel_offset_z)
    widgets.aspect_ratio:set_callback(fn27, true)
    widgets.aspect_ratio_value:set_callback(fn27)
    widgets.thirdperson:set_callback(fn28, true)
    widgets.thirdperson_distance:set_callback(fn28)
    widgets.viewmodel:set_callback(fn38, true)
    widgets.viewmodel_fov:set_callback(fn39)
    widgets.viewmodel_offset_x:set_callback(fn40)
    widgets.viewmodel_offset_y:set_callback(fn41)
    widgets.viewmodel_offset_z:set_callback(fn42)
    widgets.viewmodel_options:set_callback(fn38)
    tbl4.set_callback("pre_render", fn38)
    tbl4.set_callback("shutdown", function()
      if not tbl5.is_quit() then
        fn37()
        return
      end
    end)
  end
  do
    local function fn43()
      local v51 = tbl12.switch:get() == "Anti-Aim" and fn21()
      local conditions = tbl12.antiaim.conditions:get()
      for i10 = 1, #tbl15 do
        local v52 = tbl15[i10]
        local delay2 = v52.delay
        local custom5 = delay2.custom
        local type_ = tbl12.builder[v52.state_name].body_yaw.type:get()
        local v53 = v51 and conditions == v52.state_name and (type_ == "Off" or type_ == "Jitter") and v52.builder_type:get() == "Default" and delay2.type:get() ~= "Off" and delay2.values:get() == "Custom"
        local v54 = v53 and arg1[154](custom5.count:get()) or 0
        local v55 = arg1[151](0, arg1[162](10, v54))
        for i11 = 1, 10 do
          custom5.slots[i11]:set_visible(v53 and i11 <= v55)
        end
      end
    end
    local function fn44()
      local v51 = tbl12.switch:get() == "Anti-Aim" and fn21()
      local conditions = tbl12.antiaim.conditions:get()
      for i10 = 1, #tbl16 do
        local v52 = tbl16[i10]
        local delay2 = v52.delay
        local custom5 = delay2.custom
        local type_ = tbl12.builder[v52.state_name].body_yaw.type:get()
        local v53 = v51 and conditions == v52.state_name and (type_ == "Off" or type_ == "Jitter") and v52.builder_type:get() == "Hidden" and delay2.type:get() ~= "Off" and delay2.values:get() == "Custom"
        local v54 = v53 and arg1[154](custom5.count:get()) or 0
        local v55 = arg1[151](0, arg1[162](10, v54))
        for i11 = 1, 10 do
          custom5.slots[i11]:set_visible(v53 and i11 <= v55)
        end
      end
    end
    local function fn45()
    -- deobfuscated and skadooshed by mr pompieru
      local v51 = tbl12.switch:get() == "Anti-Aim" and fn21()
      local conditions = tbl12.antiaim.conditions:get()
      for i10 = 1, #tbl17 do
        local v52 = tbl17[i10]
        local modifiers = v52.modifiers
        local custom5 = modifiers.custom
        local type_ = modifiers.type:get()
        local v53 = v51 and conditions == v52.state_name and modifiers.builder_type:get() == "Default" and (type_ == "Center" or type_ == "Random" or type_ == "Spin") and modifiers.values:get() == "Custom"
        local v54 = v53 and arg1[154](custom5.count:get()) or 0
        local v55 = arg1[151](0, arg1[162](10, v54))
        for i11 = 1, 10 do
          custom5.slots[i11]:set_visible(v53 and i11 <= v55)
        end
      end
    end
    local function fn46()
      local v51 = tbl12.switch:get() == "Anti-Aim" and fn21()
      local conditions = tbl12.antiaim.conditions:get()
      for i10 = 1, #tbl18 do
        local v52 = tbl18[i10]
        local modifiers = v52.modifiers
        local custom5 = modifiers.custom
        local type_ = modifiers.type:get()
        local v53 = v51 and conditions == v52.state_name and v52.builder_type:get() == "Hidden" and (type_ == "Center" or type_ == "Random" or type_ == "Spin") and modifiers.values:get() == "Custom"
        local v54 = v53 and arg1[154](custom5.count:get()) or 0
        local v55 = arg1[151](0, arg1[162](10, v54))
        for i11 = 1, 10 do
          custom5.slots[i11]:set_visible(v53 and i11 <= v55)
        end
      end
    end
    fn43()
    fn44()
    fn45()
    fn46()
    arg1[56]("paint_ui", function()
      if tbl5.skip_native_cleanup() then
        return
      end
      if not arg1[108]() then
        return
      end
      fn23(true)
      fn24()
      fn43()
      fn44()
      fn45()
      fn46()
      if tbl3.ragebot and tbl3.ragebot.log_spread ~= nil then
        tbl3.ragebot.log_spread:set_visible(false)
      end
      pui.traverse(tbl3.antiaim.angles, function(arg1_2)
        set_traversed_visible(arg1_2, false)
      end)
      local v51 = tbl12.switch:get() == "Anti-Aim" and tbl12.switch_type ~= nil and tbl12.switch_type:get() == "Gamesense"
      pui.traverse(tbl3.antiaim.fakelag, function(arg1_2)
        set_traversed_visible(arg1_2, v51)
      end)
      pui.traverse(tbl3.antiaim.other, function(arg1_2)
        set_traversed_visible(arg1_2, false)
      end)
      if tbl12.switch:get() == "Configs" then
        pui.traverse(tbl3.antiaim.other, function(arg1_2)
          set_traversed_visible(arg1_2, true)
        end)
      elseif v51 then
        pui.traverse(tbl3.antiaim.other.on_shot_antiaim, function(arg1_2)
          set_traversed_visible(arg1_2, true)
        end)
        pui.traverse(tbl3.antiaim.other.slow_motion, function(arg1_2)
          set_traversed_visible(arg1_2, true)
        end)
      end
      local function fn149(arg12)
        if arg12 ~= nil then
          return arg12:get() or false
        end
        return false
      end
      local is_switch = tbl12.switch:get() == "Other"
      local v52 = tbl12.switch:get() == "Anti-Aim" and fn21()
      if tbl12.visuals and tbl12.visuals.stubs then
        local stubs3 = tbl12.visuals.stubs
        local v53 = fn149(stubs3.watermark)
        local v54 = fn149(stubs3.feature_indicators)
        local v55 = fn149(stubs3.manual_arrows)
        if stubs3.watermark ~= nil then
          stubs3.watermark:set_visible(is_switch)
        end
        if stubs3.watermark_style ~= nil then
          stubs3.watermark_style:set_visible(is_switch and v53)
        end
        if stubs3.watermark_display ~= nil then
          local v56 = stubs3.watermark_style ~= nil and stubs3.watermark_style:get() or "CS2"
          stubs3.watermark_display:set_visible(is_switch and v53 and v56 == "CS2")
        end
        if stubs3.watermark_accent_color ~= nil then
    -- deobfuscated and skadooshed by mr pompieru
          local v57 = stubs3.watermark_style ~= nil and stubs3.watermark_style:get() or "CS2"
          stubs3.watermark_accent_color:set_visible(is_switch and v53 and v57 == "CS2")
        end
        if stubs3.watermark_cs2_gradient ~= nil then
          local v58 = stubs3.watermark_style ~= nil and stubs3.watermark_style:get() or "CS2"
          stubs3.watermark_cs2_gradient:set_visible(is_switch and v53 and v58 == "CS2")
        end
        if stubs3.watermark_position ~= nil then
          stubs3.watermark_position:set_visible(is_switch and v53)
        end
        if stubs3.feature_indicators ~= nil then
          stubs3.feature_indicators:set_visible(is_switch)
        end
        if stubs3.feature_indicators_offset ~= nil then
          stubs3.feature_indicators_offset:set_visible(is_switch and v54)
        end
        if stubs3.damage_indicator ~= nil then
          stubs3.damage_indicator:set_visible(is_switch)
        end
        if stubs3.native_indicators ~= nil then
          stubs3.native_indicators:set_visible(is_switch)
        end
        if stubs3.native_indicators_gradient ~= nil then
          stubs3.native_indicators_gradient:set_visible(is_switch and fn149(stubs3.native_indicators))
        end
        if stubs3.aimbot_logs ~= nil then
          stubs3.aimbot_logs:set_visible(is_switch)
        end
        if stubs3.aimbot_logs_gradient ~= nil then
          stubs3.aimbot_logs_gradient:set_visible(is_switch and fn149(stubs3.aimbot_logs))
        end
        if stubs3.aimbot_logs_hit_label ~= nil then
          stubs3.aimbot_logs_hit_label:set_visible(is_switch and fn149(stubs3.aimbot_logs))
        end
        if stubs3.aimbot_logs_hit_color ~= nil then
          stubs3.aimbot_logs_hit_color:set_visible(is_switch and fn149(stubs3.aimbot_logs))
        end
        if stubs3.aimbot_logs_miss_label ~= nil then
          stubs3.aimbot_logs_miss_label:set_visible(is_switch and fn149(stubs3.aimbot_logs))
        end
        if stubs3.aimbot_logs_miss_color ~= nil then
          stubs3.aimbot_logs_miss_color:set_visible(is_switch and fn149(stubs3.aimbot_logs))
        end
        if stubs3.aimbot_logs_got_label ~= nil then
          stubs3.aimbot_logs_got_label:set_visible(is_switch and fn149(stubs3.aimbot_logs))
        end
        if stubs3.aimbot_logs_got_color ~= nil then
          stubs3.aimbot_logs_got_color:set_visible(is_switch and fn149(stubs3.aimbot_logs))
        end
        if stubs3.manual_arrows ~= nil then
          stubs3.manual_arrows:set_visible(v52)
        end
        if stubs3.manual_arrows_style ~= nil then
          stubs3.manual_arrows_style:set_visible(v52 and v55)
        end
        if stubs3.manual_arrows_offset ~= nil then
          stubs3.manual_arrows_offset:set_visible(v52 and v55)
        end
        local v59 = stubs3.manual_arrows_style ~= nil and stubs3.manual_arrows_style:get() or nil
        local v60 = v59 == 1 or v59 == 2 or v59 == 5 or v59 == "First" or v59 == "Second" or v59 == "Fifth" or v59 == "Triangle" or v59 == "Invictus" or v59 == "Onetap"
        local v61 = v59 == 3 or v59 == 4 or v59 == "Third" or v59 == "Fourth" or v59 == "TeamSkeet" or v59 == "TeamSkeet Velocity"
        local v62 = v59 == 6 or v59 == "CS2"
        if stubs3.manual_arrows_color ~= nil then
          stubs3.manual_arrows_color:set_visible(v52 and v55 and v60)
        end
        if stubs3.manual_arrows_cs2_color ~= nil then
          stubs3.manual_arrows_cs2_color:set_visible(v52 and v55 and v62)
        end
        if stubs3.manual_arrows_ts_cl1 ~= nil then
          stubs3.manual_arrows_ts_cl1:set_visible(v52 and v55 and v61)
        end
        if stubs3.manual_arrows_ts_cl2 ~= nil then
          stubs3.manual_arrows_ts_cl2:set_visible(v52 and v55 and v61)
        end
      end
      if tbl12.visuals and tbl12.visuals.widgets then
        local widgets2 = tbl12.visuals.widgets
        local v63 = fn149(widgets2.aspect_ratio)
        local v64 = fn149(widgets2.thirdperson)
        local v65 = fn149(widgets2.viewmodel)
        if widgets2.aspect_ratio ~= nil then
          widgets2.aspect_ratio:set_visible(is_switch)
        end
        if widgets2.aspect_ratio_value ~= nil then
          widgets2.aspect_ratio_value:set_visible(is_switch and v63)
        end
        if widgets2.thirdperson ~= nil then
          widgets2.thirdperson:set_visible(is_switch)
        end
        if widgets2.thirdperson_distance ~= nil then
          widgets2.thirdperson_distance:set_visible(is_switch and v64)
        end
        if widgets2.viewmodel ~= nil then
          widgets2.viewmodel:set_visible(is_switch)
        end
        if widgets2.viewmodel_fov ~= nil then
          widgets2.viewmodel_fov:set_visible(is_switch and v65)
        end
        if widgets2.viewmodel_offset_x ~= nil then
          widgets2.viewmodel_offset_x:set_visible(is_switch and v65)
        end
        if widgets2.viewmodel_offset_y ~= nil then
          widgets2.viewmodel_offset_y:set_visible(is_switch and v65)
        end
        if widgets2.viewmodel_offset_z ~= nil then
          widgets2.viewmodel_offset_z:set_visible(is_switch and v65)
        end
        if widgets2.viewmodel_options ~= nil then
          widgets2.viewmodel_options:set_visible(is_switch and v65)
        end
      end
      tbl9.new("00000078")
      tbl9.new("4E4E4EFF")
    end)
  end
  do
    local function fn47(arg12, arg2)
      if arg12 == nil or arg12.get == nil then
        return arg2
      end
      local v51 = arg12:get()
      if type(v51) ~= "number" then
        return arg2
      end
      return v51
    end
    local function fn48(arg1_2, arg2)
      local v51, v52, v53 = arg1[47](arg1_2, arg2)
      if type(v51) ~= "number" or type(v52) ~= "number" or type(v53) ~= "number" then
        return nil
      end
      return vector2(v51, v52, v53)
    end
    local tbl36 = {
      active = false,
      shifted_players = {},
      player_state = {},
      latency_cache = {tick = -1, time = 0},
      get_ticks = function()
        return tbl4.clamp(arg1[154](fn47(tbl12.ragebot and tbl12.ragebot.extrapolation, 0)), 0, 5)
      end,
      get_overpredict_multiplier = function()
        local v51 = fn47(tbl12.ragebot and tbl12.ragebot.overpredict, 125)
        if not (v51 <= 0) then
          return tbl4.clamp(v51 * 0.01, 1, 2)
        end
        return 1
      end,
      is_overpredict_enabled = function()
        return fn47(tbl12.ragebot and tbl12.ragebot.overpredict, 125) > 0
      end
    }
    function tbl36.get_player_multiplier(arg12, arg2)
      if arg12 == nil then
        local v51 = arg2.x * arg2.x + arg2.y * arg2.y
        if v51 < 1225 then
          return 0
        end
        if not tbl36.is_overpredict_enabled() then
          return 1
        end
        local v52 = arg1[155](v51)
        local overpredict_multiplier = tbl36.get_overpredict_multiplier()
        if v52 < 100 then
          overpredict_multiplier = overpredict_multiplier * 0.65
        elseif v52 < 180 then
          overpredict_multiplier = overpredict_multiplier * 0.9
        elseif 240 < v52 then
          overpredict_multiplier = overpredict_multiplier * 1.15
        end
        return tbl4.clamp(overpredict_multiplier, 0.45, 2)
      end
      local tbl61 = tbl36.player_state[arg12]
      if tbl61 == nil then
        tbl61 = {
          velocity = nil,
          simtime = nil,
          origin = nil,
          penalty_until = 0,
          boost_until = 0,
          stable_ticks = 0,
          hit_streak = 0,
          miss_streak = 0
        }
        tbl36.player_state[arg12] = tbl61
      end
      local v53 = arg2.x * arg2.x + arg2.y * arg2.y
      if v53 < 1225 then
        tbl61.velocity = arg2
        return 0
      end
      if not tbl36.is_overpredict_enabled() then
        tbl61.velocity = arg2
        return 1
      end
      local v54 = arg1[155](v53)
      local overpredict_multiplier2 = tbl36.get_overpredict_multiplier()
      if v54 < 100 then
        overpredict_multiplier2 = overpredict_multiplier2 * 0.65
      elseif v54 < 180 then
        overpredict_multiplier2 = overpredict_multiplier2 * 0.9
      elseif 240 < v54 then
        overpredict_multiplier2 = overpredict_multiplier2 * 1.15
      end
      local velocity = tbl61.velocity
      if velocity ~= nil then
        local v55 = velocity.x * velocity.x + velocity.y * velocity.y
        if 1225 < v55 then
          if arg2.x * velocity.x + arg2.y * velocity.y < 0 then
            overpredict_multiplier2 = overpredict_multiplier2 * 0.55
            tbl61.stable_ticks = 0
          elseif arg1[161](v54 - arg1[155](v55)) < 22 then
            tbl61.stable_ticks = arg1[162]((tbl61.stable_ticks or 0) + 1, 12)
          else
            tbl61.stable_ticks = arg1[151]((tbl61.stable_ticks or 0) - 2, 0)
          end
        end
      end
      tbl61.velocity = arg2
      local penalty_until = tbl61.penalty_until
      if arg1[23]() < penalty_until then
        overpredict_multiplier2 = overpredict_multiplier2 * tbl4.clamp(0.82 - (tbl61.miss_streak or 0) * 0.08, 0.52, 0.82)
      end
      local boost_until = tbl61.boost_until
      if arg1[23]() < boost_until then
        overpredict_multiplier2 = overpredict_multiplier2 * (1.06 + arg1[162]((tbl61.hit_streak or 0) * 0.025, 0.08))
      end
      if 4 <= (tbl61.stable_ticks or 0) then
        overpredict_multiplier2 = overpredict_multiplier2 * 1.05
      end
      return tbl4.clamp(overpredict_multiplier2, 0.45, 2.25)
    end
    function tbl36.get_latency_time(arg12)
      local v51 = arg1[23]()
      if tbl36.latency_cache.tick == v51 then
        return tbl36.latency_cache.time
      end
      local v52 = arg1[151](arg1[67]() or 0, 0)
      local v53 = cvar.cl_updaterate ~= nil and cvar.cl_updaterate:get_float() or 0
      if 0.001 < v53 then
        v52 = v52 - 0.5 / v53
      end
      local v54 = tbl4.clamp(arg1[151](v52, 0), 0, arg12)
      tbl36.latency_cache.tick = v51
      tbl36.latency_cache.time = v54
      return v54
    end
    function tbl36.predict_vector(arg12, arg2, arg3, arg4, arg5)
      if arg12 == nil or arg2 == nil then
        return arg12
      end
      local ticks = tbl36.get_ticks()
      local v51 = ticks > 0 and arg1[151](ticks, arg3 or 0) or arg3 or 0
      if v51 <= 0 then
        return arg12
      end
      if arg2.x * arg2.x + arg2.y * arg2.y + arg2.z * arg2.z <= 0.01 then
        return arg12
      end
      local v52 = arg1[28]()
      if type(v52) ~= "number" or v52 <= 0 then
        return arg12
      end
      local v53 = ticks > 0 and tbl36.get_player_multiplier(arg4, arg2) or 1
      if v53 <= 0 then
        return arg12
      end
      local v54 = v52 * v51 * v53
      if 0 < ticks then
        v54 = v54 + tbl36.get_latency_time(v52)
      end
      if arg5 ~= nil then
        local v55 = arg5.x * arg5.x + arg5.y * arg5.y + arg5.z * arg5.z
        if 1 < v55 and v55 < 900000 then
          return arg12 + arg2 * v54 + arg5 * 0.5 * v54 * v54
        end
      end
      return arg12 + arg2 * v54
    end
    function tbl36.predict_player_position(arg12, arg2, arg3)
      if arg12 == nil or arg2 == nil then
        return arg2
      end
      local v51 = fn48(arg12, "m_vecVelocity")
      if v51 == nil then
        return arg2
      end
      local tbl61 = tbl36.player_state[arg12]
      if tbl61 == nil then
        tbl61 = {
          velocity = nil,
    -- deobfuscated and skadooshed by mr pompieru
          simtime = nil,
          origin = nil,
          penalty_until = 0,
          boost_until = 0,
          stable_ticks = 0,
          hit_streak = 0,
          miss_streak = 0
        }
        tbl36.player_state[arg12] = tbl61
      end
      local v52 = arg1[28]()
      local v53, v54 = entity.get_simtime(arg12)
      local v55 = nil
      if tbl61.velocity ~= nil and tbl61.simtime ~= nil and type(v53) == "number" and tbl61.simtime < v53 then
        local v56 = v53 - tbl61.simtime
        if 0 < v56 and v56 < 0.35 then
          v55 = (v51 - tbl61.velocity) / v56
        end
      end
      local v57 = arg1[47](arg12, "m_fFlags") or 0
      if bit.band(v57, 1) == 0 and (type(v52) == "number" and 0 < v52) then
        local v58 = cvar.sv_gravity ~= nil and cvar.sv_gravity:get_float() or 800
        if v55 == nil then
          v55 = vector2(0, 0, -v58 * 0.45)
        else
          v55 = vector2(v55.x, v55.y, v55.z - v58 * 0.35)
        end
      end
      if type(v53) == "number" and type(v54) == "number" and (type(v52) == "number" and 0 < v52) then
        local v59 = tbl4.clamp(arg1[154]((v53 - v54) / v52 + 0.5), 0, 7)
        if 1 < v59 then
          arg3 = arg1[151](arg3 or 0, arg1[162](v59 + 1, tbl36.get_ticks() + 2))
        end
      end
      local v60 = tbl36.predict_vector(arg2, v51, arg3, arg12, v55)
      tbl61.origin = arg2
      tbl61.simtime = v53
      if v60 == nil or v60 == arg2 then
        return v60
      end
      local v61 = arg1[78](arg12, arg2.x, arg2.y, arg2.z, v60.x, v60.y, v60.z)
      if type(v61) ~= "number" or not (v61 <= 0.99) then
        return v60
      end
      if not (0.18 < v61) then
        return arg2
      end
      return arg2 + (v60 - arg2) * tbl4.clamp(v61 * 0.84, 0, 0.92)
    end
    function tbl36.restore_all()
      for k5, v51 in pairs(tbl36.shifted_players) do
        if arg1[50](k5) then
          arg1[36](k5, "m_vecOrigin", v51.x, v51.y, v51.z)
        end
        tbl36.shifted_players[k5] = nil
      end
    end
    function tbl36.clear_state()
      tbl36.restore_all()
      for k5 in pairs(tbl36.player_state) do
        tbl36.player_state[k5] = nil
      end
      tbl36.latency_cache.tick = -1
      tbl36.latency_cache.time = 0
    end
    function tbl36.aim_miss(e)
      if e == nil or e.target == nil or e.reason ~= "prediction error" then
        return
      end
      local num = tonumber(e.target) or e.target
      local tbl61 = tbl36.player_state[num]
      if tbl61 == nil then
        tbl61 = {
          velocity = nil,
          simtime = nil,
          origin = nil,
          penalty_until = 0,
          boost_until = 0,
          stable_ticks = 0,
          hit_streak = 0,
          miss_streak = 0
        }
        tbl36.player_state[num] = tbl61
      end
      tbl61.penalty_until = arg1[23]() + 48
      tbl61.boost_until = 0
      tbl61.hit_streak = 0
      tbl61.miss_streak = arg1[162]((tbl61.miss_streak or 0) + 1, 4)
    end
    function tbl36.aim_hit(e)
      if e == nil or e.target == nil then
        return
      end
      local v51 = tbl36.player_state[tonumber(e.target) or e.target]
      if v51 ~= nil then
        v51.penalty_until = 0
        v51.boost_until = arg1[23]() + 24
    -- deobfuscated and skadooshed by mr pompieru
        v51.hit_streak = arg1[162]((v51.hit_streak or 0) + 1, 4)
        v51.miss_streak = 0
        v51.stable_ticks = arg1[162]((v51.stable_ticks or 0) + 2, 12)
      end
    end
    function tbl36.setup_command()
      tbl36.restore_all()
      if tbl36.get_ticks() <= 0 then
        return
      end
      local v51 = arg1[32]()
      if v51 == nil or not arg1[50](v51) then
        return
      end
      local v52 = arg1[49](true)
      if v52 == nil then
        return
      end
      for i10 = 1, #v52 do
        local v53 = v52[i10]
        if arg1[50](v53) then
          if not arg1[42](v53) then
            local v54 = fn48(v53, "m_vecOrigin")
            local v55 = tbl36.predict_player_position(v53, v54)
            if v55 ~= nil then
              if v54 ~= nil then
                if v55 ~= v54 then
                  tbl36.shifted_players[v53] = v54
                  arg1[36](v53, "m_vecOrigin", v55.x, v55.y, v55.z)
                end
              end
            end
          end
        end
      end
    end
    function tbl36.update_callbacks()
      local v51 = tbl36.get_ticks() > 0
      if tbl36.active == v51 then
        return
      end
      tbl36.active = v51
      tbl4.set_callback("setup_command", tbl36.setup_command, v51)
      tbl4.set_callback("run_command", tbl36.restore_all, v51)
      tbl4.set_callback("level_init", tbl36.clear_state, v51)
      tbl4.set_callback("aim_miss", tbl36.aim_miss, v51)
      tbl4.set_callback("aim_hit", tbl36.aim_hit, v51)
      if v51 ~= true then
        tbl36.clear_state()
      end
    end
    if tbl12.ragebot ~= nil and tbl12.ragebot.extrapolation ~= nil then
      tbl12.ragebot.extrapolation:set_callback(tbl36.update_callbacks, true)
    end
    tbl4.set_callback("shutdown", function()
      tbl36.clear_state()
    end)
  end
  local tbl37 = {
    active = false,
    sim_store = {},
    ent_store = {},
    resolved = {},
    records = {},
    miss_counter = {},
    applied = {},
    applied_body = {},
    correction_until = {},
    freestand_cache = {},
    wraith = {
      cur = {},
      prev = {},
      pre_prev = {},
      pre_pre_prev = {},
      flags = {},
      last_value = {},
      miss_side = {},
      miss_until = {},
      misses = {}
    }
  }
  do
    local tbl38 = {1, -1, 0.65, -0.65, 0.35, -0.35}
    local function fn49()
      return tbl12.ragebot ~= nil and tbl12.ragebot.enemy_resolver ~= nil and tbl12.ragebot.enemy_resolver:get() == true
    end
    local function fn50(arg1_2)
      local v51 = tbl12.ragebot ~= nil and tbl12.ragebot.enemy_resolver_output or nil
      return v51 ~= nil and v51.get ~= nil and v51:get(arg1_2) == true
    end
    local function fn51()
      local v51 = tbl12.ragebot ~= nil and tbl12.ragebot.enemy_resolver_mode or nil
      local v52 = v51 ~= nil and v51:get() or "Custom"
      if v52 == "Testing" then
        return "Custom"
      end
      if v52 ~= "Testing[2]" then
    -- deobfuscated and skadooshed by mr pompieru
        return v52
      end
      return "Auto"
    end
    local function fn52()
      local tbl61 = {}
      for i10 = 1, arg1[31]() do
        if arg1[45](i10) == "CCSPlayer" then
          if arg1[33](i10) then
            if arg1[50](i10) then
              if not arg1[42](i10) then
                tbl61[#tbl61 + 1] = i10
              end
            end
          end
        end
      end
      return tbl61
    end
    local function fn53(arg12, arg2)
      local v51 = arg2 or 180
      while v51 < arg12 do
        arg12 = arg12 - v51 * 2
      end
      while arg12 < -v51 do
        arg12 = arg12 + v51 * 2
      end
      return arg12
    end
    local function fn54(arg1_2)
      local v51, v52, v53 = arg1[46](arg1_2)
      if type(v51) ~= "number" then
        return nil
      end
      return vector2(v51, v52, v53)
    end
    local function fn55(arg1_2, arg2)
      local v51, v52, v53 = arg1[39](arg1_2, arg2)
      if type(v51) ~= "number" then
        return nil
      end
      return vector2(v51, v52, v53)
    end
    local function fn56(arg1_2, arg2)
      local v51 = arg1_2 - arg2
      local v52 = arg1[155](v51.x * v51.x + v51.y * v51.y)
      return {
        x = fn53(arg1[152](v51.z, v52) * 57.295779513082, 90),
        y = fn53(arg1[152](v51.y, v51.x) * 180 / 3.141592653589793, 180)
      }
    end
    local function fn57(arg1_2, arg2)
      local v51 = arg2 - arg1_2
      local v52 = fn53(arg1[157](v51.y / v51.x) * 180 / 3.141592653589793, 180)
      if 0 <= v51.x then
        v52 = fn53(v52 + 180, 180)
      end
      return v52
    end
    local function fn58(arg12, arg2)
      if arg12 == nil or #arg12 == 0 then
        return nil
      end
      local v51 = arg12[1]
      local v52 = arg1[161](arg2 - arg12[1])
      for i10 = 2, #arg12 do
        local v53 = arg1[161](arg2 - arg12[i10])
        if v53 < v52 then
          v51 = arg12[i10]
          v52 = v53
        end
      end
      return v51
    end
    local function fn59(arg1_2, arg2)
      if arg2 ~= nil then
        local v51 = tbl4.clamp(arg2.feet_speed_forwards_or_sideways or 0, 0, 1)
        arg1[151](1, arg2.feet_speed_unknown_forwards_or_sideways or 1)
        local v52 = ((arg2.stop_to_full_running_fraction or 0) * -0.30000001 - 0.19999999) * v51 + 1
        local v53 = arg1[161](arg2.max_yaw or 58)
        return tbl4.clamp(v53 * v52, 27, arg1[162](v53, 58))
      end
      return 58
    end
    local function fn60(arg12)
      local v51 = arg1[23]()
      local v52 = tbl37.freestand_cache[arg12]
      if v52 ~= nil and v52.tick == v51 then
        return v52.side
      end
      local v53 = arg1[32]()
      if v53 == nil or arg1[50](v53) ~= true then
        return v52 ~= nil and v52.side or 1
      end
      local v54, v55, v56 = arg1[91]()
      if type(v54) ~= "number" then
        return v52 ~= nil and v52.side or 1
      end
      local v57 = fn54(arg12)
      if v57 == nil then
        return v52 ~= nil and v52.side or 1
      end
      local v58 = v57 - vector2(v54, v55, v56)
      local v59, v60 = v58:angles()
      local v61 = 0
      local v62 = 0
      for i10 = 30, 120, 30 do
        local v63 = arg1[171](v60 - i10)
        local v64 = arg1[171](v60 + i10)
        local v65 = v54 + 256 * arg1[148](v63)
        local v66 = v55 + 256 * arg1[163](v63)
        local v67 = v54 + 256 * arg1[148](v64)
        local v68 = v55 + 256 * arg1[163](v64)
        local v69 = arg1[78](v53, v54, v55, v56, v65, v66, v56)
        local v70 = arg1[78](v53, v54, v55, v56, v67, v68, v56)
        v61 = v61 + (type(v69) == "number" and v69 or 0)
        v62 = v62 + (type(v70) == "number" and v70 or 0)
      end
      local v71 = v61 < v62 and 1 or -1
      tbl37.freestand_cache[arg12] = {tick = v51, side = v71}
      return v71
    end
    local function fn61(arg12)
      if tbl37.applied[arg12] then
        arg1[141](arg12, "Force body yaw", false)
        arg1[141](arg12, "Force body yaw value", 0)
        tbl37.applied[arg12] = nil
      end
      if tbl37.applied_body[arg12] then
        arg1[141](arg12, "Override prefer body aim", "-")
        tbl37.applied_body[arg12] = nil
      end
    end
    local function fn62()
      for i10 = 1, 64 do
        arg1[141](i10, "Force body yaw", false)
        arg1[141](i10, "Force body yaw value", 0)
        arg1[141](i10, "Override prefer body aim", "-")
      end
      tbl37.applied = {}
      tbl37.applied_body = {}
      tbl37.correction_until = {}
      tbl37.wraith = {
        cur = {},
        prev = {},
        pre_prev = {},
        pre_pre_prev = {},
        flags = {},
        last_value = {},
        miss_side = {},
        miss_until = {},
        misses = {}
      }
    end
    local function fn63(arg12)
      tbl37.sim_store[arg12] = nil
      tbl37.ent_store[arg12] = nil
      tbl37.resolved[arg12] = nil
      tbl37.records[arg12] = nil
      tbl37.miss_counter[arg12] = nil
      tbl37.correction_until[arg12] = nil
      tbl37.wraith.cur[arg12] = nil
      tbl37.wraith.prev[arg12] = nil
      tbl37.wraith.pre_prev[arg12] = nil
      tbl37.wraith.pre_pre_prev[arg12] = nil
      tbl37.wraith.flags[arg12] = nil
      tbl37.wraith.last_value[arg12] = nil
      tbl37.wraith.miss_side[arg12] = nil
      tbl37.wraith.miss_until[arg12] = nil
      tbl37.wraith.misses[arg12] = nil
      fn61(arg12)
    end
    function tbl37.reset()
      for i10 = 1, 64 do
        fn63(i10)
      end
    end
    local function fn64(arg12)
      if tbl37.resolved[arg12] == nil then
        tbl37.resolved[arg12] = {angle = 0, yaw = 0}
      end
      if tbl37.records[arg12] == nil then
        tbl37.records[arg12] = {
          n_yaw = nil,
          yaw_update_tick = arg1[23](),
          stored_yaw_angles = {},
          stored_yaw_sp = {},
          stored_eye_angles = {},
          last_side = 1,
          last_angle = 0,
          jitter_ticks = 0,
          positive_votes = 0,
          negative_votes = 0,
          stable_side = 1,
    -- deobfuscated and skadooshed by mr pompieru
          last_yaw_delta = 0
        }
      end
      if tbl37.miss_counter[arg12] == nil then
        tbl37.miss_counter[arg12] = 1
      end
      if tbl37.ent_store[arg12] == nil then
        tbl37.ent_store[arg12] = {}
      end
      return tbl37.resolved[arg12], tbl37.records[arg12], tbl37.ent_store[arg12]
    end
    local function fn65(arg12, arg2)
      if arg1[50](arg2) ~= true or arg1[42](arg2) then
        fn63(arg2)
        return
      end
      local v51 = arg1[154](0.5 + (arg1[47](arg2, "m_flSimulationTime") or 0) / arg1[28]())
      local v52 = tbl37.wraith.cur[arg2]
      if v52 ~= nil and v51 - v52.simtime < 1 then
        return
      end
      local v53 = fn54(arg12)
      local v54 = fn54(arg2)
      if v53 == nil or v54 == nil then
        fn63(arg2)
        return
      end
      tbl37.wraith.pre_pre_prev[arg2] = tbl37.wraith.pre_prev[arg2]
      tbl37.wraith.pre_prev[arg2] = tbl37.wraith.prev[arg2]
      tbl37.wraith.prev[arg2] = v52
      local v55, v56 = arg1[47](arg2, "m_angEyeAngles")
      local v57 = arg1[154](fn53(fn57(v53, v54), 180))
      local v58 = arg1[154](fn53((v56 or 0) - v57, 180))
      local v59 = arg1[37](arg2)
      tbl37.wraith.cur[arg2] = {
        pitch = v55 or 0,
        yaw = v58,
        yaw_backwards = v57,
        simtime = v51,
        last_shot_time = v59 ~= nil and v59 ~= 0 and arg1[47](v59, "m_fLastShotTime") or nil
      }
    end
    local function fn66(arg12)
      local v51 = tbl37.wraith.cur[arg12]
      local v52 = tbl37.wraith.prev[arg12]
      local v53 = tbl37.wraith.pre_prev[arg12]
      local v54 = tbl37.wraith.pre_pre_prev[arg12]
      if v51 == nil or v52 == nil or v53 == nil or v54 == nil then
        fn61(arg12)
        return
      end
      local v55 = arg1[161](fn53(v51.yaw - v52.yaw, 180))
      local v56 = fn53(v51.yaw - v52.yaw, 180)
      local v57 = fn53(v51.yaw - v53.yaw, 180)
      local v58 = fn53(v52.yaw - v54.yaw, 180)
      local v59 = fn53(v52.yaw - v53.yaw, 180)
      local v60 = fn53(v53.yaw - v54.yaw, 180)
      local v61 = fn53(v54.yaw - v51.yaw, 180)
      local v62 = nil
      local v63 = v51.last_shot_time ~= nil and arg1[26]() - v51.last_shot_time or nil
      if v63 ~= nil and v63 / arg1[28]() <= arg1[154](0.2 / arg1[28]()) and 30 < arg1[161](arg1[161](v51.pitch) - arg1[161](v52.pitch)) and v51.pitch < v52.pitch then
        v62 = "ON SHOT"
      elseif 60 < arg1[161](v51.pitch) then
        if 30 < v55 and arg1[161](v57) < 15 and arg1[161](v58) < 15 then
          v62 = "JITTER"
        elseif 15 < arg1[161](v56) or 15 < arg1[161](v59) or 15 < arg1[161](v60) or 15 < arg1[161](v61) then
          v62 = "JITTER[2]"
        end
      end
      tbl37.wraith.flags[arg12] = v62
      if not (78 <= v51.pitch) or (not (78 < v52.pitch) or v62 ~= "JITTER" and v62 ~= "JITTER[2]") then
        fn61(arg12)
        return
      end
      local v64 = 0
      if v62 == "JITTER" then
        if 0 < v56 then
          v64 = 58
        elseif v56 < 0 then
          v64 = -58
        end
      elseif (v52.yaw == fn53(v51.yaw - v55, 180) or v52.yaw == fn53(v51.yaw + v55, 180)) and (v53.yaw == fn53(v51.yaw + v55, 180) or v53.yaw == v51.yaw) and (v53.yaw == fn53(v51.yaw + v55, 180) or v53.yaw == v51.yaw) then
        v64 = 0
      elseif v51.yaw < 0 then
        v64 = 58
      else
        v64 = -58
      end
      local v65 = tbl37.wraith.miss_until[arg12] or 0
      if arg1[23]() <= v65 and tbl37.wraith.miss_side[arg12] ~= nil then
        v64 = tbl37.wraith.miss_side[arg12]
      end
      arg1[141](arg12, "Force body yaw", true)
      arg1[141](arg12, "Force body yaw value", v64)
      tbl37.wraith.last_value[arg12] = v64
      tbl37.applied[arg12] = true
    end
    -- deobfuscated and skadooshed by mr pompieru
    local function fn67(arg12)
      for k5, v51 in ipairs(fn52()) do
        fn65(arg12, v51)
        fn66(v51)
      end
      for k6 in pairs(tbl37.applied) do
        if arg1[50](k6) == true then
          if not arg1[42](k6) then
            goto continue_102
          end
        end
        fn61(k6)
        ::continue_102::
      end
    end
    function tbl37.net_update_end()
      if fn49() ~= true then
        return
      end
      for k5, v51 in ipairs(fn52()) do
        local v52, v53 = entity.get_simtime(v51)
        tbl37.sim_store[v51] = {v52, v53}
      end
    end
    function tbl37.post_render()
      if fn49() ~= true then
        return
      end
      local v51 = arg1[32]()
      local v52 = fn54(v51)
      if v51 == nil or (arg1[50](v51) ~= true or v52 == nil) then
        tbl37.reset()
        return
      end
      if fn51() == "Auto" then
        fn67(v51)
        return
      end
      local v53 = tbl12.ragebot.enemy_resolver_generate == nil or tbl12.ragebot.enemy_resolver_generate:get() == "Adaptive"
      for k5, v54 in ipairs(fn52()) do
        local v55 = tbl37.sim_store[v54]
        if v55 ~= nil then
          local v56 = v55[1]
          local v57 = v55[2]
          local v58 = entity_(v54)
          local v59 = v58 ~= nil and v58:get_anim_state() or nil
          if v59 == nil then
            fn63(v54)
          else
            local v60 = fn55(v54, 0)
            if v60 == nil then
              fn63(v54)
            else
              local v61, v62, v63 = fn64(v54)
              local v64 = arg1[47](v54, "m_flPoseParameter", 11) or 0.5
              v63[v56] = {max_yaw = fn59(v54, v59), cur_yaw = v64 * 120 - 59, head = v60, eye_yaw = v59.eye_angles_y or 0}
              local v65 = v63[v57]
              local v66 = v63[v56]
              local head = v66.head
              if v65 ~= nil and v66 ~= nil then
                local v67 = v56 - v57
                if 0 < v67 and v67 < 1 then
                  head = v66.head + (v66.head - v65.head) / v67 * arg1[28]()
                end
              end
              local v68 = fn56(v52, head)
              local v69 = fn53(v68.y - v66.eye_yaw + 180, 180) * -1
              if v62.n_yaw == nil then
                v62.n_yaw = v69
              end
              local v70 = tbl37.miss_counter[v54] or 1
              local v71 = arg1[161](fn53(v69 - v62.n_yaw, 180))
              v62.last_yaw_delta = v71
              if arg1[151](v70 > 1 and 9 or 14, arg1[161](v66.cur_yaw) * (v70 > 1 and 0.34 or 0.52)) < v71 then
                v62.yaw_update_tick = arg1[23]() + arg1[154](0.1879 / arg1[28]())
                v62.jitter_ticks = arg1[162]((v62.jitter_ticks or 0) + (v70 > 1 and 3 or 2), 12)
              else
                v62.jitter_ticks = arg1[151]((v62.jitter_ticks or 0) - 1, 0)
              end
              local v72 = v62.yaw_update_tick > arg1[23]() or (v62.jitter_ticks or 0) > 1
              if not (6 < arg1[161](v69)) then
                v62.positive_votes = arg1[151]((v62.positive_votes or 0) - 1, 0)
                v62.negative_votes = arg1[151]((v62.negative_votes or 0) - 1, 0)
              elseif 0 < v69 then
                v62.positive_votes = arg1[162]((v62.positive_votes or 0) + 1, 8)
                v62.negative_votes = arg1[151]((v62.negative_votes or 0) - 1, 0)
              else
                v62.negative_votes = arg1[162]((v62.negative_votes or 0) + 1, 8)
                v62.positive_votes = arg1[151]((v62.positive_votes or 0) - 1, 0)
              end
              local v73 = (v62.positive_votes or 0) - (v62.negative_votes or 0)
              if 2 <= arg1[161](v73) then
                v62.stable_side = v73 > 0 and 1 or -1
              end
              local v74 = v72 and (v62.stable_side or v62.last_side) or fn60(v54)
              if v53 and v72 ~= true then
                v74 = fn60(v54)
              end
              v62.last_side = v74
              local v75 = fn58(v62.stored_yaw_angles, v69)
              if v75 == nil then
                v62.stored_eye_angles[v69] = v66.eye_yaw - v68.y
                v62.stored_yaw_sp[v69] = 1
                v62.stored_yaw_angles[#v62.stored_yaw_angles + 1] = v69
                v75 = v69
              else
                local v76 = arg1[161](v75 - v69)
                if arg1[161](v66.cur_yaw) * 0.46 < v76 then
                  v62.stored_eye_angles[v69] = v66.eye_yaw - v68.y
                  v62.stored_yaw_sp[v69] = 1
                  v62.stored_yaw_angles[#v62.stored_yaw_angles + 1] = v69
                  v75 = v69
                else
                  v62.stored_yaw_sp[v75] = (v62.stored_yaw_sp[v75] or 0) + 1
                end
              end
              local v77 = (v70 - 1) % #tbl38 + 1
              v61.yaw = v62.stored_eye_angles[v75] or v66.eye_yaw - v68.y
              local last_angle = tbl4.clamp(v66.max_yaw * v74 * tbl38[v77], -58, 58)
              if v62.last_angle ~= nil and arg1[161](last_angle - v62.last_angle) < 7 then
                last_angle = v62.last_angle
              end
              v61.angle = last_angle
              v61.jitter = v72
              v61.high_confidence = v72 and ((v62.jitter_ticks or 0) >= 5 or arg1[161](v73) >= 3)
              v61.active = v61.high_confidence or v70 > 1
              local v78 = arg1[47](v54, "m_iHealth") or 100
              v61.force_body = v70 >= 4 or v72 and arg1[161](last_angle) > 52 and v78 <= 55 or v78 <= 35
              v62.last_angle = last_angle
              v62.n_yaw = v69
            end
          end
        end
      end
    end
    function tbl37.pre_render()
      if fn49() ~= true then
        tbl37.reset()
        return
      end
      if fn51() == "Auto" then
        return
      end
      local v51 = arg1[23]()
      for k5, v52 in ipairs(fn52()) do
        local v53 = tbl37.resolved[v52]
        local v54 = tbl37.correction_until[v52] or 0
        if v53 ~= nil then
          if v53.active == true then
            if v51 <= v54 then
              arg1[141](v52, "Force body yaw", true)
              arg1[141](v52, "Force body yaw value", v53.angle)
              tbl37.applied[v52] = true
              goto continue_70
            end
          end
        end
        fn61(v52)
        ::continue_70::
      end
      for k6 in pairs(tbl37.applied) do
        if arg1[50](k6) == true then
          if not arg1[42](k6) then
            local v55 = tbl37.correction_until[k6]
            if not v55 then
              v55 = 0
            end
            if not (v55 < v51) then
              goto continue_120
            end
          end
        end
        fn61(k6)
        ::continue_120::
      end
    end
    function tbl37.aim_miss(e)
      if fn49() ~= true or e == nil or e.target == nil then
        return
      end
      local str = tostring(e.reason or "?")
      local v51 = str:lower()
      if v51 ~= "?" and v51 ~= "resolver" then
        return
      end
      local num = tonumber(e.target) or e.target
      if num == nil or arg1[33](num) ~= true then
        return
      end
      if fn51() ~= "Auto" then
        local v52 = (tbl37.miss_counter[num] or 1) % #tbl38 + 1
        tbl37.miss_counter[num] = v52
        local v53 = tbl37.records[num]
        if v53 ~= nil then
    -- deobfuscated and skadooshed by mr pompieru
          v53.stable_side = -(v53.stable_side or v53.last_side or 1)
          v53.last_side = v53.stable_side
          v53.positive_votes = v53.stable_side > 0 and 4 or 0
          v53.negative_votes = v53.stable_side < 0 and 4 or 0
          v53.jitter_ticks = arg1[162]((v53.jitter_ticks or 0) + 4, 12)
        end
        local v54 = 0.85 + arg1[162]((v52 - 1) * 0.18, 0.75)
        tbl37.correction_until[num] = arg1[23]() + arg1[154](v54 / arg1[28]())
        if fn50("Logging") then
          arg1[70](string.format("[Andromeda] Custom resolver miss adapt: %s -> phase %d", arg1[43](num) or num, tbl37.miss_counter[num]))
        end
        return
      end
      local v55 = tbl37.wraith.last_value[num] or 0
      local v56 = (tbl37.wraith.misses[num] or 0) + 1
      local v57
      if 0 < v55 then
        v57 = -58
      elseif v55 < 0 then
        v57 = 58
      elseif v56 % 2 == 0 then
        v57 = -58
      else
        v57 = 58
      end
      tbl37.wraith.misses[num] = v56
      tbl37.wraith.miss_side[num] = v57
      tbl37.wraith.miss_until[num] = arg1[23]() + arg1[154]((0.9 + arg1[162](v56 * 0.12, 0.55)) / arg1[28]())
      if fn50("Logging") then
        arg1[70](string.format("[Andromeda] Auto resolver adapt: %s -> %d", arg1[43](num) or num, v57))
      end
    end
    function tbl37.aim_hit(e)
      if e == nil or e.target == nil then
        return
      end
      local num = tonumber(e.target) or e.target
      if fn51() ~= "Auto" then
        tbl37.miss_counter[num] = 1
        tbl37.correction_until[num] = nil
        fn61(num)
        return
      end
      tbl37.wraith.misses[num] = nil
      tbl37.wraith.miss_side[num] = nil
      tbl37.wraith.miss_until[num] = nil
      fn61(num)
    end
    function tbl37.player_connect_full(e)
      if e ~= nil and arg1[54](e.userid) == arg1[32]() then
        tbl37.reset()
      end
    end
    function tbl37.update_callbacks(arg1_2)
      local v51 = arg1_2 == true
      if tbl37.active ~= v51 then
        tbl37.active = v51
        tbl4.set_callback("net_update_end", tbl37.net_update_end, v51)
        tbl4.set_callback("post_render", tbl37.post_render, v51)
        tbl4.set_callback("pre_render", tbl37.pre_render, v51)
        tbl4.set_callback("aim_miss", tbl37.aim_miss, v51)
        tbl4.set_callback("aim_hit", tbl37.aim_hit, v51)
        tbl4.set_callback("round_start", tbl37.reset, v51)
        tbl4.set_callback("level_init", tbl37.reset, v51)
        tbl4.set_callback("player_connect_full", tbl37.player_connect_full, v51)
        fn62()
        if v51 ~= true then
          tbl37.reset()
        end
        return
      end
      if v51 ~= true then
        tbl37.reset()
      end
    end
    tbl4.set_callback("shutdown", function()
      tbl37.update_callbacks(false)
      tbl37.reset()
    end)
    tbl4.set_callback("post_config_load", function()
      tbl37.update_callbacks(fn49())
      if fn49() ~= true then
        tbl37.reset()
      end
    end)
    arg1[81]("testing", 200, 200, 200, function(arg12)
      if fn49() ~= true or fn50("Flags") ~= true then
        return
      end
      local v51 = tbl37.resolved[arg12]
      if v51 == nil or arg1[33](arg12) ~= true then
        local v52 = tbl37.wraith.flags[arg12]
        if fn51() ~= "Auto" or v52 == nil then
          return
        end
        return true, v52
      end
    -- deobfuscated and skadooshed by mr pompieru
      if fn51() ~= "Auto" then
        return true, v51.jitter and "MEDA[J]" or "MEDA"
      end
      local v53 = tbl37.wraith.flags[arg12]
      return v53 ~= nil, v53
    end)
  end
  do
    local v29 = table.unpack or unpack
    local tbl39 = {"On hotkey", "Toggle", "Off hotkey", [0] = "Always on"}
    local function fn68(arg12)
      if type(arg12) ~= "string" then
        return nil
      end
      local v51 = arg12:gsub("%z", "")
      local v52 = v51:gsub("%s+", "")
      return v52 ~= "" and v52 or nil
    end
    local function fn69(arg12)
      if type(arg12) ~= "string" then
        return nil
      end
      return (arg12:gsub("%%(%x%x)", function(arg1_2)
        return string.char(tonumber(arg1_2, 16))
      end))
    end
    local function fn70(arg12, arg2, arg3)
      local v51 = fn68(arg3)
      if v51 == nil or #v51 < 16 then
        return
      end
      local v52 = v51:gsub("_", "/")
      local v53 = v52:gsub("%-", "+")
      local v54 = #v53 % 4
      if v54 ~= 0 then
        v53 = v53 .. string.rep("=", 4 - v54)
      end
      if not arg2[v53] then
        arg2[v53] = true
        arg12[#arg12 + 1] = v53
        return
      end
    end
    local function fn71(arg12, arg2, arg3)
      if type(arg3) ~= "string" then
        return
      end
      fn70(arg12, arg2, arg3)
      for k5 in arg3:gmatch("[%w%+/%=_%-]+") do
        fn70(arg12, arg2, k5)
      end
      local v51 = fn69(arg3)
      if v51 == nil or v51 == arg3 then
        return
      end
      fn70(arg12, arg2, v51)
      for k6 in v51:gmatch("[%w%+/%=_%-]+") do
        fn70(arg12, arg2, k6)
      end
    end
    local function fn72()
      local tbl61 = {}
      fn71(tbl61, {}, (clipboard.get()))
      table.sort(tbl61, function(arg1_2, arg2)
        return #arg1_2 > #arg2
      end)
      return tbl61
    end
    local function fn73(arg12)
      return type(arg12) == "table" and type(arg12.get) == "function" and type(arg12.set) == "function" and type(arg12.type) == "string"
    end
    local function fn74(arg12)
      if type(arg12) ~= "table" then
        return {}
      end
      local tbl61 = {}
      for i10 = 1, #arg12 do
        tbl61[i10] = arg12[i10]
      end
      return tbl61
    end
    local function fn75()
      local list = tbl12.config.list:get()
      if type(list) ~= "number" then
        return 1
      end
      return arg1[154](list) + 1
    end
    local function fn76(arg12)
      if type(arg12) ~= "string" then
        return ""
      end
      return arg12:match("^%s*(.-)%s*$") or ""
    end
    local function fn77(arg12)
      return type(arg12) == "string" and arg12 ~= "" and #arg12 % 4 == 0 and arg12:match("^[A-Za-z0-9+/=]+$") ~= nil
    end
    -- deobfuscated and skadooshed by mr pompieru
    local function fn78(arg12, arg2, arg3)
      if arg12.get_list == nil then
        return type(arg2) == "string" and arg2 or nil
      end
      local list = arg12:get_list()
      if type(list) ~= "table" then
        return type(arg2) == "string" and arg2 or nil
      end
      local function fn149(arg13)
        if type(arg13) ~= "string" then
          return false
        end
        for i10 = 1, #list do
          if list[i10] == arg13 then
            return true
          end
        end
        return false
      end
      local function fn150(arg1_2)
        local v52 = arg1[154](arg1_2)
        local v53 = list[v52 + 1] or list[v52]
        return type(v53) == "string" and v53 or nil
      end
      if type(arg2) == "number" then
        return fn150(arg2)
      end
      if type(arg2) ~= "string" then
        return nil
      end
      local num = tonumber(arg2)
      if num ~= nil then
        return fn150(num)
      end
      local v51 = arg2
      if arg3 == "antiaim.conditions" and arg2 == "General" then
        v51 = tbl10[1]
      elseif arg3 == nil or not (arg3:find("%.delay%.type$") or arg3:find("%.delay%.hidden%.type$")) then
        if arg3 == nil or not arg3:find("%.yaw%.type$") then
          if arg3 == nil or not (arg3:find("%.yaw_modifiers%.values$") or arg3:find("%.yaw_modifiers%.switch$")) then
            if arg3 == nil or not arg3:find("%.yaw_modifiers%.type$") then
              if arg3 ~= nil and (arg3:find("defensive_pitch_mode") or arg3:find("defensive_yaw_mode")) then
                if arg2 == "Left ~ Right" then
                  v51 = "Double"
                elseif arg2 == "Delay" then
                  v51 = arg3:find("defensive_yaw_mode") and "Delayed" or "Double"
                end
              end
            elseif arg2 == "Offset" then
              v51 = "Off"
            end
          elseif arg2 == "Single" then
            v51 = "Solo"
          elseif arg2 == "Duo" then
            v51 = "Double"
          end
        elseif arg2 == "180" then
          v51 = "Solo"
        elseif arg2 == "L / R" or arg2 == "Specific" then
          v51 = "Double"
        end
      elseif arg2 == "Solo" or arg2 == "Single" or arg2 == "Static" then
        v51 = "Default"
      elseif arg2 == "Double" or arg2 == "Side based" then
        v51 = "Fluctuate"
      elseif arg2 == "Custom" or arg2 == "Specific" then
        v51 = "Default"
      end
      if fn149(v51) then
        return v51
      end
      if not fn149(arg2) then
        return nil
      end
      return arg2
    end
    local tbl40 = {
      db = "andromeda_config_db",
      backup_db = "andromeda_config_db_backup",
      max_configs = 64,
      version = 2,
      maps = {antiaim = {}, visuals = {}},
      configs_db = {},
      write_revision = 0,
      add_handles = function(arg12, arg2, arg3, arg4)
        if arg3 == nil then
          return
        end
        if fn73(arg3) then
          if arg2 ~= "visuals.ragebot.hitchance.weapon" then
            arg4[arg2] = arg3
            return
          end
          return
        end
        if type(arg3) ~= "table" then
          return
        end
        for k5, v51 in pairs(arg3) do
          local v52 = arg2 and arg2 .. "." .. tostring(k5) or tostring(k5)
          arg12:add_handles(v52, v51, arg4)
        end
      end,
      build_maps = function(arg12)
        arg12.maps.antiaim = {}
        arg12.maps.visuals = {}
        arg12:add_handles("antiaim", {
          conditions = tbl12.antiaim.conditions,
          features = tbl12.antiaim.features,
          gamesense = tbl12.antiaim.gamesense,
          builder = tbl12.builder,
          defensive = tbl12.defensive
        }, arg12.maps.antiaim)
        arg12:add_handles("visuals", {
          ragebot = tbl12.ragebot,
          stubs = tbl12.visuals.stubs,
          widgets = tbl12.visuals.widgets,
          animations = tbl12.visuals.animations,
          fast_ladder = tbl12.visuals.fast_ladder,
          fps_optimization = tbl12.visuals.fps_optimization,
          fps_optimization_options = tbl12.visuals.fps_optimization_options
        }, arg12.maps.visuals)
        arg12:add_handles("visuals.native_indicators", {
          enabled = tbl12.visuals.stubs and tbl12.visuals.stubs.native_indicators or nil,
          gradient = tbl12.visuals.stubs and tbl12.visuals.stubs.native_indicators_gradient or nil,
          watermark_gradient = tbl12.visuals.stubs and tbl12.visuals.stubs.watermark_cs2_gradient or nil,
          watermark_position = tbl12.visuals.stubs and tbl12.visuals.stubs.watermark_position or nil,
          watermark_color = tbl12.visuals.stubs and tbl12.visuals.stubs.watermark_accent_color or nil
        }, arg12.maps.visuals)
      end,
      serialize_group = function(arg1_2, arg2)
        local tbl61 = {}
        for k5, v51 in pairs(arg2) do
          if v51.type ~= "label" then
            if v51.type ~= "button" then
              if v51.type == "multiselect" then
                tbl61[k5] = fn74(v51:get())
              elseif v51.type == "color_picker" then
                tbl61[k5] = {v51:get()}
              elseif v51.type == "hotkey" then
                local r, g, b = v51:get()
                if g ~= nil then
                  if not b then
                    b = 0
                  end
                  tbl61[k5] = {g, b}
                end
              else
                tbl61[k5] = v51:get()
              end
            end
          end
        end
        return tbl61
      end,
      apply_group = function(arg1_2, arg2, arg3)
        if type(arg3) ~= "table" then
          return
        end
        local v51, v52, v53 = pairs(arg3)
        while true do
          local num
          v53, num = v51(v52, v53)
          if not v53 then
            break
          end
          local v54 = arg2[v53]
          if v54 ~= nil and v54.type ~= "label" and v54.type ~= "button" then
            if v54.type == "multiselect" then
              if type(num) == "table" then
                local tbl61 = {}
                local tbl62 = nil
                if v54.get_list ~= nil then
                  local list = v54:get_list()
                  if type(list) == "table" then
                    tbl62 = {}
                    for i10 = 1, #list do
                      if type(list[i10]) == "string" then
                        tbl62[list[i10]] = true
                      end
                    end
                  end
                end
                local function fn149(arg12)
                  if type(arg12) ~= "string" then
                    return
                  end
                  if tbl62 == nil or tbl62[arg12] then
                    tbl61[#tbl61 + 1] = arg12
                    return
                  end
                end
                if 0 < #num then
                  for i11 = 1, #num do
    -- deobfuscated and skadooshed by mr pompieru
                    fn149(num[i11])
                  end
                else
                  for k5, v55 in pairs(num) do
                    if v55 == true then
                      fn149(k5)
                    end
                  end
                end
                if 0 < #tbl61 then
                  v54:set(v29(tbl61))
                  goto continue_218
                else
                  v54:set()
                  goto continue_218
                end
              end
            end
            if v54.type == "color_picker" and type(num) == "table" then
              if type(num[1]) == "table" then
                num = num[1]
              end
              v54:set(v29(num))
            elseif v54.type == "hotkey" and (type(num) == "table" or type(num) == "boolean") then
              local v56 = num == true and "Always on" or nil
              local num2 = 0
              if type(num) == "table" then
                v56 = num[1]
                num2 = num[2] or 0
              end
              if type(num2) == "string" then
                num2 = tonumber(num2) or 0
              end
              if type(v56) == "string" then
                local num3 = tonumber(v56)
                if num3 ~= nil then
                  v56 = num3
                end
              end
              if v56 ~= nil then
                if type(v56) == "number" then
                  v56 = tbl39[v56]
                end
                if type(v56) == "string" then
                  v54:set(v56, num2)
                end
              end
            elseif v54.type == "slider" or v54.type == "listbox" then
              if type(num) == "string" then
                num = tonumber(num)
              end
              if type(num) == "number" then
                v54:set(num)
              end
            elseif v54.type == "checkbox" then
              if type(num) == "number" then
                num = num ~= 0
              elseif type(num) == "string" then
                local v57 = num:lower()
                if v57 == "true" or v57 == "1" then
                  num = true
                elseif v57 ~= "false" and v57 ~= "0" then
                  num = nil
                else
                  num = false
                end
              end
              if type(num) == "boolean" then
                v54:set(num)
              end
            elseif v54.type == "combobox" then
              local v58 = fn78(v54, num, v53)
              if v58 ~= nil then
                v54:set(v58)
              end
            elseif v54.type ~= "textbox" then
              local kind = type((v54:get()))
              local kind2 = type(num)
              if kind == kind2 then
                v54:set(num)
              elseif kind == "number" and kind2 == "string" then
                local num4 = tonumber(num)
                if num4 ~= nil then
                  v54:set(num4)
                end
              elseif kind == "string" and kind2 ~= "table" then
                v54:set(tostring(num))
              elseif kind == "boolean" then
                if kind2 == "number" then
                  v54:set(num ~= 0)
                elseif kind2 == "string" then
                  local v59 = num:lower()
                  if v59 == "true" or v59 == "1" then
                    v54:set(true)
                  elseif not (v59 ~= "false" and v59 ~= "0") then
                    v54:set(false)
                  end
                end
              end
            elseif type(num) == "string" then
              v54:set(num)
            elseif not (type(num) ~= "number" and type(num) ~= "boolean") then
              v54:set(tostring(num))
            end
          end
          ::continue_218::
        end
      end,
      get_selected_groups = function()
        return {Antiaim = true, Visuals = true}
      end,
      encode = function(arg1_2, arg2)
        local v51 = msgpack.pack(arg2)
        if type(v51) ~= "string" or v51 == "" then
          return nil
        end
        local v52 = base64.encode(v51)
        if type(v52) ~= "string" or v52 == "" then
          return nil
        end
        return v52
      end,
      write_db = function(arg12)
        if type(arg12.configs_db) ~= "table" then
          return false
        end
        arg12.write_revision = arg12.write_revision + 1
        arg12.configs_db.version = arg12.version
        arg12.configs_db.revision = arg12.write_revision
        arg12.configs_db.saved_at = arg1[30]()
        arg1[122](arg12.db, arg12.configs_db)
        arg1[122](arg12.backup_db, arg12.configs_db)
        return true
      end,
      build_payload = function(arg12)
        arg12:build_maps()
        return {
          antiaim = arg12:serialize_group(arg12.maps.antiaim),
          visuals = arg12:serialize_group(arg12.maps.visuals)
        }
      end,
      build_encoded_payload = function(arg12)
        local payload = arg12:build_payload()
        if type(payload) ~= "table" then
          return nil
        end
        return arg12:encode(payload)
      end,
      decode = function(arg1_2, arg2)
        if not fn77(arg2) then
          return nil
        end
        local v51 = base64.decode(arg2)
        if type(v51) ~= "string" or v51 == "" then
          return nil
        end
        local v52 = string.byte(v51, 1)
        if not (v52 ~= nil and (v52 >= 128 and v52 <= 143 or v52 == 222 or v52 == 223)) or v51:find("antiaim", 1, true) == nil or v51:find("visuals", 1, true) == nil then
          return nil
        end
        local v53 = msgpack.unpack(v51)
        if type(v53) ~= "table" then
          return nil
        end
        return v53
      end,
      read_db = function(arg12)
        local v51 = arg1[121](arg12.db)
        local v52 = arg1[121](arg12.backup_db)
        local is_kind = type(v51) == "table"
        local is_kind2 = type(v52) == "table"
        if is_kind and is_kind2 then
          if not ((tonumber(v51.revision) or 0) < (tonumber(v52.revision) or 0)) then
            return v51, false
          end
          return v52, true
        end
        if is_kind then
          return v51, false
        end
        if not is_kind2 then
          return {}, false
        end
        return v52, true
      end,
      ensure_defaults = function(arg12)
        local v51, v52 = arg12:read_db()
        arg12.configs_db = type(v51) == "table" and v51 or {}
        arg12.write_revision = tonumber(arg12.configs_db.revision) or 0
        local v53 = type(arg12.configs_db.cfg_list) == "table" and arg12.configs_db.cfg_list or {}
        local v54 = type(arg12.configs_db.menu_list) == "table" and arg12.configs_db.menu_list or {}
        local tbl61 = {}
        local tbl62 = {}
        for i10 = 1, #v53 do
    -- deobfuscated and skadooshed by mr pompieru
          local v55 = v53[i10]
          if type(v55) == "table" then
            if type(v55[1]) == "string" then
              if type(v55[2]) == "string" then
                if v55[1] ~= "" then
                  if v55[1] ~= "Default - Admin" then
                    tbl61[#tbl61 + 1] = {v55[1], v55[2]}
                    tbl62[#tbl62 + 1] = v55[1]
                  end
                end
              end
            end
          end
        end
        local v56 = #tbl61 ~= #v53 or #tbl62 ~= #v54
        if not v56 then
          for i11 = 1, #tbl61 do
            local v57 = v53[i11]
            if type(v57) ~= "table" or v57[1] ~= tbl61[i11][1] or v57[2] ~= tbl61[i11][2] or v54[i11] ~= tbl62[i11] then
              v56 = true
              break
            end
          end
        end
        arg12.configs_db.cfg_list = tbl61
        arg12.configs_db.menu_list = tbl62
        local v58 = false
        for i12 = #arg12.configs_db.cfg_list, 1, -1 do
          local v59 = arg12.configs_db.cfg_list[i12]
          if type(v59) == "table" then
            if v59[1] == "Default - Admin" then
              table.remove(arg12.configs_db.cfg_list, i12)
              table.remove(arg12.configs_db.menu_list, i12)
              v58 = true
            end
          end
        end
        if v58 or v56 or v52 then
          arg12:write_db()
        end
      end,
      save_config = function(arg12, arg2)
        local v51 = arg12.configs_db.cfg_list[arg2]
        if type(v51) ~= "table" then
          arg1[86]("play resource/warning.wav")
          return
        end
        local encoded_payload = arg12:build_encoded_payload()
        if encoded_payload == nil then
          arg1[86]("play resource/warning.wav")
          return
        end
        v51[2] = encoded_payload
        arg12.configs_db.menu_list[arg2] = v51[1]
        if arg12:write_db() then
          arg1[86]("play ui\\beepclear")
        else
          arg1[86]("play resource/warning.wav")
        end
      end,
      create_config = function(arg12, arg2)
        local v51 = fn76(arg2)
        if v51 == "" then
          arg1[86]("play resource/warning.wav")
          return
        end
        for i10 = #arg12.configs_db.menu_list, 1, -1 do
          if arg12.configs_db.menu_list[i10] == v51 then
            return i10
          end
        end
        if arg12.max_configs <= #arg12.configs_db.cfg_list then
          arg1[86]("play resource/warning.wav")
          return
        end
        local encoded_payload = arg12:build_encoded_payload()
        if encoded_payload == nil then
          arg1[86]("play resource/warning.wav")
          return
        end
        table.insert(arg12.configs_db.cfg_list, {v51, encoded_payload})
        table.insert(arg12.configs_db.menu_list, v51)
        if arg12:write_db() then
          arg1[86]("play ui\\beepclear")
        else
          arg1[86]("play resource/warning.wav")
        end
        return #arg12.configs_db.cfg_list
      end,
      remove_config = function(arg12, arg2)
        local v51 = arg12.configs_db.cfg_list[arg2]
        if not v51 then
          arg1[86]("play resource/warning.wav")
          return
        end
        local v52 = v51[1]
        for i10 = #arg12.configs_db.cfg_list, 1, -1 do
    -- deobfuscated and skadooshed by mr pompieru
          if arg12.configs_db.cfg_list[i10][1] == v52 then
            table.remove(arg12.configs_db.cfg_list, i10)
            table.remove(arg12.configs_db.menu_list, i10)
          end
        end
        if arg12:write_db() then
          arg1[86]("play ui\\beepclear")
        else
          arg1[86]("play resource/warning.wav")
        end
      end,
      load_config = function(arg12, arg2)
        arg12:build_maps()
        local v51 = arg12.configs_db.cfg_list[arg2]
        if not v51 or v51[2] == nil or v51[2] == "" then
          arg1[86]("play resource/warning.wav")
          return
        end
        if #arg12.configs_db.cfg_list < arg2 then
          arg1[86]("play resource/warning.wav")
          return
        end
        local v52 = arg12:decode(v51[2])
        if type(v52) ~= "table" then
          arg1[86]("play resource/warning.wav")
          return
        end
        local selected_groups = arg12:get_selected_groups()
        if selected_groups.Antiaim then
          arg12:apply_group(arg12.maps.antiaim, v52.antiaim)
        end
        if selected_groups.Visuals then
          arg12:apply_group(arg12.maps.visuals, v52.visuals)
        end
        arg1[86]("play ui\\beepclear")
      end,
      export_config = function(arg1_2)
        local encoded_payload = arg1_2:build_encoded_payload()
        if encoded_payload ~= nil then
          clipboard.set(encoded_payload)
          arg1[86]("play ui\\beepclear")
          return
        end
        arg1[86]("play resource/warning.wav")
      end,
      import_config = function(arg12)
        arg12:build_maps()
        local v51 = fn72()
        if #v51 == 0 then
          arg1[86]("play resource/warning.wav")
          return
        end
        local v52 = nil
        for i10 = 1, #v51 do
          v52 = arg12:decode(v51[i10])
          if type(v52) == "table" then
            break
          end
        end
        if type(v52) ~= "table" then
          arg1[86]("play resource/warning.wav")
          return
        end
        arg12:apply_group(arg12.maps.antiaim, v52.antiaim)
        arg12:apply_group(arg12.maps.visuals, v52.visuals)
        arg1[86]("play ui\\beepclear")
      end,
      update_list = function(arg12)
        if #arg12.configs_db.menu_list == 0 then
          tbl12.config.list:update({"No configs"})
          tbl12.config.list:set(0)
          return
        end
        tbl12.config.list:update(arg12.configs_db.menu_list)
        local list = tbl12.config.list:get()
        if type(list) ~= "number" then
          tbl12.config.list:set(0)
          return
        end
        if #arg12.configs_db.menu_list - 1 < list then
          tbl12.config.list:set(#arg12.configs_db.menu_list - 1)
        end
      end,
      init_callbacks = function(arg12)
        function tbl12.config.handlers.load()
          arg12:load_config(fn75())
          arg12:update_list()
        end
        function tbl12.config.handlers.save()
          local v51 = fn76(tbl12.config.name:get())
          local v52 = fn75()
          local v53 = arg12.configs_db.cfg_list[v52]
          if v51 ~= "" and v51 ~= (type(v53) == "table" and v53[1] or nil) then
            local config2 = arg12:create_config(v51)
            arg12:update_list()
            if type(config2) == "number" then
              tbl12.config.list:set(config2 - 1)
            end
            tbl12.config.name:set("")
          elseif v51 ~= "" then
            tbl12.config.name:set("")
          end
          arg12:save_config(fn75())
          arg12:update_list()
        end
        function tbl12.config.handlers.delete()
          arg12:remove_config(fn75())
          arg12:update_list()
        end
        function tbl12.config.handlers.export()
          arg12:export_config()
        end
        function tbl12.config.handlers.import()
          arg12:import_config()
        end
      end,
      init = function(arg12)
        arg12:build_maps()
        arg12:ensure_defaults()
        arg12:update_list()
        arg12:init_callbacks()
      end
    }
    tbl40:init()
  end
  do
    local tbl41 = {
      choked_commands = 0,
      active = false,
      saved_usercmd = nil,
      saved_limit = nil,
      is_enabled = function()
        local v51 = tbl12.antiaim ~= nil and tbl12.antiaim.features or nil
        local v52 = v51 ~= nil and v51.fakelag_exploit_enabled or nil
        return v52 ~= nil and v52:get() == true
      end
    }
    function tbl41.sync()
      if not tbl41.is_enabled() then
        return
      end
      local v51 = tbl12.antiaim ~= nil and tbl12.antiaim.features or nil
      local v52 = v51 ~= nil and v51.fakelag_exploit_tick or nil
      if v52 == nil then
        return
      end
      local v53 = v52:get()
      if type(v53) ~= "number" then
        return
      end
      tbl3.misc.usercmd:set(v53)
    end
    function tbl41.capture_original()
      if tbl41.saved_usercmd == nil then
        tbl41.saved_usercmd = tbl3.misc.usercmd.get_original ~= nil and tbl3.misc.usercmd:get_original() or tbl3.misc.usercmd:get()
      end
      if tbl41.saved_limit == nil then
        tbl41.saved_limit = tbl3.antiaim.fakelag.limit.get_original ~= nil and tbl3.antiaim.fakelag.limit:get_original() or tbl3.antiaim.fakelag.limit:get()
      end
    end
    function tbl41.restore_original()
      if tbl41.saved_usercmd ~= nil then
        local saved_usercmd = tbl41.saved_usercmd
        if type(saved_usercmd) == "number" then
          saved_usercmd = arg1[162](saved_usercmd, 16)
        end
        tbl3.misc.usercmd:set(saved_usercmd)
        tbl41.saved_usercmd = nil
      end
      if tbl41.saved_limit ~= nil then
        local saved_limit = tbl41.saved_limit
        if type(saved_limit) == "number" then
          saved_limit = arg1[162](saved_limit, 14)
        end
        tbl3.antiaim.fakelag.limit:set(saved_limit)
        tbl41.saved_limit = nil
      end
    end
    function tbl41.setup_command(cmd)
      if not tbl41.is_enabled() then
        tbl41.choked_commands = 0
        return
      end
      if 16 < cmd.chokedcommands then
        tbl41.choked_commands = cmd.chokedcommands
      else
        tbl41.choked_commands = 0
      end
    end
    function tbl41.paint()
      if not tbl41.is_enabled() then
        return
      end
      if not tbl3.antiaim.fakelag.on:get() then
    -- deobfuscated and skadooshed by mr pompieru
        return
      end
      local v51 = arg1[32]()
      if v51 == nil or not arg1[50](v51) then
        return
      end
      local usercmd2 = tbl3.misc.usercmd:get()
      if usercmd2 == nil or usercmd2 == 0 then
        return
      end
      local v52 = tbl41.choked_commands * 100 / usercmd2
      local v53 = 255 - v52 / 1.62 * 2.29824561404
      local v54 = v52 / 1.62 * 3.42105263158
      local v55 = v52 / 1.62 * 0.22807017543
      local v56 = arg1[138](v53, v54, v55, 255, "PEEK")
      if v56 ~= nil then
        arg1[127](90, v56 + 19, 0, 0, 0, 150, 10, 0, 1, 5)
        arg1[127](90, v56 + 19, v53, v54, v55, 255, 9, 0, v52 / 100, 4)
        return
      end
    end
    function tbl41.update()
      local v51 = tbl41.is_enabled()
      if v51 then
        tbl41.capture_original()
        tbl41.sync()
      else
        tbl41.choked_commands = 0
      end
      if tbl41.active ~= v51 then
        tbl41.active = v51
        tbl4.set_callback("setup_command", tbl41.setup_command, v51)
        tbl4.set_callback("paint", tbl41.paint, v51)
        if not v51 then
          tbl41.restore_original()
        end
        return
      end
      if not v51 then
        tbl41.restore_original()
      end
    end
    if tbl12.antiaim ~= nil and tbl12.antiaim.features ~= nil then
      local features2 = tbl12.antiaim.features
      if features2.fakelag_exploit_enabled ~= nil then
        features2.fakelag_exploit_enabled:set_callback(tbl41.update, true)
      end
      if features2.fakelag_exploit_tick ~= nil then
        features2.fakelag_exploit_tick:set_callback(tbl41.sync)
      end
    end
    tbl4.set_callback("post_config_load", tbl41.update)
    tbl4.set_callback("shutdown", function()
      if tbl41.active then
        tbl41.active = false
        tbl4.set_callback("setup_command", tbl41.setup_command, false)
        tbl4.set_callback("paint", tbl41.paint, false)
        tbl41.restore_original()
        return
      end
      tbl41.restore_original()
    end)
  end
  do
    local v30 = cvar.sv_maxusrcmdprocessticks_holdaim
    local tbl42 = {
      apply = function(arg12)
        if v30 == nil or v30.set_int == nil then
          return
        end
        v30:set_int(arg12 and 0 or 1)
      end
    }
    function tbl42.update()
      local v51 = tbl12.ragebot ~= nil and tbl12.ragebot.hold_aim_ticks or nil
      tbl42.apply(v51 ~= nil and v51:get() == true)
    end
    if tbl12.ragebot ~= nil and tbl12.ragebot.hold_aim_ticks ~= nil then
      tbl12.ragebot.hold_aim_ticks:set_callback(tbl42.update, true)
    end
    tbl4.set_callback("shutdown", function()
      if not tbl5.is_quit() then
        tbl42.apply(false)
        return
      end
    end)
  end
  do
    local v31 = 0
    local v32 = 0
    local v33 = arg1[30]()
    local function fn79(arg12, arg2)
      if arg12 == nil or arg2 == nil then
        return false
      end
      local v51 = arg12:get()
      if type(v51) == "string" then
    -- deobfuscated and skadooshed by mr pompieru
        return v51 == arg2
      end
      if type(v51) ~= "table" then
        return false
      end
      if v51[arg2] == true then
        return true
      end
      for i10 = 1, #v51 do
        if v51[i10] == arg2 then
          return true
        end
      end
      return false
    end
    local function fn80(arg12, arg2)
      if arg12 == nil then
        return arg2
      end
      local tbl61 = {arg12:get()}
      local v51 = tbl61[1]
      if type(v51) == "table" then
        if v51.r ~= nil then
          return {v51.r or arg2[1], v51.g or arg2[2], v51.b or arg2[3], v51.a or arg2[4]}
        end
        if v51[1] ~= nil then
          return {v51[1] or arg2[1], v51[2] or arg2[2], v51[3] or arg2[3], v51[4] or arg2[4]}
        end
      end
      if type(v51) ~= "number" then
        return arg2
      end
      return {v51 or arg2[1], tbl61[2] or arg2[2], tbl61[3] or arg2[3], tbl61[4] or arg2[4]}
    end
    local function fn81(arg12)
      if arg12 == nil then
        return nil
      end
      local v51 = arg1[40]()
      if v51 == nil then
        return nil
      end
      local v52 = arg1[47](v51, "m_iKills", arg12) or 0
      local v53 = arg1[47](v51, "m_iDeaths", arg12) or 0
      if not (0 < v53) then
        return v52
      end
      return v52 / v53
    end
    local function fn82(arg12)
      if arg12 == nil or arg12 == "" then
        return "d"
      end
      if string.find(arg12, "d", 1, true) == nil then
        return arg12 .. "d"
      end
      return arg12
    end
    local function fn83()
      local v51 = tbl3.visuals and tbl3.visuals.dpi
      if v51 == nil then
        return 1
      end
      local v52 = v51:get()
      if type(v52) == "number" then
        if not (10 < v52) then
          return tbl4.clamp(v52, 0.5, 2)
        end
        return tbl4.clamp(v52 * 0.01, 0.5, 2)
      end
      if type(v52) == "string" then
        local num = tonumber(v52:match("(%d+%.?%d*)"))
        if num ~= nil and 0 < num then
          return tbl4.clamp(num * 0.01, 0.5, 2)
        end
      end
      return 1
    end
    local function fn84(arg1_2)
      return tbl4.clamp(arg1_2 or 1, 0.5, 2)
    end
    local function fn85()
      v31 = v31 + 1
      local v51 = arg1[30]()
      if 1.5 <= v51 - v33 then
        v32 = v31 / (v51 - v33)
        v31 = 0
        v33 = v51
      end
      return arg1[154](v32 + 0.5)
    end
    local function fn86(arg12, arg2, arg3, arg4)
      local v51, v52 = arg1[57]()
      local v53 = arg1[151](3, arg1[154](5 * arg4 + 0.5))
      local v54 = arg1[151](3, arg1[154](5 * arg4 + 0.5))
      if arg3 == "Top Left" then
        return v53, v54
      end
      if arg3 == "Top Center" then
        return arg1[154]((v51 - arg12) * 0.5 + 0.5), v54
      end
      if arg3 == "Bottom Left" then
        return v53, v52 - arg2 - v54
      end
      if arg3 == "Bottom Center" then
        return arg1[154]((v51 - arg12) * 0.5 + 0.5), v52 - arg2 - v54
      end
      if arg3 ~= "Bottom Right" then
        return v51 - arg12 - v53, v54
      end
      return v51 - arg12 - v53, v52 - arg2 - v54
    end
    local function fn87(arg12)
      local v51 = arg1[32]()
      if v51 == nil or v51 == 0 then
        return
      end
      local v52 = fn83()
      local v53 = arg1[151](0, arg1[154](arg1[67]() * 1000 + 0.5))
      local v54 = arg1[28]()
      local v55 = v54 ~= nil and v54 > 0 and arg1[154](1 / v54 + 0.5) or 0
      local v56, v57, v58 = arg1[96]()
      local text = string.format("BOOFED BY POMPIERU | rtt: %ims | rate: %i | %02d:%02d:%02d", v53, v55, v56 or 0, v57 or 0, v58 or 0)
      local v59 = fn82(nil)
      local v60 = fn82("r")
      local v61, v62 = arg1[136](v59, text)
      local v63 = arg1[151](4, arg1[154](6 * v52 + 0.5))
      local v64 = arg1[151](2, arg1[154](3 * v52 + 0.5))
      local v65 = arg1[151](14, arg1[154](20 * v52 + 0.5))
      local v66 = v61 + v63 * 2
      local v67 = arg1[151](v65, v62 + v64 * 2)
      local v68, v69 = fn86(v66, v67, arg12 or "Top Right", v52)
      local v70 = v69 + arg1[154]((v67 - v62) * 0.5 + 0.5)
      arg1[128](v68, v69, v66, v67, 240, 110, 140, 130)
      arg1[131](v68 + v66 - v63, v70, 240, 160, 180, 250, v60, nil, text)
    end
    local function fn88(arg12, arg2, arg3, arg4)
      local v51 = fn84(fn83())
      local function fn149(arg1_2)
        return arg1[154](arg1_2 * v51 + 0.5)
      end
      local v52 = fn85()
      local v53 = arg1[151](0, arg1[154](arg1[67]() * 1000 + 0.5))
      local v54, v55, v56 = arg1[96]()
      local v57 = fn81(arg1[32]())
      local tbl61 = {242, 242, 242, 248}
      local tbl62 = {217, 217, 217, 238}
      if not arg3 then
        arg3 = {186, 255, 15, 255}
      end
      local tbl63 = {{text = "BOOFED BY", color = tbl61, gap = 0}, {text = " POMPIERU", color = arg3, gap = fn149(13)}}
      local function fn150(arg1_2, arg2_2)
        tbl63[#tbl63 + 1] = {text = tostring(arg1_2), color = arg3, gap = fn149(4)}
        tbl63[#tbl63 + 1] = {text = arg2_2, color = tbl62, gap = fn149(11), flags = "-"}
      end
      if fn79(arg12, "FPS") then
        fn150(v52, "FPS")
      end
      if fn79(arg12, "Ping") then
        fn150(v53, "PING")
      end
      if fn79(arg12, "K/D ratio") and v57 ~= nil then
        fn150(string.format("%.1f", v57), "K/D")
      end
      if fn79(arg12, "Clock") then
        tbl63[#tbl63 + 1] = {text = string.format("%02d:%02d:%02d", v54 or 0, v55 or 0, v56 or 0), color = tbl61, gap = 0}
      elseif 0 < #tbl63 then
        tbl63[#tbl63].gap = 0
      end
      local v58 = 0
      local v59 = 0
      for i10 = 1, #tbl63 do
        local v60 = tbl63[i10]
        local v61, v62 = arg1[136](v60.flags or nil, v60.text)
        if not v61 then
          v61 = 0
        end
        local v63 = v58 + v61
        local gap = v60.gap
        if not gap then
          gap = 0
        end
        v58 = v63 + gap
        local v64 = arg1[151]
        if not v62 then
          v62 = 0
        end
        v59 = v64(v59, v62)
      end
      local v65 = v58 + fn149(34)
      local v66 = fn149(20)
      local v67, v68 = fn86(v65, v66, arg2 or "Top Center", v51)
      local v69 = arg1[151](1, fn149(1))
      local v70 = arg1[151](fn149(8), arg1[154](v65 * 0.08 + 0.5))
    -- deobfuscated and skadooshed by mr pompieru
      local v71 = arg1[162](v70, arg1[154](v65 * 0.5))
      local v72 = arg1[151](0, v65 - v71 * 2)
      local v73 = v68 + v69
      local v74 = arg1[151](1, v66 - v69 * 2)
      local v75 = tbl4.clamp(arg1[154]((arg4 or 110) + 0.5), 0, 255)
      local function fn151(arg13)
        arg1[129](v67, arg13, v71, v69, 0, 0, 0, 0, 0, 0, 0, 210, true)
        if 0 < v72 then
          arg1[128](v67 + v71, arg13, v72, v69, 0, 0, 0, 210)
        end
        arg1[129](v67 + v71 + v72, arg13, v71, v69, 0, 0, 0, 210, 0, 0, 0, 0, true)
      end
      fn151(v68)
      arg1[129](v67, v73, v71, v74, 0, 0, 0, 0, 0, 0, 0, v75, true)
      if 0 < v72 then
        arg1[128](v67 + v71, v73, v72, v74, 0, 0, 0, v75)
      end
      arg1[129](v67 + v71 + v72, v73, v71, v74, 0, 0, 0, v75, 0, 0, 0, 0, true)
      fn151(v68 + v66 - v69)
      local v76 = v67 + arg1[154]((v65 - v58) * 0.5 + 0.5)
      for i11 = 1, #tbl63 do
        local v77 = tbl63[i11]
        local color = v77.color
        local flags = v77.flags
        if not flags then
          flags = nil
        end
        local v78, v79 = arg1[136](flags, v77.text)
        if not v78 then
          v78 = 0
        end
        if not v79 then
          v79 = v59
        end
        arg1[131](v76, v68 + arg1[154]((v66 - v79) * 0.5 + 0.5), color[1], color[2], color[3], color[4], flags, 0, v77.text)
        local v80 = v76 + v78
        local gap2 = v77.gap
        if not gap2 then
          gap2 = 0
        end
        v76 = v80 + gap2
      end
    end
    arg1[56]("paint_ui", ({
      paint_ui = function()
        if tbl5.skip_native_cleanup() then
          return
        end
        if not fn20("paint_ui:watermark") then
          return
        end
        local v51 = tbl12.visuals and tbl12.visuals.stubs
        if v51 == nil or v51.watermark == nil or not v51.watermark:get() then
          return
        end
        local v52 = v51.watermark_style ~= nil and v51.watermark_style:get() or "CS2"
        local v53 = v51.watermark_position ~= nil and v51.watermark_position:get() or "Top Right"
        if v52 ~= "Supremacy" then
          local v54 = fn80(v51.watermark_accent_color, {186, 255, 15, 255})
          local v55 = v51.watermark_cs2_gradient ~= nil and v51.watermark_cs2_gradient:get() or 110
          fn88(v51.watermark_display, v53, v54, v55)
          return
        end
        fn87(v53)
      end
    }).paint_ui)
  end
  do
    local tbl43 = {
      active = false,
      items = {},
      shots = {},
      max_items = 5,
      hold_time = 4.2,
      hitgroups = {
        "generic",
        "head",
        "chest",
        "stomach",
        "left arm",
        "right arm",
        "left leg",
        "right leg",
        "neck",
        "?",
        "gear"
      },
      is_enabled = function()
        local v51 = tbl12.visuals and tbl12.visuals.stubs
        return v51 ~= nil and v51.aimbot_logs ~= nil and v51.aimbot_logs:get() == true
      end,
      get_gradient_alpha = function()
        local v51 = tbl12.visuals and tbl12.visuals.stubs
        local v52 = v51 ~= nil and v51.aimbot_logs_gradient or nil
        if v52 ~= nil then
          return tbl4.clamp(arg1[154]((v52:get() or 95) + 0.5), 0, 255)
        end
    -- deobfuscated and skadooshed by mr pompieru
        return 95
      end,
      get_picker_color = function(arg12, arg2, arg3)
        if arg12 == nil then
          return arg2[1], arg2[2], arg2[3], arg3
        end
        local tbl61 = {arg12:get()}
        local v51 = tbl61[1]
        local v52 = nil
        local v53 = nil
        local v54 = nil
        local v55 = nil
        if type(v51) == "table" then
          v52 = v51.r or v51[1]
          v53 = v51.g or v51[2]
          v54 = v51.b or v51[3]
          v55 = v51.a or v51[4]
        elseif type(v51) == "number" then
          v52 = tbl61[1]
          v53 = tbl61[2]
          v54 = tbl61[3]
          v55 = tbl61[4]
        end
        return v52 or arg2[1], v53 or arg2[2], v54 or arg2[3], arg1[162](arg3, v55 or 255)
      end
    }
    function tbl43.console_color(arg1_2)
      local v51, v52, v53 = tbl43.get_segment_color(arg1_2, 255)
      return v51, v52, v53
    end
    function tbl43.get_dpi_scale()
      local v51 = tbl3.visuals and tbl3.visuals.dpi
      if v51 == nil then
        return 1
      end
      local v52 = v51:get()
      if type(v52) == "number" then
        if not (10 < v52) then
          return tbl4.clamp(v52, 0.5, 2)
        end
        return tbl4.clamp(v52 * 0.01, 0.5, 2)
      end
      if type(v52) == "string" then
        local num = tonumber(v52:match("(%d+%.?%d*)"))
        if num ~= nil and 0 < num then
          return tbl4.clamp(num * 0.01, 0.5, 2)
        end
      end
      return 1
    end
    function tbl43.get_hitgroup(arg1_2)
      return tbl43.hitgroups[(tonumber(arg1_2) or 0) + 1] or "?"
    end
    function tbl43.get_player_name(arg12)
      if arg12 == nil or arg12 == 0 then
        return "?"
      end
      local v51 = arg1[43](arg12)
      if type(v51) ~= "string" or v51 == "" then
        return "?"
      end
      return v51
    end
    function tbl43.get_player_health(arg1_2)
      local v51 = arg1[47](arg1_2, "m_iHealth")
      if type(v51) ~= "number" then
        return 0
      end
      return arg1[151](0, v51)
    end
    function tbl43.push(arg12)
      if arg12 == nil then
        return
      end
      tbl43.output_console(arg12)
      table.insert(tbl43.items, 1, {segments = arg12, time = arg1[30]()})
      while tbl43.max_items < #tbl43.items do
        table.remove(tbl43.items)
      end
    end
    function tbl43.output_console(arg12)
      local v51 = "hit"
      for i10 = 1, #arg12 do
        local v52 = arg12[i10][2]
        if v52 ~= nil then
          if v52 ~= "text" then
            v51 = v52
            break
          end
        end
      end
      local v53, v54, v55 = tbl43.console_color(v51)
      arg1[60](v53, v54, v55, "[andromeda] \0")
      for i11 = 1, #arg12 do
        local v56 = arg12[i11]
        local v57, v58, v59 = tbl43.console_color(v56[2])
        arg1[60](v57, v58, v59, tostring(v56[1]) .. "\0")
      end
      arg1[60](220, 220, 220, "\n\0")
    end
    function tbl43.aim_fire(e)
      if e == nil or e.id == nil then
        return
      end
      tbl43.shots[e.id] = {
        target = tonumber(e.target) or e.target,
        damage = tonumber(e.damage) or 0,
        hitgroup = tonumber(e.hitgroup) or 0,
        chance = tonumber(e.hit_chance) or 0,
        backtrack = tonumber(e.backtrack) or 0
      }
    end
    function tbl43.aim_hit(e)
      if e == nil or e.target == nil then
        return
      end
      local v51 = e.id ~= nil and tbl43.shots[e.id] or nil
      local num = tonumber(e.target) or e.target
      local player_name = tbl43.get_player_name(num)
      local hitgroup = tbl43.get_hitgroup(e.hitgroup)
      local v52 = arg1[154]((tonumber(e.damage) or 0) + 0.5)
      local player_health = tbl43.get_player_health(num)
      tbl43.push({
        {"Hit ", "text"},
        {player_name, "hit"},
        {" in the ", "text"},
        {hitgroup, "hit"},
        {" for ", "text"},
        {tostring(v52), "hit"},
        {" damage (", "text"},
        {tostring(player_health), "hit"},
        {" health remaining)", "text"}
      })
      if v51 ~= nil and e.id ~= nil then
        tbl43.shots[e.id] = nil
      end
    end
    function tbl43.aim_miss(e)
      if e == nil or e.target == nil then
        return
      end
      local v51 = e.id ~= nil and tbl43.shots[e.id] or nil
      local num = tonumber(e.target) or e.target
      local player_name = tbl43.get_player_name(num)
      local hitgroup = tbl43.get_hitgroup(e.hitgroup or v51 ~= nil and v51.hitgroup or 0)
      local v52 = e.reason == "?" and "resolver" or tostring(e.reason or "?")
      tbl43.push({
        {"Missed ", "text"},
        {player_name, "miss"},
        {" in the ", "text"},
        {hitgroup, "miss"},
        {" due to ", "text"},
        {v52, "miss"}
      })
      if v51 ~= nil and e.id ~= nil then
        tbl43.shots[e.id] = nil
      end
    end
    function tbl43.player_hurt(e)
      if e == nil then
        return
      end
      local v51 = arg1[32]()
      if e.userid == nil or e.attacker == nil then
        return
      end
      if v51 == nil or arg1[54](tonumber(e.userid) or e.userid) ~= v51 then
        return
      end
      local v52 = arg1[54](tonumber(e.attacker) or e.attacker)
      if v52 == nil or v52 == 0 or v52 == v51 then
        return
      end
      local v53 = arg1[154]((tonumber(e.dmg_health) or 0) + 0.5)
      local v54 = arg1[151](0, arg1[154]((tonumber(e.health) or tbl43.get_player_health(v51)) + 0.5))
      local hitgroup = tbl43.get_hitgroup(e.hitgroup)
      local player_name = tbl43.get_player_name(v52)
      tbl43.push({
        {"Got Hit by ", "text"},
        {player_name, "got"},
        {" in the ", "text"},
        {hitgroup, "got"},
        {" for ", "text"},
        {tostring(v53), "got"},
        {" damage (", "text"},
        {tostring(v54), "got"},
        {" health remaining)", "text"}
      })
    end
    function tbl43.clear()
      for i10 = #tbl43.items, 1, -1 do
        tbl43.items[i10] = nil
      end
      for k5 in pairs(tbl43.shots) do
    -- deobfuscated and skadooshed by mr pompieru
        tbl43.shots[k5] = nil
      end
    end
    function tbl43.get_segment_color(arg12, arg2)
      local v51 = tbl12.visuals and tbl12.visuals.stubs
      if arg12 == "hit" then
        return tbl43.get_picker_color(v51 ~= nil and v51.aimbot_logs_hit_color or nil, {201, 178, 88}, arg2)
      end
      if arg12 == "got" then
        return tbl43.get_picker_color(v51 ~= nil and v51.aimbot_logs_got_color or nil, {201, 178, 88}, arg2)
      end
      if arg12 ~= "miss" then
        return 220, 220, 220, arg2
      end
      return tbl43.get_picker_color(v51 ~= nil and v51.aimbot_logs_miss_color or nil, {228, 83, 78}, arg2)
    end
    function tbl43.measure_item(arg12, arg2)
      local v51 = 0
      local v52 = 0
      for i10 = 1, #arg12.segments do
        local v53, v54 = arg1[136](arg2, arg12.segments[i10][1])
        if not v53 then
          v53 = 0
        end
        v51 = v51 + v53
        local v55 = arg1[151]
        if not v54 then
          v54 = 0
        end
        v52 = v55(v52, v54)
      end
      return v51, v52
    end
    function tbl43.draw_background(arg12, arg2, arg3, arg4, arg5)
      local v51 = arg1[162](arg1[154](arg3 * 0.28 + 0.5), 42)
      local v52 = arg1[151](0, arg3 - v51 * 2)
      local v53 = arg1[162](230, arg5 + 45)
      arg1[129](arg12, arg2, v51, arg4, 0, 0, 0, 0, 0, 0, 0, arg5, true)
      if 0 < v52 then
        arg1[128](arg12 + v51, arg2, v52, arg4, 0, 0, 0, arg5)
      end
      arg1[129](arg12 + v51 + v52, arg2, v51, arg4, 0, 0, 0, arg5, 0, 0, 0, 0, true)
      arg1[129](arg12, arg2, v51, 1, 0, 0, 0, 0, 0, 0, 0, v53, true)
      if 0 < v52 then
        arg1[128](arg12 + v51, arg2, v52, 1, 0, 0, 0, v53)
        arg1[128](arg12 + v51, arg2 + arg4 - 1, v52, 1, 0, 0, 0, v53)
      end
      arg1[129](arg12 + v51 + v52, arg2, v51, 1, 0, 0, 0, v53, 0, 0, 0, 0, true)
      arg1[129](arg12, arg2 + arg4 - 1, v51, 1, 0, 0, 0, 0, 0, 0, 0, v53, true)
      arg1[129](arg12 + v51 + v52, arg2 + arg4 - 1, v51, 1, 0, 0, 0, v53, 0, 0, 0, 0, true)
    end
    function tbl43.paint()
      if tbl5.skip_native_cleanup() then
        return
      end
      if not tbl43.active then
        return
      end
      local v51 = #tbl43.items
      if v51 == 0 then
        return
      end
      local v52 = arg1[30]()
      local dpi_scale = tbl43.get_dpi_scale()
      local v53 = arg1[154](5 * dpi_scale + 0.5)
      local v54 = arg1[154](5 * dpi_scale + 0.5)
      local v55 = arg1[151](2, arg1[154](4 * dpi_scale + 0.5))
      local v56 = arg1[151](4, arg1[154](6 * dpi_scale + 0.5))
      local v57 = arg1[151](2, arg1[154](3 * dpi_scale + 0.5))
      local gradient_alpha = tbl43.get_gradient_alpha()
      local v58 = 0
      for i10 = v51, 1, -1 do
        local v59 = tbl43.items[i10]
        local v60 = v52 - v59.time
        if tbl43.hold_time < v60 then
          table.remove(tbl43.items, i10)
        else
          local v61 = tbl4.clamp((tbl43.hold_time - v60) / 0.45, 0, 1)
          local v62 = tbl4.clamp(v60 / 0.18, 0, 1)
          local v63 = arg1[154](255 * arg1[162](v61, v62) + 0.5)
          local v64, v65 = tbl43.measure_item(v59, "d")
          local v66 = v65 + v57 * 2
          local v67 = v53 - arg1[154]((1 - v62) * 12 + 0.5)
          local v68 = v54 + v58 * (v66 + v55)
          local v69 = v67 + v56
          local v70 = v68 + arg1[154]((v66 - v65) * 0.5 + 0.5)
          local v71 = arg1[154](gradient_alpha * v63 / 255 + 0.5)
          tbl43.draw_background(v67, v68, v64 + v56 * 2, v66, v71)
          for i11 = 1, #v59.segments do
            local v72 = v59.segments[i11]
            local v73, v74, v75, v76 = tbl43.get_segment_color(v72[2], v63)
            arg1[131](v69, v70, v73, v74, v75, v76, "d", 0, v72[1])
            local v77 = arg1[136]("d", v72[1])
            if not v77 then
              v77 = 0
            end
            v69 = v69 + v77
          end
          v58 = v58 + 1
        end
      end
    end
    function tbl43.update()
      if tbl5.skip_native_cleanup() then
        return
      end
      local v51 = tbl43.is_enabled()
      if tbl43.active == v51 then
        return
      end
      tbl43.active = v51
      tbl4.set_callback("aim_fire", tbl43.aim_fire, v51)
      tbl4.set_callback("aim_hit", tbl43.aim_hit, v51)
      tbl4.set_callback("aim_miss", tbl43.aim_miss, v51)
      tbl4.set_callback("player_hurt", tbl43.player_hurt, v51)
      tbl4.set_callback("paint", tbl43.paint, v51)
      if not v51 then
        tbl43.clear()
      end
    end
    function tbl43.shutdown()
      tbl4.set_callback("aim_fire", tbl43.aim_fire, false)
      tbl4.set_callback("aim_hit", tbl43.aim_hit, false)
      tbl4.set_callback("aim_miss", tbl43.aim_miss, false)
      tbl4.set_callback("player_hurt", tbl43.player_hurt, false)
      tbl4.set_callback("paint", tbl43.paint, false)
      tbl43.active = false
      tbl43.clear()
    end
    if tbl12.visuals ~= nil and tbl12.visuals.stubs ~= nil and tbl12.visuals.stubs.aimbot_logs ~= nil then
      tbl12.visuals.stubs.aimbot_logs:set_callback(tbl43.update, true)
    end
    tbl4.set_callback("paint_ui", tbl43.update)
    tbl4.set_callback("level_init", tbl43.clear)
    tbl4.set_callback("shutdown", function()
      if not tbl5.skip_native_cleanup() then
        tbl43.shutdown()
        return
      end
    end)
  end
  do
    local v34 = nil
    local function fn89()
      local v51 = arg1[151](0, arg1[154](arg1[67]() * 1000 + 0.5))
      if v51 < 40 then
        return {146, 183, 51, 255}
      end
      if v51 < 100 then
        return {183, 121, 51, 255}
      end
      return {139, 31, 31, 255}
    end
    local v35 = 0
    local function fn90(arg12)
      if arg12 == nil then
        return false
      end
      local v51 = arg1[47](arg12, "m_nTickBase")
      if type(v51) ~= "number" then
        return false
      end
      return arg1[23]() > v51
    end
    local function fn91(arg1_2)
      if not fn90(arg1_2) then
        return arg1[30]() < v35
      end
      v35 = arg1[30]() + 0.12
      return true
    end
    local function fn92(arg12, arg2, arg3, arg4, arg5)
      local v51 = #arg12 + 1
      if not arg5 then
        arg5 = string.lower(arg2)
      end
      arg12[v51] = {text = arg2, color = arg3, order = arg4 or 100, legacy = arg5}
    end
    local function fn93(arg12, arg2, arg3, arg4, arg5, arg6, arg7)
      arg1[129](arg12, arg2, arg4, arg6, 0, 0, 0, 0, 0, 0, 0, arg7, true)
      if 0 < arg5 then
        arg1[128](arg12 + arg4, arg2, arg5, arg6, 0, 0, 0, arg7)
      end
      arg1[129](arg12 + arg4 + arg5, arg2, arg4, arg6, 0, 0, 0, arg7, 0, 0, 0, 0, true)
    end
    local function fn94(arg12, arg2, arg3, arg4, arg5)
      if arg3 <= 0 or arg4 <= 0 then
        return
      end
      local v51 = arg1[151](4, arg1[154](arg3 * 0.08 + 0.5))
      local v52 = arg1[162](v51, arg1[154](arg3 * 0.5))
      local v53 = arg1[151](0, arg3 - v52 * 2)
      local v54 = tbl4.clamp(arg5 or 110, 0, 255)
      local v55 = arg2 + 1
    -- deobfuscated and skadooshed by mr pompieru
      local v56 = arg1[151](1, arg4 - 2)
      fn93(arg12, arg2, arg3, v52, v53, 1, 210)
      arg1[129](arg12, v55, v52, v56, 0, 0, 0, 0, 0, 0, 0, v54, true)
      if 0 < v53 then
        arg1[128](arg12 + v52, v55, v53, v56, 0, 0, 0, v54)
      end
      arg1[129](arg12 + v52 + v53, v55, v52, v56, 0, 0, 0, v54, 0, 0, 0, 0, true)
      fn93(arg12, arg2 + arg4 - 1, arg3, v52, v53, 1, 210)
    end
    local function fn95(arg1_2, arg2)
      local str = tostring(arg1_2 or "")
      local v51 = arg1[154](#str * 0.5 + 0.5)
      local v52 = arg1[154](#str * 0.5 + 0.5)
      local v53 = arg1[154](v52 * tbl4.clamp(arg2 or 0, 0, 1) + 0.5)
      local v54 = arg1[151](1, v51 - v53)
      local v55 = arg1[162](#str, v51 + v53)
      return str:sub(v54, v55)
    end
    local function fn96()
      if tbl3.is_quick_peek() or v34 ~= nil and v34.e_peek == true then
        return "E-PEEK", {255, 0, 153, 255}
      end
      if v34 ~= nil and v34.manual ~= nil then
        return "MANUAL", {209, 139, 230, 255}
      end
      local v51 = tbl12.antiaim ~= nil and tbl12.antiaim.features ~= nil and tbl12.antiaim.features.hotkeys or nil
      if v51 == nil or v51.freestanding == nil or not v51.freestanding:get() then
        return "DYNAMIC", {177, 151, 255, 255}
      end
      return "FREESTANDING", {209, 139, 230, 255}
    end
    local function fn97(arg1_2)
      if not fn91(arg1_2) then
        return "dt", {255, 64, 64, 255}
      end
      if not (0 < (v11 ~= nil and v11.exploits ~= nil and v11.exploits.defensive ~= nil and v11.exploits.defensive.left or 0)) then
        return "dt", {0, 255, 0, 255}
      end
      return "dt+", {0, 255, 0, 255}
    end
    local function fn98(arg12, arg2, arg3, arg4)
      local v51 = tbl12.visuals.stubs.feature_indicators_offset ~= nil and tbl12.visuals.stubs.feature_indicators_offset:get() or 25
      local v52 = tbl3.is_slow_motion() and "DANGEROUS" or "ANDROMEDA"
      local v53 = tbl3.is_slow_motion() and {255, 25, 0, 255} or {218, 118, 0, 255}
      local v54, v55 = fn96()
      local v56 = arg2 + 10
      local v57 = arg3 + v51 + 15
      arg1[131](v56, arg3 + v51 - 5, v53[1], v53[2], v53[3], v53[4], "", 0, v52)
      arg1[131](v56, arg3 + v51 + 5, v55[1], v55[2], v55[3], v55[4], "", 0, v54)
      local v58 = false
      local v59 = false
      for i10 = 1, #arg12 do
        local legacy = arg12[i10].legacy
        if legacy == "dt" then
          v58 = true
        elseif legacy == "hide" then
          v59 = true
        end
      end
      if v59 then
        local v60 = fn95("AA", 1)
        arg1[131](v56, v57, 209, 139, 230, 255, "", 0, v60)
      end
      if v58 then
        local v61, v62 = fn97(arg4)
        arg1[131](v56, v57, v62[1], v62[2], v62[3], v62[4], "", 0, fn95(v61:upper(), 1))
      end
    end
    local v36 = 0
    local function fn99(arg1_2)
      local v51 = arg1_2 and 1 or 0
      if v36 ~= v51 then
        local v52 = v36
        local v53 = v52 + arg1[19]() * 12 * (v51 > v52 and 1 or -1)
        v36 = tbl4.clamp(v53, arg1[162](v52, v51), arg1[151](v52, v51))
        return v36
      end
      return v51
    end
    local function fn100()
      local minimum_damage = tbl3.ragebot.minimum_damage:get()
      local v51 = tbl3.ragebot.minimum_damage_override[2]
      local v52 = v51 ~= nil and v51:get() or minimum_damage
      if type(v52) ~= "number" then
        v52 = minimum_damage
      end
      local v53 = fn99((tbl3.is_minimum_damage()))
      local str = tostring(v52)
      local v54 = arg1[136]("b", str)
      local v55 = vector2(arg1[57]())
      local v56 = v55.x * 0.5 - v54 * 0.5 + 10
      local v57 = v55.y * 0.5 - 20
      local v58 = 255
      local v59 = 255
      local v60 = 255
      local damage_indicator = tbl12.visuals.stubs.damage_indicator
      if damage_indicator ~= nil and damage_indicator.get_color ~= nil then
    -- deobfuscated and skadooshed by mr pompieru
        local v61, v62, v63 = damage_indicator:get_color()
        if v61 ~= nil then
          v60 = v63
          v59 = v62
          v58 = v61
        end
      end
      arg1[131](v56, v57, v58, v59, v60, 255 * v53, "", 0, tostring(v52))
    end
    local tbl44 = {
      damage_paint = function()
        if tbl5.skip_native_cleanup() then
          return
        end
        if tbl12.visuals == nil or tbl12.visuals.stubs == nil or tbl12.visuals.stubs.damage_indicator == nil or not tbl12.visuals.stubs.damage_indicator:get() then
          return
        end
        local v51 = arg1[32]()
        if v51 == nil or not arg1[50](v51) then
          return
        end
        fn100()
      end,
      paint = function()
        if tbl5.skip_native_cleanup() then
          return
        end
        if not fn20("paint:feature_indicators") then
          return
        end
        if tbl12.visuals == nil or tbl12.visuals.stubs == nil or tbl12.visuals.stubs.feature_indicators == nil then
          return
        end
        if tbl12.visuals.stubs.feature_indicators == nil or tbl12.visuals.stubs.feature_indicators:get() ~= true then
          return
        end
        local v51 = arg1[32]()
        if v51 == nil or not arg1[50](v51) then
          return
        end
        local tbl61 = {}
        if tbl3.is_ping_spike() then
          fn92(tbl61, "PING", fn89(), 10, "ping")
        end
        if tbl3.is_on_shot_antiaim("no dt") then
          fn92(tbl61, "OSAA", {255, 255, 255, 220}, 20, "hide")
        end
        if tbl3.is_double_tap() then
          fn92(tbl61, "DT", fn91(v51) and {255, 255, 255, 200} or {255, 0, 50, 255}, 30, "dt")
        end
        if tbl3.is_fake_duck() then
          fn92(tbl61, "DUCK", {255, 255, 255, 220}, 40, "duck")
        end
        if tbl3.is_force_safe_point() then
          fn92(tbl61, "SAFE", {255, 255, 255, 220}, 50, "safe")
        end
        if tbl3.is_force_baim() then
          fn92(tbl61, "BODY", {255, 255, 255, 220}, 60, "baim")
        end
        if tbl12.antiaim ~= nil and tbl12.antiaim.features ~= nil and tbl12.antiaim.features.hotkeys ~= nil and tbl12.antiaim.features.hotkeys.freestanding ~= nil and tbl12.antiaim.features.hotkeys.freestanding:get() then
          fn92(tbl61, "FS", {255, 255, 255, 220}, 70, "fs")
        end
        table.sort(tbl61, function(arg1_2, arg2)
          return (arg1_2.order or 0) < (arg2.order or 0)
        end)
        local v52, v53 = arg1[57]()
        fn98(tbl61, arg1[154](v52 * 0.5 + 0.5), arg1[154](v53 * 0.5 + 0.5), v51)
      end
    }
    arg1[56]("paint", tbl44.damage_paint)
    arg1[56]("paint", tbl44.paint)
    local tbl45 = {
      active = false,
      capture_frame = -1,
      capture_count = 0,
      render_count = 0,
      capture_items = {},
      render_items = {},
      textures = {},
      visible_keys = {},
      current_keys = {},
      published_frame = -1,
      published_count = 0,
      planting_start_timee = nil,
      planting_duration = 3.2,
      last_capture_time = 0,
      max_items = 12,
      icon_paths = {
        hc = "andromeda/cs2/hc.svg",
        bomb = "andromeda/cs2/bomb_c4.svg",
        planted_bomb = "andromeda/cs2/bomb_c4.svg",
        bomb_planting = "andromeda/cs2/bomb_c4.svg",
        dt = "andromeda/cs2/bullets.svg",
        ping = "andromeda/cs2/ping.svg",
        force = "andromeda/cs2/crosshair.svg",
        safe = "andromeda/cs2/shield.svg",
        body = "andromeda/cs2/person.svg",
    -- deobfuscated and skadooshed by mr pompieru
        fs = "andromeda/cs2/freestanding.svg",
        fatal = "andromeda/cs2/warning.svg",
        damage = "andromeda/cs2/damage.svg",
        osaa = "andromeda/cs2/timer.svg",
        dormant = "andromeda/cs2/alert.svg",
        duck = "andromeda/cs2/duck.svg"
      },
      icon_path_prefixes = {"", "lua/", "lua\\", "csgo/lua/", "csgo\\lua\\"},
      icon_assets = {
        ["andromeda/cs2/cancel.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M16 2a14 14 0 1 0 0 28 14 14 0 0 0 0-28Zm6.8 18.7-2.1 2.1L16 18.1l-4.7 4.7-2.1-2.1 4.7-4.7-4.7-4.7 2.1-2.1 4.7 4.7 4.7-4.7 2.1 2.1-4.7 4.7 4.7 4.7Z\"/></svg>",
        ["andromeda/cs2/hc.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><circle cx=\"16\" cy=\"16\" r=\"10\" fill=\"none\" stroke=\"white\" stroke-width=\"3\"/><path fill=\"none\" stroke=\"white\" stroke-width=\"3\" stroke-linecap=\"round\" d=\"M8 24 24 8\"/><path fill=\"none\" stroke=\"white\" stroke-width=\"2\" stroke-linecap=\"round\" d=\"M4 16h7M21 16h7\"/></svg>",
        ["andromeda/cs2/bomb_c4.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M12 3h8v3h-8V3Zm-2 5h12a3 3 0 0 1 3 3v12a3 3 0 0 1-3 3H10a3 3 0 0 1-3-3V11a3 3 0 0 1 3-3Zm1 5v8h10v-8H11Zm12-10 2 2-2 2-2-2 2-2ZM5 5l2-2 2 2-2 2-2-2Zm22 11h4v2h-4v-2ZM1 16h4v2H1v-2Zm22 10 2 2-2 2-2-2 2-2ZM7 26l2 2-2 2-2-2 2-2Z\"/></svg>",
        ["andromeda/cs2/bullets.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M5 10h5v20H5V10Zm1-4h3l1 3H5l1-3Zm8 4h5v20h-5V10Zm1-4h3l1 3h-5l1-3Zm8 4h5v20h-5V10Zm1-4h3l1 3h-5l1-3ZM5 31h5v1H5v-1Zm9 0h5v1h-5v-1Zm9 0h5v1h-5v-1Z\"/></svg>",
        ["andromeda/cs2/ping.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M7 23h3v6H7v-6Zm5-5h3v11h-3V18Zm5-5h3v16h-3V13Zm5-6h3v22h-3V7Z\"/></svg>",
        ["andromeda/cs2/crosshair.svg"] = "<svg width=\"40\" height=\"40\" viewBox=\"0 0 40 40\" xmlns=\"http://www.w3.org/2000/svg\"><path stroke=\"white\" stroke-width=\"4\" d=\"M20 0v15M20 25v15M0 20h15M25 20h15\"/></svg>",
        ["andromeda/cs2/shield.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M16 1 29 5v10c0 8-5.4 13.4-13 16C8.4 28.4 3 23 3 15V5l13-4Zm0 4L7 7.8V15c0 5.8 3.5 9.7 9 11.8 5.5-2.1 9-6 9-11.8V7.8L16 5Z\"/></svg>",
        ["andromeda/cs2/person.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M16 2a6 6 0 1 1 0 12 6 6 0 0 1 0-12Zm0 15c6 0 10 4 10 10v3H6v-3c0-6 4-10 10-10Z\"/></svg>",
        ["andromeda/cs2/freestanding.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M16 3 7 12h6v8H7l9 9 9-9h-6v-8h6L16 3Zm0 5.5 2.5 2.5h-5L16 8.5ZM15 13h2v6h-2v-6Zm1 10.5L13.5 21h5L16 23.5Z\"/></svg>",
        ["andromeda/cs2/warning.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M16 3 31 29H1L16 3Zm-2 9v9h4v-9h-4Zm0 11v4h4v-4h-4Z\"/></svg>",
        ["andromeda/cs2/damage.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M14 2h4v7h-4V2Zm0 21h4v7h-4v-7ZM2 14h7v4H2v-4Zm21 0h7v4h-7v-4Zm-7-4a6 6 0 1 1 0 12 6 6 0 0 1 0-12Zm0 3a3 3 0 1 0 0 6 3 3 0 0 0 0-6Z\"/></svg>",
        ["andromeda/cs2/timer.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M12 1h8v4h-8V1Zm4 6a12 12 0 1 1 0 24 12 12 0 0 1 0-24Zm0 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18Zm1 2v6l5-3 1.5 2.5-7.5 4.5-2-1.2V12h3Z\"/></svg>",
        ["andromeda/cs2/alert.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M16 2 31 28H1L16 2Zm-1.5 9v9h3v-9h-3Zm0 11v3h3v-3h-3Z\"/></svg>",
        ["andromeda/cs2/duck.svg"] = "<svg width=\"32\" height=\"32\" viewBox=\"0 0 32 32\" xmlns=\"http://www.w3.org/2000/svg\"><path fill=\"white\" d=\"M5 7h22v8c0 7-4.4 12-11 15C9.4 27 5 22 5 15V7Zm4 4v4c0 4.8 2.5 8.2 7 10.5 4.5-2.3 7-5.7 7-10.5v-4H9Zm2 7h10v3H11v-3Z\"/></svg>"
      },
      is_enabled = function()
        local v51 = tbl12.visuals ~= nil and tbl12.visuals.stubs or nil
        return v51 ~= nil and v51.native_indicators ~= nil and v51.native_indicators:get() == true
      end,
      get_gradient_alpha = function()
        local v51 = tbl12.visuals ~= nil and tbl12.visuals.stubs or nil
        local v52 = v51 ~= nil and v51.native_indicators_gradient or nil
        if v52 ~= nil then
          return tbl4.clamp(arg1[154]((v52:get() or 110) + 0.5), 0, 255)
        end
        return 110
      end,
      get_dpi_scale = function()
        local v51 = tbl3.visuals ~= nil and tbl3.visuals.dpi or nil
        if v51 == nil then
          return 1
        end
        local v52 = v51:get()
        if type(v52) == "number" then
          return tbl4.clamp(v52 > 10 and v52 * 0.01 or v52, 0.5, 2)
        end
        if type(v52) == "string" then
          local num = tonumber(v52:match("(%d+%.?%d*)"))
          if num ~= nil then
            return tbl4.clamp(num > 10 and num * 0.01 or num, 0.5, 2)
          end
        end
        return 1
      end,
      px = function(arg1_2, arg2)
        return arg1[154](arg1_2 * (arg2 or 1) + 0.5)
      end
    }
    function tbl45.read_icon(arg12)
      if arg12 == nil then
        return nil
      end
      for i10 = 1, #tbl45.icon_path_prefixes do
        local v51 = tbl45.icon_path_prefixes[i10]
        local contents = type(readfile) == "function" and readfile(v51 .. arg12) or nil
        if type(contents) == "string" then
          if contents ~= "" then
            return contents
          end
        end
        local contents2 = type(readfile) == "function" and readfile(v51 .. arg12:gsub("/", "\\")) or nil
        if type(contents2) == "string" then
          if contents2 ~= "" then
            return contents2
          end
        end
      end
      local v52 = tbl45.icon_assets[arg12]
      if type(v52) ~= "string" or v52 == "" then
        return nil
      end
      return v52
    end
    function tbl45.clear_table(arg12)
      for k5 in pairs(arg12) do
        arg12[k5] = nil
      end
    end
    function tbl45.reset_animation(arg12)
      if arg12 ~= nil then
        tbl6["native_indicator_alpha:" .. arg12] = 0
        tbl6["native_indicator_slide:" .. arg12] = 1
        return
      end
    end
    function tbl45.swap_buffers()
      if tbl45.published_frame == tbl45.capture_frame and tbl45.published_count == tbl45.capture_count then
        return
      end
      tbl45.clear_table(tbl45.current_keys)
      tbl45.render_count = tbl45.capture_count
      for i10 = 1, tbl45.capture_count do
        local v51 = tbl45.capture_items[i10]
        local tbl61 = tbl45.render_items[i10]
        if tbl61 == nil then
          tbl61 = {}
          tbl45.render_items[i10] = tbl61
        end
        tbl61.text = v51.text
        tbl61.r = v51.r
        tbl61.g = v51.g
        tbl61.b = v51.b
        tbl61.a = v51.a
        tbl61.kind = v51.kind
        tbl61.order = v51.order
        tbl61.sequence = v51.sequence
        tbl61.key = v51.key
        if tbl61.key ~= nil then
          tbl45.current_keys[tbl61.key] = true
          if not tbl45.visible_keys[tbl61.key] then
            tbl45.reset_animation(tbl61.key)
          end
        end
      end
      for i11 = tbl45.capture_count + 1, tbl45.max_items do
        tbl45.render_items[i11] = nil
      end
      table.sort(tbl45.render_items, tbl45.sort_items)
      tbl45.clear_table(tbl45.visible_keys)
      for k5 in pairs(tbl45.current_keys) do
        tbl45.visible_keys[k5] = true
      end
      tbl45.update_planting_state(tbl45.current_keys.bomb_planting == true)
      tbl45.published_frame = tbl45.capture_frame
      tbl45.published_count = tbl45.capture_count
    end
    function tbl45.begin_capture_frame(arg12)
      if tbl45.capture_frame ~= arg12 then
        tbl45.swap_buffers()
        tbl45.capture_frame = arg12
        tbl45.capture_count = 0
        return
      end
    end
    function tbl45.classify(arg1_2)
      local upper = string.upper(tostring(arg1_2 or ""))
      if upper == "A" or upper == "B" then
        return "bomb_planting"
      end
      if upper:find("PLANTING", 1, true) ~= nil then
        return "bomb_planting"
      end
      if upper:match("^[AB]%s*%-%s*[%d%.]+S") ~= nil or upper:find("PLANTED", 1, true) ~= nil then
        return "planted_bomb"
      end
      if upper:match("^%-?%d+%s*HP$") ~= nil then
        return "bomb_hp"
      end
      if upper:find("B%s*%-", 1, false) ~= nil or upper:find("BOMB", 1, true) ~= nil or upper:find("C4", 1, true) ~= nil then
        return "bomb"
      end
      if upper == "HC" or upper:find("HC ", 1, true) ~= nil then
        return "hc"
      end
      if upper == "MD" or upper:find("MD ", 1, true) ~= nil or (upper:find("DAMAGE", 1, true) ~= nil or upper == "DMG") then
        return "damage"
      end
      if upper == "OSAA" or upper:find("HIDE", 1, true) ~= nil or upper:find("SHOT", 1, true) ~= nil then
        return "osaa"
      end
      if upper == "DA" or upper:find("DORMANT", 1, true) ~= nil then
        return "dormant"
      end
      if upper == "DUCK" or upper:find("FD", 1, true) ~= nil then
        return "duck"
      end
      if upper == "FS" or upper:find("FREESTAND", 1, true) ~= nil then
        return "fs"
      end
      if upper == "DT" or upper:find("DOUBLE", 1, true) ~= nil then
        return "dt"
      end
      if upper == "PING" or upper:find("PING", 1, true) ~= nil then
        return "ping"
      end
      if upper == "SAFE" or upper:find("SAFE", 1, true) ~= nil then
        return "safe"
      end
      if upper == "BODY" or upper:find("BODY", 1, true) ~= nil then
        return "body"
      end
      if upper ~= "FATAL" and upper:find("FATAL", 1, true) == nil then
        return nil
      end
      return "fatal"
    end
    function tbl45.normalize_text(arg1_2, arg2)
      local str = tostring(arg2 or "")
      local upper = string.upper(str)
      if arg1_2 ~= "bomb_planting" then
        return str
      end
      return (upper:match("^([AB])") or "B") .. " - Planting"
    end
    function tbl45.get_order(arg12)
      if arg12 == "fs" then
        return 10
      end
      if arg12 == "damage" then
        return 20
      end
      if arg12 == "body" then
        return 30
      end
      if arg12 == "safe" then
        return 40
      end
      if arg12 == "force" then
        return 50
      end
      if arg12 == "dormant" then
        return 60
      end
      if arg12 == "osaa" then
        return 70
      end
      if arg12 == "ping" then
        return 80
      end
      if arg12 == "dt" then
        return 90
      end
      if arg12 == "hc" then
        return 100
      end
      if arg12 == "bomb_planting" then
        return 105
      end
      if arg12 == "planted_bomb" then
        return 110
      end
      if arg12 == "bomb_hp" then
        return 120
      end
      if arg12 == "bomb" then
        return 130
      end
      if arg12 == "fatal" then
        return 140
      end
      if arg12 ~= "duck" then
        return 1000
      end
      return 150
    end
    function tbl45.sort_items(arg12, arg2)
      if arg12 == nil then
        return false
      end
      if arg2 == nil then
        return true
      end
      local v51 = arg12.order or 1000
      local v52 = arg2.order or 1000
      if v51 == v52 then
        return (arg12.sequence or 0) < (arg2.sequence or 0)
      end
      return v51 < v52
    end
    function tbl45.get_animation_key(arg12, arg2)
      if arg12 == nil then
        return tostring(arg2 or "")
      end
      return tostring(arg12)
    end
    function tbl45.is_bomb_indicator_kind(arg12)
      return arg12 == "bomb" or arg12 == "planted_bomb" or arg12 == "bomb_planting"
    end
    function tbl45.is_dt_indicator_kind(arg1_2)
      return arg1_2 == "dt"
    end
    function tbl45.get_font_size(arg1_2)
      return arg1[151](12, tbl45.px(24, arg1_2))
    end
    function tbl45.get_icon_size(arg12, arg2)
      if tbl45.is_bomb_indicator_kind(arg12) then
        return tbl45.px(21, arg2)
      end
      if arg12 == "ping" then
        return tbl45.px(25, arg2)
      end
      if arg12 ~= "hc" then
    -- deobfuscated and skadooshed by mr pompieru
        return tbl45.px(18, arg2)
      end
      return tbl45.px(22, arg2)
    end
    function tbl45.get_icon_offset(arg12, arg2)
      if not tbl45.is_bomb_indicator_kind(arg12) then
        local icon_size = tbl45.get_icon_size(arg12, arg2)
        local v51 = tbl45.px(25, arg2)
        return tbl45.px(7, arg2) + arg1[154]((v51 - icon_size) * 0.5 + 0.5)
      end
      return tbl45.px(10, arg2)
    end
    function tbl45.get_text_offset(arg12, arg2, arg3)
      if not arg2 then
        return tbl45.px(12, arg3)
      end
      if not tbl45.is_bomb_indicator_kind(arg12) then
        return tbl45.px(35, arg3)
      end
      return tbl45.px(36, arg3)
    end
    function tbl45.get_animation_alpha(arg1_2)
      return fn19("native_indicator_alpha:" .. tostring(arg1_2 or ""), 1, 10, 0.01, "ease_out")
    end
    function tbl45.get_animation_slide(arg1_2)
      return fn19("native_indicator_slide:" .. tostring(arg1_2 or ""), 0, 11, 0.01, "ease_out")
    end
    function tbl45.update_planting_state(arg1_2)
      if not arg1_2 then
        tbl45.planting_start_time = nil
        return
      end
      if tbl45.planting_start_time == nil then
        tbl45.planting_start_time = arg1[30]()
      end
    end
    function tbl45.get_planting_progress()
      if tbl45.planting_start_time ~= nil then
        local v51 = arg1[30]() - tbl45.planting_start_time
        return tbl4.clamp(v51 / tbl45.planting_duration, 0, 1)
      end
      return 0
    end
    function tbl45.get_texture(arg12, arg2)
      if arg12 == nil then
        return nil
      end
      local v51 = arg12 .. ":" .. tostring(arg2)
      if tbl45.textures[v51] ~= nil then
        return tbl45.textures[v51]
      end
      local v52 = tbl45.icon_paths[arg12]
      if v52 == nil then
        tbl45.textures[v51] = false
        return nil
      end
      local icon = tbl45.read_icon(v52)
      if type(icon) ~= "string" or icon == "" then
        tbl45.textures[v51] = false
        return nil
      end
      local v53 = arg1[125](icon, arg2, arg2)
      tbl45.textures[v51] = v53 or false
      return v53
    end
    function tbl45.capture(e)
      if tbl5.skip_native_cleanup() then
        return true
      end
      if not tbl45.active then
        return
      end
      local v51 = e ~= nil and e.text or nil
      if v51 == nil then
        return true
      end
      local v52 = arg1[29]()
      tbl45.begin_capture_frame(type(v52) == "number" and v52 or 0)
      if tbl45.max_items <= tbl45.capture_count then
        return true
      end
      local v53 = tbl45.capture_count + 1
      local tbl61 = tbl45.capture_items[v53]
      if tbl61 == nil then
        tbl61 = {}
        tbl45.capture_items[v53] = tbl61
      end
      local str = tostring(v51)
      tbl61.r = e.r or 255
      tbl61.g = e.g or 255
      tbl61.b = e.b or 255
      tbl61.a = e.a or 255
      tbl61.kind = tbl45.classify(str)
      tbl61.text = tbl45.normalize_text(tbl61.kind, str)
      tbl61.order = tbl45.get_order(tbl61.kind, tbl61.text)
      tbl61.sequence = v53
      tbl61.key = tbl45.get_animation_key(tbl61.kind, tbl61.text)
    -- deobfuscated and skadooshed by mr pompieru
      tbl45.capture_count = v53
      tbl45.last_capture_time = arg1[30]()
      return true
    end
    function tbl45.draw_row_background(arg1_2, arg2, arg3, arg4, arg5)
      fn94(arg1_2, arg2, arg3, arg4, (arg1[154](tbl45.get_gradient_alpha() * (arg5 or 1) + 0.5)))
    end
    function tbl45.draw_item(e, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
      if not arg8 then
        arg8 = tbl45.get_animation_alpha(e.key)
      end
      if not arg9 then
        arg9 = tbl45.get_animation_slide(e.key)
      end
      local v51 = arg2 - arg1[154](tbl45.px(26, arg6) * arg9 + 0.5)
      local kind = e.kind
      local icon_size = tbl45.get_icon_size(kind, arg6)
      local v52 = v51 + tbl45.get_icon_offset(kind, arg6)
      local v53 = arg3 + arg1[154]((arg5 - icon_size) * 0.5 + 0.5)
      local v54 = e.text or ""
      local v55, v56 = arg1[136](arg7, v54)
      local v57 = arg3 + arg1[154]((arg5 - (v56 or 8)) * 0.5 + 0.5)
      local texture = tbl45.get_texture(kind, icon_size)
      local v58 = v51 + tbl45.get_text_offset(kind, texture ~= nil and texture ~= false, arg6)
      local v59 = e.r or 255
      local v60 = e.g or 255
      local v61 = e.b or 255
      local v62 = tbl4.clamp(e.a or 255, 0, 255)
      if kind == "fatal" then
        v61 = 55
        v60 = 45
        v59 = 220
      elseif kind == "bomb" or kind == "planted_bomb" or kind == "bomb_planting" then
        v61 = 115
        v60 = 105
        v59 = 225
      elseif kind == "bomb_hp" then
        v61 = 210
        v60 = 220
        v59 = 230
      elseif kind == "hc" then
        v61 = 220
        v60 = 220
        v59 = 220
      end
      if arg10 ~= false then
        tbl45.draw_row_background(v51, arg3, arg4, arg5, arg8)
      end
      if texture ~= nil and texture ~= false then
        arg1[139](texture, v52, v53, icon_size, icon_size, v59, v60, v61, v62, "f")
      end
      arg1[131](v58, v57, v59, v60, v61, v62, arg7, 0, v54)
    end
    function tbl45.measure_planting_item(arg1_2, arg2, arg3)
      return tbl45.measure_item(arg1_2, arg2, arg3) + tbl45.px(20, arg3)
    end
    function tbl45.draw_planting_progress_circle(arg1_2, arg2, arg3, arg4, arg5, arg6)
      local v51 = tbl45.px(8, arg5)
      local v52 = arg1[151](3, tbl45.px(4, arg5))
      local v53 = arg1_2 + arg3 - tbl45.px(12, arg5)
      local v54 = arg2 + arg1[154](arg4 * 0.5 + 0.5)
      local planting_progress = tbl45.get_planting_progress()
      local v55 = tbl4.clamp(arg1[154](255 * (arg6 or 1) + 0.5), 0, 255)
      arg1[127](v53, v54, 0, 0, 0, arg1[154](120 * (arg6 or 1)), v51, 0, 1, v52)
      if 0 < planting_progress then
        arg1[127](v53, v54, 230, 230, 230, v55, v51 - 1, 0, planting_progress, arg1[151](2, v52 - 2))
      end
    end
    function tbl45.draw_planting_item(arg12, arg2, arg3, arg4, arg5, arg6, arg7)
      local animation_alpha = tbl45.get_animation_alpha(arg12.key)
      local animation_slide = tbl45.get_animation_slide(arg12.key)
      local v51 = arg2 - arg1[154](tbl45.px(26, arg6) * animation_slide + 0.5)
      tbl45.draw_row_background(v51, arg3, arg4, arg5, animation_alpha)
      tbl45.draw_item(arg12, arg2, arg3, arg4, arg5, arg6, arg7, animation_alpha, animation_slide, false)
      tbl45.draw_planting_progress_circle(v51, arg3, arg4, arg5, arg6, animation_alpha)
    end
    function tbl45.draw_centered_text(e, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
      local v51 = arg2 - arg1[154](tbl45.px(26, arg6) * (arg9 or 0) + 0.5)
      local v52 = e.text or ""
      local v53, v54 = arg1[136](arg7, v52)
      local v55 = v51 + arg1[154]((arg4 - (v53 or 0)) * 0.5 + 0.5)
      local v56 = arg3 + arg1[154]((arg5 - (v54 or 8)) * 0.5 + 0.5)
      local v57 = tbl4.clamp(e.a or 255, 0, 255)
      local v58 = 230
      local v59 = 220
      local v60 = 210
      if e.kind == "fatal" then
        v60 = 55
        v59 = 45
        v58 = 220
      end
      arg1[131](v55, v56, v58, v59, v60, v57, arg7, 0, v52)
    end
    function tbl45.measure_bomb_group(arg12, e, arg3, arg4)
      local v51 = arg12.kind == "bomb_planting" and tbl45.measure_planting_item(arg12, arg3, arg4) or tbl45.measure_item(arg12, arg3, arg4)
      local v52 = arg1[136](arg3, e.text or "")
      if type(v52) ~= "number" then
    -- deobfuscated and skadooshed by mr pompieru
        v52 = 0
      end
      return arg1[151](v51, v52 + tbl45.px(24, arg4))
    end
    function tbl45.draw_bomb_group(arg12, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
      local animation_alpha = tbl45.get_animation_alpha(arg12.key)
      local animation_slide = tbl45.get_animation_slide(arg12.key)
      local v51 = arg3 - arg1[154](tbl45.px(26, arg7) * animation_slide + 0.5)
      local v52 = tbl45.px(1, arg7)
      local v53 = arg12.kind == "bomb_planting" and tbl45.measure_planting_item(arg12, arg8, arg7) or tbl45.measure_item(arg12, arg8, arg7)
      local v54 = arg3 + arg1[154]((arg5 - v53) * 0.5 + 0.5)
      local v55 = v54 - arg1[154](tbl45.px(26, arg7) * animation_slide + 0.5)
      tbl45.draw_row_background(v51, arg4, arg5, arg6 * 2 + v52, animation_alpha)
      tbl45.draw_item(arg12, v54, arg4, v53, arg6, arg7, arg8, animation_alpha, animation_slide, false)
      if arg12.kind == "bomb_planting" then
        tbl45.draw_planting_progress_circle(v55, arg4, v53, arg6, arg7, animation_alpha)
      end
      tbl45.draw_centered_text(arg2, arg3, arg4 + arg6 + v52, arg5, arg6, arg7, arg8, animation_alpha, animation_slide)
    end
    function tbl45.is_bomb_main_kind(arg12)
      return arg12 == "planted_bomb" or arg12 == "bomb_planting" or arg12 == "bomb"
    end
    function tbl45.find_bomb_subitem_index(arg12)
      for i10 = 1, tbl45.render_count do
        if i10 ~= arg12 then
          local v51 = tbl45.render_items[i10]
          if v51 ~= nil then
            if v51.kind == "bomb_hp" or v51.kind == "fatal" then
              return i10
            end
          end
        end
      end
      return nil
    end
    function tbl45.measure_items(arg12, arg2)
      local v51 = 0
      for i10 = 1, tbl45.render_count do
        v51 = arg1[151](v51, tbl45.measure_item(tbl45.render_items[i10], arg12, arg2))
      end
      return v51
    end
    function tbl45.measure_item(e, arg2, arg3)
      local v51 = arg1[136](arg2, e.text or "")
      local v52 = tbl45.icon_paths[e.kind] ~= nil and (tbl45.is_bomb_indicator_kind(e.kind) and tbl45.px(42, arg3) or tbl45.px(40, arg3)) or tbl45.px(12, arg3)
      local v53 = tbl45.px(9, arg3)
      if type(v51) ~= "number" then
        v51 = 0
      end
      return arg1[151](tbl45.px(34, arg3), v52 + v51 + v53)
    end
    function tbl45.paint()
      if tbl5.skip_native_cleanup() then
        return
      end
      if not tbl45.active then
        return
      end
      local v51 = arg1[29]()
      if type(v51) == "number" and 1 < v51 - tbl45.capture_frame then
        tbl45.render_count = 0
        tbl45.published_frame = -1
        tbl45.published_count = 0
        tbl45.update_planting_state(false)
        tbl45.clear_table(tbl45.visible_keys)
      elseif type(v51) ~= "number" and 0.15 < arg1[30]() - tbl45.last_capture_time then
        tbl45.render_count = 0
        tbl45.published_frame = -1
        tbl45.published_count = 0
        tbl45.update_planting_state(false)
        tbl45.clear_table(tbl45.visible_keys)
      end
      if tbl45.render_count <= 0 then
        return
      end
      local dpi_scale = tbl45.get_dpi_scale()
      local v52, v53 = arg1[136]("+bd", "A")
      local v54 = arg1[151](tbl45.px(28, dpi_scale), (v53 or 20) + tbl45.px(4, dpi_scale))
      local v55 = tbl45.px(8, dpi_scale)
      local v56, v57 = arg1[57]()
      local v58 = tbl45.px(14, dpi_scale)
      local v59 = arg1[154](v57 * 0.6 + 0.5)
      local v60 = 1
      local bomb_subitem_index = nil
      while v60 <= tbl45.render_count do
        local v61 = tbl45.render_items[v60]
        if v60 == bomb_subitem_index then
          v60 = v60 + 1
        else
          if v61 ~= nil and tbl45.is_bomb_main_kind(v61.kind) then
            bomb_subitem_index = tbl45.find_bomb_subitem_index(v60)
          end
          if v61 ~= nil and (v61.kind == "bomb_planting" and bomb_subitem_index == nil) then
            tbl45.draw_planting_item(v61, v58, v59, tbl45.measure_planting_item(v61, "+bd", dpi_scale), v54, dpi_scale, "+bd")
            v59 = v59 + v54 + v55
            v60 = v60 + 1
          elseif v61 == nil or (not tbl45.is_bomb_main_kind(v61.kind) or bomb_subitem_index == nil) then
    -- deobfuscated and skadooshed by mr pompieru
            tbl45.draw_item(v61, v58, v59, tbl45.measure_item(v61, "+bd", dpi_scale), v54, dpi_scale, "+bd")
            v59 = v59 + v54 + v55
            v60 = v60 + 1
          else
            local v62 = tbl45.render_items[bomb_subitem_index]
            tbl45.draw_bomb_group(v61, v62, v58, v59, tbl45.measure_bomb_group(v61, v62, "+bd", dpi_scale), v54, dpi_scale, "+bd")
            v59 = v59 + v54 * 2 + tbl45.px(1, dpi_scale) + v55
            v60 = v60 + 1
          end
        end
      end
    end
    function tbl45.update()
      if tbl5.skip_native_cleanup() then
        return
      end
      local v51 = tbl45.is_enabled()
      if tbl45.active ~= v51 then
        tbl45.active = v51
        tbl45.capture_count = 0
        tbl45.render_count = 0
        tbl45.capture_frame = -1
        tbl45.published_frame = -1
        tbl45.published_count = 0
        tbl45.last_capture_time = 0
        tbl45.update_planting_state(false)
        tbl45.clear_table(tbl45.visible_keys)
        tbl45.clear_table(tbl45.current_keys)
        tbl4.set_callback("indicator", tbl45.capture, v51)
        tbl4.set_callback("paint", tbl45.paint, v51)
        return
      end
    end
    function tbl45.shutdown()
      if tbl45.active then
        tbl4.set_callback("indicator", tbl45.capture, false)
        tbl4.set_callback("paint", tbl45.paint, false)
      end
      tbl45.active = false
    end
    if tbl12.visuals ~= nil and tbl12.visuals.stubs ~= nil and tbl12.visuals.stubs.native_indicators ~= nil then
      tbl12.visuals.stubs.native_indicators:set_callback(tbl45.update, true)
    end
    tbl4.set_callback("paint_ui", tbl45.update)
    tbl4.set_callback("shutdown", function()
      if not tbl5.skip_native_cleanup() then
        tbl45.shutdown()
        return
      end
    end)
  end
  local tbl46 = {
    weapon_type = "",
    weapon_ready = false,
    peeking = false,
    air = false,
    on_land = false,
    moving = false,
    ducked = false,
    duck_amount = 0,
    body_yaw = 0,
    packets = 0,
    fakelag = 0,
    velocity = vector2(0, 0, 0),
    exploits = {charged = false, defensive = {left = 0, max = 0}}
  }
  do
    local v37 = nil
    local v38 = nil
    local v39 = nil
    local v40 = 0
    local v41 = 0
    local v42 = 0
    local v43 = 0
    local tbl47 = {
      "pistols",
      "smg",
      "rifles",
      "shotgun",
      "sniper",
      "machinegun",
      "c4",
      [0] = "knife",
      [9] = "grenade",
      [11] = "stackableitem",
      [12] = "fists",
      [13] = "breachcharge",
      [14] = "bumpmine",
      [15] = "tablet",
      [16] = "melee",
      [19] = "equipment"
    }
    local function fn101(arg1_2)
      local v51 = entity_(arg1_2)
      if v51 == nil then
        return
      end
    -- deobfuscated and skadooshed by mr pompieru
      local anim_state = v51:get_anim_state()
      if anim_state ~= nil then
        return tbl4.normalize(anim_state.eye_angles_y - anim_state.goal_feet_yaw, -180, 180)
      end
    end
    local function fn102(arg12, arg2)
      if arg12 == nil then
        return 0
      end
      if arg2 == nil then
        return 0
      end
      local v51 = vector2(arg1[46](arg12))
      local v52 = vector2(arg1[46](arg2)) - v51
      local v53 = vector2(v52:angles())
      local v54 = vector2(arg1[91]())
      local v55 = vector2(arg1[39](arg2, 3))
      local v56 = vector2()
      local v57 = v56:init_from_angles(0, v53.y + 90)
      local v58 = vector2()
      local v59 = v54 + v57 * 31
      local v60 = v54 + v58:init_from_angles(0, v53.y - 90) * 31
      local v61, v62 = arg1[58](arg12, v59.x, v59.y, v59.z, v55.x, v55.y, v55.z, false)
      local v63, v64 = arg1[58](arg12, v60.x, v60.y, v60.z, v55.x, v55.y, v55.z, false)
      if v61 ~= arg2 then
        v62 = 0
      end
      if v63 ~= arg2 then
        v64 = 0
      end
      if not ((v62 > 0 or v64 > 0) and v62 ~= v64) then
        return 0
      end
      return v62 > v64 and -1 or 1
    end
    local function fn103(arg12, arg2)
      if not arg12 or (not tbl46.moving or not arg2) then
        return false
      end
      if entity.get_flag(arg2, "Occluded") then
        return false
      end
      if not entity.get_flag(arg2, "Hit") or fn102(arg12, arg2) == 0 then
        v38 = nil
        v39 = nil
        return false
      end
      if v39 == nil then
        v38 = arg1[23]()
        v39 = arg1[23]()
      end
      if 16 <= arg1[161](arg1[23]() - v38) then
        return false
      end
      return true
    end
    tbl4.set_callback("setup_command", function(cmd)
      local v51 = arg1[32]()
      if not v51 then
        return
      end
      local v52 = arg1[37](v51)
      if not v52 then
        return
      end
      local v53 = csgo_weapons(v52)
      if not v53 then
        return
      end
      local v54 = entity_(v51)
      if not v54 then
        return
      end
      local anim_state = v54:get_anim_state()
      if not anim_state then
        return
      end
      local v55 = vector2(arg1[47](v51, "m_vecVelocity"))
      tbl46.moving = v55:length2dsqr() > 25
      tbl46.air = bit.band(v40, v41, bit.lshift(1, 0)) == 0
      tbl46.on_land = anim_state.hit_in_ground_animation == true
      local v56 = arg1[47](v51, "m_flDuckAmount")
      if cmd.chokedcommands < v42 then
        tbl46.fakelag = v42
      end
      tbl46.velocity = anim_state.m_velocity
      v42 = cmd.chokedcommands
      if cmd.chokedcommands == 0 then
        if cmd.allow_send_packet then
          tbl46.body_yaw = fn101(v51, cmd)
        end
        tbl46.ducked = v56 > 0.5
        tbl46.duck_amount = v56
        tbl46.packets = tbl46.packets + 1
      end
      tbl46.peeking = fn103(v51, (arg1[52]()))
      local v57 = tbl47[v53.weapon_type_int]
    -- deobfuscated and skadooshed by mr pompieru
      local console_name = v53.console_name
      if v57 ~= "knife" and v57 ~= "sniper" and console_name:gsub("weapon_", "") ~= "deagle" and not v53.is_revolver then
        tbl46.weapon_group = v57
      else
        local v58 = console_name:gsub("weapon_", "")
        local v59 = v58:gsub("_.*", "")
        local v60 = v59:gsub("bayonet", "knife")
        local v61 = v60:gsub("g3sg1", "autosnipers")
        tbl46.weapon_group = v61:gsub("scar20", "autosnipers")
      end
      local v62 = arg1[47](v52, "m_flNextSecondaryAttack")
      local v63 = arg1[47](v52, "m_flNextPrimaryAttack")
      tbl46.weapon_ready = arg1[47](v51, "m_flNextAttack") < arg1[26]() and v62 < arg1[26]() and v63 < arg1[26]()
    end)
    tbl4.set_callback("run_command", function(cmd)
      local v51 = arg1[32]()
      if not v51 then
        return
      end
      local v52 = arg1[47](v51, "m_nTickBase")
      local v53
      if tbl3.is_double_tap() or tbl3.is_on_shot_antiaim() then
        v53 = arg1[23]() > v52
      else
        v53 = false
      end
      tbl46.exploits.charged = v53
      v37 = cmd.command_number
    end)
    tbl4.set_callback("pre_predict_command", function()
      local v51 = arg1[32]()
      if v51 then
        v40 = arg1[47](v51, "m_fFlags")
        return
      end
    end)
    tbl4.set_callback("predict_command", function(cmd)
      local v51 = arg1[32]()
      if not v51 then
        return
      end
      v41 = arg1[47](v51, "m_fFlags")
      local v52 = arg1[47](v51, "m_nTickBase")
      local defensive = tbl46.exploits.defensive
      if 64 < arg1[161](v52 - v43) then
        v43 = 0
      end
      local v53 = 0
      if v43 < v52 then
        v43 = v52
      elseif v52 < v43 then
        v53 = arg1[162](14, arg1[151](0, v43 - v52 - 1))
      end
      defensive.left = v53
      defensive.max = arg1[151](defensive.max, v53)
      if cmd.command_number == v37 then
        v37 = nil
      end
    end)
    tbl4.set_callback("level_init", function()
      v43 = 0
      tbl46.exploits.defensive.left = 0
      tbl46.exploits.defensive.max = 0
      tbl46.exploits.charged = false
    end)
  end
  do
    local v44 = false
    local v45 = false
    local v46 = false
    local tbl48 = {
      layers = {
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        [0] = true
      },
      server_anim_states = {},
      last_velocity = 0,
      last_duck_amount = 0,
      last_weapon = nil
    }
    local function fn104()
      return tbl12.visuals ~= nil and tbl12.visuals.animations or nil
    end
    -- deobfuscated and skadooshed by mr pompieru
    local function fn105(arg12, arg2)
      return arg12 ~= nil and arg12.options ~= nil and arg12.options:get(arg2) == true
    end
    local function fn106(arg1_2)
      local v51 = arg1[47](arg1_2, "m_fFlags") or 0
      return bit.band(v51, 1) == 1
    end
    local function fn107()
      if tbl3.antiaim == nil or tbl3.antiaim.other == nil or tbl3.antiaim.other.leg_movement == nil then
        return
      end
      return tbl3.antiaim.other.leg_movement
    end
    local function fn108(arg12)
      local v51 = fn107()
      if v51 ~= nil then
        v51:override(arg12)
      end
    end
    local function fn109()
      if tbl5.is_quit() then
        return
      end
      if arg1[27] ~= nil and arg1[27]() == nil then
        return
      end
      local v51 = arg1[32]()
      if v51 == nil or v51 <= 0 or not arg1[50](v51) then
        return
      end
      if arg1[45](v51) ~= "CCSPlayer" then
        return
      end
      return v51
    end
    local function fn110(arg12)
      if arg12 == nil then
        return
      end
      local v51 = entity_(arg12)
      if v51 ~= nil then
        return v51
      end
    end
    local tbl49 = {
      reset = function()
        if not tbl5.is_quit() then
          fn108()
        end
        tbl48.server_anim_states = {}
      end,
      apply_air_legs = function(arg12, arg2, arg3)
        if arg2 == nil or arg3 == nil then
          return
        end
        local air_legs = arg12.air_legs:get()
        if air_legs == "Off" then
          return
        end
        if air_legs == "Static" then
          local air_legs_weight = arg12.air_legs_weight:get()
          arg1[36](arg2, "m_flPoseParameter", air_legs_weight * 0.01, 6)
          return
        end
        if air_legs == "Moonwalk" then
          arg3.weight = 1
          arg3.cycle = arg1[26]() * 0.55 % 1
          return
        end
        if air_legs == "Kangaroo" then
          arg1[36](arg2, "m_flPoseParameter", arg1[150](), 3)
          arg1[36](arg2, "m_flPoseParameter", arg1[150](), 7)
          arg1[36](arg2, "m_flPoseParameter", arg1[150](), 6)
        end
      end,
      apply_ground_legs = function(arg12, arg2)
        if arg2 == nil then
          return
        end
        local ground_legs = arg12.ground_legs:get()
        if ground_legs == "Off" then
          fn108()
          return
        end
        fn108()
        if ground_legs == "Static" then
          arg1[36](arg2, "m_flPoseParameter", 1, 0)
          fn108("Always slide")
          return
        end
        if ground_legs == "Jitter" then
          local v51 = arg1[23]()
          local legs_offset_1 = arg12.legs_offset_1:get()
          local legs_offset_2 = arg12.legs_offset_2:get()
          local legs_jitter_time = arg12.legs_jitter_time:get()
          arg1[36](arg2, "m_flPoseParameter", (v51 % (legs_jitter_time * 2) >= legs_jitter_time and legs_offset_1 or legs_offset_2) * (1 / (v51 % (legs_jitter_time * 4) >= legs_jitter_time * 2 and 200 or 400)), 0)
          fn108("Always slide")
    -- deobfuscated and skadooshed by mr pompieru
          return
        end
        if ground_legs == "Moonwalk" then
          arg1[36](arg2, "m_flPoseParameter", 0, 7)
          fn108("Never slide")
          return
        end
        if ground_legs == "Kangaroo" then
          arg1[36](arg2, "m_flPoseParameter", arg1[150](), 3)
          arg1[36](arg2, "m_flPoseParameter", arg1[150](), 7)
          arg1[36](arg2, "m_flPoseParameter", arg1[150](), 6)
          fn108()
          return
        end
        if ground_legs == "Jitter[2]" then
          local v52 = arg12.legs_offset_1:get() * 0.01
          local v53 = arg12.legs_offset_2:get() * 0.01
          local v54 = tbl4.random_int(0, 1) == 0 and "Off" or "Always slide"
          arg1[36](arg2, "m_flPoseParameter", tbl4.random_float(v52, v53), 0)
          fn108(v54)
        end
      end,
      apply_move_lean = function(arg12, arg2)
        if not fn105(arg12, "Lean") then
          return
        end
        if arg2 == nil then
          return
        end
        local move_lean = arg12.move_lean:get()
        if move_lean ~= -1 and tbl46.moving then
          arg2.weight = move_lean
          return
        end
      end,
      capture_smooth_state = function(arg1_2, arg2, arg3)
        if not fn105(arg1_2, "Smooth") then
          return
        end
        local v51 = arg1[23]()
        local v52, v53 = arg1[47](arg2, "m_vecVelocity")
        local v54 = type(v52) == "number" and v52 or 0
        local v55 = type(v53) == "number" and v53 or 0
        local v56 = arg1[155](v54 * v54 + v55 * v55)
        if v56 < 0.1 then
          v56 = 0
        end
        local tbl61 = {
          layers = {},
          tick = v51,
          time = arg1[30](),
          ducking = arg1[47](arg2, "m_bDucking") == 1,
          on_ground = bit.band(arg1[47](arg2, "m_fFlags") or 0, 1) == 1,
          velocity = v56,
          duck_amount = arg1[47](arg2, "m_flDuckAmount") or 0,
          weapon = arg1[37](arg2)
        }
        local v57, v58, v59 = pairs(tbl48.layers)
        while true do
          v59 = v57(v58, v59)
          if not v59 then
            break
          end
          local anim_overlay = arg3:get_anim_overlay(v59)
          if anim_overlay ~= nil then
            tbl61.layers[v59] = {cycle = anim_overlay.cycle, weight = anim_overlay.weight}
            v59 = v59
          end
        end
        tbl48.server_anim_states[#tbl48.server_anim_states + 1] = tbl61
        if 60 < #tbl48.server_anim_states then
          table.remove(tbl48.server_anim_states, 1)
        end
      end,
      apply_smooth_animfix = function(arg1_2, arg2)
        if not fn105(arg1_2, "Smooth") then
          return
        end
        local server_anim_states = tbl48.server_anim_states
        if #server_anim_states < 2 then
          return
        end
        local v51 = server_anim_states[#server_anim_states - 1]
        local v52 = server_anim_states[#server_anim_states]
        if v51 == nil or v52 == nil then
          return
        end
        local v53 = v52.time - v51.time
        if v53 <= 0 then
          return
        end
        local v54 = tbl4.clamp((arg1[30]() - v51.time) / v53, 0, 1)
        for k5 in pairs(tbl48.layers) do
          local anim_overlay = arg2:get_anim_overlay(k5)
          local v55 = v51.layers[k5]
          local v56 = v52.layers[k5]
          if anim_overlay ~= nil then
    -- deobfuscated and skadooshed by mr pompieru
            if v55 ~= nil then
              if v56 ~= nil then
                if not (k5 ~= 1 and k5 ~= 2) then
                  if v51.weapon ~= v52.weapon then
                    anim_overlay.cycle = v56.cycle
                    anim_overlay.weight = v56.weight
                    goto continue_104
                  end
                end
                anim_overlay.cycle = tbl4.lerp(v55.cycle, v56.cycle, v54)
                anim_overlay.weight = tbl4.lerp(v55.weight, v56.weight, v54)
              end
            end
          end
          ::continue_104::
        end
        tbl48.last_velocity = tbl4.lerp(v51.velocity, v52.velocity, v54)
        tbl48.last_duck_amount = tbl4.lerp(v51.duck_amount, v52.duck_amount, v54)
        tbl48.last_weapon = v51.weapon
      end
    }
    function tbl49.pre_render()
      local v51 = fn104()
      if v51 == nil or v51.enabled == nil or not v51.enabled:get() then
        tbl49.reset()
        return
      end
      local v52 = fn109()
      if v52 == nil then
        tbl49.reset()
        return
      end
      local v53 = fn106(v52)
      local v54 = not v53 or fn105(v51, "Lean") or fn105(v51, "Smooth")
      local v55 = v54 and fn110(v52) or nil
      if v54 and v55 == nil then
        return
      end
      if v55 ~= nil then
        tbl49.apply_smooth_animfix(v51, v55)
      end
      if v53 then
        tbl49.apply_ground_legs(v51, v52)
      else
        local anim_overlay = v55:get_anim_overlay(6)
        tbl49.apply_air_legs(v51, v52, anim_overlay)
      end
      if v55 ~= nil then
        local anim_overlay2 = v55:get_anim_overlay(12)
        tbl49.apply_move_lean(v51, anim_overlay2)
      end
    end
    function tbl49.setup_command()
      local v51 = fn104()
      if v51 == nil or v51.enabled == nil or not v51.enabled:get() then
        return
      end
      local v52 = fn109()
      if v52 == nil then
        return
      end
      if fn105(v51, "Smooth") then
        local v53 = fn110(v52)
        if v53 ~= nil then
          tbl49.capture_smooth_state(v51, v52, v53)
        end
      end
    end
    function tbl49.update_callback()
      local v51 = fn104()
      local v52 = v51 ~= nil and v51.enabled ~= nil and v51.enabled:get() == true
      local v53 = v52 and fn105(v51, "Smooth")
      if v44 ~= v52 then
        v44 = v52
        v45 = v53
        v46 = v53
        tbl4.set_callback("pre_render", tbl49.pre_render, v52)
        tbl4.set_callback("setup_command", tbl49.setup_command, v53)
        if not v52 then
          tbl49.reset()
        end
        return
      end
      if v46 ~= v53 then
        v46 = v53
        tbl4.set_callback("setup_command", tbl49.setup_command, v53)
      end
      if v45 ~= v53 then
        v45 = v53
        if not v53 then
          tbl48.server_anim_states = {}
        end
      end
      if not v52 then
        tbl49.reset()
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    local v47 = fn104()
    if v47 ~= nil and v47.enabled ~= nil then
      v47.enabled:set_callback(tbl49.update_callback, true)
    end
    if v47 ~= nil and v47.options ~= nil then
      v47.options:set_callback(tbl49.update_callback, true)
    end
    tbl4.set_callback("pre_config_save", tbl49.reset)
    tbl4.set_callback("shutdown", function()
      if not tbl5.skip_native_cleanup() then
        tbl49.reset()
        return
      end
    end)
  end
  do
    local tbl50 = {current = "Stand", manual = nil, e_peek = false}
    local tbl51 = {}
    local function fn111(arg12)
      local v51 = tbl51[arg12]
      local v52, v53, v54 = arg12:get()
      if v51 == nil then
        tbl51[arg12] = v52
        return
      end
      if v53 == 0 or v53 == 3 or v54 == nil then
        return
      end
      if v51 == v52 then
        return
      end
      tbl51[arg12] = v52
      return v52, v53, v54
    end
    local function fn112(arg1_2, arg2, arg3)
      local v51, v52 = fn111(arg1_2)
      if v51 == nil then
        return
      end
      if arg3 then
        if not v51 then
          return
        end
        if tbl50.manual ~= arg2 then
          tbl50.manual = arg2
          return
        end
        tbl50.manual = nil
        return
      end
      if v52 == 1 then
        if v51 then
          tbl50.manual = arg2
          return
        end
        tbl50.manual = nil
        return
      end
      if v52 ~= 2 then
        return
      end
      if tbl50.manual ~= arg2 then
        tbl50.manual = arg2
        return
      end
      tbl50.manual = nil
    end
    local function fn113()
      fn112(tbl12.antiaim.features.hotkeys.left, "Left", true)
      fn112(tbl12.antiaim.features.hotkeys.right, "Right", true)
      fn112(tbl12.antiaim.features.hotkeys.forward, "Forward", true)
      if fn111(tbl12.antiaim.features.hotkeys.reset) ~= true then
        return
      end
      tbl50.manual = nil
    end
    local function fn114(cmd)
      tbl50.e_peek = cmd ~= nil and cmd.in_use == 1
      if tbl50.manual ~= nil then
        return "Manual"
      end
      if tbl12.antiaim.features.hotkeys.freestanding:get() then
        return "Freestanding"
      end
      if tbl46.air then
        return tbl46.ducked and "Air-crouch" or "Air"
      end
      if not tbl46.moving then
        return (tbl46.ducked or tbl3.is_fake_duck()) and "Crouch" or "Stand"
      end
      return (tbl46.ducked or tbl3.is_fake_duck()) and "Crouch-move" or tbl3.is_slow_motion() and "Slow-motion" or "Move"
    end
    tbl4.set_callback("setup_command", function(arg1_2)
      fn113()
      tbl50.current = fn114(arg1_2)
    end)
    local tbl52 = {
    -- deobfuscated and skadooshed by mr pompieru
      yaw = {base = "At targets", type = "180", value = 0, add = 0, body = 0},
      pitch = {type = "Default", value = 0},
      body_yaw = {type = "Off", value = 0, inverter = false, freestanding = false},
      freestanding = false,
      freestanding_side = nil,
      edge_yaw = false,
      force_defensive_active = false,
      safehead_active = false,
      delay_packets = 0,
      delay_next_switch_packet = 1,
      delay_switch_count = 0,
      delay_signature = nil,
      delay_states = {},
      backtrack_cleaner_timer = 0,
      defensive_yaw_double_states = {},
      defensive_yaw_delayed_state = {flicker = false, last_flick_at = 0},
      defensive_refraction_yaw_state = {start_angle = 0, target_angle = 0, start_time = arg1[30](), next_side = 1, initialized = false},
      defensive_refraction_pitch_state = {base_pitch = 0, target_pitch = 0, start_time = arg1[30](), spin_dir = 1, initialized = false},
      hidden_modifier_meta_states = {},
      last_exploit_key_active = nil,
      last_exploit_charged = nil,
      inverts = 0,
      updated = false,
      simular_data = nil,
      apex_cycle_counter = nil,
      apex_phase = nil,
      apex_sub_counter = nil,
      apex_fluct_start_tick = nil,
      corrective_swing_data = nil,
      defensive_pitch_delay_side = false,
      d_side = 1,
      delay_ticks = {default = 0, defensive = 0}
    }
    local tbl53 = {true, true, false, true, true, false, true}
    local function fn115(arg1_2)
      local v51 = tbl12.builder[arg1_2]
      if v51 then
        return v51
      end
      return tbl12.builder[tbl10[1]]
    end
    local function fn116()
      local v51 = tbl50.current or tbl10[1]
      if tbl50.freestanding then
        return "Freestanding"
      end
      if not tbl50.manual then
        return v51
      end
      return "Manual"
    end
    local function fn117(arg12)
      return arg12 == "Double" or arg12 == "Left ~ Right"
    end
    local function fn118(arg1_2, arg2, arg3)
      local v51 = arg1_2 or 0
      return v51 + ((arg2 or v51) - v51) * (arg1[30]() * (arg3 or 1) % 1)
    end
    local function fn119(arg1_2, arg2, arg3)
      local v51 = arg1_2 or 0
      local v52 = arg2 or v51
      return (v51 + v52) * 0.5 + arg1[163](arg1[30]() * (arg3 or 1)) * ((v52 - v51) * 0.5)
    end
    local function fn120(arg12, arg2, arg3, arg4)
      local v51 = arg1[163](arg1[30]() * (arg3 or 0))
      local v52 = arg1[163](arg1[30]() * (arg3 or 0))
      local v53 = (v51 + 1) / 2
      if arg4 ~= "Lerp" then
        return (arg12 or 0) + ((arg2 or 0) - (arg12 or 0)) * v53
      end
      return tbl4.lerp(arg12 or 0, arg2 or 0, v52)
    end
    local function fn121(arg12, arg2)
      local v51 = arg12 * arg2 * 0.01
      return tbl4.random_float(arg12 - v51, arg12 + v51)
    end
    local function fn122(arg1_2, arg2, arg3, arg4)
      local v51 = arg1[30]() * 5
      local v52 = arg1_2 or 0
      local v53 = (arg1[151](0, arg3 or 0) + arg1[151](0, arg1[161](arg4 or 0))) / 2
      if v53 ~= 0 then
        return (fn121(v52 - arg1[154](v51) * v53, (arg2 or 0) * 0.001))
      end
      return tbl4.normalize(v52, -180, 180)
    end
    local function fn123(arg12, arg2, arg3, arg4, arg5)
      local v51 = arg1[30]()
      local v52 = arg3 or 0
      local v53 = arg2 or 0
      local v54 = arg4 or 0
      local v55 = arg1[151]((arg5 or 1) / 10, 0.01)
      if not arg12.initialized then
        arg12.initialized = true
        arg12.base_pitch = tbl4.random_int(v52, v53)
        arg12.spin_dir = tbl4.random_int(0, 1) == 0 and -1 or 1
        arg12.target_pitch = arg12.base_pitch + v54 * arg12.spin_dir
        arg12.start_time = v51
      end
      local v56 = v51 - arg12.start_time
      if v55 <= v56 then
        arg12.base_pitch = tbl4.random_int(v52, v53)
        arg12.spin_dir = tbl4.random_int(0, 1) == 0 and -1 or 1
        arg12.target_pitch = arg12.base_pitch + v54 * arg12.spin_dir
        arg12.start_time = v51
        v56 = 0
      end
      local v57 = arg1[162](v56 / v55, 1)
      return arg12.base_pitch + (arg12.target_pitch - arg12.base_pitch) * v57
    end
    local function fn124(arg12, arg2, arg3, arg4, arg5)
      local v51 = arg1[30]()
      local v52 = arg2 or 0
      local v53 = arg3 or 0
      local v54 = arg4 or 0
      local v55 = arg1[151]((arg5 or 1) / 10, 0.01)
      if not arg12.initialized then
        arg12.initialized = true
        arg12.base_yaw = tbl4.random_int(v52, v53)
        arg12.spin_dir = tbl4.random_int(0, 1) == 0 and -1 or 1
        arg12.target_yaw = arg12.base_yaw + v54 * arg12.spin_dir
        arg12.start_time = v51
      end
      local v56 = v51 - arg12.start_time
      if v55 <= v56 then
        arg12.base_yaw = tbl4.random_int(v52, v53)
        arg12.spin_dir = tbl4.random_int(0, 1) == 0 and -1 or 1
        arg12.target_yaw = arg12.base_yaw + v54 * arg12.spin_dir
        arg12.start_time = v51
        v56 = 0
      end
      local v57 = arg1[162](v56 / v55, 1)
      return arg12.base_yaw + (arg12.target_yaw - arg12.base_yaw) * v57
    end
    local function fn125(arg12, arg2, arg3, arg4, arg5)
      local v51 = arg5 or 0
      if (arg4 or 1) <= tbl46.packets - arg12.last_flick_at then
        arg12.flicker = not arg12.flicker
        arg12.last_flick_at = tbl46.packets
      end
      local v52 = arg12.flicker and arg2 or arg3 or 0
      if v51 ~= 0 then
        v52 = v52 + (v52 > 0 and 1 or -1) * tbl4.random_int(0, v51)
      end
      return v52, arg12.flicker
    end
    local function fn126()
      tbl52.defensive_refraction_pitch_state.initialized = false
      tbl52.defensive_refraction_yaw_state.initialized = false
    end
    local function fn127()
      tbl52.defensive_yaw_delayed_state.flicker = false
      tbl52.defensive_yaw_delayed_state.last_flick_at = 0
    end
    local function fn128(arg1_2)
      if arg1_2 or tbl50.manual == nil then
        return 0
      end
      return ({Left = -90, Right = 90, Forward = 180})[tbl50.manual] or 0
    end
    local function fn129()
      if not tbl12.antiaim.features.anti_backstab:get() then
        return false
      end
      local v51 = arg1[32]()
      if not v51 then
        return false
      end
      local v52, v53 = tbl4.closest_enemy()
      if not v53 or not v52 then
        return false
      end
      local v54 = arg1[37](v53)
      if not v54 then
        return false
      end
      if arg1[45](v54) ~= "CKnife" then
        return false
      end
      if not entity.get_flag(v53, "Hit") then
        return false
      end
      local v55 = vector2(arg1[46](v51))
      local v56 = vector2(arg1[46](v53))
      if not (300 < v55:dist2d(v56)) then
        return true
      end
      return false
    end
    local function fn130(arg1_2, arg2)
      return arg1[161](arg2 - arg1_2) <= 2
    end
    local function fn131(arg12)
      local v51 = arg1[52]()
      if v51 ~= nil then
    -- deobfuscated and skadooshed by mr pompieru
        local v52 = vector2(arg1[46](arg12))
        local v53 = vector2(arg1[46](v51)) - v52
        local v54, v55 = v53:angles()
        return v55 - 180
      end
      return nil
    end
    local function fn132(arg12)
      if fn130(arg12, -90) then
        return -90
      end
      if not fn130(arg12, 90) then
        return nil
      end
      return 90
    end
    local function fn133()
      local v51 = arg1[32]()
      if v51 == nil then
        return nil
      end
      local v52 = entity_(v51)
      if v52 == nil then
        return nil
      end
      local anim_state = v52:get_anim_state()
      if anim_state == nil then
        return nil
      end
      local v53 = fn131(v51)
      if v53 ~= nil then
        return fn132(tbl4.normalize(anim_state.eye_angles_y - v53, -180, 180))
      end
      return nil
    end
    function tbl52.get_defensive_yaw_double_side(arg12, cmd, arg3, arg4)
      local v51 = arg3 or tbl50.current or tbl10[1]
      local def_yaw_delay = arg4.def_yaw_delay:get()
      local v52 = tbl4.clamp(arg1[154](def_yaw_delay or 1), 1, 16)
      local tbl61 = arg12.defensive_yaw_double_states[v51]
      if tbl61 == nil then
        tbl61 = {
          side = arg12.body_yaw.inverter == true,
          next_switch_packet = tbl46.packets + 1,
          switch_count = 0,
          signature = nil,
          last_exploit_key_active = nil,
          last_exploit_charged = nil
        }
        arg12.defensive_yaw_double_states[v51] = tbl61
      end
      local function fn149()
        tbl61.next_switch_packet = tbl46.packets + v52
      end
      local v53 = tbl3.is_double_tap("key") or tbl3.is_on_shot_antiaim("no dt")
      local v54 = v53 and tbl46.exploits.charged == true
      local v55 = tbl61.last_exploit_key_active ~= nil and (tbl61.last_exploit_key_active ~= v53 or tbl61.last_exploit_charged ~= v54)
      local str = tostring(v52)
      tbl61.last_exploit_key_active = v53
      tbl61.last_exploit_charged = v54
      if v55 then
        tbl61.side = arg12.body_yaw.inverter == true
        arg12.body_yaw.inverter = tbl61.side == true
        tbl61.switch_count = tbl61.switch_count or 0
        fn149()
        return tbl61.side
      end
      if tbl46.exploits.charged == true and (tbl3.is_double_tap() or tbl3.is_on_shot_antiaim()) and tbl3.ragebot.double_tap_fl:get() < tbl46.fakelag then
        tbl61.side = arg12.body_yaw.inverter == true
        tbl61.next_switch_packet = tbl46.packets + 1
        tbl61.signature = nil
        return tbl61.side
      end
      if tbl61.signature ~= str then
        tbl61.signature = str
        tbl61.switch_count = 0
        tbl61.side = arg12.body_yaw.inverter == true
        arg12.body_yaw.inverter = tbl61.side == true
        fn149()
        return tbl61.side
      end
      if cmd ~= nil and cmd.chokedcommands ~= 0 then
        arg12.body_yaw.inverter = tbl61.side == true
        return tbl61.side
      end
      if tbl61.next_switch_packet == nil then
        fn149()
      end
      if tbl61.next_switch_packet <= tbl46.packets then
        tbl61.side = not tbl61.side
        arg12.body_yaw.inverter = tbl61.side == true
        tbl61.switch_count = tbl61.switch_count + 1
        fn149()
      end
      arg12.body_yaw.inverter = tbl61.side == true
      return tbl61.side
    end
    -- deobfuscated and skadooshed by mr pompieru
    function tbl52.update_defensive_yaw_double_delay(arg12, arg2)
      local v51 = fn116()
      if not v51 then
        return false
      end
      local v52 = tbl12.defensive[v51]
      if not v52 then
        return false
      end
      local v53 = tbl12.builder ~= nil and tbl12.builder[v51] ~= nil and tbl12.builder[v51].force_defensive or nil
      if v53 == nil then
        return false
      end
      local v54 = tbl3.is_double_tap()
      local v55 = tbl3.is_on_shot_antiaim() and not v54
      if not (v53:get("Double tap") and v54 or v53:get("On shot anti-aim") and v55) or not v52.toggle_builder:get() or not fn117(v52.def_yaw:get()) then
        return false
      end
      local defensive = tbl46.exploits.defensive
      local duration = v52.duration:get()
      if defensive and defensive.left > 0 and defensive.left < duration then
        arg12:get_defensive_yaw_double_side(arg2, v51, v52)
        return true
      end
      return false
    end
    function tbl52.unset_aa()
      tbl3.antiaim.angles.enabled:override()
      tbl3.antiaim.angles.pitch[1]:override()
      tbl3.antiaim.angles.pitch[2]:override()
      tbl3.antiaim.angles.yaw[1]:override()
      tbl3.antiaim.angles.yaw_base:override()
      tbl3.antiaim.angles.yaw[2]:override()
      tbl3.antiaim.angles.yaw_jitter[1]:override()
      tbl3.antiaim.angles.yaw_jitter[2]:override()
      tbl3.antiaim.angles.body_yaw[1]:override()
      tbl3.antiaim.angles.body_yaw[2]:override()
      tbl3.antiaim.angles.freestanding_body_yaw:override()
      tbl3.antiaim.angles.freestanding:override()
      tbl3.antiaim.angles.freestanding.hotkey:override()
      tbl3.antiaim.angles.edge_yaw:override()
      tbl3.antiaim.angles.roll:override()
    end
    function tbl52.is_hidden_enabled(arg1_2, arg2)
      if arg2 == nil then
        return false
      end
      if tbl12.switch_type == nil or tbl12.switch_type:get() ~= "Defensive" then
        return arg2.yaw ~= nil and arg2.yaw.builder_type:get() == "Hidden" or arg2.yaw_modifiers ~= nil and arg2.yaw_modifiers.builder_type:get() == "Hidden" or arg2.delay ~= nil and arg2.delay.builder_type:get() == "Hidden"
      end
      return false
    end
    function tbl52.is_left_side(arg12)
      if tbl50.current ~= "Air-crouch" then
        return arg12.body_yaw.inverter
      end
      local v51 = tbl12.builder[tbl50.current]
      local v52 = v51 ~= nil and v51.body_yaw or nil
      if v52 == nil or v52.type:get() ~= "Jitter" then
        return not arg12.body_yaw.inverter
      end
      return arg12.body_yaw.inverter
    end
    function tbl52.reset_disable_fakelag()
      tbl3.antiaim.fakelag.on:override()
      tbl3.antiaim.fakelag.variance:override()
      tbl3.antiaim.fakelag.limit:override()
    end
    function tbl52.is_player_standing()
      local v51 = arg1[32]()
      if v51 == nil or not arg1[50](v51) then
        return false
      end
      local v52 = vector2(arg1[47](v51, "m_vecVelocity"))
      local v53 = arg1[47](v51, "m_fFlags") or 0
      local v54 = bit.band(v53, 1) == 1
      return v52:length2d() < 2 and v54
    end
    function tbl52.update_disable_fakelag(arg12)
      local disable_fakelag = tbl12.antiaim.features.disable_fakelag
      if disable_fakelag == nil then
        arg12:reset_disable_fakelag()
        return
      end
      if tbl3.is_fake_duck() then
        arg12:reset_disable_fakelag()
        return
      end
      local v51 = false
      if disable_fakelag:get("Double Tap") and tbl3.is_double_tap() then
        v51 = true
      elseif disable_fakelag:get("Hide Shots") and tbl3.is_on_shot_antiaim("no dt") then
        v51 = true
      elseif disable_fakelag:get("Standing") and arg12:is_player_standing() then
        v51 = true
      end
      if v51 then
    -- deobfuscated and skadooshed by mr pompieru
        tbl3.antiaim.fakelag.on:override(false)
        tbl3.antiaim.fakelag.variance:override(0)
        tbl3.antiaim.fakelag.limit:override(1)
      else
        arg12:reset_disable_fakelag()
      end
    end
    function tbl52.is_invalid_tick_cleaner_enabled(arg1_2, arg2)
      local v51 = arg2 and arg2.invalid_tick_cleaner or nil
      return v51 ~= nil and v51:get() == "Remove Backtrack" and tbl46.air == true
    end
    function tbl52.update_invalid_tick_cleaner(arg12, cmd, arg3)
      if not arg12:is_invalid_tick_cleaner_enabled(arg3) then
        arg12.backtrack_cleaner_timer = 0
        return
      end
      local v51 = arg1[44]()
      if v51 ~= nil and arg1[47](v51, "m_bFreezePeriod") == 1 then
        arg12.backtrack_cleaner_timer = 0
        return
      end
      local v52 = arg1[32]()
      local v53 = arg1[52]()
      if v52 == nil or (not arg1[50](v52) or v53 == nil) then
        arg12.backtrack_cleaner_timer = 0
        return
      end
      arg12.force_defensive_active = true
      local v54 = #tbl53 * 11
      if arg12.backtrack_cleaner_timer < v54 then
        cmd.force_defensive = tbl53[arg1[154](arg12.backtrack_cleaner_timer / 11) + 1] == true
        arg12.backtrack_cleaner_timer = arg12.backtrack_cleaner_timer + 1
      elseif arg12.backtrack_cleaner_timer < v54 + 32 then
        cmd.force_defensive = true
        arg12.backtrack_cleaner_timer = arg12.backtrack_cleaner_timer + 1
      else
        arg12.backtrack_cleaner_timer = 0
      end
    end
    function tbl52.break_lc(arg12, cmd, cmd2)
      arg12.force_defensive_active = false
      cmd.force_defensive = false
      local v51 = cmd2 and cmd2.force_defensive or nil
      local v52 = arg12:is_hidden_enabled(cmd2)
      if not tbl46.exploits.charged then
        arg12.backtrack_cleaner_timer = 0
        return
      end
      arg12:update_invalid_tick_cleaner(cmd, cmd2)
      if v52 and (tbl3.is_double_tap() or tbl3.is_on_shot_antiaim()) then
        arg12.force_defensive_active = true
        cmd.force_defensive = type(cmd.command_number) ~= "number" or cmd.command_number % 7 == 0
        return
      end
      if v51 == nil then
        return
      end
      if v51:get("On shot anti-aim") and tbl3.is_on_shot_antiaim() then
        arg12.force_defensive_active = true
        cmd.force_defensive = true
        return
      end
      if not v51:get("Double tap") or not tbl3.is_double_tap() then
        return
      end
      arg12.force_defensive_active = true
      cmd.force_defensive = true
    end
    function tbl52.is_invalid_tick_cleaner_visible(arg1_2, arg2, arg3)
      local v51 = vector2(arg1[46](arg2))
      local v52 = vector2(arg1[46](arg3))
      return arg1[78](arg2, v51.x, v51.y, v51.z, v52.x, v52.y, v52.z) == 1
    end
    function tbl52.paint_invalid_tick_cleaner(arg12)
      local v51 = fn115(tbl50.current)
      if not arg12:is_invalid_tick_cleaner_enabled(v51) then
        return
      end
      local v52 = arg1[32]()
      if v52 == nil or not arg1[50](v52) then
        return
      end
      local v53 = arg1[52]()
      if v53 == nil then
        return
      end
      local v54 = vector2(arg1[91]())
      local v55 = vector2(arg1[46](v53)) + vector2(arg1[47](v53, "m_vecViewOffset"))
      if not arg12:is_invalid_tick_cleaner_visible(v52, v53) or not (v54:dist(v55) < 1000) or not (arg12.backtrack_cleaner_timer < 66) then
        arg1[138](255, 0, 0, 255, "BT")
      else
        arg1[138](45, 255, 60, 255, "BT")
      end
    end
    function tbl52.update_hotkeys(arg12, cmd)
      arg12.edge_yaw = false
      arg12.freestanding = false
    -- deobfuscated and skadooshed by mr pompieru
      tbl3.antiaim.angles.freestanding:override(false)
      tbl3.antiaim.angles.freestanding.hotkey:override({"On hotkey"})
      tbl3.antiaim.angles.edge_yaw:override(false)
      if fn129() or tbl50.manual ~= nil then
        arg12.freestanding_side = nil
        return
      end
      if tbl12.antiaim.features.hotkeys.freestanding:get() then
        tbl3.antiaim.angles.freestanding:override(true)
        tbl3.antiaim.angles.freestanding.hotkey:override({"Always on"})
        arg12.freestanding = true
        if cmd.chokedcommands == 0 then
          arg12.freestanding_side = fn133()
        end
      else
        arg12.freestanding_side = nil
      end
      if tbl12.antiaim.features.hotkeys.edgeyaw:get() then
        tbl3.antiaim.angles.edge_yaw:override(true)
        arg12.edge_yaw = true
      end
    end
    function tbl52.update_safehead(arg12, arg2)
      arg12.safehead_active = false
      local function fn149(arg1_2, arg2_2, arg3, arg4)
        arg12.pitch.type = "Custom"
        arg12.pitch.value = 89
        arg12.body_yaw.type = arg3 or "Opposite"
        arg12.body_yaw.value = arg4 or 0
        arg12.body_yaw.freestanding = false
        arg12.yaw.base = "At targets"
        arg12.yaw.type = "180"
        arg12.yaw.body = 0
        arg12.yaw.add = arg2_2 or 0
        arg12.yaw.value = 0
        arg12.freestanding = false
        arg12.edge_yaw = false
        arg12.safehead_active = true
      end
      local v51 = arg1[32]()
      if v51 == nil or not arg1[50](v51) or not tbl12.antiaim.features.safe_head.enabled:get() then
        return false
      end
      local v52 = arg1[37](v51)
      if not v52 then
        return false
      end
      local v53 = arg1[45](v52) or ""
      local v54 = string.find(v53, "Knife", 1, true) ~= nil
      local v55 = v53 == "CWeaponTaser"
      local states = tbl12.antiaim.features.safe_head.states
      local v56 = states:get("Knife")
      local v57 = states:get("Zeus")
      if arg2 == "Move" or fn129() or tbl50.manual ~= nil then
        return false
      end
      local v58 = arg2 == "Air-crouch"
      if v58 and v56 and v54 then
        fn149(false, 0, "Static", 0)
        return true
      end
      if not v58 or not v57 or not v55 then
        return false
      end
      fn149(false)
      return true
    end
    local function fn134(arg1_2)
      local v51 = arg1[163](arg1_2 * 12.9898 + 78.233) * 43758.5453
      return v51 - arg1[154](v51)
    end
    local function fn135(arg12, arg2, arg3, arg4, arg5)
      if type(arg3) ~= "number" or arg3 <= 0 then
        return 0
      end
      local v51 = tbl4.clamp(arg3, 0, 100) * 0.01
      local v52 = arg1[161](arg2 - arg12)
      local v53 = arg1[162](15, arg1[151](3, v52 * 0.35))
      local v54 = arg1[151](1, 8 - arg1[154](v51 * 7))
      local v55 = arg4 or 1
      local v56 = arg1[154](tbl46.packets / v54) * 97 + v55 * 13 + (arg5 and 17 or 29)
      local v57 = 0.2 + v51 * 0.5
      return (arg1[163](tbl46.packets * (0.04 + v51 * 0.11) + v55 * 0.37 + (arg5 and 0 or 1.9)) * (1 - v57) + (fn134(v56) * 2 - 1) * v57) * v53 * v51
    end
    local function fn136(arg1_2, arg2, arg3, arg4, arg5)
      local v51 = arg1[154](arg1_2 or 0)
      local v52 = arg1[154](arg2 or 0)
      if v52 < v51 then
        local v53 = v52
        v52 = v51
        v51 = v53
      end
      if v51 ~= v52 then
        local v54 = arg3 or 1
        local v55 = arg1[154](tbl46.packets) * 97 + v54 * 13 + (arg4 and 17 or 29) + (arg5 or 0)
        local v56 = arg1[163](tbl46.packets * 0.15 + v54 * 0.37 + (arg4 and 0 or 1.9)) * 0.3 + (fn134(v55) * 2 - 1) * 0.7
        return tbl4.round(tbl4.clamp((v51 + v52) * 0.5 + v56 * ((v52 - v51) * 0.5), v51, v52))
      end
      return v51
    end
    function tbl52.update_delay(arg12, cmd, arg3)
      local delay2 = arg3.delay
      local v51 = delay2.builder_type:get() == "Hidden" and delay2.hidden or delay2
      local type_ = v51.type:get()
      if type_ == "Solo" or type_ == "Static" then
        type_ = "Default"
      elseif type_ == "Double" then
        type_ = "Fluctuate"
      elseif type_ == "Custom" then
        type_ = "Default"
      end
      local v52 = v51.values ~= nil and v51.values:get() or "Solo"
      if v52 ~= "Solo" and v52 ~= "Double" and v52 ~= "Custom" then
        v52 = "Solo"
      end
      local v53 = tbl50.current or tbl10[1]
      local tbl61 = arg12.delay_states[v53]
      if tbl61 == nil then
        tbl61 = {
          side = arg12.body_yaw.inverter == true,
          next_switch_packet = tbl46.packets + 1,
          switch_count = 0,
          signature = nil
        }
        arg12.delay_states[v53] = tbl61
      end
      local v54 = tbl46.exploits.charged == true and (tbl3.is_double_tap() or tbl3.is_on_shot_antiaim())
      local num = tonumber(tbl3.ragebot.double_tap_fl:get()) or 1
      local v55 = tbl3.is_double_tap("key") or tbl3.is_on_shot_antiaim("no dt")
      local v56 = v55 and tbl46.exploits.charged == true
      local function fn149()
        return tbl4.clamp(arg1[154](v51.solo:get() or 1), 1, 16)
      end
      local function fn150()
        if tbl46.peeking or tbl46.air then
          return -2
        end
        if v56 or tbl46.moving then
          return -1
        end
        return 1
      end
      local function fn151(arg13, arg2, arg32)
        local num2 = tonumber(arg2)
        if num2 == nil or num2 <= 0 then
          num2 = arg32 or 0
        end
        local v59 = tbl4.clamp(num2, 0, 100)
        if arg13 <= 1 or v59 <= 0 then
          return 0
        end
        return arg1[151](1, arg1[154](arg1[151](1, arg13 - 1) * v59 * 0.01 + 0.5))
      end
      local function fn152(arg13, arg2, arg32)
        local clamp2 = tbl4.clamp
        local v59 = arg1[154]
        if not arg13 then
          arg13 = fn149()
        end
        local v60 = clamp2(v59(arg13), 1, 16)
        if type_ == "Smart" then
          v60 = v60 + fn150()
        elseif type_ == "Fluctuate" then
          local v61 = fn151(v60, arg2, 45)
          local v62 = arg1[154](arg32 or 0) % 4
          if v62 == 0 then
            v60 = v60 - v61
          elseif v62 == 2 then
            v60 = v60 + v61
          end
        elseif type_ == "Random" then
          local v63 = fn151(v60, arg2, 100)
          local v64 = arg1[151](1, v60 - v63)
          local v65 = arg1[162](16, v60 + v63)
          v60 = tbl4.random_int(v64, v65)
        end
        return tbl4.clamp(arg1[154](v60), 1, 16)
      end
      local function fn153()
        if v52 == "Double" then
          return 2
        end
        if v52 ~= "Custom" then
          return 1
        end
        return arg1[151](2, arg1[162](10, arg1[154](v51.custom.count:get())))
      end
      local function fn154(arg13)
        if type_ == "Off" then
          return 1
        end
        if v52 == "Double" then
          local v59 = tbl4.clamp(arg1[154](v51.double.left:get() or 1), 1, 16)
          local v60 = tbl4.clamp(arg1[154](v51.double.right:get() or 1), 1, 16)
    -- deobfuscated and skadooshed by mr pompieru
          if type_ ~= "Timing" then
            return fn152(arg1[154](arg13 or 0) % 2 + 1 == 1 and v59 or v60, v51.double.randomize:get(), arg13)
          end
          if v60 < v59 then
            local v61 = v60
            v60 = v59
            v59 = v61
          end
          return tbl4.random_int(v59, v60)
        end
        if v52 ~= "Custom" then
          if type_ ~= "Timing" then
            return fn152(fn149(), 50, arg13)
          end
          return fn149()
        end
        local custom5 = v51.custom
        local v62 = fn153()
        local v63 = arg1[154](arg13 or 0) % v62 + 1
        local v64 = custom5.slots[v63] or custom5.slots[1]
        if type_ ~= "Timing" then
          return fn152(v64:get(), custom5.randomize:get(), arg13)
        end
        return tbl4.clamp(arg1[154](v64:get() or 1), 1, 16)
      end
      local function fn155()
        if v52 == "Double" then
          return type_ .. "|Double|" .. tostring(v51.double.left:get()) .. "|" .. tostring(v51.double.right:get()) .. "|" .. tostring(v51.double.randomize:get())
        end
        if v52 ~= "Custom" then
          return type_ .. "|Solo|" .. tostring(fn149())
        end
        local custom5 = v51.custom
        local v59 = fn153()
        local v60 = type_ .. "|Custom|" .. tostring(v59) .. "|" .. tostring(custom5.randomize:get())
        for i10 = 1, v59 do
          v60 = v60 .. "|" .. tostring(custom5.slots[i10]:get())
        end
        return v60
      end
      local function fn156()
        local v59 = fn154(tbl61.switch_count)
        tbl61.next_switch_packet = tbl46.packets + v59
        arg12.delay_next_switch_packet = tbl61.next_switch_packet
        arg12.delay_packets = v59
      end
      local v57 = arg12.last_exploit_key_active ~= nil and (arg12.last_exploit_key_active ~= v55 or arg12.last_exploit_charged ~= v56)
      arg12.last_exploit_key_active = v55
      arg12.last_exploit_charged = v56
      if v57 then
        tbl61.side = arg12.body_yaw.inverter == true
        arg12.body_yaw.inverter = tbl61.side == true
        arg12.delay_switch_count = tbl61.switch_count
        fn156()
        return
      end
      if v54 and num < tbl46.fakelag then
        tbl61.side = arg12.body_yaw.inverter == true
        arg12.delay_packets = 0
        arg12.delay_switch_count = tbl61.switch_count
        arg12.delay_next_switch_packet = tbl46.packets + 1
        arg12.delay_signature = nil
        tbl61.next_switch_packet = tbl46.packets + 1
        tbl61.signature = nil
        return
      end
      local v58 = fn155()
      if tbl61.signature ~= v58 then
        tbl61.signature = v58
        tbl61.switch_count = 0
        tbl61.side = arg12.body_yaw.inverter == true
        arg12.delay_signature = v58
        arg12.delay_switch_count = 0
        arg12.delay_packets = 0
        fn156()
        return
      end
      if cmd ~= nil and cmd.chokedcommands ~= 0 then
        arg12.body_yaw.inverter = tbl61.side == true
        return
      end
      if tbl61.next_switch_packet == nil then
        fn156()
      end
      if tbl61.next_switch_packet <= tbl46.packets then
        tbl61.side = not tbl61.side
        arg12.body_yaw.inverter = tbl61.side == true
        arg12.delay_packets = 0
        tbl61.switch_count = tbl61.switch_count + 1
        arg12.delay_switch_count = tbl61.switch_count
        arg12.inverts = arg12.inverts + 1
        fn156()
        return
      end
      arg12.body_yaw.inverter = tbl61.side == true
      arg12.delay_switch_count = tbl61.switch_count
      arg12.delay_next_switch_packet = tbl61.next_switch_packet
    end
    function tbl52.update_body_yaw(arg12, arg2, arg3)
      local body_yaw2 = arg3.body_yaw
      arg1[32]()
      if body_yaw2.builder_type ~= nil and body_yaw2.builder_type:get() == "Hidden" then
        arg12.body_yaw.type = "Off"
        arg12.body_yaw.value = 0
        arg12.body_yaw.freestanding = false
        arg12.yaw.body = 0
        return
      end
      if body_yaw2.type:get() == "Off" then
        arg12.body_yaw.type = "Off"
        arg12.body_yaw.value = 0
        arg12.body_yaw.freestanding = false
        arg12.yaw.body = 0
        return
      end
      if body_yaw2.type:get() == "Static" then
        arg12.body_yaw.type = "Static"
        arg12.body_yaw.value = body_yaw2.value:get()
        arg12.body_yaw.freestanding = false
        arg12.yaw.body = 0
        return
      end
      if body_yaw2.type:get() == "Opposite" then
        arg12.body_yaw.type = "Opposite"
        arg12.body_yaw.value = 0
        arg12.body_yaw.freestanding = true
        arg12.yaw.body = 0
        return
      end
      if body_yaw2.type:get() ~= "Jitter" then
        return
      end
      local value = body_yaw2.value:get()
      arg12.body_yaw.type = "Static"
      arg12.body_yaw.freestanding = false
      if value == 0 then
        value = -1
      end
      if not arg12.body_yaw.inverter then
        value = -value
      end
      arg12.body_yaw.value = value
      arg12.yaw.body = 0
    end
    function tbl52.get_hidden_meta_modifier_add(arg12, arg2)
      local meta_mode = arg2.meta_mode:get()
      local v51 = ({["2-Way"] = {-0.5, 0.5}, ["3-Way"] = {-0.5, 0, 0.5}, ["5-Way"] = {-0.75, 1, 0, 0.4, -0.25}})[meta_mode] or {-0.5, 0.5}
      local meta_offset = arg2.meta_offset:get()
      local v52 = arg1[154](arg2.meta_delay_cycle:get() or 0)
      local v53 = tbl4.clamp(arg1[154](arg2.meta_delay_time:get() or 15), 5, 30)
      local meta_safe_yaw = arg2.meta_safe_yaw:get()
      local v54 = tbl50.current or tbl10[1]
      local tbl61 = arg12.hidden_modifier_meta_states[v54]
      if tbl61 == nil then
        tbl61 = {
          signature = nil,
          way_index = 0,
          cycle_ticks = 0,
          delay_ticks = 0,
          delay_active = false,
          last_add = 0,
          last_packet = nil
        }
        arg12.hidden_modifier_meta_states[v54] = tbl61
      end
      local v55 = meta_mode .. "|" .. tostring(meta_offset) .. "|" .. tostring(v52) .. "|" .. tostring(v53) .. "|" .. tostring(meta_safe_yaw)
      if tbl61.signature ~= v55 then
        tbl61.signature = v55
        tbl61.way_index = 0
        tbl61.cycle_ticks = 0
        tbl61.delay_ticks = 0
        tbl61.delay_active = false
        tbl61.last_add = 0
        tbl61.last_packet = nil
      end
      local v56 = tbl61.last_packet ~= tbl46.packets
      tbl61.last_packet = tbl46.packets
      if 0 < v52 then
        v52 = tbl4.clamp(v52, 5, 200)
      end
      if v56 then
        if not (0 < v52) then
          tbl61.delay_active = false
          tbl61.delay_ticks = 0
          tbl61.cycle_ticks = 0
        elseif tbl61.delay_active then
          tbl61.delay_ticks = tbl61.delay_ticks + 1
          if tbl61.delay_ticks <= v53 then
            tbl61.last_add = meta_safe_yaw and 0 or tbl4.clamp(tbl61.last_add or 0, -180, 180)
            return tbl61.last_add
          end
          tbl61.delay_active = false
          tbl61.delay_ticks = 0
          tbl61.cycle_ticks = 0
        else
          tbl61.cycle_ticks = tbl61.cycle_ticks + 1
          if v52 <= tbl61.cycle_ticks then
            tbl61.delay_active = true
            tbl61.delay_ticks = 0
            tbl61.last_add = meta_safe_yaw and 0 or tbl4.clamp(tbl61.last_add or 0, -180, 180)
            return tbl61.last_add
          end
        end
        tbl61.way_index = tbl61.way_index + 1
        if #v51 < tbl61.way_index then
          tbl61.way_index = 1
        end
      end
      local way_index = tbl61.way_index
      if way_index < 1 or #v51 < way_index then
        way_index = 1
        tbl61.way_index = way_index
      end
      local v57 = tbl4.clamp(meta_offset * (v51[way_index] or 0), -180, 180)
      tbl61.last_add = v57
      return v57
    end
    function tbl52.get_yaw_modifier_add(arg12, arg2, arg3)
      if arg2 == nil or not (arg3 == nil or arg3:get()) then
        return 0
      end
      local v51 = arg12:is_left_side()
      local function fn149()
        local values = arg2.values:get()
        if values == "Double" then
          return arg2.left:get(), arg2.right:get(), 2
        end
        if values ~= "Custom" then
          local offset = arg2.offset:get()
          return offset, offset, 1
        end
        local custom5 = arg2.custom
        local v66 = arg1[151](2, arg1[162](10, arg1[154](custom5.count:get())))
        local v67 = arg12.inverts % v66 + 1
        local v68 = custom5.slots[v67]:get()
        return v68, v68, v67
      end
      local function fn150(arg13, arg22)
        local randomize = arg2.randomize:get()
        if not (randomize <= 0) then
          local v66 = fn135(-arg1[161](arg13), arg1[161](arg13), randomize, (tbl11[tbl50.current] or 1) + (arg22 or 1), v51)
          return tbl4.clamp(arg13 + v66, -180, 180)
        end
        return arg13
      end
      local type_ = arg2.type:get()
      if type_ == "Off" then
        return 0
      end
      if type_ == "Skitter" then
        local v52 = arg12.inverts % 3
        local global = arg2.global:get()
        return v52 == 0 and -global or v52 == 1 and 0 or global
      end
      if type_ == "Center" then
        local v53, v54, v55 = fn149()
        local v56 = arg1[161](v51 and v53 or v54)
        return fn150(v51 and -v56 or v56, v55)
      end
      if type_ == "Random" then
        local v57, v58, v59 = fn149()
        local v60 = arg1[161](fn150(v51 and v57 or v58, v59))
        return fn136(-v60, v60, tbl11[tbl50.current], v51, 41 + v59)
      end
      if type_ == "Spin" then
        local v61, v62, v63 = fn149()
        local v64 = arg1[161](fn150(v51 and v61 or v62, v63))
        local v65 = arg1[26]() * 3 % 1
        return tbl4.lerp(-v64, v64, v65)
      end
      if type_ ~= "Meta" then
        return 0
      end
      return arg12:get_hidden_meta_modifier_add(arg2)
    end
    function tbl52.update_yaw_jitter(arg12, arg2)
      local yaw_modifiers2 = arg2.yaw_modifiers
      if yaw_modifiers2.builder_type:get() ~= "Default" then
        arg12.yaw.add = 0
        return
      end
      arg12.yaw.add = arg12:get_yaw_modifier_add(yaw_modifiers2)
    end
    function tbl52.update_hidden(arg12, arg2)
      if arg2 == nil then
        return
      end
      if tbl12.switch_type ~= nil and tbl12.switch_type:get() == "Defensive" then
        return
      end
      local defensive = tbl46.exploits.defensive
    -- deobfuscated and skadooshed by mr pompieru
      if not (arg12.force_defensive_active and defensive ~= nil and defensive.left > 0) then
        return
      end
      local static = 0
      local yaw2 = arg2.yaw
      local v51 = yaw2 and yaw2.hidden
      local v52 = yaw2 ~= nil and yaw2.builder_type:get() == "Hidden"
      if v52 and v51 ~= nil then
        local type_ = v51.type:get()
        if type_ == "Static" then
          static = v51.static:get()
        else
          local left = v51.left:get()
          local right = v51.right:get()
          local v53 = arg12:is_left_side()
          static = v53 and left or right
          if type_ == "Side Reworked" then
            static = static + fn135(left, right, 13, tbl11[tbl50.current], v53)
          end
        end
      end
      local yaw_modifiers2 = arg2.yaw_modifiers
      if yaw_modifiers2 ~= nil and yaw_modifiers2.builder_type:get() == "Hidden" then
        static = static + arg12:get_yaw_modifier_add(yaw_modifiers2.hidden)
      end
      if static ~= 0 or v52 then
        arg12.pitch.type = "Custom"
        arg12.pitch.value = 89
        arg12.yaw.add = tbl4.normalize(arg12.yaw.add + static, -180, 180)
        return
      end
    end
    function tbl52.update_yaw(arg12, arg2)
      local yaw2 = arg2.yaw
      if yaw2.builder_type:get() == "Hidden" then
        arg12.yaw.type = "180"
        arg12.yaw.value = 0
        arg12.yaw.base = tbl50.manual ~= nil and "Local view" or "At targets"
        return
      end
      local type_ = yaw2.type:get()
      if type_ == "Solo" or type_ == "180" then
        arg12.yaw.type = "180"
        arg12.yaw.value = yaw2.global:get()
        arg12.yaw.base = tbl50.manual ~= nil and "Local view" or "At targets"
        return
      end
      if type_ ~= "Double" and type_ ~= "L / R" then
        return
      end
      local left = yaw2.left:get()
      local right = yaw2.right:get()
      local v51 = arg12:is_left_side()
      local v52 = v51 and yaw2.left_randomize:get() or yaw2.right_randomize:get()
      arg12.yaw.type = "180"
      arg12.yaw.value = tbl4.clamp((v51 and left or right) + fn135(left, right, v52, tbl11[tbl50.current], v51), -180, 180)
      arg12.yaw.base = tbl50.manual ~= nil and "Local view" or "At targets"
    end
    function tbl52.update_pitch(arg12)
      arg12.pitch.type = "Default"
      arg12.pitch.value = 0
    end
    function tbl52.set_aa(arg12)
      tbl3.antiaim.angles.enabled:override(true)
      tbl3.antiaim.angles.pitch[1]:override(arg12.pitch.type)
      tbl3.antiaim.angles.pitch[2]:override(arg12.pitch.value)
      tbl3.antiaim.angles.yaw[1]:override(arg12.yaw.type)
      tbl3.antiaim.angles.yaw_base:override(arg12.yaw.base)
      local v51 = fn129()
      local v52 = fn128(v51)
      if v51 then
        arg12.yaw.add = arg12.yaw.add + 180
      elseif v52 ~= 0 then
        arg12.yaw.add = arg12.yaw.add + v52
      end
      tbl3.antiaim.angles.yaw[2]:override(tbl4.normalize(arg12.yaw.value + arg12.yaw.add + arg12.yaw.body, -180, 180))
      tbl3.antiaim.angles.yaw_jitter[1]:override("Off")
      tbl3.antiaim.angles.yaw_jitter[2]:override(0)
      tbl3.antiaim.angles.body_yaw[1]:override(arg12.body_yaw.type)
      tbl3.antiaim.angles.body_yaw[2]:override(tbl4.normalize(arg12.body_yaw.value, -180, 180))
      tbl3.antiaim.angles.freestanding_body_yaw:override(arg12.body_yaw.freestanding)
      tbl3.antiaim.angles.freestanding:override(arg12.freestanding)
      tbl3.antiaim.angles.freestanding.hotkey:override(arg12.freestanding and {"Always on"} or {"On hotkey"})
      tbl3.antiaim.angles.edge_yaw:override(arg12.edge_yaw)
      tbl3.antiaim.angles.roll:override(0)
    end
    function tbl52.update_defensive(arg12, cmd)
      if arg12.safehead_active then
        arg12.force_defensive_active = false
        cmd.force_defensive = false
        return false
      end
      local v51 = fn116()
      if not v51 then
        return false
      end
      local v52 = tbl12.defensive[v51]
    -- deobfuscated and skadooshed by mr pompieru
      if not v52 then
        return false
      end
      local v53 = tbl12.builder ~= nil and tbl12.builder[v51] ~= nil and tbl12.builder[v51].force_defensive or nil
      if v53 == nil then
        return false
      end
      local v54 = tbl3.is_double_tap()
      local v55 = tbl3.is_on_shot_antiaim() and not v54
      if not (v53:get("Double tap") and v54 or v53:get("On shot anti-aim") and v55) then
        return false
      end
      cmd.force_defensive = true
      if not v52.toggle_builder:get() then
        return false
      end
      local defensive = tbl46.exploits.defensive
      local duration = v52.duration:get()
      if not (defensive and defensive.left > 0 and defensive.left < duration) then
        return false
      end
      local def_pitch = v52.def_pitch:get()
      if def_pitch ~= "Disabled" then
        local def_pitch_static_value = 0
        if def_pitch == "Custom" then
          def_pitch_static_value = v52.def_pitch_static_value:get()
        elseif fn117(def_pitch) then
          def_pitch_static_value = arg12:is_left_side() and v52.def_pitch_left_value:get() or v52.def_pitch_right_value:get()
        elseif def_pitch == "Delay" then
          def_pitch_static_value = arg12.defensive_pitch_delay_side and v52.def_pitch_left_delay_value:get() or v52.def_pitch_right_delay_value:get()
        elseif def_pitch == "Spin" then
          def_pitch_static_value = fn118(v52.def_pitch_spin_left_value:get(), v52.def_pitch_spin_right_value:get(), v52.def_pitch_spin_speed:get())
        elseif def_pitch == "Sway" then
          def_pitch_static_value = fn119(v52.def_pitch_sway_left_value:get(), v52.def_pitch_sway_right_value:get(), v52.def_pitch_sway_speed:get())
        elseif def_pitch == "Fluctuate" then
          def_pitch_static_value = fn120(v52.def_pitch_fluctuate_value1:get(), v52.def_pitch_fluctuate_value2:get(), v52.def_pitch_fluctuate_speed:get(), v52.def_pitch_fluctuate_mode:get())
        elseif def_pitch == "Refraction" then
          def_pitch_static_value = fn123(arg12.defensive_refraction_pitch_state, v52.def_pitch_refraction_up:get(), v52.def_pitch_refraction_down:get(), v52.def_pitch_refraction_spin:get(), v52.def_pitch_refraction_timer:get())
        elseif def_pitch == "Up Switch" then
          def_pitch_static_value = tbl4.random_int(-65, -45)
        end
        arg12.pitch.type = "Custom"
        arg12.pitch.value = tbl4.clamp(def_pitch_static_value, -89, 89)
      end
      local def_yaw = v52.def_yaw:get()
      if def_yaw ~= "Disabled" then
        local def_yaw_static_value = 0
        if def_yaw == "Custom" then
          def_yaw_static_value = v52.def_yaw_static_value:get()
        elseif fn117(def_yaw) then
          def_yaw_static_value = arg12:is_left_side() and v52.def_yaw_left_value:get() or v52.def_yaw_right_value:get()
        elseif def_yaw == "Spin" then
          def_yaw_static_value = fn118(v52.def_yaw_spin_left_value:get(), v52.def_yaw_spin_right_value:get(), v52.def_yaw_spin_speed:get())
        elseif def_yaw == "Sway" then
          def_yaw_static_value = fn119(v52.def_yaw_sway_left_value:get(), v52.def_yaw_sway_right_value:get(), v52.def_yaw_sway_speed:get())
        elseif def_yaw == "Zurab" then
          local def_yaw_zurab_speed = v52.def_yaw_zurab_speed:get()
          local def_yaw_zurab_range = v52.def_yaw_zurab_range:get()
          def_yaw_static_value = arg1[163](arg1[30]() * def_yaw_zurab_speed) * def_yaw_zurab_range
        elseif def_yaw == "Distortion" then
          def_yaw_static_value = fn122(v52.def_yaw_distortion:get(), v52.def_yaw_distortion_randomize:get(), v52.def_yaw_distortion_plus:get(), v52.def_yaw_distortion_minus:get())
        elseif def_yaw == "Refraction" then
          def_yaw_static_value = fn124(arg12.defensive_refraction_yaw_state, v52.def_yaw_refraction_left:get(), v52.def_yaw_refraction_right:get(), v52.def_yaw_refraction_spin:get(), v52.def_yaw_refraction_timer:get())
        elseif def_yaw == "Delayed" then
          local v56 = tbl12.builder ~= nil and tbl12.builder[v51] or nil
          local v57 = v56 ~= nil and v56.body_yaw or nil
          local v58, v59 = fn125(arg12.defensive_yaw_delayed_state, v52.def_yaw_delayed_left:get(), v52.def_yaw_delayed_right:get(), v52.def_yaw_delayed_delay:get(), v52.def_yaw_delayed_randomize:get())
          if v57 ~= nil and v57.type:get() == "Jitter" then
            local value = v57.value:get()
            arg12.body_yaw.inverter = v59 == true
            arg12.body_yaw.type = "Static"
            arg12.body_yaw.freestanding = false
            if value == 0 then
              value = -1
            end
            if not arg12.body_yaw.inverter then
              value = -value
            end
            arg12.body_yaw.value = value
            arg12.yaw.body = 0
          end
          def_yaw_static_value = -v58
        end
        arg12.yaw.add = tbl4.normalize(arg12.yaw.add + def_yaw_static_value, -180, 180)
      end
      return true
    end
    tbl4.set_callback("paint", function()
      tbl52:paint_invalid_tick_cleaner()
    end)
    tbl4.set_callback("setup_command", function(arg12)
      tbl52:unset_aa()
      local v51 = fn115(tbl50.current)
      tbl52:update_hotkeys(arg12)
      tbl52:update_disable_fakelag()
      tbl52:break_lc(arg12, v51)
      tbl52.updated = false
    -- deobfuscated and skadooshed by mr pompieru
      if not tbl52:update_safehead(tbl50.current) then
        tbl52:update_pitch(v51)
        if not tbl52:update_defensive_yaw_double_delay(arg12) then
          tbl52:update_delay(arg12, v51)
        end
        tbl52:update_body_yaw(arg12, v51)
        tbl52:update_yaw(v51)
        tbl52:update_yaw_jitter(v51)
        tbl52:update_hidden(v51)
        tbl52.updated = true
      end
      tbl52:update_defensive(arg12)
      tbl52:set_aa()
    end)
    tbl4.set_callback("pre_config_save", function()
      tbl52:unset_aa()
      tbl52:reset_disable_fakelag()
      fn126()
      fn127()
    end)
    tbl4.set_callback("shutdown", function()
      if not tbl5.is_quit() then
        tbl52:reset_disable_fakelag()
        fn126()
        fn127()
        return
      end
    end)
    tbl4.set_callback("level_init", function()
      tbl52.delay_states = {}
      tbl52.delay_next_switch_packet = 1
      tbl52.delay_switch_count = 0
      tbl52.delay_signature = nil
      tbl52.defensive_yaw_double_states = {}
      tbl52.hidden_modifier_meta_states = {}
      fn127()
      tbl52.last_exploit_key_active = nil
      tbl52.last_exploit_charged = nil
      tbl52.defensive_pitch_delay_side = false
      fn126()
    end)
    local tbl54 = {}
    local function fn137(arg12, arg2)
      if arg12 == nil then
        return arg2
      end
      local tbl61 = {arg12:get()}
      if type(tbl61[1]) == "table" then
        local v51 = tbl61[1]
        if v51.r ~= nil then
          return {v51.r or arg2[1], v51.g or arg2[2], v51.b or arg2[3], v51.a or arg2[4]}
        end
        if v51[1] ~= nil then
          return {v51[1] or arg2[1], v51[2] or arg2[2], v51[3] or arg2[3], v51[4] or arg2[4]}
        end
      end
      if type(tbl61[1]) ~= "number" then
        return arg2
      end
      return {tbl61[1] or arg2[1], tbl61[2] or arg2[2], tbl61[3] or arg2[3], tbl61[4] or arg2[4]}
    end
    local function fn138()
      if tbl50.manual == "Left" then
        return "Left"
      end
      if tbl50.manual == "Right" then
        return "Right"
      end
      if tbl50.manual ~= "Forward" then
        return "Disabled"
      end
      return "Forward"
    end
    local function fn139()
      local v51 = tbl12.visuals and tbl12.visuals.stubs and tbl12.visuals.stubs.manual_arrows_style or nil
      if v51 == nil then
        return "First"
      end
      local v52 = v51:get()
      if v52 == 1 then
        return "First"
      end
      if v52 == 2 then
        return "Second"
      end
      if v52 == 3 then
        return "Third"
      end
      if v52 == 4 then
        return "Fourth"
      end
      if v52 == 5 then
        return "Fifth"
      end
      if v52 == 6 then
        return "CS2"
      end
    -- deobfuscated and skadooshed by mr pompieru
      if v52 == "Triangle" then
        return "First"
      end
      if v52 == "Invictus" then
        return "First"
      end
      if v52 == "Onetap" then
        return "Second"
      end
      if v52 == "TeamSkeet" then
        return "Third"
      end
      if v52 == "TeamSkeet Velocity" then
        return "Fourth"
      end
      if v52 == "Fifth" then
        return "Fifth"
      end
      if v52 ~= "CS2" then
        return v52 or "First"
      end
      return "CS2"
    end
    local function fn140(arg12, arg2, arg3)
      local v51 = arg3[1]
      local v52 = arg3[2]
      local v53 = arg3[3]
      local v54 = arg3[4]
      arg1[130](arg12, arg2, v51, v52, v53, arg1[154](v54 * 0.024 + 0.5), 16, 0, 1)
      arg1[130](arg12, arg2, v51, v52, v53, arg1[154](v54 * 0.04 + 0.5), 13, 0, 1)
      arg1[130](arg12, arg2, v51, v52, v53, arg1[154](v54 * 0.065 + 0.5), 10, 0, 1)
      arg1[130](arg12, arg2, v51, v52, v53, arg1[154](v54 * 0.105 + 0.5), 7, 0, 1)
      arg1[130](arg12, arg2, v51, v52, v53, arg1[154](v54 * 0.175 + 0.5), 5, 0, 1)
      arg1[130](arg12, arg2, v51, v52, v53, arg1[154](v54 * 0.28 + 0.5), 3, 0, 1)
    end
    local function fn141(arg12, arg2)
      local v51 = tostring(arg12) .. ":" .. tostring(arg2)
      local v52 = tbl54[v51]
      if v52 == nil then
        local v53, v54 = arg1[136](arg12, arg2)
        tbl54[v51] = {v53, v54}
        return v53, v54
      end
      return v52[1], v52[2]
    end
    arg1[56]("paint", ({
      paint = function()
        if tbl5.skip_native_cleanup() then
          return
        end
        if not fn20("paint:manual_arrows") then
          return
        end
        local v51 = tbl12.visuals and tbl12.visuals.stubs or nil
        if v51 == nil or v51.manual_arrows == nil or not v51.manual_arrows:get() then
          return
        end
        local v52 = arg1[32]()
        if v52 == nil or not arg1[50](v52) then
          return
        end
        local v53, v54 = arg1[57]()
        local v55 = v53 * 0.5
        local v56 = v54 * 0.5
        local v57 = fn138()
        local v58 = fn139()
        local v59 = 55
        local manual_arrows_offset = v51.manual_arrows_offset
        if manual_arrows_offset ~= nil and manual_arrows_offset.get ~= nil then
          local v60 = manual_arrows_offset:get()
          if type(v60) == "number" then
            v59 = arg1[151](30, arg1[162](140, v60))
          end
        end
        if v58 == "CS2" then
          local v61 = fn137(v51.manual_arrows_cs2_color, {235, 90, 170, 255})
          if v57 == "Left" then
            fn140(v55 - v59, v56, v61)
          elseif v57 == "Right" then
            fn140(v55 + v59, v56, v61)
          elseif v57 == "Forward" then
            fn140(v55, v56 - v59, v61)
          end
          return
        end
        if v58 == "First" or v58 == "Second" then
          local v62 = fn137(v51.manual_arrows_color, {138, 207, 255, 255})
          local v63 = v57 == "Left" and v62[4] or 0
          local v64 = v57 == "Right" and v62[4] or 0
          local v65 = "⮜"
          local v66 = "⮞"
          if v58 == "Second" then
            v66 = "⯈"
            v65 = "⯇"
          end
          local v67, v68 = fn141("+", v65)
          local v69, v70 = fn141("+", v66)
    -- deobfuscated and skadooshed by mr pompieru
          arg1[131](v55 - v59 - v67 * 0.5, v56 - v68 * 0.5, v62[1], v62[2], v62[3], v63, "+", 0, v65)
          arg1[131](v55 + v59 - v69 * 0.5, v56 - v70 * 0.5, v62[1], v62[2], v62[3], v64, "+", 0, v66)
          return
        end
        if v58 == "Fifth" then
          local v71 = fn137(v51.manual_arrows_color, {255, 0, 0, 255})
          local tbl61 = {100, 100, 100, 255}
          local v72 = v57 == "Left" and v71 or tbl61
          local v73 = v57 == "Right" and v71 or tbl61
          local v74 = (v57 == "Left" or v57 == "Right" or v57 == "Forward") and tbl61 or v71
          arg1[131](v55 - v59, v56 - 1, v72[1], v72[2], v72[3], v72[4], "+c", 0, "⮜")
          arg1[131](v55 + v59, v56 - 1, v73[1], v73[2], v73[3], v73[4], "+c", 0, "⮞")
          arg1[131](v55 + 1, v56 + (v59 - 5), v74[1], v74[2], v74[3], v74[4], "+c", 0, "⮟")
          return
        end
        local v75 = fn137(v51.manual_arrows_ts_cl1, {175, 255, 0, 255})
        local v76 = fn137(v51.manual_arrows_ts_cl2, {0, 200, 255, 255})
        local tbl62 = {35, 35, 35, 150}
        local v77 = 0
        if v58 == "Fourth" then
          local v78, v79 = arg1[47](v52, "m_vecVelocity")
          if type(v78) == "number" and type(v79) == "number" then
            v77 = arg1[155](v78 * v78 + v79 * v79) / 6
          end
        end
        local v80 = v55 + v59 + v77
        local v81 = v55 - v59 - v77
        local v82 = v57 == "Right" and v75 or tbl62
        local v83 = v57 == "Left" and v75 or tbl62
        local v84 = tbl52 ~= nil and tbl52.body_yaw ~= nil and tbl52.body_yaw.inverter or false
        local v85 = v84 and v76 or tbl62
        local v86 = v84 and tbl62 or v76
        arg1[135](v80, v56, v80 - 13, v56 - 9, v80 - 13, v56 + 9, v82[1], v82[2], v82[3], v82[4])
        arg1[135](v81, v56, v81 + 13, v56 - 9, v81 + 13, v56 + 9, v83[1], v83[2], v83[3], v83[4])
        arg1[128](v80 - 15, v56 - 9, 2, 18, v85[1], v85[2], v85[3], v85[4])
        arg1[128](v81 + 13, v56 - 9, 2, 18, v86[1], v86[2], v86[3], v86[4])
      end
    }).paint)
  end
  local tbl55 = {
    ["3D Sky"] = {target = 0, cvars = {cvar.r_3dsky}},
    Fog = {target = 0, cvars = {cvar.fog_enable, cvar.fog_enable_water_fog}},
    Shadows = {
      target = 0,
      cvars = {
        cvar.r_shadows,
        cvar.cl_csm_static_prop_shadows,
        cvar.cl_csm_shadows,
        cvar.cl_csm_world_shadows,
        cvar.cl_foot_contact_shadows,
        cvar.cl_csm_viewmodel_shadows,
        cvar.cl_csm_rope_shadows,
        cvar.cl_csm_sprite_shadows,
        cvar.cl_csm_translucent_shadows,
        cvar.cl_csm_entity_shadows,
        cvar.cl_csm_world_shadows_in_viewmodelcascade
      }
    },
    Blood = {target = 0, cvars = {cvar.violence_hblood}},
    Decals = {target = 0, cvars = {cvar.r_drawdecals, cvar.r_drawropes, cvar.r_drawsprites}},
    Bloom = {target = 1, cvars = {cvar.mat_disable_bloom}},
    Other = {
      target = 0,
      cvars = {
        cvar.r_dynamic,
        cvar.r_eyegloss,
        cvar.r_eyes,
        cvar.r_drawtracers_firstperson,
        cvar.r_dynamiclighting
      }
    }
  }
  local tbl56 = {cache = {}, active = {}}
  local function fn142(arg12)
    if tbl12.visuals == nil or tbl12.visuals.fps_optimization_options == nil then
      return false
    end
    return tbl12.visuals.fps_optimization_options:get(arg12) == true
  end
  local function fn143(arg12, arg2)
    if tbl56.cache[arg12] ~= nil then
      return tbl56.cache[arg12]
    end
    local tbl61 = {}
    local v51 = arg2.cvars or {}
    for i10 = 1, #v51 do
      local v52 = v51[i10]
      if v52 ~= nil then
        local int = v52:get_int()
        if type(int) == "number" then
          tbl61[#tbl61 + 1] = {ref = v52, value = int}
        end
      end
    end
    tbl56.cache[arg12] = tbl61
    return tbl61
  end
    -- deobfuscated and skadooshed by mr pompieru
  local function fn144(arg12, e)
    local v51 = fn143(arg12, e)
    local target = e.target
    for i10 = 1, #v51 do
      local v52 = v51[i10]
      if v52.ref:get_int() ~= target then
        v52.ref:set_int(target)
      end
    end
    tbl56.active[arg12] = true
  end
  local function fn145(arg12)
    local v51 = tbl56.cache[arg12]
    if v51 ~= nil then
      for i10 = 1, #v51 do
        local v52 = v51[i10]
        if v52.ref ~= nil then
          if v52.ref:get_int() ~= v52.value then
            v52.ref:set_int(v52.value)
          end
        end
      end
    end
    tbl56.cache[arg12] = nil
    tbl56.active[arg12] = nil
  end
  local function fn146()
    for k5 in pairs(tbl56.active) do
      fn145(k5)
    end
  end
  do
    local function fn147()
      if tbl12.visuals == nil or tbl12.visuals.fps_optimization == nil then
        fn146()
        return
      end
      if not tbl12.visuals.fps_optimization:get() then
        fn146()
        return
      end
      for k5, v51 in pairs(tbl55) do
        if fn142(k5) then
          fn144(k5, v51)
        elseif tbl56.active[k5] then
          fn145(k5)
        end
      end
    end
    local v48 = arg1[99]("Rage", "Aimbot", "Minimum hit chance")
    local v49 = arg1[99]("Rage", "Weapon type", "Weapon type")
    local tbl57 = {}
    local tbl58 = {"On hotkey", "Toggle", "Off hotkey", [0] = "Always on"}
    local tbl59 = {
      active = false,
      hotkey_active = false,
      updated_this_tick = false,
      indicator_value = nil,
      get_raw_value = function(arg12)
        local v51 = arg1[117](arg12)
        local tbl61 = {arg1[120](arg12)}
        if v51 ~= "hotkey" then
          return tbl61
        end
        return {tbl58[tbl61[2]], tbl61[3] or 0}
      end,
      is_enabled = function()
        return tbl12.ragebot ~= nil and tbl12.ragebot.hitchance ~= nil and tbl12.ragebot.hitchance.enabled ~= nil and tbl12.ragebot.hitchance.enabled:get() == true
      end
    }
    function tbl59.set_hitchance(arg12)
      if v48 == nil or v49 == nil then
        return
      end
      local v51 = arg1[120](v49)
      if tbl57[v48] == nil then
        tbl57[v48] = {}
      end
      local v52 = tbl57[v48]
      if v52[v51] == nil then
        v52[v51] = {type = v51, value = tbl59.get_raw_value(v48)}
      end
      arg1[110](v48, arg12)
    end
    function tbl59.unset_hitchance()
      if v48 == nil or v49 == nil then
        return
      end
      local v51 = tbl57[v48]
      if v51 == nil then
        return
      end
      local v52 = arg1[120](v49)
      for k5, v53 in pairs(v51) do
        arg1[110](v49, v53.type)
        arg1[110](v48, unpack(v53.value))
        v51[k5] = nil
      end
      arg1[110](v49, v52)
      tbl57[v48] = nil
    end
    function tbl59.reset()
      tbl59.unset_hitchance()
      tbl59.active = false
      tbl59.hotkey_active = false
      tbl59.updated_this_tick = false
      tbl59.indicator_value = nil
    end
    function tbl59.get_weapon_type(arg1_2)
      local v51 = csgo_weapons(arg1_2)
      if v51 == nil then
        return nil
      end
      local type_ = v51.type
      local idx = v51.idx
      if type_ == "pistol" then
        if idx == 1 then
          return "Desert Eagle"
        end
        if idx ~= 64 then
          return "Pistols"
        end
        return "Revolver R8"
      end
      if type_ ~= "sniperrifle" then
        return nil
      end
      if idx == 40 then
        return "Scout"
      end
      if idx ~= 9 then
        return "Auto Snipers"
      end
      return "AWP"
    end
    function tbl59.get_distance(arg12, arg2)
      if arg12 == nil or arg2 == nil then
        return nil
      end
      local v51 = vector2(arg1[46](arg12))
      local v52 = vector2(arg1[46](arg2))
      return v51:dist(v52)
    end
    function tbl59.is_on_ground(arg1_2)
      local v51 = arg1[47](arg1_2, "m_fFlags") or 0
      return bit.band(v51, 1) == 1
    end
    function tbl59.is_crouched(arg1_2)
      return (arg1[47](arg1_2, "m_flDuckAmount") or 0) > 0.5
    end
    function tbl59.option_enabled(arg12, arg2)
      return arg12 ~= nil and arg12.options ~= nil and arg12.options:get(arg2) == true and arg12[arg2] ~= nil and arg12[arg2].value ~= nil
    end
    function tbl59.get_option_value(arg1_2, arg2)
      local v51 = arg1_2[arg2]
      if v51 == nil or v51.value == nil then
        return nil
      end
      local value = v51.value:get()
      if type(value) ~= "number" then
        return nil
      end
      return tbl4.clamp(arg1[154](value + 0.5), 0, 100)
    end
    function tbl59.get_value(arg12, arg2, arg3)
      tbl59.hotkey_active = false
      if tbl59.option_enabled(arg3, "Hotkey") and tbl12.ragebot.hitchance.hotkey ~= nil and tbl12.ragebot.hitchance.hotkey:get() == true then
        tbl59.hotkey_active = true
        return tbl59.get_option_value(arg3, "Hotkey")
      end
      if tbl59.option_enabled(arg3, "Crouch") and tbl59.is_on_ground(arg12) and tbl59.is_crouched(arg12) and not tbl3.is_fake_duck() then
        return tbl59.get_option_value(arg3, "Crouch")
      end
      if tbl59.option_enabled(arg3, "Peek Assist") and tbl3.is_quick_peek() then
        return tbl59.get_option_value(arg3, "Peek Assist")
      end
      if tbl59.option_enabled(arg3, "No Scope") then
        local No_Scope = arg3["No Scope"]
        local v51 = No_Scope.distance ~= nil and No_Scope.distance:get() or 101
        if v51 == 101 then
          return tbl59.get_option_value(arg3, "No Scope")
        end
        local distance = tbl59.get_distance(arg12, arg1[52]())
        if distance ~= nil and distance * 0.083333336 <= v51 then
          return tbl59.get_option_value(arg3, "No Scope")
        end
      end
      if not tbl59.option_enabled(arg3, "In Air") or tbl59.is_on_ground(arg12) then
        return nil
      end
      return tbl59.get_option_value(arg3, "In Air")
    end
    function tbl59.update_hitchance()
      tbl59.updated_this_tick = false
    -- deobfuscated and skadooshed by mr pompieru
      tbl59.indicator_value = nil
      if not tbl59.is_enabled() then
        tbl59.hotkey_active = false
        return
      end
      local v51 = arg1[32]()
      if v51 == nil or not arg1[50](v51) then
        tbl59.hotkey_active = false
        return
      end
      local v52 = arg1[37](v51)
      local weapon_type = tbl59.get_weapon_type(v52)
      if weapon_type == nil then
        tbl59.hotkey_active = false
        return
      end
      local v53 = tbl12.ragebot.hitchance[weapon_type]
      if v53 == nil then
        tbl59.hotkey_active = false
        return
      end
      local value = tbl59.get_value(v51, weapon_type, v53)
      if value ~= nil then
        tbl59.set_hitchance(value)
        tbl59.active = true
        tbl59.updated_this_tick = true
        tbl59.indicator_value = value
        return
      end
    end
    function tbl59.run_command()
      tbl59.hotkey_active = false
      tbl59.updated_this_tick = false
      tbl59.update_hitchance()
    end
    function tbl59.finish_command()
      tbl59.unset_hitchance()
      tbl59.active = false
    end
    function tbl59.paint()
      if tbl5.skip_native_cleanup() then
        return
      end
      if not tbl59.updated_this_tick or not tbl59.hotkey_active then
        return
      end
      arg1[138](255, 255, 255, 200, "HC")
    end
    local v50 = false
    local tbl60 = {
      is_enabled = function()
        return tbl12.visuals ~= nil and tbl12.visuals.fast_ladder ~= nil and tbl12.visuals.fast_ladder:get()
      end
    }
    function tbl60.update_callbacks(arg1_2)
      local v51 = arg1_2 == true
      if v50 ~= v51 then
        v50 = v51
        tbl4.set_callback("setup_command", tbl60.setup_command, v51)
        return
      end
    end
    function tbl60.setup_command(cmd)
      local v51 = arg1[32]()
      if v51 == nil then
        return
      end
      if arg1[47](v51, "m_MoveType") ~= 9 then
        return
      end
      local v52 = arg1[93]()
      cmd.yaw = arg1[154](0.5 + cmd.yaw)
      if 0 < cmd.forwardmove and v52 < 45 then
        cmd.pitch = 89
        cmd.in_moveleft = 0
        cmd.in_moveright = 1
        cmd.in_back = 1
        cmd.in_forward = 0
        if cmd.sidemove == 0 then
          cmd.yaw = cmd.yaw + 90
        end
        if cmd.sidemove < 0 then
          cmd.yaw = cmd.yaw + 150
        end
        if 0 < cmd.sidemove then
          cmd.yaw = cmd.yaw + 30
        end
      elseif cmd.forwardmove < 0 and v52 < 45 then
        cmd.pitch = 89
        cmd.in_moveleft = 1
        cmd.in_moveright = 0
        cmd.in_back = 0
        cmd.in_forward = 1
        if cmd.sidemove == 0 then
          cmd.yaw = cmd.yaw + 90
        end
        if 0 < cmd.sidemove then
    -- deobfuscated and skadooshed by mr pompieru
          cmd.yaw = cmd.yaw + 150
        end
        if cmd.sidemove < 0 then
          cmd.yaw = cmd.yaw + 30
        end
      end
    end
    tbl4.set_callback("shutdown", function()
      if not tbl5.skip_native_cleanup() then
        tbl60.update_callbacks(false)
        return
      end
    end)
    local function fn148()
      tbl60.update_callbacks(tbl60.is_enabled())
    end
    if tbl12.visuals ~= nil and tbl12.visuals.fast_ladder ~= nil then
      tbl12.visuals.fast_ladder:set_callback(fn148, true)
    end
    if tbl12.ragebot ~= nil and tbl12.ragebot.enemy_resolver ~= nil then
      tbl12.ragebot.enemy_resolver:set_callback(function()
        tbl37.update_callbacks(tbl12.ragebot.enemy_resolver:get() == true)
      end, true)
      tbl37.update_callbacks(tbl12.ragebot.enemy_resolver:get() == true)
    end
    if tbl12.visuals ~= nil and tbl12.visuals.fps_optimization ~= nil then
      tbl12.visuals.fps_optimization:set_callback(fn147, true)
    end
    if tbl12.visuals ~= nil and tbl12.visuals.fps_optimization_options ~= nil then
      tbl12.visuals.fps_optimization_options:set_callback(fn147)
    end
    tbl4.set_callback("run_command", tbl59.run_command)
    tbl4.set_callback("finish_command", tbl59.finish_command)
    tbl4.set_callback("paint", tbl59.paint)
    tbl4.set_callback("pre_config_save", tbl59.reset)
    tbl4.set_callback("post_config_load", tbl59.reset)
    tbl4.set_callback("shutdown", function()
      if not tbl5.skip_native_cleanup() then
        tbl59.reset()
        return
      end
    end)
    tbl4.set_callback("pre_render", fn147)
  end
  tbl4.set_callback("shutdown", function()
    if not tbl5.is_quit() then
      fn146()
      return
    end
  end)
  log("menu initialized")
end

local ok, err = xpcall(function()
  log("starting boof skadoosh")
  andromeda_main(build_game_api())
end, function(message)
  if type(debug) == "table" and type(debug.traceback) == "function" then
    return debug.traceback(tostring(message), 2)
  end
  return tostring(message)
end)
if not ok then
  if type(client) == "table" and type(client.error_log) == "function" then
    client.error_log("[Andromeda/Pompieru] " .. tostring(err))
  else
    log(err)
  end
end
if ok then
  client.set_event_callback("shutdown", function()
    for i = #offline_deferred, 1, -1 do
      pcall(offline_deferred[i])
    end
  end)
end
