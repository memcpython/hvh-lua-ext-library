-- skadooshed by pompieru
-- deobfuscated and skadooshed by mr pompieru
local function medusa_main()
  require("bit")
  local settings = {}
  local builtin_controls = {}
  local helpers = {}
  local state = {local_player = nil, is_alive = false}
  local antiaim_state = {}
  local antiaim = {}
  local window_state = {}
  local overlay = {}
-- deobfuscated and skadooshed by mr pompieru
  local original_maxusrcmdprocessticks
  local function safe_reference(tab, section, name)
    local ok, first, second = pcall(ui.reference, tab, section, name)
    if ok then return first, second end
    return nil, nil
  end
  local function initialize()
    local tbl10 = {visuals = {ui_enabled = ui.new_checkbox("VISUALS", "Other ESP", "Medusa UI"), ui_colorpicker = ui.new_color_picker("VISUALS", "Other ESP", "Medusa UI color", 255, 255, 255, 255)}};
    local tbl11 = {enabled = ui.new_checkbox("AA", "Anti-aimbot angles", "Medusa")};
    local new_combobox = ui.new_combobox;
-- deobfuscated and skadooshed by mr pompieru
    local tbl12 = {nil, nil};
    tbl12[1] = "Local view";
    tbl12[2] = "At targets";
    tbl11.yaw_base = new_combobox("AA", "Anti-aimbot angles", "Yaw base ", tbl12);
    tbl11.yaw_jitter = ui.new_checkbox("AA", "Anti-aimbot angles", "Yaw jitter");
    tbl11.yaw_jitter_value = ui.new_slider("AA", "Anti-aimbot angles", "Yaw jitter amount", 10, 100, 10, true, "%");
    local new_combobox2 = ui.new_combobox;
    local tbl13 = {nil, nil, nil};
    tbl13[1] = "Automatic";
    tbl13[2] = "Manual";
-- deobfuscated and skadooshed by mr pompieru
    tbl13[3] = "Jitter";
    tbl11.fake_yaw_side = new_combobox2("AA", "Anti-aimbot angles", "Fake yaw side", tbl13);
    tbl11.fake_yaw_side_key = ui.new_hotkey("AA", "Anti-aimbot angles", "Fake yaw side", true);
    tbl11.fake_yaw_body_value = ui.new_slider("AA", "Anti-aimbot angles", "Fake yaw range", 1, 60, 60, true);
    tbl11.fake_yaw_side_jitter_value = ui.new_slider("AA", "Anti-aimbot angles", "Fake yaw jitter speed", 1, 100, 60, true, "%");
    tbl11.fake_yaw_peek = ui.new_checkbox("AA", "Anti-aimbot angles", "Fake yaw side override on high damage");
    tbl11.dynamic_fake_yaw = ui.new_checkbox("AA", "Anti-aimbot angles", "Dynamic fake yaw");
    tbl11.dynamic_fake_yaw_value = ui.new_slider("AA", "Anti-aimbot angles", "Dynamic fake yaw amount", 1, 100, 50, true, "%");
    tbl11.standing_fake_yaw_override = ui.new_checkbox("AA", "Anti-aimbot angles", "Standing fake yaw override");
    tbl11.standing_fake_yaw_override_value = ui.new_slider("AA", "Anti-aimbot angles", "Standing fake yaw value", 1, 60, 60, true);
-- deobfuscated and skadooshed by mr pompieru
    tbl11.air_fake_yaw_override = ui.new_checkbox("AA", "Anti-aimbot angles", "Air fake yaw override");
    tbl11.air_fake_yaw_override_value = ui.new_slider("AA", "Anti-aimbot angles", "Air fake yaw value", 1, 60, 60, true);
    local new_combobox3 = ui.new_combobox;
    local tbl14 = {nil, nil, nil};
    tbl14[1] = "None";
    tbl14[2] = "Static";
    tbl14[3] = "Jitter";
    tbl11.air_fake_yaw_override_force_side = new_combobox3("AA", "Anti-aimbot angles", "Air fake yaw force side", tbl14);
    tbl11.air_fake_yaw_override_clamp_yaw_jitter = ui.new_checkbox("AA", "Anti-aimbot angles", "Air yaw jitter clamp");
    tbl11.epeek_helper = ui.new_checkbox("AA", "Anti-aimbot angles", "E-Peek helper");
