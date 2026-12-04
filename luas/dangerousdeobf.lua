-- skadooshed by pompieru
-- deobfuscated and skadooshed by mr pompieru

local function numeric_for_iterator(first, last, step)
  return coroutine.wrap(function()
    for index = first, last, step do coroutine.yield(true, index) end
  end)
end

local function generic_for_iterator1()
  return coroutine.wrap(function(...)
    coroutine.yield()
    for key in ... do coroutine.yield(true, key) end
  end)
end

local function generic_for_iterator2()
  return coroutine.wrap(function(...)
    coroutine.yield()
    for key, value in ... do coroutine.yield(true, key, value) end
  end)
end

local function __setlist(t, i, ...)
  for k = 1, select("#", ...) do
    t[i + k - 1] = (select(k, ...));
  end
end
local function dangerous_main()
  local vector = require("vector");
  local v2 = nil;
  local v3 = false;
  local realtime = globals.realtime();
  local v4 = 0;
  -- deobfuscated and skadooshed by mr pompieru
  local v5 = false;
  local base64 = require("gamesense/base64");
  if not base64 then
    client.error_log("Please subscribe to base64 library");
    return
  end
  local clipboard = require("gamesense/clipboard");
  if not clipboard then
    client.error_log("Please subscribe to clipboard library");
    return
  end
  local antiaim_funcs = require("gamesense/antiaim_funcs");
  if not antiaim_funcs then
    client.error_log("Please subscribe to antiaim library");
    return
  end
  local images = require("gamesense/images");
  if not images then
    client.error_log("Please subscribe to images library");
    return
  end
  local csgo_weapons = require("gamesense/csgo_weapons");
  if not csgo_weapons then
    client.error_log("Please subscribe to weapon library");
    return
  end
  function ui.multiReference(arg1, arg2, arg3)
    local v63, v64, v65 = ui.reference(arg1, arg2, arg3);
    local tbl97 = {nil, nil, nil};
    tbl97[1] = v63;
    tbl97[2] = v64;
    tbl97[3] = v65;
    return tbl97
  end
  function clamp(arg1, arg2, arg3)
    local v63 = arg3 - arg2 + 1;
    return ((arg1 - arg2) % v63 + v63) % v63 + arg2
  end
  function makePrimeNumber(arg1)
  -- deobfuscated and skadooshed by mr pompieru
    local function fn30(arg12)
      if arg12 <= 1 then
        return false
      end
      local v64 = numeric_for_iterator(2, math.sqrt(arg12), 1);
      while true do
        local v65, v66 = v64();
        if not v65 then
          break
        end
        if arg12 % v66 == 0 then
          return false
        end
      end
      return true
    end
    local v63 = math.floor(arg1) + 1;
    while not fn30(v63) do
      v63 = v63 + 1;
    end
    return v63
  end
  do
    local v6 = true;
    local v7 = 0;
    function customsway()
      if v6 == true then
        v7 = v7 + 0.07;
        if 1 < v7 then
          v6 = false;
        end
      else
        v7 = v7 - 0.07;
        if v7 < 0 then
          v7 = 0;
          v6 = true;
        end
      end
      return v7
      -- deobfuscated and skadooshed by mr pompieru
    end
  end
  local tbl = {doubletap = ui.multiReference("RAGE", "Aimbot", "Double tap"), hideshots = ui.multiReference("AA", "Other", "On shot anti-aim"), freestand = ui.multiReference("AA", "Anti-aimbot angles", "Freestanding"), dmg = ui.multiReference("RAGE", "Aimbot", "Minimum damage override")};
  local refs = {nil, anti_aim = {ui.reference("AA", "Anti-aimbot angles", "Enabled")}, pitch = ui.multiReference("AA", "Anti-aimbot angles", "Pitch"), yaw = {ui.reference("AA", "Anti-aimbot angles", "Yaw")}, yaw_base = ui.reference("AA", "Anti-aimbot angles", "Yaw Base"), jitter = {ui.reference("AA", "Anti-aimbot angles", "Yaw jitter")}, body_yaw = {ui.reference("AA", "Anti-aimbot angles", "Body yaw")}, fs_body_yaw = ui.reference("AA", "Anti-aimbot angles", "Freestanding body yaw"), fake_limit = ui.new_slider("AA", "Anti-aimbot angles", "Empty slider", 0, 60, 0, true, nil, 1, {}), rollslider = ui.reference("AA", "Anti-aimbot angles", "Roll"), slow_motion = {ui.reference("AA", "Other", "Slow motion")}, freestandkey = ui.reference("AA", "Anti-aimbot angles", "Freestanding"), fd = ui.reference("RAGE", "Other", "Duck peek assist"), edgeyaw = ui.reference("AA", "Anti-aimbot angles", "Edge yaw"), fakelaglimit = ui.multiReference("AA", "Fake lag", "Limit"), fakelagvariance = ui.multiReference("AA", "Fake lag", "Variance"), fakelagamount = ui.multiReference("AA", "Fake lag", "Amount"), fakelagenabled = ui.multiReference("AA", "Fake lag", "Enabled")};
  refs[1] = freestand;
  local tbl2 = {antiaim = refs};
  local v8 = true;
  local v9 = 0;
  local multiReference = ui.multiReference("RAGE", "Other", "Duck peek assist");
  local function fn(arg1)
    local local_player = entity.get_local_player();
    if not local_player or not arg1 then return false end
    local hx, hy, hz = entity.hitbox_position(local_player, 0);
    local hx2, hy2, hz2 = entity.hitbox_position(arg1, 0);
    if not (hx and hy and hz and hx2 and hy2 and hz2) then return false end
    local fraction = client.trace_line(local_player, hx, hy, hz, hx2, hy2, hz2);
    return type(fraction) == "number" and fraction > 0.65
  end
  local function fn2(arg1)
    if not arg1 then return nil end
    local weapon = entity.get_player_weapon(arg1);
    return weapon and entity.get_classname(weapon) or nil
  end
  local function fn3(arg1, arg2)
    local x1, y1, z1 = entity.get_prop(arg1, "m_vecOrigin");
    local x2, y2, z2 = entity.get_prop(arg2, "m_vecOrigin");
    if not (x1 and y1 and z1 and x2 and y2 and z2) then return math.huge end
    return vector(x1, y1, z1):dist(vector(x2, y2, z2))
  end
  local function fn4(arg1)
    local v63 = fn2(arg1);
    return v63 ~= "CKnife" and v63 ~= "CC4" and v63 ~= "CMolotovGrenade" and v63 ~= "CSmokeGrenade" and v63 ~= "CHEGrenade" and v63 ~= "CIncendiaryGrenade" and v63 ~= "CFlashbang" and v63 ~= "CDecoyGrenade"
  end
  local function fn5()
    local threat = client.current_threat();
    if not threat then
      return
    end
    if not fn(threat) or not fn4(threat) then
    -- deobfuscated and skadooshed by mr pompieru
      return false
    end
    return true
  end
  local function fn6(arg1)
    return arg1 * globals.tickinterval()
  end
  defensive = 0;
  checker = 0;
  tickbase = 0;
  client.set_event_callback("net_update_end", function()
    if not lp or not entity.is_alive(lp) or not tickbase then
      return
    end
    if not tickbase or not entity.get_local_player() then
      return
    end
    local v63 = entity.get_prop(entity.get_local_player(), "m_flSimulationTime") / globals.tickinterval();
    defensive = math.abs(checker - v63);
    checker = math.max(v63, checker or 0);
  end);
  local function fn7()
    lp = entity.get_local_player();
    if not lp or not entity.is_alive(lp) then
      return
    end
    local weapon = entity.get_player_weapon(lp);
    local index = weapon and entity.get_prop(weapon, "m_iItemDefinitionIndex");
    local weapon_data = index and csgo_weapons[index];
    return weapon_data and weapon_data.name or nil
  end
  local function fn8()
    if not lp or not entity.is_alive(lp) or not v2 or not defensive or not checker or not tickbase then
      return
    end
    return defensive > 4 and defensive < 14 and fn7() ~= "R8 Revolver" and v2.in_attack == 0 and not fakelaging
  end
  function rgba_to_hex(arg1, arg2, arg3, arg4)
    return bit.tohex(math.floor(arg1 + 0.5) * 16777216 + math.floor(arg2 + 0.5) * 65536 + math.floor(arg3 + 0.5) * 256 + math.floor(arg4 + 0.5))
    -- deobfuscated and skadooshed by mr pompieru
  end
  function animate_text(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
    local tbl97 = {};
    if type(arg2) ~= "string" or #arg2 == 0 then return "" end
    local v63 = arg7 - arg3;
    local v64 = arg8 - arg4;
    local v65 = arg9 - arg5;
    local v66 = arg10 - arg6;
    local v67 = numeric_for_iterator(1, #arg2, 1);
    while true do
      local v68, v69 = v67();
      if not v68 then
        break
      end
      local v70 = (v69 - 1) / math.max(#arg2 - 1, 1) + arg1;
      tbl97[#tbl97 + 1] = "\7" .. rgba_to_hex(arg3 + v63 * math.abs(math.cos(v70)), arg4 + v64 * math.abs(math.cos(v70)), arg5 + v65 * math.abs(math.cos(v70)), arg6 + v66 * math.abs(math.cos(v70)));
      tbl97[#tbl97 + 1] = arg2:sub(v69, v69);
    end
    return table.concat(tbl97)
  end
  local function fn9(arg1, arg2)
    local tbl97 = {nil};
    local tbl98 = {nil, nil};
    tbl98[1] = arg1;
    tbl98[2] = arg2 or "";
    tbl97[1] = tbl98;
    while 0 < #tbl97 do
      local v63 = table.remove(tbl97);
      local v64 = v63[2];
      local v65, v66, v67 = pairs(v63[1]);
      local v68 = generic_for_iterator2();
      v68(v65, v66, v67);
      while true do
        local v69, v70, v71 = v68();
        if not v69 then
          break
        end
        local v72 = v64 .. v70;
        if type(v71) == "table" then
        -- deobfuscated and skadooshed by mr pompieru
          local insert = table.insert;
          local tbl99 = {nil, nil};
          tbl99[1] = v71;
          tbl99[2] = v72 .. ".";
          insert(tbl97, tbl99);
        else
          ui.set_visible(v71, false);
        end
      end
    end
  end
  local function fn10(arg1, arg2)
    local tbl97 = {nil};
    local tbl98 = {nil, nil};
    tbl98[1] = arg1;
    tbl98[2] = arg2 or "";
    tbl97[1] = tbl98;
    while 0 < #tbl97 do
      local v63 = table.remove(tbl97);
      local v64 = v63[2];
      local v65, v66, v67 = pairs(v63[1]);
      local v68 = generic_for_iterator2();
      v68(v65, v66, v67);
      while true do
        local v69, v70, v71 = v68();
        if not v69 then
          break
        end
        local v72 = v64 .. v70;
        if type(v71) == "table" then
          local insert = table.insert;
          local tbl99 = {nil, nil};
          tbl99[1] = v71;
          tbl99[2] = v72 .. ".";
          insert(tbl97, tbl99);
        else
          ui.set_visible(v71, true);
        end
      end
      -- deobfuscated and skadooshed by mr pompieru
    end
  end
  function ui.multiReference(arg1, arg2, arg3)
    local v63, v64, v65 = ui.reference(arg1, arg2, arg3);
    local tbl97 = {nil, nil, nil};
    tbl97[1] = v63;
    tbl97[2] = v64;
    tbl97[3] = v65;
    return tbl97
  end
  function math.normalize_yaw(arg1)
    while 180 < arg1 do
      arg1 = arg1 - 360;
    end
    while arg1 < -180 do
      arg1 = arg1 + 360;
    end
    return arg1
  end
  function math.clamp(arg1, arg2, arg3)
    return math.max(math.min(arg1, arg3), arg2)
  end
  local tbl3 = {counter = 0, r_counter = 0, move_counter = 0, prev_vel = 0, prev_body = 0};
  local v10 = 0;
  local v11 = 0;
  local function fn11(arg1, arg2)
    if v11 == arg1 or v10 ~= 0 then
      v10 = 1;
      v11 = v11 * -1;
      if v11 == arg1 * -1 then
        v10 = 0;
      end
    else
      v11 = v11 + arg2;
      if arg1 < v11 then
        v11 = arg1;
      end
    end
    return v11
    -- deobfuscated and skadooshed by mr pompieru
  end
  do
    local v12 = true;
    local v13 = 0;
    function sway_body()
      if v12 == true then
        v13 = v13 + 1.5;
        if 60 < v13 then
          v12 = false;
        end
      else
        v13 = v13 - 1.5;
        if v13 == 0 then
          v12 = true;
        end
      end
      return v13
    end
  end
  function smoothJitter(arg1, arg2, arg3)
    if realtime + 1 / (arg3 * 2) < globals.realtime() then
      finalyawgg = arg1;
      if 2 / (arg3 * 2) < globals.realtime() - realtime then
        realtime = globals.realtime();
      end
    else
      finalyawgg = arg2;
    end
    return finalyawgg
  end
  local tbl4 = {pitch = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Pitch", -9999, 9999, 0, true, nil, 1, {})};
  do
    local new_combobox = ui.new_combobox;
    local tbl5 = {nil, nil};
    tbl5[1] = "Local view";
    tbl5[2] = "At targets";
    tbl4.base = new_combobox("AA", "Anti-aimbot angles", "CUSTOM Yaw Base", tbl5);
  end
  do
  -- deobfuscated and skadooshed by mr pompieru
    local new_combobox2 = ui.new_combobox;
    local tbl6 = {nil, nil, nil};
    tbl6[1] = "180";
    tbl6[2] = "Static";
    tbl6[3] = "Spin";
    tbl4.yaw = new_combobox2("AA", "Anti-aimbot angles", "CUSTOM Yaw", tbl6);
  end
  tbl4.offset_l = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Left offset", -180, 180, 0, true, nil, 1, {});
  tbl4.offset_r = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Right offset", -180, 180, 0, true, nil, 1, {});
  do
    local new_combobox3 = ui.new_combobox;
    local tbl7 = {nil, nil, nil, nil, nil, nil};
    tbl7[1] = "Offset";
    tbl7[2] = "Center";
    tbl7[3] = "Random";
    tbl7[4] = "Delayed 2 Way";
    tbl7[5] = "3 Way";
    tbl7[6] = "5 Way";
    tbl4.jitter = {yaw = new_combobox3("AA", "Anti-aimbot angles", "CUSTOM Jitter", tbl7), offset_l = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Left Jitter offset", -180, 180, 0, true, nil, 1, {}), offset_r = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Right Jitter offset", -180, 180, 0, true, nil, 1, {}), speed = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Slow jitter speed", 1, 10, 1, true, nil, 1, {}), firstway = ui.new_slider("AA", "Anti-aimbot angles", "1st way", -180, 180, 0, true, nil, 1, {}), secondway = ui.new_slider("AA", "Anti-aimbot angles", "2nd way", -180, 180, 0, true, nil, 1, {}), thirdway = ui.new_slider("AA", "Anti-aimbot angles", "3rd way", -180, 180, 0, true, nil, 1, {}), fourthway = ui.new_slider("AA", "Anti-aimbot angles", "4th way", -180, 180, 0, true, nil, 1, {}), fifthway = ui.new_slider("AA", "Anti-aimbot angles", "5th way", -180, 180, 0, true, nil, 1, {})};
  end
  local new_combobox4 = ui.new_combobox;
  local tbl8 = {nil, nil, nil, nil, nil};
  tbl8[1] = "Off";
  tbl8[2] = "Opposite";
  tbl8[3] = "Static";
  tbl8[4] = "Jitter";
  tbl8[5] = "Sway";
  local tbl9 = {real = tbl4, body = {yaw = new_combobox4("AA", "Anti-aimbot angles", "CUSTOM Yaw Base", tbl8), offset = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Body yaw offset", -180, 180, 0, true, nil, 1, {}), limit = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Fake yaw limit", 0, 60, 0, true, nil, 1, {}), rolllimit = ui.new_slider("AA", "Anti-aimbot angles", "CUSTOM Roll limit", -50, 50, 0, true, nil, 1, {})}};
  function desyncside()
    if not entity.get_local_player() or not entity.is_alive(entity.get_local_player()) then
      return
    end
    return entity.get_prop(entity.get_local_player(), "m_flPoseParameter", 11) * 120 - 60 > 0 and 1 or -1
  end
  function calculate_body_fs()
    local local_player, threat = entity.get_local_player(), client.current_threat();
    if not local_player or not threat then return 1 end
    local lx, ly, lz = entity.hitbox_position(local_player, 0);
    local tx, ty, tz = entity.hitbox_position(threat, 0);
    -- deobfuscated and skadooshed by mr pompieru
    if not (lx and ly and lz and tx and ty and tz) then return 1 end
    return (tx - lx < 10) and -1 or 1
  end
  function is_warmup()
    local warmup_period = entity.get_prop(entity.get_game_rules(), "m_bWarmupPeriod");
    if not warmup_period then
      return false
    end
    if warmup_period == 0 then
      return false
    end
    return true
  end
  function is_freezetime()
    local freeze_period = entity.get_prop(entity.get_game_rules(), "m_bFreezePeriod");
    if not freeze_period then
      return false
    end
    if freeze_period == 0 then
      return false
    end
    return true
  end
  alive = false;
  function are_enemies_alive()
    alive = false;
    local v63, v64, v65 = pairs((entity.get_players(true) or {}));
    local v66 = generic_for_iterator1();
    v66(v63, v64, v65);
    while true do
      local v67, v68 = v66();
      if not v67 then
        break
      end
      if entity.is_alive(v68) then
        alive = true;
      end
    end
    return alive == true
    -- deobfuscated and skadooshed by mr pompieru
  end
  do
    local function fn12()
      local local_player = entity.get_local_player();
      local threat = client.current_threat();
      if threat then
        local vec = vector(entity.get_origin(local_player));
        local to = vec:to(vector(entity.get_origin(threat)));
        threat = vector(to:angles());
      end
      if not threat then
        threat = nil;
      end
      return threat and threat.y or nil
    end
    local function fn13()
      local base = ui.get(tbl9.real.base);
      local yaw = v2.yaw;
      if base == "At targets" then
        yaw = fn12() or yaw;
      end
      return yaw
    end
    local function fn14()
      local yaw = ui.get(tbl9.real.yaw);
      local v63 = desyncside() > 0 and ui.get(tbl9.real.offset_l) or ui.get(tbl9.real.offset_r);
      local v64 = fn13();
      if yaw == "180" then
        v64 = v64 + 180 + v63;
      elseif yaw == "Static" then
        v64 = v63;
      elseif yaw == "Spin" then
        v64 = v64 + fn11(180, v63 / 4);
      end
      return math.normalize_yaw(v64)
    end
    local function fn15()
      local yaw = ui.get(tbl9.body.yaw);
      tbl3.counter = tbl3.counter + 1;
      -- deobfuscated and skadooshed by mr pompieru
      if yaw == "Jitter" then
        return tbl3.counter % 2 == 1 and -1 or 1
      end
      if yaw ~= "Opposite" then
        return -1
      end
      if ui.get(tbl9.body.offset) == 0 then
        return -1
      end
      return ui.get(tbl9.body.offset) > 1 and -1 or 1
    end
    local v14, v15 = ui.multiReference("AA", "Fake lag", "Limit");
    skeetslider = v15;
    skeetfakelaglimit = v14;
    fakelaglimit = ui.new_slider("AA", "Fake lag", "fake lag", 1, math.max(1, (cvar.sv_maxusrcmdprocessticks and cvar.sv_maxusrcmdprocessticks:get_int() or 16) - 1), 1, true, nil, 1, {});
    local function random_float_range(a, b)
      if type(a) ~= "number" or type(b) ~= "number" then return 0 end
      if a > b then a, b = b, a end
      return a + (b - a) * math.random()
    end
    local function fn16()
      local yaw = ui.get(tbl9.real.jitter.yaw);
      local offset_l = ui.get(tbl9.real.jitter.offset_l);
      local offset_r = ui.get(tbl9.real.jitter.offset_r);
      local yaw2 = ui.get(tbl9.body.yaw);
      local speed = ui.get(tbl9.real.jitter.speed);
      if yaw == "Delayed 2 Way" then
        j_offset = smoothJitter(offset_l, offset_r, speed);
      else
        j_offset = desyncside() == -1 and offset_l or offset_r;
      end
      local v63 = 0;
      if yaw == "Offset" then
        if yaw2 == "Jitter" then
          v63 = v63 + (fn15() == -1 and j_offset or 0);
        else
          v63 = v63 + (tbl3.r_counter % 2 == 1 and j_offset or 0);
        end
      elseif yaw == "Center" then
      -- deobfuscated and skadooshed by mr pompieru
        if yaw2 == "Jitter" then
          v63 = v63 + (fn15() == -1 and j_offset / 2 or j_offset / -2);
        else
          v63 = v63 + (tbl3.r_counter % 2 == 1 and j_offset / 2 or j_offset / -2);
        end
      elseif yaw == "Random" then
        v63 = v63 + j_offset * math.random();
      elseif yaw == "Delayed 2 Way" then
        v63 = v63 + j_offset;
      elseif yaw == "3 Way" then
        local v64 = globals.tickcount() % 3;
        if v64 == 0 then
          v63 = v63 + random_float_range(-0.5 * j_offset, -0.5 * j_offset + math.random(-5, 0));
        elseif v64 == 1 then
          v63 = v63 + math.random(-7, 7);
        elseif v64 == 2 then
          v63 = v63 + random_float_range(0.5 * j_offset, 0.5 * j_offset + math.random(0, 5));
        end
      elseif yaw == "5 Way" then
        local v65 = v2.command_number % 5;
        if v65 == 0 then
          v63 = v63 + random_float_range(ui.get(tbl9.real.jitter.firstway) / 1.15, ui.get(tbl9.real.jitter.firstway));
        elseif v65 == 1 then
          v63 = v63 + random_float_range(ui.get(tbl9.real.jitter.secondway) / 1.15, ui.get(tbl9.real.jitter.secondway));
        elseif v65 == 2 then
          v63 = v63 + random_float_range(ui.get(tbl9.real.jitter.thirdway) / 1.15, ui.get(tbl9.real.jitter.thirdway));
        elseif v65 == 3 then
          v63 = v63 + random_float_range(ui.get(tbl9.real.jitter.fourthway) / 1.15, ui.get(tbl9.real.jitter.fourthway));
        elseif v65 == 4 then
          v63 = v63 + random_float_range(ui.get(tbl9.real.jitter.fifthway) / 1.15, ui.get(tbl9.real.jitter.fifthway));
        end
      end
      return math.normalize_yaw(v63)
    end
    function getRandomFloat(arg1, arg2, arg3)
      local v63 = math.random() * (arg2 - arg1) + arg1;
      local v64 = 10 ^ arg3;
      return math.floor(v63 * v64 + 0.5) / v64
    end
    -- deobfuscated and skadooshed by mr pompieru
    prevtick = 0;
    local function fn17()
      local yaw = ui.get(tbl9.body.yaw);
      local offset = ui.get(tbl9.body.offset);
      local v63 = 0;
      local v64 = fn15(yaw);
      local limit = ui.get(tbl9.body.limit);
      if yaw == "Opposite" then
        v63 = limit * v64;
      elseif yaw == "Jitter" then
        local tbl97
        if offset == -180 then
          tbl97 = {nil, nil};
          tbl97[1] = -limit;
          tbl97[2] = 0;
        elseif offset == 0 then
          tbl97 = {nil, nil};
          tbl97[1] = -limit;
          tbl97[2] = limit;
        elseif offset == 180 then
          tbl97 = {nil, nil};
          tbl97[1] = 0;
          tbl97[2] = limit;
        else
          tbl97 = {nil, nil};
          local v65 = -limit * math.random();
          local v66 = limit * math.random();
          tbl97[1] = v65;
          tbl97[2] = v66;
        end
        if ui.get(tbl9.real.jitter.yaw) == "Delayed 2 Way" then
          local v67 = globals.realtime() - realtime;
          if 2 / (math.max(1, ui.get(tbl9.real.jitter.speed)) * 2) < v67 then
            v63 = tbl97[1];
            local v68 = globals.realtime() - realtime;
            if 2 / (ui.get(tbl9.real.jitter.speed) * 2) < v68 then
              realtime = globals.realtime();
            end
          else
          -- deobfuscated and skadooshed by mr pompieru
            v63 = tbl97[2];
          end
        else
          v63 = v64 == 1 and tbl97[1] or tbl97[2];
        end
      elseif yaw == "Static" then
        v63 = math.clamp(offset, -limit, limit) * v64;
      elseif yaw == "Off" then
        v63 = 0;
      elseif yaw == "Sway" then
        v63 = math.clamp(offset > 0 and sway_body() or -1 * sway_body(), -limit, limit) * v64;
      end
      if ui.get(tbl.doubletap[1]) and ui.get(tbl.doubletap[2]) and not ui.get(tbl2.antiaim.fd) or ui.get(tbl.hideshots[1]) and ui.get(tbl.hideshots[2]) and not ui.get(tbl2.antiaim.fd) then
        prevtick = globals.curtime();
      end
      local v69 = globals.curtime() - prevtick;
      if fn6(3) < v69 then
        return 0
      end
      return v63
    end
    local function fn18(arg1, arg2)
      local v63 = 0;
      if arg2 ~= tbl3.prev_body or 1.1 < tbl3.prev_vel or tbl3.r_counter % 2 == 1 then
        v63 = 58 * (math.normalize_yaw(arg2 - tbl3.prev_body) > 0 and 1 or -1);
      end
      return v63
    end
    globals.curtime();
    fakelaging = false;
    local function fn19()
      max_choked_commands = cvar.sv_maxusrcmdprocessticks:get_int() - 1;
      if (not ui.get(tbl.doubletap[1]) or not ui.get(tbl.doubletap[2]) or ui.get(tbl2.antiaim.fd)) and (not ui.get(tbl.hideshots[1]) or not ui.get(tbl.hideshots[2]) or ui.get(tbl2.antiaim.fd)) then
        fakelaging = true;
        return v2.chokedcommands < max_choked_commands and v2.chokedcommands < ui.get(fakelaglimit)
      end
      fakelaging = false;
      return v2.chokedcommands == 0
    end
    -- deobfuscated and skadooshed by mr pompieru
    local function fn20()
      if fakelaging then
        max_choked_commands = cvar.sv_maxusrcmdprocessticks:get_int() - 1;
        if v2.chokedcommands < max_choked_commands and v2.chokedcommands < ui.get(fakelaglimit) then
          return
        end
      end
      if (entity.get_prop(entity.get_local_player(), "m_MoveType") or 0) == 9 then
        return
      end
      local local_player = entity.get_local_player();
      if v2.sidemove ~= 0 or v2.forwardmove ~= 0 then
        return
      end
    local vx, vy, vz = entity.get_prop(local_player, "m_vecVelocity");
    if vx == nil or vy == nil then return end
    local length2d = vector(vx, vy, vz or 0):length2d();
      if 5 < length2d then
        return
      end
      if length2d < 2 then
        local v63 = bit.band(entity.get_prop(local_player, "m_fFlags"), 2) == 2 and 3.24 or 1.1;
        v2.forwardmove = tbl3.move_counter % 2 == 1 and v63 or -v63;
      end
      tbl3.move_counter = tbl3.move_counter + 1;
      tbl3.prev_vel = length2d;
    end
    local v16 = false;
    client.set_event_callback("setup_command", function(cmd)
      v2 = cmd;
      local local_player = entity.get_local_player();
      if not local_player or not entity.is_alive(local_player) then return end
      v16 = entity.get_prop(local_player, "m_MoveType") == 9;
      if not shouldoverrideaa then
        return
      end
      local weapon = entity.get_player_weapon(local_player);
      local weapon_id = weapon and entity.get_prop(weapon, "m_iItemDefinitionIndex");
      local v63 = weapon_id and csgo_weapons[weapon_id] or nil;
      -- deobfuscated and skadooshed by mr pompieru
      if not v63 then return end
      local camera_angles = client.camera_angles();
      if cmd.in_use == 1 then
        return
      end
      if cmd.in_attack == 1 and v63.type ~= "grenade" and not ui.get(tbl.hideshots[2]) then
        return
      end
      if shouldonenemies and are_enemies_alive() == false then
        return
      end
      if shouldonfreezetime and is_freezetime() then
        return
      end
      if shouldonwarmup and is_warmup() then
        return
      end
      if v63.type == "grenade" then
        m_fThrowTime = entity.get_prop(entity.get_player_weapon(local_player), "m_fThrowTime");
        if 0 < m_fThrowTime and m_fThrowTime < globals.curtime() + 1 / globals.tickinterval() then
          cmd.no_choke = 1;
          return
        end
      end
      local v64 = fn14() + fn16();
      if fn19() then
        local v65 = fn17();
        v64 = v64 + v65 + fn18(v64, v65);
        tbl3.prev_body = v65;
        v2.allow_send_packet = false;
        v2.no_choke = 0;
      else
        v2.no_choke = 1;
        v2.allow_send_packet = true;
        tbl3.r_counter = tbl3.r_counter + 1;
      end
      fn20(v2);
      local origin_x, origin_y, origin_z = entity.get_prop(entity.get_local_player(), "m_vecOrigin");
      lz = origin_z;
      -- deobfuscated and skadooshed by mr pompieru
      ly = origin_y;
      lx = origin_x;
      if not v16 then
        cmd.pitch = ui.get(tbl9.real.pitch);
        cmd.yaw = math.normalize_yaw(v64);
        cmd.roll = ui.get(tbl9.body.rolllimit);
      elseif shouldfastladder and (0 < cmd.forwardmove and camera_angles < 45) then
        cmd.pitch = 89;
        cmd.in_moveright = 1;
        cmd.in_moveleft = 0;
        cmd.in_forward = 0;
        cmd.in_back = 1;
        if cmd.sidemove == 0 then
          cmd.yaw = cmd.yaw + 90;
        end
        if cmd.sidemove < 0 then
          cmd.yaw = cmd.yaw + 150;
        end
        if 0 < cmd.sidemove then
          cmd.yaw = cmd.yaw + 30;
        end
      end
    end);
  end
  local tbl10 = {lp = entity.get_local_player(), ground_ticks = 0};
  function tbl10.is_on_ground()
    lp = entity.get_local_player();
    if not lp then
      return
    end
    local f_flags = entity.get_prop(lp, "m_fFlags");
    if not f_flags then return false end
    if bit.band(f_flags, 1) == 0 then
      tbl10.ground_ticks = 0;
    elseif tbl10.ground_ticks <= 20 then
      tbl10.ground_ticks = tbl10.ground_ticks + 1;
    end
    return tbl10.ground_ticks >= 20
  end
  -- deobfuscated and skadooshed by mr pompieru
  function get_team()
    if not entity.get_local_player() then
      return
    end
    if entity.get_prop(entity.get_local_player(), "m_iTeamNum") == 2 then
      teamp = "t";
    elseif entity.get_prop(entity.get_local_player(), "m_iTeamNum") == 3 then
      teamp = "ct";
    end
    return teamp
  end
  local function fn21()
    local threat = client.current_threat();
    if not threat then
      return false
    end
    if fn2(threat) == "CKnife" or not fn(threat) or not fn5() then
      return false
    end
    local hx, hy, hz = entity.hitbox_position(entity.get_local_player(), 8);
    mecords_z = hz;
    mecords_y = hy;
    mecords_x = hx;
    local hx2, hy2, hz2 = entity.hitbox_position(threat, 8);
    enemycords_z = hz2;
    enemycords_y = hy2;
    enemycords_x = hx2;
    return mecords_z - enemycords_z > 50
  end
  local function fn22()
    local threat = client.current_threat();
    lp = entity.get_local_player();
    if not threat or not lp then
      return false
    end
    if fn2(threat) == "CKnife" and fn(threat) and fn3(lp, threat) < 500 then
      return true
    end
    return false
    -- deobfuscated and skadooshed by mr pompieru
  end
  local tbl11 = {condition = "", get_condition_type = function()
    lp = entity.get_local_player();
    if not lp or not entity.is_alive(lp) then
      return
    end
    if fn21() and v3 then
      return "safehead"
    end
    local v63 = csgo_weapons[entity.get_prop(entity.get_player_weapon(lp), "m_iItemDefinitionIndex")];
    if not v63 then
      return
    end
    if v63 == nil then
      return
    end
    if not entity.is_alive(lp) then
      return
    end
    local duck_amount = entity.get_prop(lp, "m_flDuckAmount");
    local vx, vy, vz = entity.get_prop(lp, "m_vecVelocity");
    if vx == nil or vy == nil then return nil end
    local length = vector(vx, vy, vz or 0):length();
    if (not ui.get(tbl.doubletap[1]) or not ui.get(tbl.doubletap[2])) and (not ui.get(tbl.hideshots[1]) or not ui.get(tbl.hideshots[2])) then
      return "fakelag"
    end
    if not (tbl10:is_on_ground() or duck_amount ~= 0) then
      return "jumping"
    end
    if 0 < duck_amount and not tbl10:is_on_ground() then
      return "aircrouching"
    end
    if 0 < duck_amount and length < 3 and (tbl10:is_on_ground() and not ui.get(tbl2.antiaim.fd)) then
      return "crouching"
    end
    if 0 < duck_amount and 3 < length and (tbl10:is_on_ground() and not ui.get(tbl2.antiaim.fd)) then
      return "crouchrunning"
    end
    if ui.get(tbl2.antiaim.fd) and tbl10:is_on_ground() then
    -- deobfuscated and skadooshed by mr pompieru
      return "fakeducking"
    end
    if 2 < length and not ui.get(tbl2.antiaim.slow_motion[2]) then
      return "running"
    end
    if not ui.get(tbl2.antiaim.slow_motion[2]) then
      return "standing"
    end
    return "slowmotion"
  end};
  local v17 = "dangerous";
  local v18 = "debug";
  local v19 = "09.22.2023";
  fn9(tbl2);
  UI_Label_Empty = ui.new_label("AA", "Anti-aimbot angles", " ");
  UI_Label_Header = ui.new_label("AA", "Anti-aimbot angles", "                 dangerous \7c17f82ffa\7b77f8bffn\7ae7f94fft\7a57f9effi-\0079b7fa7ffa\007927fb1ffi\007897fbaffm");
  UI_Label_Body = ui.new_label("AA", "Anti-aimbot angles", string.format("                       build: %s", v18));
  UI_Label_Body2 = ui.new_label("AA", "Anti-aimbot angles", string.format("                 updated: \7c17f82ff%s", v19));
  ui.new_label("AA", "Anti-aimbot angles", "                 BOOFED BY POMPIERU");
  UI_Label_Empty1 = ui.new_label("AA", "Anti-aimbot angles", " ");
  UI_Label_Empty2 = ui.new_label("AA", "Anti-aimbot angles", " ");
  uistate = 6;
  UI_Button_Back = ui.new_button("AA", "Anti-aimbot angles", "Back", function()
    ui.set_visible(UI_Button_Visuals, true);
    ui.set_visible(UI_Button_AA, true);
    ui.set_visible(UI_Button_Configs, true);
    ui.set_visible(UI_Button_Keybinds, true);
    ui.set_visible(UI_Button_Helpers, true);
    ui.set_visible(UI_Button_DefaultConfig, true);
    ui.set_visible(UI_Button_Back, false);
    uistate = 6;
  end);
  ui.set_visible(UI_Button_Back, false);
  UI_Button_AA = ui.new_button("AA", "Anti-aimbot angles", "Anti-Aim", function()
    ui.set_visible(UI_Button_Visuals, false);
    ui.set_visible(UI_Button_AA, false);
    ui.set_visible(UI_Button_Configs, false);
    ui.set_visible(UI_Button_Keybinds, false);
    ui.set_visible(UI_Button_Helpers, false);
    -- deobfuscated and skadooshed by mr pompieru
    ui.set_visible(UI_Button_DefaultConfig, false);
    ui.set_visible(UI_Button_Back, true);
    uistate = 1;
  end);
  UI_Button_Helpers = ui.new_button("AA", "Anti-aimbot angles", "Helpers", function()
    ui.set_visible(UI_Button_Visuals, false);
    ui.set_visible(UI_Button_AA, false);
    ui.set_visible(UI_Button_Configs, false);
    ui.set_visible(UI_Button_Keybinds, false);
    ui.set_visible(UI_Button_Helpers, false);
    ui.set_visible(UI_Button_DefaultConfig, false);
    ui.set_visible(UI_Button_Back, true);
    uistate = 2;
  end);
  UI_Button_Visuals = ui.new_button("AA", "Anti-aimbot angles", "Visuals", function()
    ui.set_visible(UI_Button_Visuals, false);
    ui.set_visible(UI_Button_AA, false);
    ui.set_visible(UI_Button_Configs, false);
    ui.set_visible(UI_Button_Keybinds, false);
    ui.set_visible(UI_Button_Helpers, false);
    ui.set_visible(UI_Button_DefaultConfig, false);
    ui.set_visible(UI_Button_Back, true);
    uistate = 3;
  end);
  UI_Label_Empty3 = ui.new_label("AA", "Anti-aimbot angles", " ");
  UI_Button_DefaultConfig = ui.new_button("AA", "Anti-aimbot angles", "Default config", function()
    uistate = 6;
  end);
  UI_Button_Keybinds = ui.new_button("AA", "Anti-aimbot angles", "Keybinds", function()
    ui.set_visible(UI_Button_Visuals, false);
    ui.set_visible(UI_Button_AA, false);
    ui.set_visible(UI_Button_Configs, false);
    ui.set_visible(UI_Button_Keybinds, false);
    ui.set_visible(UI_Button_Helpers, false);
    ui.set_visible(UI_Button_DefaultConfig, false);
    ui.set_visible(UI_Button_Back, true);
    uistate = 5;
  end);
  UI_Button_Configs = ui.new_button("AA", "Anti-aimbot angles", "Configs", function()
  -- deobfuscated and skadooshed by mr pompieru
    ui.set_visible(UI_Button_Visuals, false);
    ui.set_visible(UI_Button_AA, false);
    ui.set_visible(UI_Button_Configs, false);
    ui.set_visible(UI_Button_Keybinds, false);
    ui.set_visible(UI_Button_Helpers, false);
    ui.set_visible(UI_Button_DefaultConfig, false);
    ui.set_visible(UI_Button_Back, true);
    uistate = 4;
  end);
  function contains(arg1, arg2)
    local v63, v64, v65 = pairs(arg1);
    local v66 = generic_for_iterator2();
    v66(v63, v64, v65);
    local v67
    repeat
      local v68, v69
      v68, v69, v67 = v66();
      if not v68 then
        return false
      end
    until v67 == arg2
    return true
  end
  local tbl12 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
  tbl12[1] = "crouching";
  tbl12[2] = "crouchrunning";
  tbl12[3] = "standing";
  tbl12[4] = "slowmotion";
  tbl12[5] = "running";
  tbl12[6] = "jumping";
  tbl12[7] = "aircrouching";
  tbl12[8] = "safehead";
  tbl12[9] = "fakelag";
  tbl12[10] = "fakeducking";
  local tbl13 = {nil, nil};
  tbl13[1] = "on_negative_time";
  tbl13[2] = "roll";
  local tbl14 = {antibackstab = ui.new_checkbox("AA", "Anti-aimbot angles", "anti-backstab"), fastladder = ui.new_checkbox("AA", "Anti-aimbot angles", "fast ladder"), disable_on_warmup = ui.new_checkbox("AA", "Anti-aimbot angles", "anti-aim disable on warmup"), disable_on_no_enemies = ui.new_checkbox("AA", "Anti-aimbot angles", "anti-aim disable if no enemies"), disable_on_freezetime = ui.new_checkbox("AA", "Anti-aimbot angles", "anti-aim disable on freezetime")};
  local new_combobox5 = ui.new_combobox;
  -- deobfuscated and skadooshed by mr pompieru
  local tbl15 = {nil, nil, nil};
  tbl15[1] = "off";
  tbl15[2] = "dangerous";
  tbl15[3] = "minimalism";
  local tbl16 = {indicators = new_combobox5("AA", "Anti-aimbot angles", "Crosshair indicators", tbl15)};
  do
    local new_combobox6 = ui.new_combobox;
    local tbl17 = {nil, nil, nil, nil};
    tbl17[1] = "off";
    tbl17[2] = "left";
    tbl17[3] = "right";
    tbl17[4] = "alpha";
    tbl16.onscope = new_combobox6("AA", "Anti-aimbot angles", "On scope animation", tbl17);
  end
  do
    local new_combobox7 = ui.new_combobox;
    local tbl18 = {nil, nil, nil, nil, nil};
    tbl18[1] = "Off";
    tbl18[2] = "Manual";
    tbl18[3] = "Old";
    tbl18[4] = "TS4";
    tbl18[5] = "Always";
    tbl16.arrows = new_combobox7("AA", "Anti-aimbot angles", "Arrows", tbl18);
  end
  tbl16.watermark = ui.new_checkbox("AA", "Anti-aimbot angles", "Watermark");
  tbl16.panel = ui.new_checkbox("AA", "Anti-aimbot angles", "Debug panel");
  tbl16.clantag = ui.new_checkbox("AA", "Anti-aimbot angles", "Clantag");
  do
    local new_combobox8 = ui.new_combobox;
    local tbl19 = {nil, nil, nil, nil, nil, nil, nil};
    tbl19[1] = "Off";
    tbl19[2] = "Russian";
    tbl19[3] = "English";
    tbl19[4] = "Ukrainean";
    tbl19[5] = "Polska";
    tbl19[6] = "Deutsch";
    tbl19[7] = "1";
    tbl16.trashtalk = new_combobox8("AA", "Anti-aimbot angles", "Trashtalk", tbl19);
  end
  -- deobfuscated and skadooshed by mr pompieru
  do
    local new_combobox9 = ui.new_combobox;
    local tbl20 = {nil, nil, nil, nil};
    tbl20[1] = "Off";
    tbl20[2] = "Console";
    tbl20[3] = "Screen";
    tbl20[4] = "Both";
    tbl16.eventlogs = new_combobox9("AA", "Anti-aimbot angles", "Event logs", tbl20);
  end
  tbl16.accentlabel = ui.new_label("AA", "Anti-aimbot angles", "Accent color");
  tbl16.accent = ui.new_color_picker("AA", "Anti-aimbot angles", "Accent color");
  local tbl21 = {edgeyaw = ui.new_hotkey("AA", "Anti-aimbot angles", "> Edge yaw", false), freestand = ui.new_hotkey("AA", "Anti-aimbot angles", "> Freestand", false), manual_left = ui.new_hotkey("AA", "Anti-aimbot angles", "> Manual left", false), manual_right = ui.new_hotkey("AA", "Anti-aimbot angles", "> Manual right", false), no_defensive = ui.new_hotkey("AA", "Anti-aimbot angles", "> Force disable negative time aa", false), manual_reset = ui.new_hotkey("AA", "Anti-aimbot angles", "> Manual reset", false)};
  local v20 = "dangerous_configs";
  local stored = database.read("dangerous_configs") or {configs = {}};
  if type(stored) ~= "table" then stored = {configs = {}} end
  if type(stored.configs) ~= "table" then stored.configs = {} end
  local tbl22 = {};
  local tbl23 = {};
  function ui.multiReference(arg1, arg2, arg3)
    local v63, v64, v65 = ui.reference(arg1, arg2, arg3);
    local tbl97 = {nil, nil, nil};
    tbl97[1] = v63;
    tbl97[2] = v64;
    tbl97[3] = v65;
    return tbl97
  end
  local tbl24 = {};
  local tbl25 = {};
  function tbl25.update_list(arg1)
    tbl22 = {};
    local v63, v64, v65 = pairs(stored.configs);
    local v66 = generic_for_iterator2();
    v66(v63, v64, v65);
    while true do
      local v67, v68, v69 = v66();
      if not v67 then
        break
      end
      table.insert(tbl22, v69.name);
      -- deobfuscated and skadooshed by mr pompieru
    end
    if arg1 then
      ui.update(tbl25.listbox, tbl22);
    end
    return tbl22
  end
  tbl25.listbox = ui.new_listbox("AA", "Anti-aimbot angles", "Anti-aim config list", tbl25.update_list(false));
  tbl25.textbox = ui.new_textbox("AA", "Anti-aimbot angles", "Anti-aim config name");
  ui.set_callback(tbl25.listbox, function()
    local listbox = ui.get(tbl25.listbox);
    if listbox == nil then
      return
    end
    local v63 = tbl22[listbox + 1];
    if not v63 then return end
    local v64, v65, v66 = pairs(tbl23);
    local v67 = generic_for_iterator2();
    v67(v64, v65, v66);
    while true do
      local v68, v69, v70 = v67();
      if not v68 then
        break
      end
      ui.set_visible(v70.ref, false);
    end
    local v71 = tbl23[v63];
    if v71 == nil then
      tbl23[v63] = {ref = ui.new_hotkey("AA", "Fake lag", string.format("Load the config: \7c17f82ff%s", v63)), state = false, deleted = false};
    else
      ui.set_visible(v71.ref, true);
    end
    ui.set(tbl25.textbox, v63);
  end);
  local tbl26 = {Load = ui.new_button("AA", "Anti-aimbot angles", "Load", function()
    local listbox = ui.get(tbl25.listbox);
    if listbox == nil then
      client.error_log("Select a config from listbox before loading");
      return
    end
    -- deobfuscated and skadooshed by mr pompieru
    local v63 = stored.configs[tbl22[listbox + 1]];
    if type(v63) ~= "table" then
      client.error_log("Attempt to load a corrupted or non-existent config");
      return
    end
    local v64, v65, v66 = pairs(v63.values);
    local v67 = generic_for_iterator2();
    v67(v64, v65, v66);
    while true do
      local v68, v69, v70 = v67();
      if not v68 then
        tbl25.update_list(true);
        return
      end
      local v71 = tbl24[v69];
      if type(v71) == "table" then
        if not pcall(ui.set, v71[1], v70[1]) then
          client.error_log("Attempt to load an outdated config");
          return
        end
        if not pcall(ui.set, v71[2], v70[2]) then
          break
        end
      elseif not pcall(ui.set, v71, v70) then
        client.error_log("Attempt to load an outdated config");
        return
      end
    end
    client.error_log("Attempt to load an outdated config");
  end), Save = ui.new_button("AA", "Anti-aimbot angles", "Save", function()
    local textbox = ui.get(tbl25.textbox);
    if textbox == "" then
      client.error_log("Fill in the config name textbox before saving");
      return
    end
    local tbl97 = {name = textbox, values = {}};
    local v63, v64, v65 = pairs(tbl24);
    local v66 = generic_for_iterator2();
    v66(v63, v64, v65);
    -- deobfuscated and skadooshed by mr pompieru
    while true do
      local v67, v68, v69 = v66();
      if not v67 then
        break
      end
      if type(v69) == "table" then
        local values = tbl97.values;
        local tbl98 = {nil};
        tbl98[1] = ui.get(v69[1]);
        __setlist(tbl98, 2, ui.get(v69[2]));
        values[v68] = tbl98;
      else
        tbl97.values[v68] = ui.get(v69);
      end
    end
    stored.configs[textbox] = tbl97;
    database.write(v20, stored);
    tbl25.update_list(true);
  end), Delete = ui.new_button("AA", "Anti-aimbot angles", "Delete", function()
    local listbox = ui.get(tbl25.listbox);
    if listbox == nil then
      client.error_log("Select a config from listbox before deleting");
      return
    end
    local v63 = tbl22[listbox + 1];
    if v63 == "nil" then
      client.error_log("Attempt to delete non-existent config");
      return
    end
    if tbl23[v63] then tbl23[v63].deleted = true end;
    stored.configs[v63] = nil;
    database.write(v20, stored);
    tbl25.update_list(true);
  end), Import = ui.new_button("AA", "Anti-aimbot angles", "Import from clipboard", function()
    local ok, result = pcall(json.parse, clipboard.get());
    if not ok then
      client.error_log("Attempt to load an invalid config");
      return
    end
    -- deobfuscated and skadooshed by mr pompieru
    if type(result) ~= "table" then client.error_log("Invalid config format"); return end
    local v63, v64, v65 = pairs(result);
    local v66 = generic_for_iterator2();
    v66(v63, v64, v65);
    while true do
      local v67, v68, v69 = v66();
      if not v67 then
        return
      end
      local v70 = tbl24[v68];
      if type(v70) == "table" then
        if not pcall(ui.set, v70[1], v69[1]) then
          client.error_log("Attempt to load an outdated config");
          return
        end
        if not pcall(ui.set, v70[2], v69[2]) then
          break
        end
      elseif not pcall(ui.set, v70, v69) then
        client.error_log("Attempt to load an outdated config");
        return
      end
    end
    client.error_log("Attempt to load an outdated config");
  end), Export = ui.new_button("AA", "Anti-aimbot angles", "Export to clipboard", function()
    local tbl97 = {};
    local v63, v64, v65 = pairs(tbl24);
    local v66 = generic_for_iterator2();
    v66(v63, v64, v65);
    while true do
      local v67, v68, v69 = v66();
      if not v67 then
        break
      end
      if type(v69) == "table" then
        local tbl98 = {nil};
        tbl98[1] = ui.get(v69[1]);
        __setlist(tbl98, 2, ui.get(v69[2]));
        tbl97[v68] = tbl98;
        -- deobfuscated and skadooshed by mr pompieru
      else
        tbl97[v68] = ui.get(v69);
      end
    end
    clipboard.set(json.stringify(tbl97));
  end)};
  client.set_event_callback("paint_ui", function()
    if tbl2.antiaim.fd then ui.set_visible(tbl2.antiaim.fd, true) end;
    local v63, v64, v65 = pairs(tbl23);
    local v66 = generic_for_iterator2();
    v66(v63, v64, v65);
    while true do
      ::L45::
      local v67, v68, v69 = v66();
      if not v67 then
        break
      end
      if ui.get(v69.ref) and not v69.state and not v69.deleted then
        local v70 = stored.configs[v68];
        if type(v70) ~= "table" then
          client.error_log("Attempt to load a corrupted or non-existent config");
          return
        end
        local v71, v72, v73 = pairs(v70.values);
        local v74 = generic_for_iterator2();
        v74(v71, v72, v73);
        while true do
          local v75, v76, v77 = v74();
          if not v75 then
            ui.set(v69.ref, "On hotkey");
            goto L45
          end
          local v78 = tbl24[v76];
          if type(v78) == "table" then
            if not pcall(ui.set, v78[1], v77[1]) then
              client.error_log("Attempt to load an outdated config");
              return
            end
            if not pcall(ui.set, v78[2], v77[2]) then
            -- deobfuscated and skadooshed by mr pompieru
              break
            end
          elseif not pcall(ui.set, v78, v77) then
            client.error_log("Attempt to load an outdated config");
            return
          end
        end
        client.error_log("Attempt to load an outdated config");
        return
      elseif not ui.get(v69.ref) and v69.state then
        v69.state = false;
      end
    end
  end);
  local tbl27 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
  local tbl28 = {nil, nil, nil, nil, nil, nil};
  tbl28[1] = -2000;
  tbl28[2] = 2000;
  tbl28[3] = 0;
  tbl28[4] = true;
  tbl28[5] = nil;
  tbl28[6] = 1;
  local tbl29 = {nil};
  do
    local tbl30 = {nil, nil};
    tbl30[1] = "Local view";
    tbl30[2] = "At targets";
    tbl29[1] = tbl30;
  end
  local tbl31 = {nil};
  do
    local tbl32 = {nil, nil, nil};
    tbl32[1] = "180";
    tbl32[2] = "Spin";
    tbl32[3] = "Static";
    tbl31[1] = tbl32;
  end
  local tbl33 = {nil, nil, nil, nil, nil, nil};
  tbl33[1] = -180;
  -- deobfuscated and skadooshed by mr pompieru
  tbl33[2] = 180;
  tbl33[3] = 0;
  tbl33[4] = true;
  tbl33[5] = nil;
  tbl33[6] = 1;
  local tbl34 = {nil, nil, nil, nil, nil, nil};
  tbl34[1] = -180;
  tbl34[2] = 180;
  tbl34[3] = 0;
  tbl34[4] = true;
  tbl34[5] = nil;
  tbl34[6] = 1;
  local tbl35 = {nil, nil, nil, nil, nil, nil};
  tbl35[1] = -180;
  tbl35[2] = 180;
  tbl35[3] = 0;
  tbl35[4] = true;
  tbl35[5] = nil;
  tbl35[6] = 1;
  local tbl36 = {nil};
  do
    local tbl37 = {nil, nil, nil, nil, nil, nil};
    tbl37[1] = "Center";
    tbl37[2] = "Offset";
    tbl37[3] = "Random";
    tbl37[4] = "Delayed 2 Way";
    tbl37[5] = "3 Way";
    tbl37[6] = "5 Way";
    tbl36[1] = tbl37;
  end
  local tbl38 = {nil, nil, nil, nil, nil, nil};
  tbl38[1] = -180;
  tbl38[2] = 180;
  tbl38[3] = 0;
  tbl38[4] = true;
  tbl38[5] = nil;
  tbl38[6] = 1;
  local tbl39 = {nil, nil, nil, nil, nil, nil};
  tbl39[1] = -180;
  -- deobfuscated and skadooshed by mr pompieru
  tbl39[2] = 180;
  tbl39[3] = 0;
  tbl39[4] = true;
  tbl39[5] = nil;
  tbl39[6] = 1;
  local tbl40 = {nil, nil, nil, nil, nil, nil};
  tbl40[1] = -180;
  tbl40[2] = 180;
  tbl40[3] = 0;
  tbl40[4] = true;
  tbl40[5] = nil;
  tbl40[6] = 1;
  local tbl41 = {nil, nil, nil, nil, nil, nil};
  tbl41[1] = 1;
  tbl41[2] = 10;
  tbl41[3] = 1;
  tbl41[4] = true;
  tbl41[5] = nil;
  tbl41[6] = 1;
  local tbl42 = {nil, nil, nil, nil, nil, nil};
  tbl42[1] = -180;
  tbl42[2] = 180;
  tbl42[3] = 0;
  tbl42[4] = true;
  tbl42[5] = nil;
  tbl42[6] = 1;
  local tbl43 = {nil, nil, nil, nil, nil, nil};
  tbl43[1] = -180;
  tbl43[2] = 180;
  tbl43[3] = 0;
  tbl43[4] = true;
  tbl43[5] = nil;
  tbl43[6] = 1;
  local tbl44 = {nil, nil, nil, nil, nil, nil};
  tbl44[1] = -180;
  tbl44[2] = 180;
  tbl44[3] = 0;
  tbl44[4] = true;
  tbl44[5] = nil;
  -- deobfuscated and skadooshed by mr pompieru
  tbl44[6] = 1;
  local tbl45 = {nil};
  do
    local tbl46 = {nil, nil, nil, nil, nil};
    tbl46[1] = "Static";
    tbl46[2] = "Jitter";
    tbl46[3] = "Opposite";
    tbl46[4] = "Sway";
    tbl46[5] = "Off";
    tbl45[1] = tbl46;
  end
  local tbl47 = {nil, nil, nil, nil, nil, nil};
  tbl47[1] = -180;
  tbl47[2] = 180;
  tbl47[3] = 0;
  tbl47[4] = true;
  tbl47[5] = nil;
  tbl47[6] = 1;
  local tbl48 = {nil, nil, nil, nil, nil, nil};
  tbl48[1] = 0;
  tbl48[2] = 60;
  tbl48[3] = 0;
  tbl48[4] = true;
  tbl48[5] = nil;
  tbl48[6] = 1;
  local tbl49 = {nil, nil, nil, nil, nil, nil};
  tbl49[1] = 0;
  tbl49[2] = 60;
  tbl49[3] = 0;
  tbl49[4] = true;
  tbl49[5] = nil;
  tbl49[6] = 1;
  local tbl50 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, key = "on_negative_time"};
  local tbl51 = {nil};
  do
    local tbl52 = {nil, nil, nil, nil};
    tbl52[1] = "off";
    tbl52[2] = "on peek";
    tbl52[3] = "always";
    -- deobfuscated and skadooshed by mr pompieru
    tbl52[4] = "advanced on peek";
    tbl51[1] = tbl52;
  end
  local tbl53 = {nil};
  do
    local tbl54 = {nil, nil, nil, nil, nil};
    tbl54[1] = "1 Way";
    tbl54[2] = "5 Way";
    tbl54[3] = "Random";
    tbl54[4] = "5 Way random";
    tbl54[5] = "Sway";
    tbl53[1] = tbl54;
  end
  local tbl55 = {nil, nil, nil, nil, nil, nil};
  tbl55[1] = -2000;
  tbl55[2] = 2000;
  tbl55[3] = 0;
  tbl55[4] = true;
  tbl55[5] = nil;
  tbl55[6] = 1;
  local tbl56 = {nil, nil, nil, nil, nil, nil};
  tbl56[1] = -2000;
  tbl56[2] = 2000;
  tbl56[3] = 0;
  tbl56[4] = true;
  tbl56[5] = nil;
  tbl56[6] = 1;
  local tbl57 = {nil, nil, nil, nil, nil, nil};
  tbl57[1] = -2000;
  tbl57[2] = 2000;
  tbl57[3] = 0;
  tbl57[4] = true;
  tbl57[5] = nil;
  tbl57[6] = 1;
  local tbl58 = {nil, nil, nil, nil, nil, nil};
  tbl58[1] = -2000;
  tbl58[2] = 2000;
  tbl58[3] = 0;
  tbl58[4] = true;
  -- deobfuscated and skadooshed by mr pompieru
  tbl58[5] = nil;
  tbl58[6] = 1;
  local tbl59 = {nil, nil, nil, nil, nil, nil};
  tbl59[1] = -2000;
  tbl59[2] = 2000;
  tbl59[3] = 0;
  tbl59[4] = true;
  tbl59[5] = nil;
  tbl59[6] = 1;
  local tbl60 = {nil, nil, nil, nil, nil, nil};
  tbl60[1] = -2000;
  tbl60[2] = 2000;
  tbl60[3] = 0;
  tbl60[4] = true;
  tbl60[5] = nil;
  tbl60[6] = 1;
  local tbl61 = {nil};
  do
    local tbl62 = {nil, nil};
    tbl62[1] = "Local view";
    tbl62[2] = "At targets";
    tbl61[1] = tbl62;
  end
  local tbl63 = {nil};
  do
    local tbl64 = {nil, nil, nil};
    tbl64[1] = "180";
    tbl64[2] = "Spin";
    tbl64[3] = "Static";
    tbl63[1] = tbl64;
  end
  local tbl65 = {nil, nil, nil, nil, nil, nil};
  tbl65[1] = -180;
  tbl65[2] = 180;
  tbl65[3] = 0;
  tbl65[4] = true;
  tbl65[5] = nil;
  tbl65[6] = 1;
  local tbl66 = {nil, nil, nil, nil, nil, nil};
  -- deobfuscated and skadooshed by mr pompieru
  tbl66[1] = -180;
  tbl66[2] = 180;
  tbl66[3] = 0;
  tbl66[4] = true;
  tbl66[5] = nil;
  tbl66[6] = 1;
  local tbl67 = {nil, nil, nil, nil, nil, nil};
  tbl67[1] = -180;
  tbl67[2] = 180;
  tbl67[3] = 0;
  tbl67[4] = true;
  tbl67[5] = nil;
  tbl67[6] = 1;
  local tbl68 = {nil};
  do
    local tbl69 = {nil, nil, nil, nil, nil, nil};
    tbl69[1] = "Center";
    tbl69[2] = "Offset";
    tbl69[3] = "Random";
    tbl69[4] = "Delayed 2 Way";
    tbl69[5] = "3 Way";
    tbl69[6] = "5 Way";
    tbl68[1] = tbl69;
  end
  local tbl70 = {nil, nil, nil, nil, nil, nil};
  tbl70[1] = -180;
  tbl70[2] = 180;
  tbl70[3] = 0;
  tbl70[4] = true;
  tbl70[5] = nil;
  tbl70[6] = 1;
  local tbl71 = {nil, nil, nil, nil, nil, nil};
  tbl71[1] = -180;
  tbl71[2] = 180;
  tbl71[3] = 0;
  tbl71[4] = true;
  tbl71[5] = nil;
  tbl71[6] = 1;
  local tbl72 = {nil, nil, nil, nil, nil, nil};
  -- deobfuscated and skadooshed by mr pompieru
  tbl72[1] = -180;
  tbl72[2] = 180;
  tbl72[3] = 0;
  tbl72[4] = true;
  tbl72[5] = nil;
  tbl72[6] = 1;
  local tbl73 = {nil, nil, nil, nil, nil, nil};
  tbl73[1] = 1;
  tbl73[2] = 10;
  tbl73[3] = 1;
  tbl73[4] = true;
  tbl73[5] = nil;
  tbl73[6] = 1;
  do
    local tbl74 = {nil, nil, nil, nil, nil, nil};
    tbl74[1] = -180;
    tbl74[2] = 180;
    tbl74[3] = 0;
    tbl74[4] = true;
    tbl74[5] = nil;
    tbl74[6] = 1;
    local tbl75 = {nil, nil, nil, nil, nil, nil};
    tbl75[1] = -180;
    tbl75[2] = 180;
    tbl75[3] = 0;
    tbl75[4] = true;
    tbl75[5] = nil;
    tbl75[6] = 1;
    local tbl76 = {nil, nil, nil, nil, nil, nil};
    tbl76[1] = -180;
    tbl76[2] = 180;
    tbl76[3] = 0;
    tbl76[4] = true;
    tbl76[5] = nil;
    tbl76[6] = 1;
    local tbl77 = {nil};
    local tbl78 = {nil, nil, nil, nil, nil};
    tbl78[1] = "Static";
    tbl78[2] = "Jitter";
    -- deobfuscated and skadooshed by mr pompieru
    tbl78[3] = "Opposite";
    tbl78[4] = "Sway";
    tbl78[5] = "Off";
    tbl77[1] = tbl78;
    local tbl79 = {nil, nil, nil, nil, nil, nil};
    tbl79[1] = -180;
    tbl79[2] = 180;
    tbl79[3] = 0;
    tbl79[4] = true;
    tbl79[5] = nil;
    tbl79[6] = 1;
    local tbl80 = {nil, nil, nil, nil, nil, nil};
    tbl80[1] = 0;
    tbl80[2] = 60;
    tbl80[3] = 0;
    tbl80[4] = true;
    tbl80[5] = nil;
    tbl80[6] = 1;
    local tbl81 = {nil, nil, nil, nil, nil, nil};
    tbl81[1] = 0;
    tbl81[2] = 60;
    tbl81[3] = 0;
    tbl81[4] = true;
    tbl81[5] = nil;
    tbl81[6] = 1;
    tbl50[1] = {key = "emptylabel", element = "new_label", name = " ", args = {}};
    tbl50[2] = {key = "defensive", element = "new_combobox", name = "mode", args = tbl51};
    tbl50[3] = {key = "pitchmode", element = "new_combobox", name = "pitch mode", args = tbl53};
    tbl50[4] = {key = "pitch", element = "new_slider", name = "pitch", args = tbl55};
    tbl50[5] = {key = "pitch1", element = "new_slider", name = "pitch1", args = tbl56};
    tbl50[6] = {key = "pitch2", element = "new_slider", name = "pitch2", args = tbl57};
    tbl50[7] = {key = "pitch3", element = "new_slider", name = "pitch3", args = tbl58};
    tbl50[8] = {key = "pitch4", element = "new_slider", name = "pitch4", args = tbl59};
    tbl50[9] = {key = "pitch5", element = "new_slider", name = "pitch5", args = tbl60};
    tbl50[10] = {key = "yawbase", element = "new_combobox", name = "yaw base", args = tbl61};
    tbl50[11] = {key = "yaw", element = "new_combobox", name = "yaw", args = tbl63};
    tbl50[12] = {key = "yawoffset", element = "new_slider", name = "\n", args = tbl65};
    tbl50[13] = {key = "yawoffset_l", element = "new_slider", name = "l yaw offset", args = tbl66};
    tbl50[14] = {key = "yawoffset_r", element = "new_slider", name = "r yaw offset", args = tbl67};
    -- deobfuscated and skadooshed by mr pompieru
    tbl50[15] = {key = "jitter", element = "new_combobox", name = "jitter", args = tbl68};
    tbl50[16] = {key = "jitteroffset", element = "new_slider", name = "\n", args = tbl70};
    tbl50[17] = {key = "jitteroffset1", element = "new_slider", name = "1st Way", args = tbl71};
    tbl50[18] = {key = "jitteroffset2", element = "new_slider", name = "2nd Way", args = tbl72};
    tbl50[19] = {key = "speed", element = "new_slider", name = "Speed", args = tbl73};
    tbl50[20] = {key = "jitteroffset3", element = "new_slider", name = "3rd Way", args = tbl74};
    tbl50[21] = {key = "jitteroffset4", element = "new_slider", name = "4th Way", args = tbl75};
    tbl50[22] = {key = "jitteroffset5", element = "new_slider", name = "5th Way", args = tbl76};
    tbl50[23] = {key = "bodyyaw", element = "new_combobox", name = "body yaw", args = tbl77};
    tbl50[24] = {key = "bodyyawoffset", element = "new_slider", name = "\n", args = tbl79};
    tbl50[25] = {key = "fake_l", element = "new_slider", name = "l fake yaw", args = tbl80};
    tbl50[26] = {key = "fake_r", element = "new_slider", name = "r fake yaw", args = tbl81};
  end
  do
    local tbl82 = {nil, key = "roll"};
    local tbl83 = {nil, nil, nil, nil, nil, nil};
    tbl83[1] = -50;
    tbl83[2] = 50;
    tbl83[3] = 0;
    tbl83[4] = true;
    tbl83[5] = nil;
    tbl83[6] = 1;
    tbl82[1] = {key = "fake", element = "new_slider", name = "\7B6B665FFroll", args = tbl83};
    tbl27[1] = {key = "pitch", element = "new_slider", name = "pitch", args = tbl28};
    tbl27[2] = {key = "yawbase", element = "new_combobox", name = "yaw base", args = tbl29};
    tbl27[3] = {key = "yaw", element = "new_combobox", name = "yaw", args = tbl31};
    tbl27[4] = {key = "yawoffset", element = "new_slider", name = "\n", args = tbl33};
    tbl27[5] = {key = "yawoffset_l", element = "new_slider", name = "l yaw offset", args = tbl34};
    tbl27[6] = {key = "yawoffset_r", element = "new_slider", name = "r yaw offset", args = tbl35};
    tbl27[7] = {key = "jitter", element = "new_combobox", name = "jitter", args = tbl36};
    tbl27[8] = {key = "jitteroffset", element = "new_slider", name = "\n", args = tbl38};
    tbl27[9] = {key = "jitteroffset1", element = "new_slider", name = "1st Way", args = tbl39};
    tbl27[10] = {key = "jitteroffset2", element = "new_slider", name = "2nd Way", args = tbl40};
    tbl27[11] = {key = "speed", element = "new_slider", name = "Speed", args = tbl41};
    tbl27[12] = {key = "jitteroffset3", element = "new_slider", name = "3rd Way", args = tbl42};
    tbl27[13] = {key = "jitteroffset4", element = "new_slider", name = "4th Way", args = tbl43};
    tbl27[14] = {key = "jitteroffset5", element = "new_slider", name = "5th Way", args = tbl44};
    tbl27[15] = {key = "bodyyaw", element = "new_combobox", name = "body yaw", args = tbl45};
    tbl27[16] = {key = "bodyyawoffset", element = "new_slider", name = "\n", args = tbl47};
    -- deobfuscated and skadooshed by mr pompieru
    tbl27[17] = {key = "fake_l", element = "new_slider", name = "l fake yaw", args = tbl48};
    tbl27[18] = {key = "fake_r", element = "new_slider", name = "r fake yaw", args = tbl49};
    tbl27[19] = {key = "bodyfs", element = "new_checkbox", name = "always peek fake (for static aas & roll)", args = {}};
    tbl27[20] = {key = "safehead", element = "new_checkbox", name = "safehead on height advantage", args = {}};
    tbl27[21] = tbl50;
    tbl27[22] = tbl82;
  end
  do
    local tbl84 = {t = {}, ct = {}};
    local new_combobox10 = ui.new_combobox;
    local tbl85 = {nil, nil, nil};
    tbl85[1] = "static";
    tbl85[2] = "unresolveable";
    tbl85[3] = "configure";
    local v21 = new_combobox10("AA", "Anti-aimbot angles", "preset", tbl85);
    local new_combobox11 = ui.new_combobox;
    local tbl86 = {nil, nil};
    tbl86[1] = "t";
    tbl86[2] = "ct";
    local v22 = new_combobox11("AA", "Anti-aimbot angles", "team", tbl86);
    local combobox = ui.new_combobox("AA", "Anti-aimbot angles", "condition", tbl12);
    local multiselect = ui.new_multiselect("AA", "Anti-aimbot angles", "show exploits", tbl13);
    ui.new_label("AA", "Anti-aimbot angles", " ");
    local function fn23(arg1, arg2)
      local v63, v64, v65 = ipairs(tbl12);
      local v66 = generic_for_iterator2();
      v66(v63, v64, v65);
      while true do
        local v67, v68, v69 = v66();
        if not v67 then
          break
        end
        local v70, v71, v72 = ipairs(tbl27);
        local v73 = generic_for_iterator2();
        v73(v70, v71, v72);
        while true do
          local v74, v75, v76 = v73();
          if not v74 then
            break
            -- deobfuscated and skadooshed by mr pompieru
          end
          local key3 = v76.key;
          if v76.element == nil then
            local v77 = ui.get(multiselect);
            local v78 = contains(type(v77) == "table" and v77 or {}, key3);
            local v79, v80, v81 = ipairs(v76);
            local v82 = generic_for_iterator2();
            v82(v79, v80, v81);
            while true do
              local v83, v84, v85 = v82();
              if not v83 then
                break
              end
              if type(v85) == "table" then
                local key4 = v85.key;
                ui.set_visible(tbl84.t[v69][key3][key4], arg1 == v69 and arg2 == "t" and v78);
                ui.set_visible(tbl84.ct[v69][key3][key4], arg1 == v69 and arg2 == "ct" and v78);
              end
            end
          else
            ui.set_visible(tbl84.t[v69][key3], arg1 == v69 and arg2 == "t");
            ui.set_visible(tbl84.ct[v69][key3], arg1 == v69 and arg2 == "ct");
          end
        end
      end
    end
    ui.set_callback(v22, function()
      fn23(ui.get(combobox), ui.get(v22));
    end);
    ui.set_callback(combobox, function()
      fn23(ui.get(combobox), ui.get(v22));
    end);
    ui.set_callback(multiselect, function()
      fn23(ui.get(combobox), ui.get(v22));
    end);
    local v23, v24, v25 = ipairs(tbl12);
    local v26 = generic_for_iterator2();
    v26(v23, v24, v25);
    while true do
    -- deobfuscated and skadooshed by mr pompieru
      local v27, v28, v29 = v26();
      if not v27 then
        break
      end
      tbl84.t[v29] = {};
      tbl84.ct[v29] = {};
      local v30, v31, v32 = ipairs(tbl27);
      local v33 = generic_for_iterator2();
      v33(v30, v31, v32);
      while true do
        local v34, v35, v36 = v33();
        if not v34 then
          break
        end
        local key = v36.key;
        if v36.element == nil then
          tbl84.t[v29][key] = {};
          tbl84.ct[v29][key] = {};
          local v37, v38, v39 = ipairs(v36);
          local v40 = generic_for_iterator2();
          v40(v37, v38, v39);
          while true do
            local v41, v42, v43 = v40();
            if not v41 then
              break
            end
            if type(v43) == "table" then
              local key2 = v43.key;
              tbl84.t[v29][key][key2] = ui[v43.element]("AA", "Anti-aimbot angles", ("%s\n@t#%s#%s#%s"):format(v43.name, v29, key2, key), table.unpack(v43.args));
              tbl84.ct[v29][key][key2] = ui[v43.element]("AA", "Anti-aimbot angles", ("%s\n@ct#%s#%s#%s"):format(v43.name, v29, key2, key), table.unpack(v43.args));
            end
          end
        else
          tbl84.t[v29][key] = ui[v36.element]("AA", "Anti-aimbot angles", ("%s\n@t#%s#%s"):format(v36.name, v29, key), table.unpack(v36.args));
          tbl84.ct[v29][key] = ui[v36.element]("AA", "Anti-aimbot angles", ("%s\n@ct#%s#%s"):format(v36.name, v29, key), table.unpack(v36.args));
        end
      end
    end
    fn23(tbl12[1], "t");
    -- deobfuscated and skadooshed by mr pompieru
    freestandside = 1;
    function flattenTable(arg1, arg2, arg3)
      local v63, v64, v65 = pairs(arg1);
      local v66 = generic_for_iterator2();
      v66(v63, v64, v65);
      while true do
        local v67, v68, v69 = v66();
        if not v67 then
          break
        end
        local v70 = arg3 and (arg3 .. ".") .. v68 or v68;
        if type(v69) == "table" then
          flattenTable(v69, arg2, v70);
        else
          arg2[v70] = v69;
        end
      end
    end
    flattenTable(tbl84, tbl24);
    local v44, v45, v46 = pairs(tbl14);
    local v47 = generic_for_iterator2();
    v47(v44, v45, v46);
    while true do
      local v48, v49, v50 = v47();
      if not v48 then
        break
      end
      tbl24[v49] = v50;
    end
    local v51, v52, v53 = pairs(tbl16);
    local v54 = generic_for_iterator2();
    v54(v51, v52, v53);
    while true do
      local v55, v56, v57 = v54();
      if not v55 then
        break
      end
      tbl24[v56] = v57;
    end
    -- deobfuscated and skadooshed by mr pompieru
    tbl24.preset = ui.reference("AA", "Anti-aimbot angles", "preset");
    client.set_event_callback("setup_command", function(cmd)
      local function fn30(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23, arg24, arg25, arg26, arg27, arg28, arg29, arg30, arg31, arg32, arg33, arg34, arg35, arg36, arg37, arg38, arg39, arg40, arg41, arg42, arg43, arg44, arg45, arg46)
        if not entity.get_local_player() or not entity.is_alive(entity.get_local_player()) then
          return
        end
        if not fn8() or cmd.in_attack == 1 then
          dtcharged = 0;
        else
          dtcharged = 1;
        end
        if arg19 then
          freestandside = calculate_body_fs();
        else
          freestandside = 1;
        end
        if arg21 == "off" then
          ui.set(tbl9.real.pitch, arg1);
          ui.set(tbl9.real.base, arg2);
          ui.set(tbl9.real.yaw, arg3);
          if arg3 == "180" or arg3 == "Static" then
            ui.set(tbl9.real.offset_l, arg5);
            ui.set(tbl9.real.offset_r, arg6);
          elseif arg3 == "Spin" then
            ui.set(tbl9.real.offset_l, arg4);
            ui.set(tbl9.real.offset_r, arg4);
          end
          ui.set(tbl9.real.jitter.yaw, arg7);
          if arg7 == "Delayed 2 Way" then
            ui.set(tbl9.real.jitter.offset_l, arg9);
            ui.set(tbl9.real.jitter.offset_r, arg10);
            ui.set(tbl9.real.jitter.speed, arg11);
          elseif arg7 == "Center" or arg7 == "3 Way" or arg7 == "Random" or arg7 == "Offset" then
            ui.set(tbl9.real.jitter.offset_l, arg8);
            ui.set(tbl9.real.jitter.offset_r, arg8);
          elseif arg7 == "5 Way" then
            ui.set(tbl9.real.jitter.firstway, arg9);
            ui.set(tbl9.real.jitter.secondway, arg10);
            ui.set(tbl9.real.jitter.thirdway, arg12);
            -- deobfuscated and skadooshed by mr pompieru
            ui.set(tbl9.real.jitter.fourthway, arg13);
            ui.set(tbl9.real.jitter.fifthway, arg14);
          end
          ui.set(tbl9.body.yaw, arg15);
          ui.set(tbl9.body.offset, arg16 * freestandside);
          fakesetup = desyncside() > 0 and ui.set(tbl9.body.limit, arg18) or ui.set(tbl9.body.limit, arg17);
          ui.set(tbl9.body.rolllimit, arg46 * freestandside);
        else
          if arg21 == "always" then
            cmd.force_defensive = 1;
          elseif arg21 == "on peek" then
            cmd.force_defensive = 0;
          elseif fn5() then
            cmd.force_defensive = 1;
          else
            cmd.force_defensive = 0;
          end
          if dtcharged == 1 and not should_negative then
            if arg22 == "1 Way" then
              ui.set(tbl9.real.pitch, arg23);
            elseif arg22 == "5 Way" then
              tickcountpitch = globals.tickcount() % 5;
              if tickcountpitch == 0 then
                ui.set(tbl9.real.pitch, arg24);
              elseif tickcountpitch == 1 then
                ui.set(tbl9.real.pitch, arg25);
              elseif tickcountpitch == 2 then
                ui.set(tbl9.real.pitch, arg26);
              elseif tickcountpitch == 3 then
                ui.set(tbl9.real.pitch, arg27);
              elseif tickcountpitch == 4 then
                ui.set(tbl9.real.pitch, arg28);
              end
            elseif arg22 == "5 Way random" then
              tickcountpitch2 = math.random(0, 4);
              if tickcountpitch2 == 0 then
                ui.set(tbl9.real.pitch, arg24);
              elseif tickcountpitch2 == 1 then
                ui.set(tbl9.real.pitch, arg25);
                -- deobfuscated and skadooshed by mr pompieru
              elseif tickcountpitch2 == 2 then
                ui.set(tbl9.real.pitch, arg26);
              elseif tickcountpitch2 == 3 then
                ui.set(tbl9.real.pitch, arg27);
              elseif tickcountpitch2 == 4 then
                ui.set(tbl9.real.pitch, arg28);
              end
            elseif arg22 == "Random" then
              ui.set(tbl9.real.pitch, arg23 * math.random());
            elseif arg22 == "Sway" then
              ui.set(tbl9.real.pitch, arg23 * customsway());
            end
            ui.set(tbl9.real.base, arg29);
            ui.set(tbl9.real.yaw, arg30);
            if arg30 == "180" or arg30 == "Static" then
              ui.set(tbl9.real.offset_l, arg32);
              ui.set(tbl9.real.offset_r, arg33);
            elseif arg30 == "Spin" then
              ui.set(tbl9.real.offset_l, arg31);
              ui.set(tbl9.real.offset_r, arg31);
            end
            ui.set(tbl9.real.jitter.yaw, arg34);
            if arg34 == "Delayed 2 Way" then
              ui.set(tbl9.real.jitter.offset_l, arg36);
              ui.set(tbl9.real.jitter.offset_r, arg37);
              ui.set(tbl9.real.jitter.speed, arg38);
            elseif arg34 == "Center" or arg34 == "3 Way" or arg34 == "Random" or arg34 == "Offset" then
              ui.set(tbl9.real.jitter.offset_l, arg35);
              ui.set(tbl9.real.jitter.offset_r, arg35);
            elseif arg34 == "5 Way" then
              ui.set(tbl9.real.jitter.firstway, arg36);
              ui.set(tbl9.real.jitter.secondway, arg37);
              ui.set(tbl9.real.jitter.thirdway, arg39);
              ui.set(tbl9.real.jitter.fourthway, arg40);
              ui.set(tbl9.real.jitter.fifthway, arg41);
            end
            ui.set(tbl9.body.yaw, arg42);
            ui.set(tbl9.body.offset, arg43 * freestandside);
            fakesetup = desyncside() > 0 and ui.set(tbl9.body.limit, arg45) or ui.set(tbl9.body.limit, arg44);
            -- deobfuscated and skadooshed by mr pompieru
          else
            ui.set(tbl9.real.pitch, arg1);
            ui.set(tbl9.real.base, arg2);
            ui.set(tbl9.real.yaw, arg3);
            if arg3 == "180" or arg3 == "Static" then
              ui.set(tbl9.real.offset_l, arg5);
              ui.set(tbl9.real.offset_r, arg6);
            elseif arg3 == "Spin" then
              ui.set(tbl9.real.offset_l, arg4);
              ui.set(tbl9.real.offset_r, arg4);
            end
            ui.set(tbl9.real.jitter.yaw, arg7);
            if arg7 == "Delayed 2 Way" then
              ui.set(tbl9.real.jitter.offset_l, arg9);
              ui.set(tbl9.real.jitter.offset_r, arg10);
              ui.set(tbl9.real.jitter.speed, arg11);
            elseif arg7 == "Center" or arg7 == "3 Way" or arg7 == "Random" or arg7 == "Offset" then
              ui.set(tbl9.real.jitter.offset_l, arg8);
              ui.set(tbl9.real.jitter.offset_r, arg8);
            elseif arg7 == "5 Way" then
              ui.set(tbl9.real.jitter.firstway, arg9);
              ui.set(tbl9.real.jitter.secondway, arg10);
              ui.set(tbl9.real.jitter.thirdway, arg12);
              ui.set(tbl9.real.jitter.fourthway, arg13);
              ui.set(tbl9.real.jitter.fifthway, arg14);
            end
            ui.set(tbl9.body.yaw, arg15);
            ui.set(tbl9.body.offset, arg16 * freestandside);
            fakesetup = desyncside() > 0 and ui.set(tbl9.body.limit, arg18) or ui.set(tbl9.body.limit, arg17);
            ui.set(tbl9.body.rolllimit, arg46 * freestandside);
          end
        end
      end
      if not tbl11:get_condition_type() then
        return
      end
      get_team();
      local condition_type = tbl11:get_condition_type();
      currentcondition = tbl84[get_team()][tbl11:get_condition_type()];
      -- deobfuscated and skadooshed by mr pompieru
      client.camera_angles();
      if ui.get(v21) == "configure" then
        if condition_type ~= "safehead" then
          if ui.get(currentcondition.safehead) then
            v3 = true;
          else
            v3 = false;
          end
        end
        if ui.get(v21) == "configure" and v4 == 0 and not fn22() or not v5 then
          fn30(ui.get(currentcondition.pitch), ui.get(currentcondition.yawbase), ui.get(currentcondition.yaw), ui.get(currentcondition.yawoffset), ui.get(currentcondition.yawoffset_l), ui.get(currentcondition.yawoffset_r), ui.get(currentcondition.jitter), ui.get(currentcondition.jitteroffset), ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), ui.get(currentcondition.on_negative_time.defensive), ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        end
        if v4 == 2 then
          fn30(89, "Local view", "180", 0, 90, 90, "Offset", 0, ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        elseif v4 == 1 then
          fn30(89, "Local view", "180", 0, -90, -90, "Offset", 0, ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        end
        if fn22() and v5 then
          fn30(ui.get(currentcondition.pitch), "At targets", "180", 180, 180, 180, ui.get(currentcondition.jitter), ui.get(currentcondition.jitteroffset), ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        end
      elseif ui.get(v21) == "unresolveable" then
        switcher = 6 * customsway();
        if 0 < switcher and switcher < 1 then
          pitchik = -60;
        elseif 1 < switcher and switcher < 2 then
          pitchik = -60;
        elseif 2 < switcher and switcher < 3 then
          pitchik = 1080;
        elseif 3 < switcher and switcher < 4 then
          pitchik = -1080;
        elseif 4 < switcher and switcher < 5 then
          pitchik = -49;
        elseif 5 < switcher and switcher < 6 then
          pitchik = -49;
        end
        if v4 == 0 and not fn22() or not v5 then
          if tbl11:get_condition_type() == "fakelag" then
            fn30(90, "At targets", "180", 0, -14, 14, "Random", 0, -25, 25, 5, 0, 0, 0, "Opposite", 60, 60, 60, false, false, "off", "1 Way", 49, 0, 0, 0, 0, 0, "At targets", "180", 0, -180, 180, "Delayed 2 Way", 0, -107 + 17 * customsway(), 107 - 17 * customsway(), 10, 0, 0, 0, "Off", 60, 0, 0, 0);
          elseif tbl11:get_condition_type() == "standing" then
          -- deobfuscated and skadooshed by mr pompieru
            fn30(90, "At targets", "180", 0, 15, 15, "3 Way", -60, -25, 25, 5, 0, 0, 0, "Opposite", 18, 60, 60, false, false, "off", "1 Way", -90, 0, 0, 0, 0, 0, "At targets", "180", 0, 10, 15, "Center", 60, -107 + 17 * customsway(), 107 - 17 * customsway(), 10, 0, 0, 0, "Opposite", 60, 0, 0, 0);
          elseif tbl11:get_condition_type() == "running" then
            fn30(90, "At targets", "180", 0, 20, 20, "Delayed 2 Way", -50, -30, 30, 5, 0, 0, 0, "Opposite", 0, 60, 60, false, false, "always", "1 Way", -49, 0, 0, 0, 0, 0, "At targets", "180", 120, 0, 0, "5 Way", 0, math.random(60, 72), math.random(120, 180), 10, math.random(-180, -120), math.random(-120, -60), math.random(-30, 0), "Off", 60, 0, 0, 0);
          elseif tbl11:get_condition_type() == "crouching" or tbl11:get_condition_type() == "crouchrunning" then
            fn30(90, "At targets", "180", 0, 30, 30, "Delayed 2 Way", -30, -25, 30, 5, 0, 0, 0, "Opposite", 0, 60, 60, false, false, "always", "1 Way", 1080, 0, 0, 0, 0, 0, "At targets", "180", 120, -180 + 30 * customsway(), 180 - 30 * customsway(), "Offset", 0, -107 + 17 * customsway(), 107 - 17 * customsway(), 10, 0, 0, 0, "Off", 60, 0, 0, 0);
          elseif tbl11:get_condition_type() == "jumping" then
            fn30(90, "At targets", "180", 0, 10, 15, "Delayed 2 Way", -27, -27, 27, 7, 0, 0, 0, "Opposite", 0, 60, 60, false, false, "always", "1 Way", -49, 0, 0, 0, 0, 0, "At targets", "Spin", 150, -180, 180, "5 Way", 0, math.random(60, 72), math.random(120, 180), 10, math.random(-180, -120), math.random(-120, -60), math.random(-30, 0), "Off", 60, 0, 0, 0);
          elseif tbl11:get_condition_type() == "aircrouching" then
            fn30(90, "At targets", "180", 0, 10, 15, "Center", -60, -26, 31, 5, 0, 0, 0, "Opposite", 0, 60, 60, false, false, "always", "1 Way", -49, 0, 0, 0, 0, 0, "At targets", "180", 125, 0, 0, "3 Way", 180, math.random(60, 72), math.random(120, 180), 10, math.random(-180, -120), math.random(-120, -60), math.random(-30, 0), "Off", 60, 0, 0, 0);
          else
            fn30(90, "At targets", "180", 0, 10, 15, "Delayed 2 Way", -24, -24, 41, 5, 0, 0, 0, "Opposite", 0, 60, 60, false, false, "always", "1 Way", pitchik, 0, 0, 0, 0, 0, "At targets", "180", 0, -180, 180, "Delayed 2 Way", 0, -107 + 17 * customsway(), 107 - 17 * customsway(), 10, 0, 0, 0, "Off", 60, 0, 0, 0);
          end
        end
        if v4 == 2 then
          fn30(89, "Local view", "180", 0, 90, 90, "Offset", 0, ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        elseif v4 == 1 then
          fn30(89, "Local view", "180", 0, -90, -90, "Offset", 0, ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        end
        if fn22() and v5 then
          fn30(90, "At targets", "180", 180, 180, 180, ui.get(currentcondition.jitter), ui.get(currentcondition.jitteroffset), ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        end
      elseif ui.get(v21) == "static" then
        if v4 == 0 and not fn22() or not v5 then
          fn30(90, "At targets", "180", 0, -10, 10, "Random", 7, -25, 25, 5, 0, 0, 0, "Opposite", 128, 60, 60, false, false, "off", "1 Way", 49, 0, 0, 0, 0, 0, "At targets", "180", 0, -180, 180, "Delayed 2 Way", 0, -107 + 17 * customsway(), 107 - 17 * customsway(), 10, 0, 0, 0, "Off", 60, 0, 0, 0);
        end
        if v4 == 2 then
          fn30(89, "Local view", "180", 0, 90, 90, "Offset", 0, ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        elseif v4 == 1 then
          fn30(89, "Local view", "180", 0, -90, -90, "Offset", 0, ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        end
        if fn22() and v5 then
          fn30(90, "At targets", "180", 180, 180, 180, ui.get(currentcondition.jitter), ui.get(currentcondition.jitteroffset), ui.get(currentcondition.jitteroffset1), ui.get(currentcondition.jitteroffset2), ui.get(currentcondition.speed), ui.get(currentcondition.jitteroffset3), ui.get(currentcondition.jitteroffset4), ui.get(currentcondition.jitteroffset5), ui.get(currentcondition.bodyyaw), ui.get(currentcondition.bodyyawoffset), ui.get(currentcondition.fake_l), ui.get(currentcondition.fake_r), ui.get(currentcondition.bodyfs), ui.get(currentcondition.safehead), "off", ui.get(currentcondition.on_negative_time.pitchmode), ui.get(currentcondition.on_negative_time.pitch), ui.get(currentcondition.on_negative_time.pitch1), ui.get(currentcondition.on_negative_time.pitch2), ui.get(currentcondition.on_negative_time.pitch3), ui.get(currentcondition.on_negative_time.pitch4), ui.get(currentcondition.on_negative_time.pitch5), ui.get(currentcondition.on_negative_time.yawbase), ui.get(currentcondition.on_negative_time.yaw), ui.get(currentcondition.on_negative_time.yawoffset), ui.get(currentcondition.on_negative_time.yawoffset_l), ui.get(currentcondition.on_negative_time.yawoffset_r), ui.get(currentcondition.on_negative_time.jitter), ui.get(currentcondition.on_negative_time.jitteroffset), ui.get(currentcondition.on_negative_time.jitteroffset1), ui.get(currentcondition.on_negative_time.jitteroffset2), ui.get(currentcondition.on_negative_time.speed), ui.get(currentcondition.on_negative_time.jitteroffset3), ui.get(currentcondition.on_negative_time.jitteroffset4), ui.get(currentcondition.on_negative_time.jitteroffset5), ui.get(currentcondition.on_negative_time.bodyyaw), ui.get(currentcondition.on_negative_time.bodyyawoffset), ui.get(currentcondition.on_negative_time.fake_l), ui.get(currentcondition.on_negative_time.fake_r), ui.get(currentcondition.roll.fake));
        end
      end
    end);
    should_negative = true;
    shouldoverrideaa = true;
    shouldonfreezetime = false;
    shouldonwarmup = false;
    -- deobfuscated and skadooshed by mr pompieru
    shouldonenemies = false;
    last_press_t = 0;
    local v58, v59 = ui.reference("AA", "Anti-aimbot angles", "Freestanding");
    freestandkey = v59;
    freestand = v58;
    fn9(tbl9);
    fn9(tbl2);
    client.set_event_callback("paint_ui", function()
      if ui.get(tbl14.disable_on_freezetime) then
        shouldonfreezetime = true;
      else
        shouldonfreezetime = false;
      end
      if ui.get(tbl14.disable_on_warmup) then
        shouldonwarmup = true;
      else
        shouldonwarmup = false;
      end
      if ui.get(tbl14.disable_on_no_enemies) then
        shouldonenemies = true;
      else
        shouldonenemies = false;
      end
      if ui.get(tbl14.antibackstab) then
        v5 = true;
      else
        v5 = false;
      end
      if ui.get(tbl14.fastladder) then
        shouldfastladder = true;
      else
        shouldfastladder = false;
      end
      ui.set(tbl21.manual_right, "On hotkey");
      ui.set(tbl21.manual_left, "On hotkey");
      ui.set(tbl21.manual_reset, "On hotkey");
      if ui.get(tbl21.manual_right) and last_press_t + 0.2 < globals.curtime() then
        v4 = v4 == 2 and 0 or 2;
        last_press_t = globals.curtime();
        -- deobfuscated and skadooshed by mr pompieru
      elseif ui.get(tbl21.manual_left) and last_press_t + 0.2 < globals.curtime() then
        v4 = v4 == 1 and 0 or 1;
        last_press_t = globals.curtime();
      elseif ui.get(tbl21.manual_reset) and last_press_t + 0.2 < globals.curtime() then
        v4 = 0;
        last_press_t = globals.curtime();
      elseif globals.curtime() < last_press_t then
        last_press_t = globals.curtime();
      end
      fn9(tbl2);
      if (not ui.get(tbl21.freestand) or v4 ~= 0) and (not ui.get(tbl21.edgeyaw) or v4 ~= 0) then
        shouldoverrideaa = true;
        ui.set(tbl2.antiaim.anti_aim[1], false);
      else
        ui.set(tbl2.antiaim.anti_aim[1], true);
        shouldoverrideaa = false;
      end
      if ui.get(tbl21.edgeyaw) then
        ui.set(tbl2.antiaim.edgeyaw, true);
      else
        ui.set(tbl2.antiaim.edgeyaw, false);
      end
      if ui.get(tbl21.freestand) then
        ui.set(freestand, true);
        ui.set(freestandkey, "Always on");
      else
        ui.set(freestand, false);
        ui.set(freestandkey, "On hotkey");
      end
      if ui.get(tbl21.no_defensive) then
        should_negative = true;
      else
        should_negative = false;
      end
      ui.set(tbl2.antiaim.pitch[1], "Minimal");
      ui.set(tbl2.antiaim.yaw_base, "At targets");
      ui.set(tbl2.antiaim.yaw[1], "180");
      ui.set(tbl2.antiaim.yaw[2], 0);
      ui.set(tbl2.antiaim.jitter[1], "Offset");
      -- deobfuscated and skadooshed by mr pompieru
      ui.set(tbl2.antiaim.jitter[2], 0);
      ui.set(tbl2.antiaim.body_yaw[1], "Opposite");
      ui.set(UI_Label_Body, string.format("                       build: \007897fbaff%s", animate_text(globals.curtime() * 2, v18, 193, 127, 130, 255, 137, 127, 186, 255)));
      ui.set(UI_Label_Body2, string.format("                 updated: \007897fbaff%s", animate_text(globals.curtime() * 2, v19, 193, 127, 130, 255, 137, 127, 186, 255)));
      if uistate == 1 then
        fn23(ui.get(combobox), ui.get(v22));
        local v63 = ui.get(v22);
        local v64 = ui.get(combobox);
        currentcondui = tbl84[v63][v64];
        ui.set_visible(v21, true);
        if ui.get(v21) == "configure" then
          ui.set_visible(v22, true);
          ui.set_visible(combobox, true);
          ui.set_visible(multiselect, true);
          if ui.get(currentcondui.yaw) == "180" or ui.get(currentcondui.yaw) == "Static" then
            ui.set_visible(currentcondui.yawoffset, false);
            ui.set_visible(currentcondui.yawoffset_l, true);
            ui.set_visible(currentcondui.yawoffset_r, true);
          else
            ui.set_visible(currentcondui.yawoffset, true);
            ui.set_visible(currentcondui.yawoffset_l, false);
            ui.set_visible(currentcondui.yawoffset_r, false);
          end
          if ui.get(currentcondui.jitter) == "Center" or ui.get(currentcondui.jitter) == "3 Way" or ui.get(currentcondui.jitter) == "Offset" or ui.get(currentcondui.jitter) == "Random" then
            ui.set_visible(currentcondui.jitteroffset, true);
            ui.set_visible(currentcondui.jitteroffset1, false);
            ui.set_visible(currentcondui.jitteroffset2, false);
            ui.set_visible(currentcondui.jitteroffset3, false);
            ui.set_visible(currentcondui.jitteroffset4, false);
            ui.set_visible(currentcondui.jitteroffset5, false);
          elseif ui.get(currentcondui.jitter) == "Delayed 2 Way" then
            ui.set_visible(currentcondui.jitteroffset, false);
            ui.set_visible(currentcondui.jitteroffset1, true);
            ui.set_visible(currentcondui.jitteroffset2, true);
            ui.set_visible(currentcondui.jitteroffset3, false);
            ui.set_visible(currentcondui.jitteroffset4, false);
            ui.set_visible(currentcondui.jitteroffset5, false);
          elseif ui.get(currentcondui.jitter) == "5 Way" then
            ui.set_visible(currentcondui.jitteroffset, false);
            -- deobfuscated and skadooshed by mr pompieru
            ui.set_visible(currentcondui.jitteroffset1, true);
            ui.set_visible(currentcondui.jitteroffset2, true);
            ui.set_visible(currentcondui.jitteroffset3, true);
            ui.set_visible(currentcondui.jitteroffset4, true);
            ui.set_visible(currentcondui.jitteroffset5, true);
          end
          if ui.get(currentcondui.jitter) == "Delayed 2 Way" then
            ui.set_visible(currentcondui.speed, true);
          else
            ui.set_visible(currentcondui.speed, false);
          end
          if ui.get(currentcondui.bodyyaw) == "Off" then
            ui.set_visible(currentcondui.bodyyawoffset, false);
            ui.set_visible(currentcondui.fake_l, false);
            ui.set_visible(currentcondui.fake_r, false);
          else
            ui.set_visible(currentcondui.bodyyawoffset, true);
            ui.set_visible(currentcondui.fake_l, true);
            ui.set_visible(currentcondui.fake_r, true);
          end
          if v64 == "safehead" then
            ui.set_visible(currentcondui.safehead, false);
            ui.set(currentcondui.safehead, false);
          end
          if not contains(ui.get(multiselect), "on_negative_time") or ui.get(currentcondui.on_negative_time.defensive) == "off" then
            fn9(currentcondui.on_negative_time);
            if contains(ui.get(multiselect), "on_negative_time") then
              ui.set_visible(currentcondui.on_negative_time.defensive, true);
            end
          else
            fn9(currentcondui);
            fn10(currentcondui.on_negative_time);
            if ui.get(currentcondui.on_negative_time.jitter) == "Delayed 2 Way" then
              ui.set_visible(currentcondui.on_negative_time.speed, true);
            else
              ui.set_visible(currentcondui.on_negative_time.speed, false);
            end
            if ui.get(currentcondui.on_negative_time.pitchmode) == "5 Way" or ui.get(currentcondui.on_negative_time.pitchmode) == "5 Way random" then
              ui.set_visible(currentcondui.on_negative_time.pitch, false);
              -- deobfuscated and skadooshed by mr pompieru
              ui.set_visible(currentcondui.on_negative_time.pitch1, true);
              ui.set_visible(currentcondui.on_negative_time.pitch2, true);
              ui.set_visible(currentcondui.on_negative_time.pitch3, true);
              ui.set_visible(currentcondui.on_negative_time.pitch4, true);
              ui.set_visible(currentcondui.on_negative_time.pitch5, true);
            else
              ui.set_visible(currentcondui.on_negative_time.pitch, true);
              ui.set_visible(currentcondui.on_negative_time.pitch1, false);
              ui.set_visible(currentcondui.on_negative_time.pitch2, false);
              ui.set_visible(currentcondui.on_negative_time.pitch3, false);
              ui.set_visible(currentcondui.on_negative_time.pitch4, false);
              ui.set_visible(currentcondui.on_negative_time.pitch5, false);
            end
            if ui.get(currentcondui.on_negative_time.bodyyaw) == "Off" then
              ui.set_visible(currentcondui.on_negative_time.bodyyawoffset, false);
              ui.set_visible(currentcondui.on_negative_time.fake_l, false);
              ui.set_visible(currentcondui.on_negative_time.fake_r, false);
            else
              ui.set_visible(currentcondui.on_negative_time.bodyyawoffset, true);
              ui.set_visible(currentcondui.on_negative_time.fake_l, true);
              ui.set_visible(currentcondui.on_negative_time.fake_r, true);
            end
            if ui.get(currentcondui.on_negative_time.yaw) == "180" or ui.get(currentcondui.on_negative_time.yaw) == "Static" then
              ui.set_visible(currentcondui.on_negative_time.yawoffset, false);
              ui.set_visible(currentcondui.on_negative_time.yawoffset_l, true);
              ui.set_visible(currentcondui.on_negative_time.yawoffset_r, true);
            else
              ui.set_visible(currentcondui.on_negative_time.yawoffset, true);
              ui.set_visible(currentcondui.on_negative_time.yawoffset_l, false);
              ui.set_visible(currentcondui.on_negative_time.yawoffset_r, false);
            end
            if ui.get(currentcondui.on_negative_time.jitter) == "Center" or ui.get(currentcondui.on_negative_time.jitter) == "3 Way" or ui.get(currentcondui.on_negative_time.jitter) == "Offset" or ui.get(currentcondui.on_negative_time.jitter) == "Random" then
              ui.set_visible(currentcondui.on_negative_time.jitteroffset, true);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset1, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset2, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset3, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset4, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset5, false);
            elseif ui.get(currentcondui.on_negative_time.jitter) == "Delayed 2 Way" then
            -- deobfuscated and skadooshed by mr pompieru
              ui.set_visible(currentcondui.on_negative_time.jitteroffset, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset1, true);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset2, true);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset3, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset4, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset5, false);
            elseif ui.get(currentcondui.on_negative_time.jitter) == "5 Way" then
              ui.set_visible(currentcondui.on_negative_time.jitteroffset, false);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset1, true);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset2, true);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset3, true);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset4, true);
              ui.set_visible(currentcondui.on_negative_time.jitteroffset5, true);
            end
          end
        else
          fn9(tbl84);
          ui.set_visible(v22, false);
          ui.set_visible(combobox, false);
          ui.set_visible(multiselect, false);
        end
      else
        ui.set_visible(v21, false);
        ui.set_visible(v22, false);
        ui.set_visible(combobox, false);
        ui.set_visible(multiselect, false);
        fn9(tbl84);
      end
      if uistate == 5 then
        fn10(tbl21);
      else
        fn9(tbl21);
      end
      if uistate == 3 then
        fn10(tbl16);
      else
        fn9(tbl16);
      end
      if uistate == 2 then
      -- deobfuscated and skadooshed by mr pompieru
        fn10(tbl14);
      else
        fn9(tbl14);
      end
      if uistate == 4 then
        ui.set_visible(tbl25.listbox, true);
        ui.set_visible(tbl25.textbox, true);
        fn10(tbl26);
      else
        ui.set_visible(tbl25.listbox, false);
        ui.set_visible(tbl25.textbox, false);
        fn9(tbl26);
        local v65, v66, v67 = pairs(tbl23);
        local v68 = generic_for_iterator2();
        v68(v65, v66, v67);
        while true do
          local v69, v70, v71 = v68();
          if not v69 then
            break
          end
          ui.set_visible(v71.ref, false);
        end
      end
    end);
    function flattenTableValues(arg1)
      local tbl97 = {};
      local function fn30(arg1_2)
        local v63, v64, v65 = pairs(arg1_2);
        local v66 = generic_for_iterator2();
        v66(v63, v64, v65);
        while true do
          local v67, v68, v69 = v66();
          if not v67 then
            break
          end
          if type(v69) == "table" then
            fn30(v69);
          else
            table.insert(tbl97, v69);
            -- deobfuscated and skadooshed by mr pompieru
          end
        end
      end
      fn30(arg1);
      return tbl97
    end
    UI_Export_Condition = ui.new_button("AA", "Fake lag", "Export current condition", function()
      local tbl97 = {};
      local v63 = ui.get(v22);
      local v64 = ui.get(combobox);
      currentcondui = tbl84[v63][v64];
      local v65, v66, v67 = ipairs(flattenTableValues(currentcondui));
      local v68 = generic_for_iterator2();
      v68(v65, v66, v67);
      while true do
        local v69, v70, v71 = v68();
        if not v69 then
          break
        end
        table.insert(tbl97, ui.get(v71));
      end
      clipboard.set(base64.encode(base64.encode(json.stringify(tbl97), "base64"), "base64"));
    end);
    UI_Import_Condition = ui.new_button("AA", "Fake lag", "Import to current condition", function()
      local ok, data = pcall(function() return json.parse(base64.decode(base64.decode(clipboard.get(), "base64"), "base64")) end);
      if not ok or type(data) ~= "table" then client.error_log("Invalid condition config"); return end
      local v63 = ui.get(v22);
      local v64 = ui.get(combobox);
      currentcondui = tbl84[v63] and tbl84[v63][v64];
      if type(currentcondui) ~= "table" then return end
      local v65 = numeric_for_iterator(1, #data, 1);
      while true do
        local v66, v67 = v65();
        if not v66 then
          break
        end
        local ref = flattenTableValues(currentcondui)[v67];
        if ref then pcall(ui.set, ref, data[v67]) end;
      end
      -- deobfuscated and skadooshed by mr pompieru
    end);
    UI_send_to_ct = ui.new_button("AA", "Fake lag", "Send settings to CT", function()
      local tbl97 = {};
      local v63, v64, v65 = ipairs(flattenTableValues(tbl84.t));
      local v66 = generic_for_iterator2();
      v66(v63, v64, v65);
      while true do
        local v67, v68, v69 = v66();
        if not v67 then
          break
        end
        table.insert(tbl97, ui.get(v69));
      end
      local v70 = numeric_for_iterator(1, #tbl97, 1);
      while true do
        local v71, v72 = v70();
        if not v71 then
          break
        end
        ui.set(flattenTableValues(tbl84.ct)[v72], tbl97[v72]);
      end
    end);
    UI_send_to_t = ui.new_button("AA", "Fake lag", "Send settings to T", function()
      local tbl97 = {};
      local v63, v64, v65 = ipairs(flattenTableValues(tbl84.ct));
      local v66 = generic_for_iterator2();
      v66(v63, v64, v65);
      while true do
        local v67, v68, v69 = v66();
        if not v67 then
          break
        end
        table.insert(tbl97, ui.get(v69));
      end
      local v70 = numeric_for_iterator(1, #tbl97, 1);
      while true do
        local v71, v72 = v70();
        if not v71 then
          break
          -- deobfuscated and skadooshed by mr pompieru
        end
        ui.set(flattenTableValues(tbl84.t)[v72], tbl97[v72]);
      end
    end);
    client.set_event_callback("paint_ui", function()
      fn10(multiReference);
      if uistate == 1 and ui.get(v21) == "configure" then
        condition = ui.get(combobox);
        if condition == "fakelag" or condition == "fakeducking" then
          ui.set_visible(multiselect, false);
          ui.set(currentcondui.on_negative_time.defensive, "off");
          fn9(currentcondui.on_negative_time);
        else
          ui.set_visible(multiselect, true);
        end
        if ui.get(v22) == "t" then
          ui.set_visible(UI_send_to_ct, true);
          ui.set_visible(UI_send_to_t, false);
        else
          ui.set_visible(UI_send_to_ct, false);
          ui.set_visible(UI_send_to_t, true);
        end
        ui.set_visible(UI_Export_Condition, true);
        ui.set_visible(UI_Import_Condition, true);
      else
        ui.set_visible(UI_send_to_ct, false);
        ui.set_visible(UI_send_to_t, false);
        ui.set_visible(UI_Export_Condition, false);
        ui.set_visible(UI_Import_Condition, false);
      end
    end);
  end
  function sway()
    if v8 == true then
      v9 = v9 + 1;
      if 255 < v9 then
        v8 = false;
      end
    else
    -- deobfuscated and skadooshed by mr pompieru
      v9 = v9 - 1;
      if v9 == 0 then
        v8 = true;
      end
    end
    return v9
  end
  angle = 0;
  function lerp(arg1, arg2, arg3)
    if not arg2 or not arg1 or not arg3 then
      return
    end
    return arg1 + (arg2 - arg1) * arg3
  end
  do
    local tbl87 = {desyncsize = 0, newsway = 0, dtalpha = 75, hsalpha = 75, fsalpha = 75, dmgalpha = 75, lcbar = 0, addiction = 0, baralpha = 1, scopedalpha = 1, scopedalign = 0, arrow_left = 0, arrow_right = 0, forarrows = 0, inactive_fraction = 0, active_fraction = 0, fraction = 0, hide_fraction = 0, scoped_fraction = 0};
    function ctx_clamp(arg1, arg2, arg3)
      assert(arg1 and arg2 and arg3, "not very useful error message here");
      if arg3 < arg2 then
        arg3 = arg2;
        arg2 = arg3;
      end
      return math.max(arg2, math.min(arg3, arg1))
    end
    function easeInOut(arg1)
      return arg1 > 0.5 and 4 * (arg1 - 1) ^ 3 + 1 or 4 * arg1 ^ 3
    end
    function rec(arg1, arg2, arg3, arg4, arg5, arg6)
      local v63 = math.min(arg1 / 2, arg2 / 2, arg5);
      local v64, v65, v66, v67 = unpack(arg6);
      renderer.rectangle(arg1, arg2 + v63, arg3, arg4 - v63 * 2, v64, v65, v66, v67);
      renderer.rectangle(arg1 + v63, arg2, arg3 - v63 * 2, v63, v64, v65, v66, v67);
      renderer.rectangle(arg1 + v63, arg2 + arg4 - v63, arg3 - v63 * 2, v63, v64, v65, v66, v67);
      renderer.circle(arg1 + v63, arg2 + v63, v64, v65, v66, v67, v63, 180, 0.25);
      renderer.circle(arg1 - v63 + arg3, arg2 + v63, v64, v65, v66, v67, v63, 90, 0.25);
      renderer.circle(arg1 - v63 + arg3, arg2 - v63 + arg4, v64, v65, v66, v67, v63, 0, 0.25);
      renderer.circle(arg1 + v63, arg2 - v63 + arg4, v64, v65, v66, v67, v63, -90, 0.25);
    end
    function rec_outline(arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    -- deobfuscated and skadooshed by mr pompieru
      local v63 = math.min(arg3 / 2, arg4 / 2, arg5);
      local v64, v65, v66, v67 = unpack(arg7);
      if v63 == 1 then
        renderer.rectangle(arg1, arg2, arg3, arg6, v64, v65, v66, v67);
        renderer.rectangle(arg1, arg2 + arg4 - arg6, arg3, arg6, v64, v65, v66, v67);
      else
        renderer.rectangle(arg1 + v63, arg2, arg3 - v63 * 2, arg6, v64, v65, v66, v67);
        renderer.rectangle(arg1 + v63, arg2 + arg4 - arg6, arg3 - v63 * 2, arg6, v64, v65, v66, v67);
        renderer.rectangle(arg1, arg2 + v63, arg6, arg4 - v63 * 2, v64, v65, v66, v67);
        renderer.rectangle(arg1 + arg3 - arg6, arg2 + v63, arg6, arg4 - v63 * 2, v64, v65, v66, v67);
        renderer.circle_outline(arg1 + v63, arg2 + v63, v64, v65, v66, v67, v63, 180, 0.25, arg6);
        renderer.circle_outline(arg1 + v63, arg2 + arg4 - v63, v64, v65, v66, v67, v63, 90, 0.25, arg6);
        renderer.circle_outline(arg1 + arg3 - v63, arg2 + v63, v64, v65, v66, v67, v63, -90, 0.25, arg6);
        renderer.circle_outline(arg1 + arg3 - v63, arg2 + arg4 - v63, v64, v65, v66, v67, v63, 0, 0.25, arg6);
      end
    end
    function glow_module(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
      local v63 = 1;
      local v64 = 1;
      local v65, v66, v67, v68 = unpack(arg8);
      if arg9 then
        rec(arg2, arg3, arg4, arg5 + 1, arg7, arg9);
      end
      local v69 = numeric_for_iterator(0, arg6, 1);
      while true do
        local v70, v71 = v69();
        if not v70 then
          break
        end
        if 5 < v68 * (v71 / arg6) ^ 1 then
          local tbl97 = {nil, nil, nil, nil};
          tbl97[1] = v65;
          tbl97[2] = v66;
          tbl97[3] = v67;
          tbl97[4] = v68 * (v71 / arg6) ^ 2;
          rec_outline(arg2 + (v71 - arg6 - v64) * v63, arg3 + (v71 - arg6 - v64) * v63, arg4 - (v71 - arg6 - v64) * v63 * 2, arg5 + 1 - (v71 - arg6 - v64) * v63 * 2, arg7 + v63 * (arg6 - v71 + v64), v63, tbl97);
        end
      end
    end
    -- deobfuscated and skadooshed by mr pompieru
    client.set_event_callback("paint", function()
      if ui.get(tbl16.watermark) then
        watermark();
      end
      local r, g, b, a = ui.get(tbl16.accent);
      cvet4 = a;
      cvet3 = b;
      cvet2 = g;
      cvet1 = r;
      local screen_w, screen_h = client.screen_size();
      local tbl97 = {client.screen_size()};
      local is_scoped = entity.get_prop(entity.get_local_player(), "m_bIsScoped");
      local local_player = entity.get_local_player();
      if not local_player or not entity.is_alive(local_player) then
        return
      end
      if ui.get(tbl16.panel) then
        targetname = entity.get_player_name(client.current_threat());
        if not tbl11:get_condition_type() then
          return
        end
        renderer.text(tbl97[1] - 120, tbl97[2] / 2 + 15, 255, 255, 255, 255, "", nil, animate_text(globals.curtime(), string.lower(string.format("> target: %s", targetname)), 255, 255, 255, 255, cvet1, cvet2, cvet3, 255));
        renderer.text(tbl97[1] - 120, tbl97[2] / 2 + 30, 255, 255, 255, 255, "", nil, animate_text(globals.curtime(), string.lower(string.format("> state: %s", tbl11:get_condition_type())), 255, 255, 255, 255, cvet1, cvet2, cvet3, 255));
        renderer.text(tbl97[1] - 120, tbl97[2] / 2 + 45, 255, 255, 255, 255, "", nil, animate_text(globals.curtime(), string.lower(string.format("> abs yaw: %s", math.floor(antiaim_funcs.get_abs_yaw()))), 255, 255, 255, 255, cvet1, cvet2, cvet3, 255));
        renderer.text(tbl97[1] - 120, tbl97[2] / 2 + 60, 255, 255, 255, 255, "", nil, animate_text(globals.curtime(), string.lower(string.format("> inverter: %s", desyncside() > 0)), 255, 255, 255, 255, cvet1, cvet2, cvet3, 255));
      end
      if ui.get(tbl16.arrows) ~= "Off" then
        if is_scoped == 0 then
          tbl87.forarrows = lerp(tbl87.forarrows, 1, globals.frametime() * 9);
        else
          tbl87.forarrows = lerp(tbl87.forarrows, 0, globals.frametime() * 9);
        end
        if ui.get(tbl16.arrows) == "Manual" then
          if v4 == 2 then
            tbl87.arrow_right = lerp(tbl87.arrow_right, 255, globals.frametime() * 6);
          else
            tbl87.arrow_right = lerp(tbl87.arrow_right, 0, globals.frametime() * 6);
          end
          if v4 == 1 then
          -- deobfuscated and skadooshed by mr pompieru
            tbl87.arrow_left = lerp(tbl87.arrow_left, 255, globals.frametime() * 6);
          else
            tbl87.arrow_left = lerp(tbl87.arrow_left, 0, globals.frametime() * 6);
          end
          renderer.text(tbl97[1] / 2 - 85, tbl97[2] / 2, cvet1, cvet2, cvet3, tbl87.arrow_left, "+cb", nil, "\226\174\152");
          renderer.text(tbl97[1] / 2 + 85, tbl97[2] / 2, cvet1, cvet2, cvet3, tbl87.arrow_right, "+cb", nil, "\226\174\154");
        elseif ui.get(tbl16.arrows) == "TS4" then
          x = tbl97[1];
          y = tbl97[2];
          local v63 = entity.get_prop(entity.get_local_player(), "m_flPoseParameter", 11) * 120 - 60;
          renderer.triangle(x / 2 + 55, y / 2 + 2, x / 2 + 42, y / 2 - 7, x / 2 + 42, y / 2 + 11, v4 == 2 and cvet1 or 25, v4 == 2 and cvet2 or 25, v4 == 2 and cvet3 or 25, v4 == 2 and 255 * tbl87.forarrows or 160 * tbl87.forarrows);
          renderer.triangle(x / 2 - 55, y / 2 + 2, x / 2 - 42, y / 2 - 7, x / 2 - 42, y / 2 + 11, v4 == 1 and cvet1 or 25, v4 == 1 and cvet2 or 25, v4 == 1 and cvet3 or 25, v4 == 1 and 255 * tbl87.forarrows or 160 * tbl87.forarrows);
          renderer.rectangle(x / 2 + 38, y / 2 - 7, 2, 18, v63 < -10 and cvet1 or 25, v63 < -10 and cvet2 or 25, v63 < -10 and cvet3 or 25, v63 < -10 and 255 * tbl87.forarrows or 160 * tbl87.forarrows);
          renderer.rectangle(x / 2 - 40, y / 2 - 7, 2, 18, v63 > 10 and cvet1 or 25, v63 > 10 and cvet2 or 25, v63 > 10 and cvet3 or 25, v63 > 10 and 255 * tbl87.forarrows or 160 * tbl87.forarrows);
        elseif ui.get(tbl16.arrows) == "Old" then
          if v4 == 2 then
            tbl87.arrow_right = lerp(tbl87.arrow_right, 255, globals.frametime() * 6);
          else
            tbl87.arrow_right = lerp(tbl87.arrow_right, 0, globals.frametime() * 6);
          end
          if v4 == 1 then
            tbl87.arrow_left = lerp(tbl87.arrow_left, 255, globals.frametime() * 6);
          else
            tbl87.arrow_left = lerp(tbl87.arrow_left, 0, globals.frametime() * 6);
          end
          renderer.text(tbl97[1] / 2 - 85, tbl97[2] / 2, cvet1, cvet2, cvet3, tbl87.arrow_left, "+cb", nil, "<");
          renderer.text(tbl97[1] / 2 + 85, tbl97[2] / 2, cvet1, cvet2, cvet3, tbl87.arrow_right, "+cb", nil, ">");
        elseif ui.get(tbl16.arrows) == "Always" then
          if v4 == 2 then
            tbl87.arrow_right = lerp(tbl87.arrow_right, 255, globals.frametime() * 6);
          else
            tbl87.arrow_right = lerp(tbl87.arrow_right, 0, globals.frametime() * 6);
          end
          if v4 == 1 then
            tbl87.arrow_left = lerp(tbl87.arrow_left, 255, globals.frametime() * 6);
          else
            tbl87.arrow_left = lerp(tbl87.arrow_left, 0, globals.frametime() * 6);
          end
          renderer.text(tbl97[1] / 2 - 55, tbl97[2] / 2, 255, 255, 255, 50 * tbl87.forarrows, "+c", nil, "<");
          -- deobfuscated and skadooshed by mr pompieru
          renderer.text(tbl97[1] / 2 + 55, tbl97[2] / 2, 255, 255, 255, 50 * tbl87.forarrows, "+c", nil, ">");
          renderer.text(tbl97[1] / 2 - 55, tbl97[2] / 2, cvet1, cvet2, cvet3, tbl87.arrow_left, "+c", nil, "<");
          renderer.text(tbl97[1] / 2 + 55, tbl97[2] / 2, cvet1, cvet2, cvet3, tbl87.arrow_right, "+c", nil, ">");
        end
      end
      if ui.get(tbl16.indicators) == "dangerous" then
        if is_scoped == 0 then
          tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          tbl87.scopedalign = lerp(tbl87.scopedalign, 0, globals.frametime() * 7);
        elseif ui.get(tbl16.onscope) == "left" then
          tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          tbl87.scopedalign = lerp(tbl87.scopedalign, -40, globals.frametime() * 7);
        elseif ui.get(tbl16.onscope) == "alpha" then
          tbl87.scopedalpha = lerp(tbl87.scopedalpha, 0, globals.frametime() * 7);
          tbl87.scopedalign = lerp(tbl87.scopedalign, 0, globals.frametime() * 7);
        elseif ui.get(tbl16.onscope) == "right" then
          tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          tbl87.scopedalign = lerp(tbl87.scopedalign, 40, globals.frametime() * 7);
        elseif ui.get(tbl16.onscope) == "off" then
          tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          tbl87.scopedalign = lerp(tbl87.scopedalign, 0, globals.frametime() * 7);
        end
        angle = math.min(57, math.abs(entity.get_prop(entity.get_local_player(), "m_flPoseParameter", 11) * 120 - 60));
        if 35 < angle then
          tbl87.desyncsize = lerp(tbl87.desyncsize, renderer.measure_text("-", string.upper(v17)) + renderer.measure_text("-", string.upper(v18)) + math.random(-20, 0), globals.frametime() * 2);
        elseif 10 < angle then
          tbl87.desyncsize = lerp(tbl87.desyncsize, angle, globals.frametime() * 2);
        elseif angle < 10 or is_freezetime() then
          tbl87.desyncsize = lerp(tbl87.desyncsize, 0, globals.frametime() * 2);
        end
        if shouldonfreezetime and is_freezetime() then
          tbl87.desyncsize = lerp(tbl87.desyncsize, 0, globals.frametime() * 9);
        end
        dtchargedforinds = fn8() and 1 or 0;
        if 0 < sway() then
          tbl87.newsway = lerp(tbl87.newsway, sway(), globals.frametime() * 9);
        else
          tbl87.newsway = lerp(tbl87.newsway, 0, globals.frametime() * 9);
        end
        -- deobfuscated and skadooshed by mr pompieru
        if not (tbl87.desyncsize < 2) and tbl11:get_condition_type() ~= "Warmup" then
          tbl87.addiction = lerp(tbl87.addiction, 0, globals.frametime() * 9);
          tbl87.baralpha = lerp(tbl87.baralpha, 1, globals.frametime() * 9);
        else
          tbl87.addiction = lerp(tbl87.addiction, 8, globals.frametime() * 9);
          tbl87.baralpha = lerp(tbl87.baralpha, 0, globals.frametime() * 9);
        end
        renderer.text(screen_w / 2 - 35 + tbl87.scopedalign, screen_h / 2 + 12 + tbl87.addiction, 255, 255, 255, 255 * tbl87.scopedalpha, "-", nil, string.upper(v17));
        renderer.text(screen_w / 2 - 33 + tbl87.scopedalign + renderer.measure_text("-", string.upper(v17)), screen_h / 2 + 12 + tbl87.addiction, cvet1, cvet2, cvet3, tbl87.newsway, "-", nil, animate_text(globals.curtime(), string.upper(v18), cvet1, cvet2, cvet3, tbl87.newsway * tbl87.scopedalpha, cvet1 / 1.5, cvet2 / 1.5, cvet3 / 1.5, tbl87.newsway * tbl87.scopedalpha));
        renderer.rectangle(screen_w / 2 - 36 + tbl87.scopedalign, screen_h / 2 + 23, renderer.measure_text("-", string.upper(v17)) + renderer.measure_text("-", string.upper(v18)) + 8, 5, 0, 0, 0, 255 * tbl87.baralpha * tbl87.scopedalpha);
        renderer.gradient(screen_w / 2 - 35 + tbl87.scopedalign, screen_h / 2 + 24, tbl87.desyncsize, 3, cvet1, cvet2, cvet3, 255 * tbl87.baralpha * tbl87.scopedalpha, cvet1 / 4, cvet2 / 4, cvet3 / 4, 255 * tbl87.baralpha * tbl87.scopedalpha, true);
        offsetinds = screen_h / 2 + 30;
        if not ui.get(tbl.doubletap[1]) or not ui.get(tbl.doubletap[2]) then
          tbl87.dtalpha = lerp(tbl87.dtalpha, 75, globals.frametime() * 9);
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign, offsetinds, 255, 255, 255, tbl87.dtalpha * tbl87.scopedalpha, "-", nil, "DOUBLETAP");
        else
          tbl87.dtalpha = lerp(tbl87.dtalpha, 255, globals.frametime() * 9);
          tbl87.hsalpha = lerp(tbl87.hsalpha, 75, globals.frametime() * 9);
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign, offsetinds, 255, 255, 255, tbl87.dtalpha * tbl87.scopedalpha, "-", nil, "DOUBLETAP");
        end
        if not ui.get(tbl.hideshots[1]) or not ui.get(tbl.hideshots[2]) then
          tbl87.hsalpha = lerp(tbl87.hsalpha, 75, globals.frametime() * 9);
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign + renderer.measure_text("-", "DOUBLETAP") + 2, offsetinds, 255, 255, 255, tbl87.hsalpha * tbl87.scopedalpha, "-", nil, "ONSHOT");
        else
          tbl87.hsalpha = lerp(tbl87.hsalpha, 255, globals.frametime() * 9);
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign + renderer.measure_text("-", "DOUBLETAP") + 2, offsetinds, 255, 255, 255, tbl87.hsalpha * tbl87.scopedalpha, "-", nil, "ONSHOT");
        end
        if not ui.get(tbl21.freestand) or not ui.get(tbl21.freestand) then
          tbl87.fsalpha = lerp(tbl87.fsalpha, 75, globals.frametime() * 9);
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign, offsetinds + 10, 255, 255, 255, tbl87.fsalpha * tbl87.scopedalpha, "-", nil, "FS");
        else
          tbl87.fsalpha = lerp(tbl87.fsalpha, 255, globals.frametime() * 9);
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign, offsetinds + 10, 255, 255, 255, tbl87.fsalpha * tbl87.scopedalpha, "-", nil, "FS");
        end
        if not ui.get(tbl.dmg[1]) or not ui.get(tbl.dmg[2]) then
          tbl87.dmgalpha = lerp(tbl87.dmgalpha, 75, globals.frametime() * 9);
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign + renderer.measure_text("-", "FS") + 2, offsetinds + 10, 255, 255, 255, tbl87.dmgalpha * tbl87.scopedalpha, "-", nil, "DMG");
        else
          tbl87.dmgalpha = lerp(tbl87.dmgalpha, 255, globals.frametime() * 9);
          -- deobfuscated and skadooshed by mr pompieru
          renderer.text(screen_w / 2 - 35 + tbl87.scopedalign + renderer.measure_text("-", "FS") + 2, offsetinds + 10, 255, 255, 255, tbl87.dmgalpha * tbl87.scopedalpha, "-", nil, "DMG");
        end
        renderer.text(screen_w / 2 - 35 + tbl87.scopedalign + renderer.measure_text("-", "FS") + renderer.measure_text("-", "DMG") + 4, offsetinds + 10, 255, 255, 255, 255 * tbl87.scopedalpha, "-", nil, "LC");
        if dtchargedforinds == 1 then
          tbl87.lcbar = lerp(tbl87.lcbar, renderer.measure_text("-", "ONSHOT"), globals.frametime() * 9);
        else
          tbl87.lcbar = lerp(tbl87.lcbar, 0, globals.frametime() * 9);
        end
        renderer.rectangle(screen_w / 2 - 35 + tbl87.scopedalign + renderer.measure_text("-", "FS") + renderer.measure_text("-", "DMG") + renderer.measure_text("-", "LC") + 10, offsetinds + 14, renderer.measure_text("-", "ONSHOT"), 3, 0, 0, 0, 200 * tbl87.scopedalpha);
        renderer.gradient(screen_w / 2 - 35 + tbl87.scopedalign + renderer.measure_text("-", "FS") + renderer.measure_text("-", "DMG") + renderer.measure_text("-", "LC") + 10, offsetinds + 14, tbl87.lcbar, 3, cvet1, cvet2, cvet3, 255, cvet1 / 4, cvet2 / 4, cvet3 / 4, 127.5 * tbl87.scopedalpha, true);
        offsetinds = offsetinds + 15;
      elseif ui.get(tbl16.indicators) == "minimalism" then
        local screen_w2, screen_h2 = client.screen_size();
        local measure_text = renderer.measure_text("-", string.format("DANGEROUS %s", string.upper(v18)));
        local cvet1_ = cvet1;
        local cvet2_ = cvet2;
        local cvet3_ = cvet3;
        state = tbl11:get_condition_type();
        if ui.get(tbl16.onscope) == "right" then
          if is_scoped == 0 then
            tbl87.scoped_fraction = lerp(tbl87.scoped_fraction, 0, globals.frametime() * 9, 0, 1);
            tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          else
            tbl87.scoped_fraction = lerp(tbl87.scoped_fraction, 1, globals.frametime() * 9, 0, 1);
            tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          end
        elseif ui.get(tbl16.onscope) == "left" then
          if is_scoped == 0 then
            tbl87.scoped_fraction = lerp(tbl87.scoped_fraction, 0, globals.frametime() * 9, 0, 1);
            tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          else
            tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
            tbl87.scoped_fraction = lerp(tbl87.scoped_fraction, -1, globals.frametime() * 9, 0, 1);
          end
        elseif ui.get(tbl16.onscope) == "alpha" then
          tbl87.scoped_fraction = lerp(tbl87.scoped_fraction, 0, globals.frametime() * 9, 0, 1);
          if is_scoped == 0 then
            tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          else
          -- deobfuscated and skadooshed by mr pompieru
            tbl87.scopedalpha = lerp(tbl87.scopedalpha, 0, globals.frametime() * 7);
          end
        elseif ui.get(tbl16.onscope) == "off" then
          tbl87.scopedalpha = lerp(tbl87.scopedalpha, 1, globals.frametime() * 7);
          tbl87.scoped_fraction = lerp(tbl87.scoped_fraction, 0, globals.frametime() * 9, 0, 1);
        end
        local scoped_fraction = tbl87.scoped_fraction;
        local glow_module_ = glow_module;
        local tbl98 = {nil, nil, nil, nil};
        local v64 = 100 * math.abs(math.cos(globals.curtime() * 2));
        tbl98[1] = cvet1_;
        tbl98[2] = cvet2_;
        tbl98[3] = cvet3_;
        tbl98[4] = v64;
        local tbl99 = {nil, nil, nil, nil};
        local v65 = 100 * math.abs(math.cos(globals.curtime() * 2));
        tbl99[1] = cvet1_;
        tbl99[2] = cvet2_;
        tbl99[3] = cvet3_;
        tbl99[4] = v65;
        glow_module_(screen_w2 / 2 + (measure_text + 2) / 2 * scoped_fraction - measure_text / 2 + 4, screen_h2 / 2 + 20, measure_text - 3, 0, 10, 0, tbl98, tbl99);
        renderer.text(screen_w2 / 2 + (measure_text + 2) / 2 * scoped_fraction, screen_h2 / 2 + 20, 255, 255, 255, 255 * tbl87.scopedalpha, "-c", 0, "DANGEROUS ", ("\7" .. rgba_to_hex(cvet1_, cvet2_, cvet3_, 255 * math.abs(math.cos(globals.curtime() * 2)) * tbl87.scopedalpha)) .. string.upper(v18));
        local next_attack = entity.get_prop(entity.get_local_player(), "m_flNextAttack");
        local next_primary_attack = entity.get_prop(entity.get_player_weapon(entity.get_local_player()), "m_flNextPrimaryAttack");
        local doubletap = ui.get(tbl.doubletap[1]) and ui.get(tbl.doubletap[2]);
        local v66 = not (math.max(next_primary_attack, next_attack) > globals.curtime());
        if not doubletap or not v66 then
          tbl87.active_fraction = ctx_clamp(tbl87.active_fraction - globals.frametime() / 0.15, 0, 1);
        else
          tbl87.active_fraction = ctx_clamp(tbl87.active_fraction + globals.frametime() / 0.15, 0, 1);
        end
        if not doubletap or v66 then
          tbl87.inactive_fraction = ctx_clamp(tbl87.inactive_fraction - globals.frametime() / 0.15, 0, 1);
        else
          tbl87.inactive_fraction = ctx_clamp(tbl87.inactive_fraction + globals.frametime() / 0.15, 0, 1);
        end
        if not ui.get(tbl.hideshots[1]) or (not ui.get(tbl.hideshots[2]) or doubletap) then
          tbl87.hide_fraction = ctx_clamp(tbl87.hide_fraction - globals.frametime() / 0.15, 0, 1);
        else
        -- deobfuscated and skadooshed by mr pompieru
          tbl87.hide_fraction = ctx_clamp(tbl87.hide_fraction + globals.frametime() / 0.15, 0, 1);
        end
        if 0 < math.max(tbl87.hide_fraction, tbl87.inactive_fraction, tbl87.active_fraction) then
          tbl87.fraction = ctx_clamp(tbl87.fraction + globals.frametime() / 0.2, 0, 1);
        else
          tbl87.fraction = ctx_clamp(tbl87.fraction - globals.frametime() / 0.2, 0, 1);
        end
        local measure_text2 = renderer.measure_text("-", "DT ");
        local measure_text3 = renderer.measure_text("-", "READY");
        renderer.text(screen_w2 / 2 + (measure_text2 + measure_text3 + 2) / 2 * scoped_fraction, screen_h2 / 2 + 30, 255, 255, 255, tbl87.active_fraction * 255 * tbl87.scopedalpha, "-c", measure_text2 + tbl87.active_fraction * measure_text3 + 1, "DT ", ("\7" .. rgba_to_hex(155, 255, 155, 255 * tbl87.active_fraction * tbl87.scopedalpha)) .. "READY");
        local measure_text4 = renderer.measure_text("-", "CHARGING");
        local v67 = animate_text(globals.curtime(), "CHARGING", 100, 255, 100, 255 * tbl87.scopedalpha, 255, 100, 100, 255 * tbl87.scopedalpha);
        renderer.text(screen_w2 / 2 + (measure_text2 + measure_text4 + 2) / 2 * scoped_fraction, screen_h2 / 2 + 30, 255, 255, 255, tbl87.inactive_fraction * 255 * tbl87.scopedalpha, "-c", measure_text2 + tbl87.inactive_fraction * measure_text4 + 1, "DT ", v67);
        local measure_text5 = renderer.measure_text("-", "HIDE ");
        local measure_text6 = renderer.measure_text("-", "ACTIVE");
        renderer.text(screen_w2 / 2 + (measure_text5 + measure_text6 + 2) / 2 * scoped_fraction, screen_h2 / 2 + 30, 255, 255, 255, tbl87.hide_fraction * 255 * tbl87.scopedalpha, "-c", measure_text5 + tbl87.hide_fraction * measure_text6 + 1, "HIDE ", ("\7" .. rgba_to_hex(155, 155, 200, 255 * tbl87.hide_fraction * tbl87.scopedalpha)) .. "ACTIVE");
        local measure_text7 = renderer.measure_text("-", ("- " .. string.upper(state)) .. " -");
        renderer.text(screen_w2 / 2 + (measure_text7 + 2) / 2 * scoped_fraction, screen_h2 / 2 + 30 + 10 * easeInOut(tbl87.fraction), 255, 255, 255, 255 * tbl87.scopedalpha, "-c", 0, ("- " .. string.upper(state)) .. " -");
      end
    end);
  end
  do
    local function fn24(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
      renderer.rectangle(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
      renderer.circle(arg1, arg2, arg5, arg6, arg7, arg8, arg9, -180, 0.25);
      renderer.circle(arg1 + arg3, arg2, arg5, arg6, arg7, arg8, arg9, 90, 0.25);
      renderer.rectangle(arg1, arg2 - arg9, arg3, arg9, arg5, arg6, arg7, arg8);
      renderer.circle(arg1 + arg3, arg2 + arg4, arg5, arg6, arg7, arg8, arg9, 0, 0.25);
      renderer.circle(arg1, arg2 + arg4, arg5, arg6, arg7, arg8, arg9, -90, 0.25);
      renderer.rectangle(arg1, arg2 + arg4, arg3, arg9, arg5, arg6, arg7, arg8);
      renderer.rectangle(arg1 - arg9, arg2, arg9, arg4, arg5, arg6, arg7, arg8);
      renderer.rectangle(arg1 + arg3, arg2, arg9, arg4, arg5, arg6, arg7, arg8);
    end
    local function fn25(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13)
      renderer.circle(arg1 + arg13, arg2 + arg13, arg5, arg6, arg7, arg8, arg13, 180, 0.25);
      renderer.circle(arg1 + arg3 - arg13, arg2 + arg13, arg9, arg10, arg11, arg12, arg13, 90, 0.25);
      renderer.circle(arg1 + arg13, arg2 + arg4 - arg13, arg5, arg6, arg7, arg8, arg13, 270, 0.25);
      renderer.circle(arg1 + arg3 - arg13, arg2 + arg4 - arg13, arg9, arg10, arg11, arg12, arg13, 0, 0.25);
      renderer.rectangle(arg1, arg2 + arg13, arg13, arg4 - arg13 * 2, arg5, arg6, arg7, arg8);
      -- deobfuscated and skadooshed by mr pompieru
      renderer.rectangle(arg1 + arg3 - arg13, arg2 + arg13, arg13, arg4 - arg13 * 2, arg9, arg10, arg11, arg12);
      renderer.gradient(arg1 + arg13, arg2, arg3 - arg13 * 2, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, true);
    end
    function watermark()
      if entity.is_alive(entity.get_local_player()) then
        alphawater = sway();
      else
        alphawater = 255;
      end
      local tbl97 = {client.screen_size()};
      local local_player = entity.get_local_player();
      local steam64 = local_player and entity.get_steam64(local_player) or nil;
      local steam_avatar = nil;
      if steam64 then
        local ok, avatar = pcall(images.get_steam_avatar, steam64);
        if ok then steam_avatar = avatar end
      end
      local r, g, b = ui.get(tbl16.accent);
      if tbl97[1] == 2560 then
        if type(renderer.blur) == "function" then renderer.blur(0, tbl97[2] / 2 + 150, tbl97[1] / 12.8, tbl97[2] / 28.8); end
        fn25(0, tbl97[2] / 2 + 150, tbl97[1] / 12.8, tbl97[2] / 28.8, r / 25, g / 25, b / 25, 255, r, g, b, 0, 3);
        fn25(0, tbl97[2] / 2 + 150, tbl97[1] / 12.8, tbl97[2] / 28.8, 0, 0, 0, 150, 0, 0, 0, 0, 3);
        if steam_avatar then steam_avatar:draw(10, tbl97[2] / 2 + 156, 36, 36, nil) end;
        renderer.text(56, tbl97[2] / 2 + 156, r, g, b, 155, "b", nil, "DANGEROUS");
        renderer.text(56, tbl97[2] / 2 + 168, 255, 255, 255, 255, "", nil, "BUILD:");
        renderer.text(56 + renderer.measure_text("", "BUILD: "), tbl97[2] / 2 + 168, r / 1.2, g / 1.2, b / 1.2, alphawater, "", nil, string.upper(v18));
        renderer.text(56, tbl97[2] / 2 + 178, 255, 255, 255, 255, "", nil, "UPDATE:");
        renderer.text(56 + renderer.measure_text("", "UPDATE: "), tbl97[2] / 2 + 178, r / 1.2, g / 1.2, b / 1.2, alphawater, "", nil, v19);
      elseif tbl97[1] == 1920 then
        if type(renderer.blur) == "function" then renderer.blur(0, tbl97[2] / 2 + 140, tbl97[1] / 12.8 + 10, tbl97[2] / 28.8 + 5); end
        fn25(0, tbl97[2] / 2 + 140, tbl97[1] / 12.8 + 10, tbl97[2] / 28.8 + 5, r / 25, g / 25, b / 25, 255, r, g, b, 0, 3);
        fn25(0, tbl97[2] / 2 + 140, tbl97[1] / 12.8 + 10, tbl97[2] / 28.8 + 5, 0, 0, 0, 150, 0, 0, 0, 0, 3);
        if steam_avatar then steam_avatar:draw(10, tbl97[2] / 2 + 143, 36, 36, nil) end;
        renderer.text(56, tbl97[2] / 2 + 143, r, g, b, 255, "b", nil, "DANGEROUS");
        renderer.text(56, tbl97[2] / 2 + 153, 255, 255, 255, 255, "", nil, "BUILD:");
        renderer.text(56 + renderer.measure_text("", "BUILD: "), tbl97[2] / 2 + 153, r / 1.2, g / 1.2, b / 1.2, alphawater, "", nil, string.upper(v18));
        renderer.text(56, tbl97[2] / 2 + 163, 255, 255, 255, 255, "", nil, "UPDATE:");
        renderer.text(56 + renderer.measure_text("", "UPDATE: "), tbl97[2] / 2 + 163, r / 1.2, g / 1.2, b / 1.2, alphawater, "", nil, v19);
      end
      -- deobfuscated and skadooshed by mr pompieru
    end
    local function fn26(arg1)
      return math.floor(arg1 / globals.tickinterval() + 0.5)
    end
    local v60 = "";
    local function fn27()
      ui.get(tbl16.clantag);
    end
    ui.set_callback(tbl16.clantag, fn27);
    fn27();
    local function fn28(arg1, arg2)
      globals.tickinterval();
      local v63 = (globals.tickcount() + fn26(client.latency())) / fn26(0.3);
      local v64 = arg2[math.floor(v63 % #arg2) + 1] + 1;
      return string.sub(("               " .. arg1) .. "                      ", v64, v64 + 15)
    end
    local function fn29()
      if ui.get(tbl16.clantag) then
        local v63 = fn28;
        local tbl97 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
        tbl97[1] = 0;
        tbl97[2] = 1;
        tbl97[3] = 2;
        tbl97[4] = 3;
        tbl97[5] = 4;
        tbl97[6] = 5;
        tbl97[7] = 6;
        tbl97[8] = 7;
        tbl97[9] = 8;
        tbl97[10] = 9;
        tbl97[11] = 10;
        tbl97[12] = 11;
        tbl97[13] = 12;
        tbl97[14] = 13;
        tbl97[15] = 14;
        tbl97[16] = 15;
        tbl97[17] = 16;
        tbl97[18] = 17;
        tbl97[19] = 18;
        -- deobfuscated and skadooshed by mr pompieru
        tbl97[20] = 19;
        tbl97[21] = 20;
        tbl97[22] = 21;
        tbl97[23] = 22;
        tbl97[24] = 23;
        tbl97[25] = 24;
        local v64 = v63("dangerous.lua", tbl97);
        if v64 ~= v60 then
          client.set_clan_tag(v64);
        end
        v60 = v64;
      end
    end
    client.set_event_callback("paint", function()
      local clantag = ui.get(tbl16.clantag);
      if clantag then
        clantag_state = "working";
        local local_player = entity.get_local_player();
        if not (local_player == nil or entity.is_alive(local_player) or globals.tickcount() % 2 ~= 0) then
          fn29();
        end
      end
      enabled_prev = clantag;
      if not (ui.get(tbl16.clantag) or clantag_state ~= "working") then
        clantag_state = "idle";
        client.set_clan_tag("\0");
      end
    end);
    client.set_event_callback("run_command", function(cmd)
      if ui.get(tbl16.clantag) and cmd.chokedcommands == 0 then
        fn29();
      end
    end);
    local v61 = 3.141592653589793;
    local max = math.max;
    local tbl88 = {};
    tbl88.__index = tbl88;
    function tbl88.new(arg1, arg2, arg3, arg4)
      local v63 = max(arg1, 0.001);
      -- deobfuscated and skadooshed by mr pompieru
      local v64 = max(arg2, 0);
      local v65 = v61 * v63;
      local v66 = 2 * v65;
      return setmetatable({a = v64 / v65, b = 1 / (v66 * v66), c = arg3 * v64 / v66, px = arg4, y = arg4, dy = 0}, tbl88)
    end
    function tbl88.update(arg1, arg2, arg3, arg4)
      if arg4 == nil then
        arg4 = (arg3 - arg1.px) / arg2;
        arg1.px = arg3;
      end
      arg1.y = arg1.y + arg2 * arg1.dy;
      arg1.dy = arg1.dy + arg2 * (arg3 + arg1.c * arg4 - arg1.y - arg1.a * arg1.dy) / arg1.b;
      return arg1
    end
    function tbl88.get(arg1)
      return arg1.y
    end
    local tbl89 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
    tbl89[1] = "generic";
    tbl89[2] = "head";
    tbl89[3] = "chest";
    tbl89[4] = "stomach";
    tbl89[5] = "left arm";
    tbl89[6] = "right arm";
    tbl89[7] = "left leg";
    tbl89[8] = "right leg";
    tbl89[9] = "neck";
    tbl89[10] = "?";
    tbl89[11] = "gear";
    local tbl90 = {};
    local v62 = nil;
    function fired(e)
      stored_shot = {damage = e.damage or 0, hitbox = tbl89[(e.hitgroup or 0) + 1] or "?", lagcomp = e.teleported, backtrack = globals.tickcount() - (e.tick or globals.tickcount())};
    end
    function hit(e)
      if not stored_shot then return end
      if stored_shot.backtrack < 0 then
        stored_shot.backtrack = 0;
      end
      -- deobfuscated and skadooshed by mr pompieru
      local text = string.format("hit %s for %s(%s) in the %s (aimed: %s) hc= %s, bt= %s", string.lower(entity.get_player_name(e.target)), e.damage, stored_shot.damage, tbl89[e.hitgroup + 1] or "?", stored_shot.hitbox, math.floor(tonumber(e.hit_chance) or 0) .. "%", stored_shot.backtrack);
      lastentity = e.target;
      table.insert(tbl90, {text = text});
      if ui.get(tbl16.eventlogs) == "Console" or ui.get(tbl16.eventlogs) == "Both" then
        local r_, g_, b_ = ui.get(tbl16.accent);
        b = b_;
        g = g_;
        r = r_;
        client.color_log(r, g, b, "[dangerous.lua] \0");
        client.color_log(255, 255, 255, text);
      end
      esteamid3 = entity.get_steam64(e.target);
      v62 = images.get_steam_avatar(entity.get_steam64(entity.get_local_player()));
    end
    function missed(e)
      if not stored_shot then return end
      if stored_shot.backtrack < 0 then
        stored_shot.backtrack = 0;
      end
      local text = string.format("missed %s's %s due to %s (wanted damage: %s, bt= %s)", string.lower(entity.get_player_name(e.target)), stored_shot.hitbox, e.reason, stored_shot.damage, stored_shot.backtrack);
      lastentity = e.target;
      table.insert(tbl90, {text = text});
      if ui.get(tbl16.eventlogs) == "Console" or ui.get(tbl16.eventlogs) == "Both" then
        local r_, g_, b_ = ui.get(tbl16.accent);
        b = b_;
        g = g_;
        r = r_;
        client.color_log(r, g, b, "[dangerous.lua] \0");
        client.color_log(255, 255, 255, text);
      end
      esteamid3 = entity.get_steam64(entity.get_local_player());
      v62 = images.get_steam_avatar(esteamid3);
    end
    function logging()
      local tbl97 = {client.screen_size()};
      if ui.get(tbl16.eventlogs) == "Screen" or ui.get(tbl16.eventlogs) == "Both" then
        local v63 = numeric_for_iterator(1, #tbl90, 1);
        while true do
          local v64, v65 = v63();
          -- deobfuscated and skadooshed by mr pompieru
          if not v64 then
            break
          end
          if not tbl90[v65] then
            return
          end
          if not tbl90[v65].init then
            tbl90[v65].y = tbl88.new(2, 1, 1, -30);
            tbl90[v65].time = globals.tickcount() + 256;
            tbl90[v65].init = true;
          end
          local r_, g_, b_, a_ = ui.get(tbl16.accent);
          a = a_;
          b = b_;
          g = g_;
          r = r_;
          lenght = (tbl90[v65].time - globals.tickcount()) / 256;
          if lenght < 0.03 then
            lenght = 0;
          end
          local measure_text = renderer.measure_text("c", string.upper(tbl90[v65].text));
          if v62 then
            fn24(tbl97[1] / 2 - measure_text / 2 - 25, tbl97[2] - tbl90[v65].y:get(), measure_text + 10, 16, 0, 0, 0, a, 3);
            fn25(tbl97[1] / 2 - measure_text / 2 - 25, tbl97[2] - tbl90[v65].y:get(), (1 - lenght) * (measure_text + 10), 16, r, g, b, 200, r, g, b, 50, 3);
            if type(renderer.blur) == "function" then renderer.blur(tbl97[1] / 2 - measure_text / 2 - 25, tbl97[2] - tbl90[v65].y:get(), measure_text + 10, 16); end
            renderer.text(tbl97[1] / 2 - 20, tbl97[2] - tbl90[v65].y:get() + 8, 255, 255, 255, 255, "c", 0, string.upper(tbl90[v65].text));
            v62:draw(tbl97[1] / 2 + measure_text / 2 - (measure_text + 50), tbl97[2] - tbl90[v65].y:get() - 2, 20, 20, nil);
          else
            fn24(tbl97[1] / 2 - measure_text / 2 - 25, tbl97[2] - tbl90[v65].y:get(), measure_text + 10, 16, 0, 0, 0, a, 3);
            fn25(tbl97[1] / 2 - measure_text / 2 - 25, tbl97[2] - tbl90[v65].y:get(), (1 - lenght) * (measure_text + 10), 16, r, g, b, 200, r, g, b, 50, 3);
            if type(renderer.blur) == "function" then renderer.blur(tbl97[1] / 2 - measure_text / 2 - 25, tbl97[2] - tbl90[v65].y:get(), measure_text + 10, 16); end
            renderer.text(tbl97[1] / 2 - 20, tbl97[2] - tbl90[v65].y:get() + 8, 255, 255, 255, 255, "c", 0, string.upper(tbl90[v65].text));
          end
          if not (tonumber(tbl90[v65].time) < globals.tickcount()) then
            tbl90[v65].y:update(globals.frametime(), 20 + v65 * 28, nil);
          elseif tbl90[v65].y:get() < -10 then
            table.remove(tbl90, v65);
          else
            tbl90[v65].y:update(globals.frametime(), -50, nil);
            -- deobfuscated and skadooshed by mr pompieru
          end
          if not entity.is_alive(entity.get_local_player()) or not entity.get_local_player() then
            table.remove(tbl90, v65);
          end
        end
      end
    end
  end
  client.set_event_callback("paint", logging);
  client.set_event_callback("aim_fire", fired);
  client.set_event_callback("aim_hit", hit);
  client.set_event_callback("aim_miss", missed);
  local tbl91 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
  tbl91[1] = "\209\130\209\139 \208\191\208\190\209\135\208\181\208\188\209\131 \208\190\208\191\209\143\209\130\209\140 \208\178 \208\181\208\177\208\176\208\187\209\140\208\189\208\184\208\186 \209\129\208\187\208\190\208\178\208\184 \208\178\208\179\208\181\209\130\208\176\208\185 dangerous.lua \209\131\208\182\208\181 \208\183\208\176\209\130\209\131\208\191\208\184\209\137\208\181";
  tbl91[2] = "\208\147\208\158\208\161\208\159\208\158\208\148\208\152 \208\154\208\144\208\154\208\158\208\153 \208\150\208\149 \208\162\208\171 \208\165\208\163\208\149\208\146\208\171\208\153 \208\145\208\149\208\151 \208\154\208\158\208\156\208\156\208\149\208\157\208\162\208\144\208\160\208\152\208\149\208\146";
  tbl91[3] = "\209\143 \208\190\209\130\208\191\209\128\208\176\208\178\208\187\209\143\209\142 \209\130\208\181\208\177\209\143 \208\186 \209\130\208\178\208\190\208\181\208\185 \208\188\209\145\209\128\209\130\208\178\208\190\208\185 \208\188\208\176\209\130\208\181\209\128\208\184 \209\131\208\177\208\187\209\142\208\180\208\190\208\186";
  tbl91[4] = "buy dangerous.lua \209\131\208\177\208\187\209\142\208\180\208\190\208\186";
  tbl91[5] = "\209\143 \209\130\208\181\208\177\209\143 \209\137\208\176\209\129 \209\129 \208\190\209\132\208\184\209\129\208\176 \208\189\208\176 \208\188\208\184\209\128\208\176\208\182 \208\177\208\181\208\186\209\130\209\128\208\181\208\186\208\189\209\131";
  tbl91[6] = "\209\128\208\181\209\132\209\131\208\189\208\180\208\176\208\185 \209\129\208\178\208\190\208\185 \208\181\208\177\208\176\208\189\208\189\209\139\208\185 xiaomi.lua \208\184 \208\191\209\128\208\184\208\186\209\131\208\191\208\184 \209\131\208\182\208\181 dangerous";
  tbl91[7] = "\209\129\208\191\208\176\209\129\208\184\208\177\208\190 \208\176\208\178\209\130\208\190\209\128\209\131 \208\187\209\131\208\176 dangerous \208\183\208\176 \208\189\208\176\208\191\208\184\209\129\208\176\208\189\208\184\208\181 \209\141\209\130\208\190\208\179\208\190 \208\184\208\183\208\188\208\181\208\189\208\184\208\178\209\136\208\181\208\179\208\190 \208\188\208\190\209\142 \208\182\208\184\208\183\208\189\209\140 \209\129\208\186\209\128\208\184\208\191\209\130\208\176 \209\130\208\181\208\191\208\181\209\128\209\140 \209\143 \208\189\208\181 \208\177\208\181\208\183\208\180\208\176\209\128\208\189\209\139\208\185 \209\136\208\186\208\190\208\187\209\140\208\189\208\184\208\186 \208\176 \208\186\209\128\209\131\209\130\208\190\208\185 \208\186\208\176\208\186 \209\129\208\176\208\189\209\135\208\181\208\183j";
  tbl91[8] = "\209\131 \209\130\209\143 \209\131\208\184\208\180 \208\186\208\176\208\186 \208\179\208\190\209\129\208\180\208\190\208\187\208\179 \209\129\209\136\208\176 \209\131\208\181\208\177\208\190\208\186";
  tbl91[9] = "\208\178 \208\182\208\190\208\191\209\131 \208\180\208\176\209\136\209\140 \208\184\208\187\208\184 \208\178 \208\182\208\190\208\191\209\131 \208\180\208\176\209\136\209\140";
  tbl91[10] = "\208\186\209\131\208\180\208\176 \209\131\208\191\208\176\208\187, \208\178\209\129\209\130\208\176\208\178\208\176\208\185 \209\145\208\191\209\130\208\176 \209\128\208\190\209\130\208\176 \208\191\208\190\208\180\209\138\208\181\208\188";
  tbl91[11] = "dangerous lua + lovense = \208\191\209\131\209\136\208\181\209\135\208\186\208\176";
  tbl91[12] = "\209\133\209\131\209\143 \208\190\208\177\208\190\209\129\209\129\208\176\208\187\208\184 \208\177\208\181\208\183\208\180\208\176\209\128\209\143";
  tbl91[13] = "\209\141\209\130\208\190 \209\130\209\139 \208\189\208\176\208\183\209\139\208\178\208\176\208\181\209\136\209\140 \208\176\208\189\209\130\208\184 \208\176\208\184\208\188\209\139 \209\131\208\177\208\187\209\142\208\180\208\190\208\186";
  tbl91[14] = "\208\176\208\187\209\145 \208\189\208\184\209\137\208\184\208\185 \208\188\209\139 \208\184\208\180\209\145\208\188 2\209\1332 5\209\1335 1\209\1331";
  tbl91[15] = "\208\189\208\181 \208\191\208\181\209\128\208\181\208\182\208\184\208\178\208\176\208\185, \209\130\208\178\208\190\208\185 \208\177\208\176\209\130\209\143 \209\130\208\190\208\182\208\181 \208\190\209\130 \208\191\209\131\208\187\208\184 \208\189\208\181 \209\131\208\178\208\181\209\128\208\189\209\131\208\187\209\129\209\143.";
  tbl91[16] = "\208\149\208\145\208\163\208\167\208\149\208\161\208\162\208\172 \208\146\208\162\208\158\208\160\208\158\208\147\208\158 \208\160\208\144\208\151\208\160\208\175\208\148\208\144 \208\146\208\171\208\148\208\146\208\152\208\150\208\149\208\157\208\149\208\166 \208\158\208\162\208\154\208\152\208\161";
  tbl91[17] = "\209\128\208\176\209\129\209\135\208\181\209\133\208\187\209\143\208\185 \209\129\208\178\208\190\209\142 \209\136\208\190\208\186\208\190\208\187\208\176\208\180\208\189\208\184\209\134\209\131";
  tbl91[18] = "\208\176 \208\191\209\128\208\176\208\178\208\180\208\176, \209\135\209\130\208\190 \209\130\208\178\208\190\208\185 \208\190\209\130\208\181\209\134 \208\186\208\190\209\129\208\188\208\190\208\189\208\176\208\178\209\130?";
  tbl91[19] = "\208\189\208\176 \208\188\209\143\209\129\208\190 \208\189\208\176 \208\182\208\176\209\128\208\186\209\131 \209\129\208\190\209\135\208\189\208\190\208\179\208\190 \209\136\208\186\208\190\208\187\209\140\208\189\208\184\208\186\208\176";
  tbl91[20] = "\209\128\208\181\208\177\209\143\209\130, \208\191\208\190\208\180\209\129\208\186\208\176\208\182\208\184\209\130\208\181, \208\191\209\128\208\176\208\178\208\180\208\176 \208\187\208\184, \209\135\209\130\208\190 \208\159\209\131\209\130\208\184\208\189 \208\189\208\176\209\135\208\176\208\187 \208\178\208\190\208\185\208\189\209\131, \208\191\208\190\209\130\208\190\208\188\209\131 \209\135\209\130\208\190 \208\181\208\188\209\131 \208\176\208\176\209\128\208\189\208\184 \208\186\208\187\208\176\208\177 \208\189\208\181 \208\180\208\184\209\129\208\191\209\131\209\130\208\189\209\131\208\187\208\184?";
  tbl91[21] = "\208\190\209\130\208\180\208\190\209\133\208\189\208\184, \208\189\208\181\208\179\209\128\208\184\208\187\208\176";
  tbl91[22] = "\208\177\208\187\209\143 \209\130\209\139 \209\130\208\176\208\186 \208\188\208\184\209\129\208\176\208\189\209\131\208\187 \208\191\208\190\209\130\208\190\208\188\209\131 \209\135\209\130\208\190 \208\186\209\132\208\179\209\136\208\186\208\176 \209\129 \209\142\208\179\208\181\208\185\208\188\208\176 \208\184\208\187\208\184 \208\186\209\131\208\191\208\184\208\187 \209\133\209\131\209\145\208\178\209\139\208\185?";
  tbl91[23] = "\208\177\208\187\209\143 \208\190\208\177\209\138\209\143\209\129\208\189\208\184\209\130\208\181 \208\188\208\189\208\181, \209\135\209\130\208\190 \209\130\208\176\208\186\208\190\208\181 og";
  tbl91[24] = "\208\188\208\176\208\188\208\181 - \208\180\208\190\208\188, \208\177\209\128\208\176\209\130\209\131 - dangerous.lua alpha (gamesense)";
  tbl91[25] = "\208\191\209\128\208\190\208\184\208\179\209\128\208\176\208\187 \208\188\208\176\209\130\209\140 1\208\1781, \208\178\208\190\208\183\208\188\208\190\208\182\208\189\208\190 \208\189\208\176\208\178\209\129\208\181\208\179\208\180\208\176...";
  tbl91[26] = "\209\143 \209\130\208\181\208\177\209\143 \208\191\208\184\208\183\208\180\208\176\208\189\209\131\208\187, \208\191\209\128\208\190\209\129\209\130\208\190 \208\178\209\139\208\181\208\177\208\176\208\187, \208\189\208\181 \208\191\208\190\209\130\208\190\208\188\209\131, \209\135\209\130\208\190 \208\188\208\181\208\189\209\143 \208\183\208\176\208\177\209\131\209\129\209\130\208\184\208\187 \209\135\208\184\209\130 \208\184\208\187\208\184 \209\131 \209\130\208\181\208\177\209\143 \209\135\208\184\209\130 \209\133\209\131\208\185\208\189\209\143, \208\176 \208\191\208\190\209\130\208\190\208\188\209\131 \209\135\209\130\208\190 \209\130\209\139 \209\129\208\187\208\176\208\177\209\139\208\185 \209\133\209\131\208\181\209\129\208\190\209\129.";
  -- deobfuscated and skadooshed by mr pompieru
  tbl91[27] = "\209\141\209\130\208\190\208\185 \208\189\208\190\209\135\209\140\209\142 \208\154\208\187\208\190\208\191\209\139 \208\189\208\181 \209\129\208\191\208\176\208\187\208\184";
  tbl91[28] = "\209\130\209\139 \209\131\208\177\208\184\208\178\208\176\208\187 \208\188\208\181\208\189\209\143, \209\129\208\188\208\181\209\143\208\187\209\129\209\143, \208\189\208\190.. \208\177\209\139\208\187 \208\191\208\190\209\129\209\130\208\176\208\178\208\187\208\181\208\189 \208\189\208\176 \208\186\208\190\208\187\208\181\208\189\208\184";
  tbl91[29] = "\208\154\208\176\208\186 \209\143 \208\191\208\190\208\189\209\143\208\187\208\176, \209\135\209\130\208\190 \209\143 \209\130\209\128\208\176\208\189\209\129\208\179\208\181\208\189\208\180\208\181\209\128 \208\184, \209\135\209\130\208\190 \209\141\209\130\208\190 \208\189\208\181 \209\129\209\130\209\128\208\176\209\136\208\189\208\190. [18+].";
  tbl91[30] = "\208\149\208\177\208\181\208\189\209\140 \208\181\208\177\208\176\208\189\208\189\208\176\209\143 \208\191\208\190\209\130\209\128\208\181\208\189\208\181\209\128\209\131\208\185\209\129\209\143 \209\135\209\130\208\190 \208\187\208\184 \208\189\208\176\209\133\209\131\208\185 \209\131\208\182\208\181";
  tbl91[31] = "\208\191\209\128\208\190\208\177\208\181\208\182\208\186\208\176 \208\189\208\181 \209\131\208\180\208\176\208\187\208\176\209\129\209\140, \208\191\209\143\209\130\208\186\208\184 \208\189\208\181 \208\183\208\176\209\129\208\178\208\181\209\128\208\186\208\176\208\187\208\184";
  tbl91[32] = "\209\130\208\176\208\189\208\186\208\184 \208\190\208\189\208\187\208\176\208\185\208\189 \209\130\208\181\209\129\209\130\208\190\208\178\209\139\208\185 \209\129\208\181\209\128\208\178\208\181\209\128";
  tbl91[33] = "\208\187\209\131\208\176\209\136\208\181\209\135\208\186\208\176 \208\177\209\131\209\129\209\130\208\176\208\189\209\131\208\187\208\176, \208\191\209\128\208\190\209\129\209\130\208\190 \208\177\208\181\208\179\208\176\209\142";
  tbl91[34] = "\209\143 \209\130\208\178\208\190\208\181\208\188\209\131 \208\180\208\181\208\180\209\131 \208\176\209\128\208\188\209\143\209\136\208\186\208\181 \208\188\208\190\208\189\208\190\208\177\209\128\208\190\208\178\209\140 \208\178\209\139\208\179\209\128\209\139\208\183";
  tbl91[35] = "\208\188\208\190\208\182\208\181\209\130 \209\130\208\181\208\177\208\181 \208\178\208\190\208\190\208\177\209\137\208\181 \208\178 \208\184\208\179\209\128\209\139 \208\189\208\181 \208\184\208\179\209\128\208\176\209\130\209\140? \208\189\208\181 \209\129\209\135\208\184\209\130\208\176\209\143 \209\136\208\176\209\136\208\186\208\184";
  tbl91[36] = "\208\176\208\176\208\176 \209\141\209\130\208\190 \208\190\208\189 \208\188\208\189\208\181 \208\178 \209\133\209\131\208\185";
  tbl91[37] = "\208\189\208\176 \208\177\208\176\208\189\208\176\208\189\208\181 \208\191\208\190\208\180\209\129\208\186\208\190\208\187\209\140\208\183\208\189\209\131\208\187\209\129\209\143 \208\191\208\184\208\180\208\176\209\128\208\176\209\129";
  tbl91[38] = "\208\191\208\190\208\180\208\190\209\136\208\181\208\187 \208\191\208\190\208\177\208\187\208\184\208\182\208\181";
  tbl91[39] = "\209\131\208\188\208\176\208\187\208\181\209\136\208\181\208\189\208\189\209\139\208\185 \208\181\208\177\208\181\208\189\209\140 \208\189\208\176\209\133\209\131\208\185 \208\184\208\180\208\184";
  tbl91[40] = "\209\143 \208\189\208\176 \208\186\208\176\208\188\208\176\208\183\208\181";
  tbl91[41] = "\208\191\208\190\208\191\208\176\208\180\208\176\208\189\208\184\208\181 \208\191\209\128\209\143\208\188\208\190 \208\178 \208\179\208\187\208\176\208\183";
  tbl91[42] = "\208\191\208\190\209\136\208\181\208\187 \208\189\208\176\209\133\209\131\208\185 \209\131 \208\188\208\181\208\189\209\143 \209\129\209\130\209\128\208\184\208\189\208\179\208\184";
  tbl91[43] = "\208\191\208\190\208\180\209\129\209\130\209\128\208\184\208\179 \208\179\208\176\208\183\208\190\208\189";
  tbl91[44] = "\209\131\208\180\208\176\209\135\208\184 \208\189\208\176 \208\177\208\176\208\189\208\176\208\189\208\190\208\178\209\139\209\133 \208\190\209\129\209\130\209\128\208\190\208\178\208\176\209\133!";
  tbl91[45] = "\208\186\208\190\209\129\209\130\209\139\208\187\209\140 \209\129\209\140\208\181\208\177\208\176\208\187 \208\178 \209\129\209\130\209\128\208\176\209\133\208\181";
  tbl91[46] = "\209\130\209\139 \209\135\208\181 \208\189\208\176\209\130\208\178\208\190\209\128\208\184\208\187 \209\135\208\181\209\128\208\178\209\143\209\135\208\190\208\186";
  tbl91[47] = "\208\177\208\181\209\129\209\136\209\131\208\188\208\189\208\190 \209\131\208\177\208\184\208\187 \208\178 \208\191\208\190\208\180\208\186\209\128\208\176\208\180\209\131\208\187\209\143\209\133";
  tbl91[48] = "\209\141\208\186\209\129\208\191\208\187\208\190\208\184\209\130 \208\188\209\131\209\128\208\176\208\178\208\181\208\185";
  do
    local tbl92 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
    tbl92[1] = "Baim won't help you against dangerous";
    tbl92[2] = "retarded nigger destroyed";
    tbl92[3] = "get some dangerous.lua kid";
    tbl92[4] = "dangerous.lua > you";
    tbl92[5] = "dangerous.lua - buy or die";
    tbl92[6] = "your mother died almost the same way";
    tbl92[7] = "just buy dangerous.lua";
    tbl92[8] = "what's the sense of living?";
    tbl92[9] = "bro what cheat are you using you're missing af";
    tbl92[10] = "is the server lagging or its just in my head";
    tbl92[11] = "do you support LGBTQ?";
    tbl92[12] = "How can I be homophobic, my bitch is gay?";
    tbl92[13] = "tf is your lua";
    tbl92[14] = "bro the config you bought is shit af";
    tbl92[15] = "thats a one on my screen, cya media yt";
    -- deobfuscated and skadooshed by mr pompieru
    tbl92[16] = "habibi come to dubai lets do some haram";
    tbl92[17] = "drive - german. wear - italian. kiss - french. lua - dangerous.";
    tbl92[18] = "drive - german. wear - italian. kiss - french. lua - dangerous.";
    local tbl93 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
    tbl93[1] = "\208\144 \209\143 \208\191\209\150\208\180\208\186\209\128\208\176\208\180\209\131\209\129\209\143 \209\150\208\183 \208\183\208\176 \208\189\208\176\209\136\209\150\208\185 \209\129\208\187\208\184\208\178\208\184";
    tbl93[2] = "\208\166\209\150\208\187\208\184\208\185 \208\180\208\181\208\189\209\140 \208\178 \208\179\208\190\209\128\208\190\208\180\209\150 \208\186\208\176\208\177\208\176\208\189\208\176 \208\187\208\190\208\178\208\184\208\187\208\184";
    tbl93[3] = "\208\163 \208\188\208\181\208\189\208\181 \209\150 \208\186\209\131\208\188\208\176 ,\208\178\208\182\208\181 \208\189\208\181\208\188\208\176\209\148 \209\129\208\184\208\187\208\184";
    tbl93[4] = "\208\145\209\150\208\179\208\176\209\148 \208\191\208\190 \208\191\208\190\208\187\209\142 \208\178\208\181\209\129\208\181\208\187\208\190 \208\186\208\176\208\177\208\176\208\189\209\135\208\184\208\186";
    tbl93[5] = "\209\133\209\131\209\143 \208\190\208\177\208\190\209\129\209\129\208\176\208\187\208\184 \208\189\208\181\208\183\208\180\208\176\209\128\208\184";
    tbl93[6] = "\209\134\208\181 \209\130\208\184 \208\189\208\176\208\183\208\184\208\178\208\176\209\148\209\136 \208\176\208\189\209\130\208\184 \208\176\209\150\208\188\208\184 \209\131\208\177\208\187\209\142\208\180\208\190\208\186";
    tbl93[7] = "\208\176\208\187\208\181 \208\182\208\181\208\177\209\128\208\176\208\186 \208\188\208\184 \208\185\208\180\208\181\208\188\208\190 2\209\1332 5\209\1335 1\209\1331";
    tbl93[8] = "\208\189\208\181 \208\191\208\181\209\128\208\181\208\182\208\184\208\178\208\176\208\185, \209\130\208\178\209\150\208\185 \208\177\208\176\209\130\209\143 \209\130\208\181\208\182 \208\178\209\150\208\180 \208\186\209\131\208\187\209\150 \208\189\208\181 \209\131\209\133\208\184\208\187\208\184\208\178\209\129\209\143.";
    tbl93[9] = "DEAD \208\191\208\190\209\132\209\150\208\186\209\129\208\184 \208\189\208\184\209\137";
    tbl93[10] = "\208\149\208\145\208\163\208\167\208\149\208\161\208\162\208\172 \208\148\208\160\208\163\208\147\208\158\208\147\208\158 \208\160\208\158\208\151\208\160\208\175\208\148\208\163 \208\146\208\152\208\161\208\163\208\146\208\144\208\157\208\149\208\166\208\172 \208\158\208\162\208\154\208\152\208\161";
    tbl93[11] = "\209\133\208\187\208\190\208\191\209\134\209\150\208\178 \209\131 \208\178\208\176\209\129 \209\130\208\181\208\182 \209\129\208\181\209\128\208\178\208\176\208\186 \208\186\208\176\208\187\208\180\208\176\208\181\208\177\209\150\209\130?";
    tbl93[12] = "\208\176 \208\191\209\128\208\176\208\178\208\180\208\176, \209\137\208\190 \209\130\208\178\209\150\208\185 \208\177\208\176\209\130\209\140\208\186\208\190 \208\186\208\190\209\129\208\188\208\190\208\189\208\176\208\178\209\130?";
    tbl93[13] = "\209\130\208\184 \209\130\208\190 \208\186\209\131\208\180\208\184 \208\187\209\150\208\183\208\181\209\136 \209\129\208\184\208\189 \209\132\208\176\208\189\209\130\208\190\208\188\208\189\208\190\208\179\208\190 \209\129\209\130\208\176\209\134\209\150\208\190\208\189\208\176\209\128\208\189\208\190\208\179\208\190 \209\129\208\191\208\181\209\134 \209\150\208\183\208\190\208\187\209\140\208\190\208\178\208\176\208\189\208\190\208\179\208\190 \208\188\208\181\209\130\208\176\208\187\208\187\209\132\208\190\209\128\208\188\208\190\208\178\208\190\209\135\208\189\208\190\208\179\208\190 \208\188\208\181\209\133\208\176\208\189\209\150\208\183\208\188\209\131";
    tbl93[14] = "\208\180\208\190\208\187\208\177\208\176\209\148\208\177 \208\185\208\180\208\184 \209\135\208\181\209\128\208\181\208\178\208\184\209\135\208\186\208\184 \208\178 \209\129\208\186\209\128\208\184\208\189\209\140\208\186\209\131 \209\136\208\186\209\150\208\187\209\140\208\189\208\184\208\185 \208\183\208\177\208\184\209\128\208\176\208\185";
    tbl93[15] = "\208\177\209\128\208\176\209\130\208\186\208\176 \208\179\208\190 \209\143 \209\130\208\190\208\177\209\150 \208\177\208\181\208\186\208\176\208\191 \208\191\208\190\208\186\208\187\208\184\209\135\209\131";
    tbl93[16] = "\209\137\208\181 \208\190\208\180\208\184\208\189 \208\160\209\150\208\179 \208\183 \208\178\208\176\209\136\208\190\209\151 \208\191\208\187\208\176\209\130\209\132\208\190\209\128\208\188\208\184, \209\150 \208\178\208\176\209\136 \208\183\209\131\208\177\208\189\208\184\208\185 \209\129\208\186\208\187\208\176\208\180 \209\128\209\131\209\133\208\176\209\130\208\184\208\188\208\181\209\130\209\140\209\129\209\143";
    tbl93[17] = "\208\134\208\180\208\184 \208\177\208\187\209\143 \209\135\208\181\209\128\208\181\208\178\208\184\209\135\208\186\208\184 \208\178 \209\136\208\186\209\150\208\187\209\140\208\189\209\131 \209\129\208\186\209\128\208\184\208\189\209\140\208\186\209\131 \209\129\208\186\208\187\208\176\208\180\208\176\208\185";
    tbl93[18] = "\208\189\208\176 \208\188'\209\143\209\129\208\190 \208\189\208\176 \208\182\208\176\209\128\208\186\209\131 \209\129\208\190\208\186\208\190\208\178\208\184\209\130\208\190\208\179\208\190 \209\136\208\186\208\190\208\187\209\143\209\128\208\176";
    tbl93[19] = "\209\130\208\184 \209\130\208\190 \208\186\209\131\208\180\208\184 \208\187\209\150\208\183\208\181\209\136 \209\129\208\184\208\189 \209\132\208\176\208\189\209\130\208\190\208\188\208\189\208\190\208\179\208\190 \209\129\209\130\208\176\209\134\209\150\208\190\208\189\208\176\209\128\208\189\208\190\208\179\208\190 \209\129\208\191\208\181\209\134 \209\150\208\183\208\190\208\187\209\140\208\190\208\178\208\176\208\189\208\190\208\179\208\190 \208\188\208\181\209\130\208\176\208\187\208\187\209\132\208\190\209\128\208\188\208\190\208\178\208\190\209\135\208\189\208\190\208\179\208\190 \208\188\208\181\209\133\208\176\208\189\209\150\208\183\208\188\209\131";
    tbl93[20] = "\208\187\209\139\209\130\208\180\209\139\208\177\209\128 - \208\182\208\184\209\130\208\187\208\184\209\130. \209\128\208\176\209\129\208\186\208\176\209\129 \208\182\209\139\208\183\208\189\208\181\208\189\208\189\209\139\208\185 - \208\182\208\184\209\130\209\130\209\148\208\178\208\176 \208\177\208\184\208\187\208\184\208\189\208\176.";
    tbl93[21] = "\208\191\209\136\209\145\208\187 \208\189\208\176\209\133! \208\185\208\180\208\184, \208\191\208\190\208\179\209\131\208\187\209\143\208\185 =).";
    tbl93[22] = "\208\191\208\190\208\180 \208\186\208\176\209\130 - \208\183\209\128\208\190\208\177\208\184\209\130\208\184 \208\190\208\177\209\128\209\150\208\183\208\176\208\189\208\189\209\143.";
    tbl93[23] = "\208\178\209\135\208\184 \209\131\208\186\209\128\208\176\209\151\208\189\209\129\209\140\208\186\209\131";
    local tbl94 = {nil, nil};
    tbl94[1] = "1\226\128\143\226\128\143\226\128\142 \226\128\142";
    tbl94[2] = "1.";
    local tbl95 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
    tbl95[1] = "Mach deinen Fick fertig und kaufe dangerous";
    tbl95[2] = "Bist du ein verdammter Abschaum?";
    tbl95[3] = "Deine Mutter saugt meinen Schwanz f\195\188r dangerous";
    tbl95[4] = "Ich habe deine Mutter in den Mund gefickt";
    tbl95[5] = "Jetzt verstehe ich, warum der Nationalsozialismus entstanden ist";
    tbl95[6] = "Du wurdest sicher nicht in Amsterdam geboren?";
    tbl95[7] = "Wer hat es erlaubt, seinen Mund zu \195\182ffnen?";
    tbl95[8] = "Hurensohn war das harmloseste Wort, das sie mir entgegengeschleudert haben.";
    -- deobfuscated and skadooshed by mr pompieru
    tbl95[9] = "Und so f\195\164ngt er schnell wieder an, sich durchzusaufen, durch zu koksen, durch zu huren.";
    tbl95[10] = "Hdf du nn, geh dangerous kaufen";
    local tbl96 = {nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil};
    tbl96[1] = "mama-Dom, brat-dangerous.lua alpha (gamesense)";
    tbl96[2] = "przegrana matka 1W1, mo\197\188e na zawsze...";
    tbl96[3] = "M\195\147ZG M\195\147ZGU";
    tbl96[4] = "odgryz\197\130em te \197\130echtaczki dziwek";
    tbl96[5] = "przygodowe Horrory";
    tbl96[6] = "jeba\196\135 ci\196\153 w taczk\196\153 ciota";
    tbl96[7] = "twoja matka otworzy\197\130a brzuch i zachwia\197\130a wszystkimi jelitami";
    tbl96[8] = "uaaa wn\196\153trzno\197\155ci";
    tbl96[9] = "bieg nie powi\195\179d\197\130 si\196\153, pi\196\153ty nie b\197\130yszcza\197\130y";
    tbl96[10] = "jebana Polska \197\155cierwo, kup sobie ju\197\188 dangerous";
    tbl96[11] = "jak ja kurwa matka pierdol\196\153 to kurwa";
    tbl96[12] = "kurwa jebana zawali pierdolnie";
    tbl96[13] = "wypierdoli\197\130 gnoja pierdolonego bez szans";
    tbl96[14] = "spud\197\130owa\197\130e\197\155 kurwa sikaj\196\133ca";
    tbl96[15] = "spud\197\130owa\197\130e\197\155 kurwa sikaj\196\133ca";
    tbl96[16] = "spud\197\130owa\197\130e\197\155 kurwa sikaj\196\133ca";
    client.set_event_callback("player_death", function(e)
      local player = client.userid_to_entindex(e.attacker);
      local player2 = client.userid_to_entindex(e.userid);
      local local_player = entity.get_local_player();
      if ui.get(tbl16.trashtalk) ~= "Off" then
        if player ~= local_player or player2 == local_player then
          return
        end
        if ui.get(tbl16.trashtalk) == "Russian" then
          client.exec("say " .. tbl91[client.random_int(1, #tbl91)]);
        elseif ui.get(tbl16.trashtalk) == "English" then
          client.exec("say " .. tbl92[client.random_int(1, #tbl92)]);
        elseif ui.get(tbl16.trashtalk) == "Ukrainean" then
          client.exec("say " .. tbl93[client.random_int(1, #tbl93)]);
        elseif ui.get(tbl16.trashtalk) == "1" then
          client.exec("say " .. tbl94[client.random_int(1, #tbl94)]);
        elseif ui.get(tbl16.trashtalk) == "Polska" then
          client.exec("say " .. tbl96[client.random_int(1, #tbl96)]);
        elseif ui.get(tbl16.trashtalk) == "Deutsch" then
          client.exec("say " .. tbl95[client.random_int(1, #tbl95)]);
          -- deobfuscated and skadooshed by mr pompieru
        end
      end
    end);
  end
  client.set_event_callback("shutdown", function()
    client.set_clan_tag("\0");
    fn10(tbl2);
  end);
end
return dangerous_main(...)