-- deobfuscated and skadooshed by mr pompieru
    local new_combobox4 = ui.new_combobox;
    local tbl15 = {nil, nil, nil};
    tbl15[1] = "Off";
    tbl15[2] = "Always on";
    tbl15[3] = "E-Peek only";
    tbl11.leg_jitter = new_combobox4("AA", "Anti-aimbot angles", "Leg jitter", tbl15);
    tbl11.freestanding = ui.new_checkbox("AA", "Anti-aimbot angles", "Freestanding ");
    tbl11.freestanding_key = ui.new_hotkey("AA", "Anti-aimbot angles", "Freestanding key ", true);
    tbl11.dynamic_roll = ui.new_checkbox("AA", "Anti-aimbot angles", "Dynamic roll");
    tbl11.roll_value = ui.new_slider("AA", "Anti-aimbot angles", "Roll", 0, 50, 0, true, "\176");
-- deobfuscated and skadooshed by mr pompieru
    tbl10.antiaim = tbl11;
    local tbl16 = {enabled = ui.new_checkbox("AA", "Fake lag", "Medusa fakelag")};
    local new_combobox5 = ui.new_combobox;
    local tbl17 = {nil, nil, nil, nil, nil};
    tbl17[1] = "Smart";
    tbl17[2] = "Maximum";
    tbl17[3] = "Random";
    tbl17[4] = "Switch";
    tbl17[5] = "Fluctuate";
    tbl16.mode = new_combobox5("AA", "Fake lag", "Mode", tbl17);
-- deobfuscated and skadooshed by mr pompieru
    tbl16.amount = ui.new_slider("AA", "Fake lag", "Amount ", 1, 15, 1, true);
    local new_multiselect = ui.new_multiselect;
    local tbl18 = {nil, nil};
    tbl18[1] = "On shot";
    tbl18[2] = "Standing";
    tbl16.disablers = new_multiselect("AA", "Fake lag", "Disablers", tbl18);
    tbl10.fakelag = tbl16;
    settings = tbl10;
    builtin_controls = {antiaim = {enabled = ui.reference("AA", "Anti-aimbot angles", "Enabled"), pitch = ui.reference("AA", "Anti-aimbot angles", "Pitch"), yaw_base = ui.reference("AA", "Anti-aimbot angles", "Yaw base"), freestanding_body_yaw = ui.reference("AA", "Anti-aimbot angles", "Freestanding body yaw"), fake_yaw_limit_value = safe_reference("AA", "Anti-aimbot angles", "Fake yaw limit"), edge_yaw = ui.reference("AA", "Anti-aimbot angles", "Edge yaw"), roll = ui.reference("AA", "Anti-aimbot angles", "Roll")}, antiaim_fakelag = {amount = ui.reference("AA", "Fake lag", "Amount"), variance = ui.reference("AA", "Fake lag", "Variance"), limit = ui.reference("AA", "Fake lag", "Limit")}, antiaim_other = {leg_movement = ui.reference("AA", "Other", "Leg movement")}, misc_settings = {maxusrcmdprocessticks = safe_reference("MISC", "Settings", "sv_maxusrcmdprocessticks"), dpi_scale = safe_reference("MISC", "Settings", "DPI scale")}};
    if builtin_controls.antiaim.fake_yaw_limit_value == nil then
-- deobfuscated and skadooshed by mr pompieru
      local _, body_yaw_limit = safe_reference("AA", "Anti-aimbot angles", "Body yaw")
      builtin_controls.antiaim.fake_yaw_limit_value = body_yaw_limit
    end
    local antiaim_builtin = builtin_controls.antiaim;
    local antiaim2 = builtin_controls.antiaim;
    local v9, v10 = ui.reference("AA", "Anti-aimbot angles", "Yaw");
    antiaim2.yaw_value = v10;
    antiaim_builtin.yaw = v9;
    local antiaim3 = builtin_controls.antiaim;
    local antiaim4 = builtin_controls.antiaim;
-- deobfuscated and skadooshed by mr pompieru
    local v11, v12 = ui.reference("AA", "Anti-aimbot angles", "Yaw jitter");
    antiaim4.yaw_jitter_value = v12;
    antiaim3.yaw_jitter = v11;
    local antiaim5 = builtin_controls.antiaim;
    local antiaim6 = builtin_controls.antiaim;
    local v13, v14 = ui.reference("AA", "Anti-aimbot angles", "Body yaw");
    antiaim6.body_yaw_value = v14;
    antiaim5.body_yaw = v13;
    local antiaim7 = builtin_controls.antiaim;
    local antiaim8 = builtin_controls.antiaim;
-- deobfuscated and skadooshed by mr pompieru
    local v15, v16 = ui.reference("AA", "Anti-aimbot angles", "Freestanding");
    antiaim8.freestanding_key = v16;
    antiaim7.freestanding = v15;
    local antiaim_fakelag = builtin_controls.antiaim_fakelag;
    local antiaim_fakelag2 = builtin_controls.antiaim_fakelag;
    local v17, v18 = ui.reference("AA", "Fake lag", "Enabled");
    antiaim_fakelag2.enabled_key = v18;
    antiaim_fakelag.enabled = v17;
    local antiaim_other = builtin_controls.antiaim_other;
    local antiaim_other2 = builtin_controls.antiaim_other;
-- deobfuscated and skadooshed by mr pompieru
    local v19, v20 = ui.reference("AA", "Other", "Slow motion");
    antiaim_other2.slow_motion_key = v20;
    antiaim_other.slow_motion = v19;
    if builtin_controls.misc_settings.maxusrcmdprocessticks ~= nil then
      original_maxusrcmdprocessticks = ui.get(builtin_controls.misc_settings.maxusrcmdprocessticks)
      pcall(ui.set, builtin_controls.misc_settings.maxusrcmdprocessticks, 18)
    end
    helpers = {clamp = function(arg1, arg2, arg3)
      return math.min(math.max(arg1, arg2), arg3)
    end, lerp = function(arg1, arg2, arg3)
-- deobfuscated and skadooshed by mr pompieru
      return arg1 + (arg2 - arg1) * arg3
    end, empty_rectangle = function(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
      local v21 = arg9 == nil and 1 or arg9;
      renderer.rectangle(arg1, arg2, arg3, v21, arg5, arg6, arg7, arg8);
      renderer.rectangle(arg1, arg2, v21, arg4, arg5, arg6, arg7, arg8);
      renderer.rectangle(arg1 + arg3, arg2, v21, arg4 + v21, arg5, arg6, arg7, arg8);
      renderer.rectangle(arg1, arg2 + arg4, arg3, v21, arg5, arg6, arg7, arg8);
    end, pulse = function(arg1, arg2, arg3, arg4)
      local v21 = arg1 * (1 - arg3 * 1.2 * 0.01);
      local v22 = globals.realtime() * (arg2 * 0.01) % 2;
-- deobfuscated and skadooshed by mr pompieru
      if 1 < v22 then
        v22 = 2 - v22;
      end
      local v23 = arg1 * 0.15 + arg4.lerp(arg1, v21, v22);
      return (math.min(arg1, math.max(0, v23)))
    end, table_contains = function(arg1, arg2)
      local v21, v22, v23 = pairs(arg1);
      while true do
        local v24
        v23, v24 = v21(v22, v23);
-- deobfuscated and skadooshed by mr pompieru
        if v23 == nil then
          break
        end
        if arg2 == v24 then
          return true
        end
      end
      return false
    end, angle_vectors = function(arg1, arg2)
      local v21 = math.sin(math.rad(arg2));
-- deobfuscated and skadooshed by mr pompieru
      local v22 = math.cos(math.rad(arg2));
      local v23 = math.sin(math.rad(arg1));
      local v24 = math.cos(math.rad(arg1));
      return v24 * v22, v24 * v21, -v23
    end};
    antiaim_state = {aa_side = 1, aa_name = "none", aa_additional_info = "none", send_packet = false, shot_fired_time = 0};
    antiaim = {fakelag_value = 0, on_ground = false, velocity_x = 0, velocity_y = 0, speed = 0, jitter = false, antiaim_side_option = "", dynamic_fake_yaw_enabled = false, custom_fakelag_enabled = false, fake_yaw_jitter_speed = 0, yaw_jitter_enabled = false, yaw_jitter_value = 0, standing_fake_yaw_override = false, air_fake_yaw_override = false, static_side_check = 0, dynamic_roll = false, roll_value = 0, slow_motion = false, dynamic_fake_yaw = function(arg1)
      if not arg1.dynamic_fake_yaw_enabled then
        return
      end
-- deobfuscated and skadooshed by mr pompieru
      local v21 = ui.get(settings.antiaim.dynamic_fake_yaw_value) * 0.01;
      local v22 = math.max(100, arg1.speed) * (0.16 * v21);
      local clamp = helpers.clamp(v22, 5, 60);
      if builtin_controls.antiaim.fake_yaw_limit_value then
        ui.set(builtin_controls.antiaim.fake_yaw_limit_value, math.floor(clamp + 0.5));
      end
    end, epeek_helper = function(cmd, arg2)
      if not ui.get(settings.antiaim.epeek_helper) or cmd.in_use ~= 1 or cmd.in_attack == 1 then
        return
      end
-- deobfuscated and skadooshed by mr pompieru
      cmd.allow_send_packet = (tonumber(cmd.chokedcommands) or 0) >= arg2.fakelag_value;
      local v21 = math.abs(cmd.sidemove) <= 4 and math.abs(cmd.forwardmove) <= 4 and arg2.on_ground and arg2.speed <= 10;
      antiaim_state.aa_side = 1;
      arg2.jitter = math.fmod(globals.tickcount(), 10) >= 5;
      if cmd.sidemove < 0 or cmd.sidemove == 0 and arg2.jitter then
        antiaim_state.aa_side = -1;
      end
      if v21 then
        local v22 = cmd.in_duck == 1 and 2.97 or 1.01;
        cmd.sidemove = math.fmod(globals.tickcount(), 2) == 1 and -v22 or v22;
-- deobfuscated and skadooshed by mr pompieru
      end
      if antiaim_state.send_packet then
        cmd.yaw = (tonumber(cmd.yaw) or 0) + 120 * antiaim_state.aa_side;
      end
      antiaim_state.aa_name = "local view";
    end, leg_jitter = function(cmd)
      local leg_jitter = ui.get(settings.antiaim.leg_jitter);
      if leg_jitter == "Off" or leg_jitter == "E-Peek only" and cmd.in_use ~= 1 then
        return
      end
-- deobfuscated and skadooshed by mr pompieru
      local v21 = math.fmod(globals.tickcount(), 15) >= 10;
      local set = ui.set;
      local leg_movement = builtin_controls.antiaim_other.leg_movement;
      if v21 then
        v21 = "Always slide";
      end
      if not v21 then
        v21 = "Never slide";
      end
      set(leg_movement, v21);
-- deobfuscated and skadooshed by mr pompieru
    end, fakelag = function(cmd, arg2)
      if not arg2.custom_fakelag_enabled then
        return
      end
      local disablers = ui.get(settings.fakelag.disablers) or {}
      if helpers.table_contains(disablers, "On shot") and globals.curtime() <= antiaim_state.shot_fired_time then
        return
      end
      if helpers.table_contains(disablers, "Standing") and arg2.speed <= 10 then
        return
-- deobfuscated and skadooshed by mr pompieru
      end
      local amount = math.max(1, math.min(15, math.floor(tonumber(arg2.fakelag_value) or 1)))
      local mode = ui.get(settings.fakelag.mode)
      local target = amount
      if mode == "Smart" then
        if arg2.antiaim_side_option ~= "Manual" and client.random_int(1, 100) > 80 then
          target = 1
        end
        local velocity_modifier = entity.get_prop(state.local_player, "m_flVelocityModifier")
        if type(velocity_modifier) == "number" and velocity_modifier < 1 and arg2.on_ground then
-- deobfuscated and skadooshed by mr pompieru
          target = math.max(3, target * velocity_modifier)
        end
      elseif mode == "Random" then
        target = client.random_int(1, amount)
      elseif mode == "Switch" then
        target = math.fmod(globals.tickcount(), 16) >= 8 and amount or 1
      elseif mode == "Fluctuate" then
        target = math.abs(math.floor(math.sin(globals.curtime() * 2.5) * amount))
      end
      cmd.allow_send_packet = (tonumber(cmd.chokedcommands) or 0) >= math.max(1, math.floor(target))
-- deobfuscated and skadooshed by mr pompieru
    end, set_aa_side = function(cmd, arg2)
      local fake_yaw_side_key = cmd.sidemove < 0 or math.abs(cmd.sidemove) <= 4 and arg2.jitter;
      if arg2.antiaim_side_option == "Manual" then
        fake_yaw_side_key = ui.get(settings.antiaim.fake_yaw_side_key);
      elseif arg2.antiaim_side_option == "Jitter" then
        fake_yaw_side_key = arg2.jitter;
      end
      if ui.get(settings.antiaim.fake_yaw_peek) and arg2.antiaim_side_option == "Automatic" then
        local threat = client.current_threat();
        if threat ~= nil then
-- deobfuscated and skadooshed by mr pompieru
          local eye_x, eye_y, eye_z = client.eye_position();
          local eye_angles_y = entity.get_prop(state.local_player, "m_angEyeAngles[1]");
          local origin_x, origin_y, origin_z = entity.get_prop(threat, "m_vecOrigin");
          local v21 = (origin_z or 0) + (tonumber(entity.get_prop(threat, "m_vecViewOffset[2]")) or 0);
          local tbl19 = {[0] = 0, 0};
          local v22 = assert(tonumber(-60), "`for` initial value must be a number");
          local v23 = assert(tonumber(60), "`for` limit value must be a number");
          local v24 = assert(tonumber(120), "`for` step value must be a number");
          local v25 = v22 - v24;
          while true do
-- deobfuscated and skadooshed by mr pompieru
            v25 = v25 + v24;
            if v24 > 0 then
              if not (v25 <= v23) then
                break
              end
            elseif not (v25 >= v23) then
              break
            end
            local v26, v27, v28 = helpers.angle_vectors(0, eye_angles_y + v25, 0);
            local hit_ent, damage = client.trace_bullet(threat, origin_x, origin_y, v21, eye_x + v26 * 15, eye_y + v27 * 15, eye_z + v28, true);
-- deobfuscated and skadooshed by mr pompieru
            tbl19[v25 >= 0 and 0 or 1] = tonumber(damage) or 0;
          end
          if (tbl19[0] ~= 0 or tbl19[1] ~= 0) and tbl19[0] ~= tbl19[1] then
            fake_yaw_side_key = tbl19[0] < tbl19[1];
          end
        end
      end
      if fake_yaw_side_key then
        antiaim_state.aa_side = -1;
      end
-- deobfuscated and skadooshed by mr pompieru
    end, override_fake_yaw_in_air = function(cmd, arg2)
      if not arg2.air_fake_yaw_override or arg2.on_ground then
        return
      end
      local v21 = ui.get(settings.antiaim.air_fake_yaw_override_force_side);
      arg2.dynamic_fake_yaw_enabled = false;
      if builtin_controls.antiaim.fake_yaw_limit_value then ui.set(builtin_controls.antiaim.fake_yaw_limit_value, ui.get(settings.antiaim.air_fake_yaw_override_value)); end;
      if v21 == "Static" then
        if cmd.sidemove < -4 then
          arg2.static_side_check = -1;
-- deobfuscated and skadooshed by mr pompieru
        elseif 4 < cmd.sidemove then
          arg2.static_side_check = 1;
        end
        antiaim_state.aa_side = arg2.static_side_check;
      elseif v21 == "Jitter" then
        antiaim_state.aa_side = arg2.jitter and 1 or -1;
      end
      if ui.get(settings.antiaim.air_fake_yaw_override_clamp_yaw_jitter) and arg2.yaw_jitter_enabled then
        arg2.yaw_jitter_value = arg2.yaw_jitter_value * 0.45;
      end
-- deobfuscated and skadooshed by mr pompieru
    end, set_roll = function(arg1, arg2)
      ui.set(builtin_controls.antiaim.roll, arg2.roll_value * antiaim_state.aa_side);
      if arg2.dynamic_roll then
        ui.set(builtin_controls.antiaim.roll, math.random(arg2.slow_motion and 35 or 25, 50) * antiaim_state.aa_side);
      end
    end, run = function(cmd, arg2)
      local enabled = ui.get(settings.antiaim.enabled);
      local freestanding = ui.get(settings.antiaim.freestanding) and ui.get(settings.antiaim.freestanding_key);
      arg2.custom_fakelag_enabled = ui.get(settings.fakelag.enabled);
      arg2.fakelag_value = arg2.custom_fakelag_enabled and ui.get(settings.fakelag.amount) or 1;
-- deobfuscated and skadooshed by mr pompieru
      arg2.fake_yaw_jitter_speed = ui.get(settings.antiaim.fake_yaw_side_jitter_value);
      arg2.yaw_jitter_value = ui.get(settings.antiaim.yaw_jitter_value);
      arg2.roll_value = ui.get(settings.antiaim.roll_value);
      arg2.slow_motion = ui.get(builtin_controls.antiaim_other.slow_motion) and ui.get(builtin_controls.antiaim_other.slow_motion_key);
      antiaim_state.send_packet = cmd.chokedcommands == 0;
      antiaim_state.aa_additional_info = "none";
      antiaim_state.aa_name = "none";
      antiaim_state.aa_side = 1;
      ui.set(builtin_controls.antiaim.enabled, enabled);
      local set = ui.set;
-- deobfuscated and skadooshed by mr pompieru
      local pitch = builtin_controls.antiaim.pitch;
      local v21
      if enabled then
        v21 = "Default";
      else
        v21 = enabled;
      end
      if not v21 then
        v21 = "Off";
      end
-- deobfuscated and skadooshed by mr pompieru
      set(pitch, v21);
      local set2 = ui.set;
      local yaw = builtin_controls.antiaim.yaw;
      local v22
      if enabled then
        v22 = "180";
      else
        v22 = enabled;
      end
      if not v22 then
-- deobfuscated and skadooshed by mr pompieru
        v22 = "Off";
      end
      set2(yaw, v22);
      ui.set(builtin_controls.antiaim.yaw_value, 0);
      local set3 = ui.set;
      local body_yaw = builtin_controls.antiaim.body_yaw;
      local v23
      if enabled then
        v23 = "Static";
      else
-- deobfuscated and skadooshed by mr pompieru
        v23 = enabled;
      end
      if not v23 then
        v23 = "Off";
      end
      set3(body_yaw, v23);
      local set4 = ui.set;
      local yaw_jitter = builtin_controls.antiaim.yaw_jitter;
      local yaw_jitter_enabled
      if enabled then
-- deobfuscated and skadooshed by mr pompieru
        yaw_jitter_enabled = arg2.yaw_jitter_enabled;
      else
        yaw_jitter_enabled = enabled;
      end
      if yaw_jitter_enabled then
        yaw_jitter_enabled = "Center";
      end
      if not yaw_jitter_enabled then
        yaw_jitter_enabled = "Off";
      end
-- deobfuscated and skadooshed by mr pompieru
      set4(yaw_jitter, yaw_jitter_enabled);
      if builtin_controls.antiaim.fake_yaw_limit_value then ui.set(builtin_controls.antiaim.fake_yaw_limit_value, ui.get(settings.antiaim.fake_yaw_body_value)); end;
      ui.set(builtin_controls.antiaim_other.leg_movement, "Never slide");
      ui.set(builtin_controls.antiaim_fakelag.enabled, false);
      local set5 = ui.set;
      local freestanding2 = builtin_controls.antiaim.freestanding;
      local v24
      if enabled then
        v24 = freestanding;
      else
-- deobfuscated and skadooshed by mr pompieru
        v24 = enabled;
      end
      if v24 then
        v24 = "Default";
      end
      if not v24 then
        v24 = "-";
      end
      set5(freestanding2, v24);
      local set6 = ui.set;
-- deobfuscated and skadooshed by mr pompieru
      local freestanding_key = builtin_controls.antiaim.freestanding_key;
      if not enabled then
        freestanding = enabled;
      end
      if freestanding then
        freestanding = "Always on";
      end
      if not freestanding then
        freestanding = "On hotkey";
      end
-- deobfuscated and skadooshed by mr pompieru
      set6(freestanding_key, freestanding);
      antiaim_state.aa_name = "default";
      if cmd.in_attack == 1 then
        antiaim_state.shot_fired_time = globals.curtime();
      end
      arg2.on_ground = bit.band(tonumber(entity.get_prop(state.local_player, "m_fFlags")) or 0, 1) ~= 0;
      local velocity_x, velocity_y = entity.get_prop(state.local_player, "m_vecVelocity");
      arg2.velocity_y = velocity_y;
      arg2.velocity_x = velocity_x;
      arg2.velocity_x, arg2.velocity_y = tonumber(arg2.velocity_x) or 0, tonumber(arg2.velocity_y) or 0;
-- deobfuscated and skadooshed by mr pompieru
      arg2.speed = math.floor(math.sqrt(arg2.velocity_x * arg2.velocity_x + arg2.velocity_y * arg2.velocity_y));
      local v25 = 20 - 16 * (arg2.fake_yaw_jitter_speed * 0.01);
      arg2.jitter = math.fmod(globals.tickcount(), v25) >= v25 * 0.5;
      arg2.fakelag(cmd, arg2);
      if not enabled then
        return
      end
      arg2.set_aa_side(cmd, arg2);
      arg2.override_fake_yaw_in_air(cmd, arg2);
      if builtin_controls.antiaim.body_yaw_value then
-- deobfuscated and skadooshed by mr pompieru
        ui.set(builtin_controls.antiaim.body_yaw_value, 180 * antiaim_state.aa_side);
      end;
      ui.set(builtin_controls.antiaim.yaw_base, ui.get(settings.antiaim.yaw_base));
      if arg2.yaw_jitter_enabled then
        ui.set(builtin_controls.antiaim.yaw_jitter_value, math.floor(50 * (arg2.yaw_jitter_value * 0.01) + 0.5));
      end
      if arg2.speed <= 10 and arg2.standing_fake_yaw_override then
        if builtin_controls.antiaim.fake_yaw_limit_value then ui.set(builtin_controls.antiaim.fake_yaw_limit_value, ui.get(settings.antiaim.standing_fake_yaw_override_value)); end;
        arg2.dynamic_fake_yaw_enabled = false;
      end
-- deobfuscated and skadooshed by mr pompieru
      arg2:dynamic_fake_yaw();
      arg2.leg_jitter(cmd);
      arg2.epeek_helper(cmd, arg2);
      arg2.set_roll(cmd, arg2);
    end};
    window_state = {x = database.read("medusa_ui_x") or 100, y = database.read("medusa_ui_y") or 100, prev_x = x, prev_y = y, size_x = 110, size_y = 48, scaling = 1};
    overlay = {ui = function()
      local r, g, b = ui.get(settings.visuals.ui_colorpicker);
      local key_down = client.key_state(1);
      local mouse_x, mouse_y = ui.mouse_position();
-- deobfuscated and skadooshed by mr pompieru
      local v21 = math.floor((tonumber(entity.get_prop(state.local_player, "m_flPoseParameter", 11)) or 0.5) * 120) - 60;
      local clamp = helpers.clamp(v21, -60, 60);
      if ui.is_menu_open() then
        if window_state.x < mouse_x and mouse_x < window_state.x + window_state.size_x and window_state.y < mouse_y and (mouse_y < window_state.y + window_state.size_y and key_down) then
          window_state.x = mouse_x + window_state.prev_x;
          window_state.y = mouse_y + window_state.prev_y;
        end
        window_state.prev_x = window_state.x - mouse_x;
        window_state.prev_y = window_state.y - mouse_y;
      end
-- deobfuscated and skadooshed by mr pompieru
      renderer.gradient(window_state.x, window_state.y, window_state.size_x, window_state.size_y, 20, 20, 20, 50, 20, 20, 20, 0, false);
      renderer.rectangle(window_state.x, window_state.y, window_state.size_x, 1, r, g, b, 255);
      renderer.gradient(window_state.x, window_state.y, 1, window_state.size_y, r, g, b, 255, 20, 20, 20, 40, false);
      renderer.gradient(window_state.x + window_state.size_x, window_state.y, 1, window_state.size_y, r, g, b, 255, 20, 20, 20, 40, false);
      renderer.rectangle(window_state.x, window_state.y + window_state.size_y, window_state.size_x + 1, 1, 20, 20, 20, 40);
      local pulse = helpers.pulse(100, 100, 70, helpers);
      renderer.gradient(window_state.x, window_state.y, window_state.size_x, window_state.size_y, r, g, b, pulse, 20, 20, 20, 15, false);
      local text_w, text_h = renderer.measure_text(nil, "TEXT");
      local measure_text = renderer.measure_text(nil, "medusa");
      local measure_text2 = renderer.measure_text(nil, "aa: ");
-- deobfuscated and skadooshed by mr pompieru
      local x = window_state.x;
      local v22 = window_state.y + 2;
      renderer.text(x + window_state.size_x * 0.5 - measure_text * 0.5, v22, 255, 255, 255, 255, nil, 0, "medusa");
      local v23 = x + 4;
      local v24 = v22 + text_h;
      renderer.text(v23, v24, 255, 255, 255, 255, nil, 0, "aa:");
      renderer.text(v23 + measure_text2, v24, r, g, b, 255, nil, 0, antiaim_state.aa_name);
      if antiaim_state.aa_name ~= "none" then
        local v25 = antiaim_state.aa_side == 1 and "left" or "right";
        local measure_text3 = renderer.measure_text(nil, v25);
-- deobfuscated and skadooshed by mr pompieru
        local measure_text4 = renderer.measure_text(nil, "body ");
        local measure_text5 = renderer.measure_text(nil, tostring(clamp));
        local pulse2 = helpers.pulse(150, 100, 70, helpers);
        renderer.text(window_state.x + window_state.size_x - measure_text3 - 4, v24, 255, 255, 255, 255, nil, 0, v25);
        local v26 = v24 + text_h;
        renderer.text(v23, v26, 255, 255, 255, 255, nil, 0, "body");
        renderer.text(v23 + measure_text4, v26, r, g, b, 255, nil, 0, "yaw");
        renderer.text(window_state.x + window_state.size_x - measure_text5 - 4, v26, 255, 255, 255, 255, nil, 0, clamp);
        local v27 = v26 + text_h + 2;
        helpers.empty_rectangle(v23 + 1, v27, window_state.size_x - 10, 4, 20, 20, 20, 40, 1);
-- deobfuscated and skadooshed by mr pompieru
        local v28 = helpers.clamp(math.abs(clamp), 0, 57) / 57;
        renderer.gradient(v23 + 2, v27 + 1, (window_state.size_x - 11) * v28, 3, r, g, b, pulse2, 20, 20, 20, 150, true);
      end
    end, run = function(arg1)
      if not state.is_alive or not ui.get(settings.visuals.ui_enabled) then
        return
      end
      client.screen_size();
      arg1.scaling = ({["100%"] = 1, ["125%"] = 1.25, ["150%"] = 1.5, ["175%"] = 1.75, ["200%"] = 2})[builtin_controls.misc_settings.dpi_scale and ui.get(builtin_controls.misc_settings.dpi_scale)] or 1;
      arg1.ui();
-- deobfuscated and skadooshed by mr pompieru
      window_state.size_x = math.max(100, window_state.size_x);
      window_state.size_y = math.max(48, window_state.size_y);
    end};
  end
  local function on_paint()
    state.local_player = entity.get_local_player();
    state.is_alive = state.local_player ~= nil and entity.is_alive(state.local_player) or false;
    overlay:run();
  end
  local function on_paint_ui()
-- deobfuscated and skadooshed by mr pompieru
    local v9, v10, v11 = pairs(builtin_controls.antiaim);
    while true do
      local v12
      v11, v12 = v9(v10, v11);
      if v11 == nil then
        break
      end
      if v12 ~= nil then ui.set_visible(v12, false); end;
    end
    local v13, v14, v15 = pairs(builtin_controls.antiaim_fakelag);
-- deobfuscated and skadooshed by mr pompieru
    while true do
      local v16
      v15, v16 = v13(v14, v15);
      if v15 == nil then
        break
      end
      if v16 ~= nil then ui.set_visible(v16, false); end;
    end
    antiaim.antiaim_side_option = ui.get(settings.antiaim.fake_yaw_side);
    antiaim.dynamic_fake_yaw_enabled = ui.get(settings.antiaim.dynamic_fake_yaw);
-- deobfuscated and skadooshed by mr pompieru
    antiaim.yaw_jitter_enabled = ui.get(settings.antiaim.yaw_jitter);
    antiaim.standing_fake_yaw_override = ui.get(settings.antiaim.standing_fake_yaw_override);
    antiaim.air_fake_yaw_override = ui.get(settings.antiaim.air_fake_yaw_override);
    antiaim.dynamic_roll = ui.get(settings.antiaim.dynamic_roll);
    ui.set_visible(settings.antiaim.fake_yaw_side_key, antiaim.antiaim_side_option == "Manual");
    ui.set_visible(settings.antiaim.fake_yaw_side_jitter_value, antiaim.antiaim_side_option ~= "Manual");
    ui.set_visible(settings.antiaim.fake_yaw_body_value, not antiaim.dynamic_fake_yaw_enabled);
    ui.set_visible(settings.antiaim.dynamic_fake_yaw_value, antiaim.dynamic_fake_yaw_enabled);
    ui.set_visible(settings.antiaim.yaw_jitter_value, antiaim.yaw_jitter_enabled);
    ui.set_visible(settings.antiaim.fake_yaw_peek, antiaim.antiaim_side_option == "Automatic");
-- deobfuscated and skadooshed by mr pompieru
    ui.set_visible(settings.antiaim.standing_fake_yaw_override_value, antiaim.standing_fake_yaw_override);
    ui.set_visible(settings.antiaim.air_fake_yaw_override_value, antiaim.air_fake_yaw_override);
    ui.set_visible(settings.antiaim.air_fake_yaw_override_force_side, antiaim.air_fake_yaw_override);
    ui.set_visible(settings.antiaim.air_fake_yaw_override_clamp_yaw_jitter, antiaim.yaw_jitter_enabled and antiaim.air_fake_yaw_override);
    ui.set_visible(settings.antiaim.roll_value, not antiaim.dynamic_roll);
  end
  local function on_run_command()
  end
  local function on_setup_command(arg1)
    if state.local_player == nil or not state.is_alive then
-- deobfuscated and skadooshed by mr pompieru
      return
    end
    antiaim.run(arg1, antiaim);
  end
  local function on_aim_fire()
    antiaim_state.shot_fired_time = globals.curtime() + 0.1;
  end
  local function on_aim_miss()
  end
  local function on_round_prestart()
-- deobfuscated and skadooshed by mr pompieru
    antiaim_state.shot_fired_time = 0;
  end
  local function on_shutdown()
    local v9, v10, v11 = pairs(builtin_controls.antiaim);
    while true do
      local v12
      v11, v12 = v9(v10, v11);
      if v11 == nil then
        break
      end
-- deobfuscated and skadooshed by mr pompieru
      if v12 ~= nil then ui.set_visible(v12, true); end;
    end
    local v13, v14, v15 = pairs(builtin_controls.antiaim_fakelag);
    while true do
      local v16
      v15, v16 = v13(v14, v15);
      if v15 == nil then
        break
      end
      if v16 ~= nil then ui.set_visible(v16, true); end;
-- deobfuscated and skadooshed by mr pompieru
    end
    database.write("medusa_ui_x", window_state.x);
    database.write("medusa_ui_y", window_state.y);
    if builtin_controls.misc_settings.maxusrcmdprocessticks ~= nil and original_maxusrcmdprocessticks ~= nil then
      pcall(ui.set, builtin_controls.misc_settings.maxusrcmdprocessticks, original_maxusrcmdprocessticks)
    end
  end
  initialize()
  client.log("medusa loaded. BOOFED BY POMPIERU")
  client.set_event_callback("paint", on_paint)
-- deobfuscated and skadooshed by mr pompieru
  client.set_event_callback("paint_ui", on_paint_ui)
  client.set_event_callback("run_command", on_run_command)
  client.set_event_callback("setup_command", on_setup_command)
  client.set_event_callback("aim_fire", on_aim_fire)
  client.set_event_callback("aim_miss", on_aim_miss)
  client.set_event_callback("round_prestart", on_round_prestart)
  client.set_event_callback("shutdown", on_shutdown)
end
medusa_main()
