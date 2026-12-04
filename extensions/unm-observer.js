// ==UserScript==
// @name         unmatched.skidserver
// @namespace    urn:unmatched-skidserver:pompieru
// @version      69.69.69
// @author       Pompieru
// @description  boofed by Pompieru · v.69.69.69 browser edition
// @match        https://unmatched.gg/*
// @match        https://www.unmatched.gg/*
// @run-at       document-start
// @sandbox      raw
// @noframes
// @grant        unsafeWindow
// @grant        GM_info
// @grant        GM_getValue
// @grant        GM_setValue
// @grant        GM_deleteValue
// @grant        GM_listValues
// @grant        GM_xmlhttpRequest
// @grant        GM_addStyle
// @grant        GM_openInTab
// @grant        GM_setClipboard
// @grant        GM.getValue
// @grant        GM.setValue
// @grant        GM.listValues
// @grant        GM.notification
// @connect      api.unmatched.observer
// @connect      cdn.unmatched.observer
// @connect      me.unmatched.observer
// @connect      unmatched.gg
// @connect      www.unmatched.gg
// @connect      api.catchmail.io
// @connect      id.rappytv.com
// @connect      cdn.discordapp.com
// ==/UserScript==

/*
 * ================================================================
 *  unmatched.skidserver
 *  boofed by Pompieru
 * ================================================================
 *  Source: recovered Observer v4.72.28 client-side userscript.
 *  Port/adaptation: Pompieru branding and browser-local settings.
 *  The original Observer project/source retains its own attribution.
 *
 *  This is not a server-side licence or authorization bypass.
 *  Online Observer API requests still require valid credentials.
 *  No accounts, JWTs, cookies, licence keys or device IDs are faked.
 *  This build keeps original API URLs and authentication logic.
 *  See PATCH_MANIFEST.json for exact changed source regions.
 * ================================================================
 */
(function unmatchedSkidserverBrowserEntry() {
    if (window.top !== window.self) return;
    let begun = false;
    function launch() {
        if (begun || !document.documentElement) return;
        begun = true;
        if (typeof GM_getValue !== 'function' || typeof GM_xmlhttpRequest !== 'function') {
            console.error('[unmatched.skidserver] Required Tampermonkey APIs unavailable');
            return;
        }
        try {
// BEGIN PATCHED RECOVERED OBSERVER PAYLOAD
// ue-payload-protocol: credential-bridge-v1
// unmatched.observer — the app.
//
// Served to a licence by the API and evaluated by the loader. It has no
// metablock on purpose: it is not a script anybody installs.
// v4.72.28
((() => { var c = Object.defineProperty, d = (kl, km) => { for (var kn in km)
    c(kl, kn, { 'get': km[kn], 'enumerable': true }); }, e = '[ue]', f = { 'debug'(...kl) { if (false)
        console.debug(e, ...kl); }, 'info'(...kl) { if (false)
        console.info(e, ...kl); }, 'warn'(...kl) { console.warn(e, ...kl); }, 'error'(...kl) { console.error(e, ...kl); } }; function g() { try {
    if (typeof window !== 'undefined' && window._cf_chl_opt)
        return true;
    if (/[?&]__cf_chl_(?:tk|rt_tk|f_tk)=/.test(location.search))
        return true;
    if (document.querySelector("script[src*=\"/cdn-cgi/challenge-platform/\"]"))
        return true;
}
catch (kl) { } return false; } var i = "ue.", j = "__e:", k = '__pow_k'; async function l() { const kl = { 'repaired': 0, 'dropped': 0 }; let km = []; try {
    km = (typeof GM_listValues === 'function' ? GM_listValues() : []) || [];
}
catch (kp) {
    return kl;
} for (const kq of km) {
    if (kq !== "ue_payload" && kq !== 'ue_payload_meta')
        continue;
    try {
        if (typeof GM_deleteValue === 'function')
            GM_deleteValue(kq);
        else
            GM_setValue(kq, '');
        kl.dropped++;
    }
    catch (kr) { }
} const kn = km.filter(ks => typeof ks === "string" && ks.indexOf(i) === 0).filter(ks => { try {
    const kt = GM_getValue(ks, null);
    return typeof kt === "string" && kt.startsWith(j);
}
catch (ku) {
    return false;
} }); if (!kn.length)
    return kl; const ko = await m(); for (const ks of kn) {
    let kt;
    try {
        kt = GM_getValue(ks, null);
    }
    catch (ku) {
        continue;
    }
    if (ko)
        try {
            GM_setValue(ks, await n(ko, kt)), kl.repaired++;
            continue;
        }
        catch (kv) { }
    try {
        if (typeof GM_deleteValue === "function")
            GM_deleteValue(ks);
        else
            GM_setValue(ks, '');
        kl.dropped++;
    }
    catch (kw) { }
} return kl; } async function m() { try {
    const kl = localStorage.getItem(k);
    if (!kl)
        return null;
    return await crypto.subtle.importKey('raw', o(kl), 'AES-GCM', false, ['decrypt']);
}
catch (km) {
    return null;
} } async function n(kl, km) { const kn = o(km.slice(j.length)), ko = await crypto.subtle.decrypt({ 'name': "AES-GCM", 'iv': kn.slice(0, 12) }, kl, kn.slice(12)); return new TextDecoder().decode(ko); } function o(kl) { const km = atob(kl), kn = new Uint8Array(km.length); for (let ko = 0; ko < km.length; ko++)
    kn[ko] = km.charCodeAt(ko); return kn; } var p = {}; d(p, { 'ADJECTIVES': () => q, 'NOUNS': () => r, 'pick': () => w }); var q = Object.freeze(['aloof', "amber", "ashen", "bold", 'brassy', "brazen", 'breezy', "bright", "brisk", 'brittle', "bronze", 'burnished', 'calm', 'canny', 'chalky', "charred", "chilly", "cloudy", "copper", "corroded", "crafty", "crimson", "daring", "darting", "dazzling", "distant", "dogged", "drowsy", 'dusty', "faraway", 'fearless', 'fleeting', 'flinty', "foggy", "forged", "frosted", "frosty", 'frozen', 'gentle', "giant", "gilded", 'glacial', "glassy", 'gleaming', 'glinting', "glossy", 'glowing', "grainy", "gritty", 'gruff', 'guarded', "gusty", "hasty", "haughty", 'hollow', 'humble', 'indigo', 'iron', "ivory", 'lacquered', "leaden", 'lively', "lofty", 'luminous', "marble", "matte", "meek", "mellow", 'misty', 'molten', 'moody', 'moonlit', "mossy", "nimble", "ochre", 'overcast', "placid", 'polished', "quick", "quiet", 'racing', "radiant", "rapid", "reckless", "resolute", 'restless', "reticent", "rowdy", 'rushing', 'russet', 'rusted', 'sandy', 'satin', "scuffed", 'serene', "sheer", "shining", "shrewd", 'silent', "silken", 'silky', "silver", 'slate', 'sly', 'smooth', 'snowy', "soaring", "solemn", 'sprawling', 'starlit', "steadfast", 'steady', "steely", "steep", 'stern', "stoic", "stormy", "stubborn", "sudden", "sullen", "sunlit", "surly", 'sweeping', 'swift', 'tarnished', 'tawny', "tempered", "towering", 'unruly', "valiant", "vast", 'velvet', "vivid", "wary", 'weary', "weathered", 'wily', "windy", "wintry", 'woven']), r = Object.freeze(['abacus', 'adder', "albatross", 'almanac', "antelope", 'armadillo', "asteroid", 'auger', "aurora", "axle", "barometer", "barracuda", 'basalt', 'bedrock', 'bellows', "bison", 'boiler', "breeze", 'buoy', "buzzard", 'caliper', 'caribou', 'cascade', "cauldron", 'chameleon', 'chisel', 'clamp', "cliff", 'cobra', "cogwheel", "condor", "coyote", "crane", 'crater', "crescent", "crocodile", "crucible", "cyclone", "daybreak", "downpour", "dune", "dynamo", "eagle", "eclipse", "egret", 'estuary', 'filament', "finch", "flurry", "flywheel", 'forge', "frost", "furnace", "gale", 'gazelle', "gearbox", 'gecko', 'geyser', 'girder', "glacier", "gorge", "granite", "gravel", 'grizzly', 'grouse', "gust", 'gyroscope', "hailstorm", 'hammer', "harrier", "hawk", "hoist", "horizon", "hornbill", 'hourglass', 'hyena', "ibex", 'iceberg', 'icicle', "iguana", 'inkwell', 'jackal', "jackdaw", 'kiln', 'ladder', 'lagoon', 'lamp', 'lark', 'lathe', 'lattice', "lemur", 'leopard', "lever", "loom", 'lynx', "macaw", "magnet", "mallard", "mallet", 'mamba', 'marmot', "marten", "meadow", 'meerkat', 'meteor', 'metronome', "midnight", 'mirror', 'mist', 'mongoose', "monsoon", "moonlight", "moose", "narwhal", "nebula", 'nightfall', 'oasis', "ocelot", "orca", "oryx", 'osprey', "pelican", 'pendulum', "penguin", "pheasant", "plateau", "porcupine", 'prairie', "prism", "puffin", "pulley", "quail", "quill", 'raincloud', "raindrop", "raven", "ravine", "ridge", 'rivet', 'rudder', 'sandbar', "shovel", 'shrike', "skyline", "sleet", "snowdrift", "snowfall", "solstice", 'sparrow', 'spindle', "sprocket", "squall", 'stag', "stardust", 'starlight', 'starling', "stencil", 'stingray', "stoat", 'stork', "summit", "sunbeam", "sundial", "sunrise", "sunspot", "telescope", "tempest", "thunder", 'tiller', "torch", "torrent", "tortoise", "toucan", "trestle", "trowel", "turbine", 'twilight', "twister", "typhoon", "valley", 'valve', "vulture", "walrus", 'weasel', 'whirlwind', "winch", "wolf", "wombat", 'wren', "wrench", "zenith"]), s = kl => kl.charAt(0).toUpperCase() + kl.slice(1), u = kl => kl[Math.floor(Math.random() * kl.length)], v = (kl, km) => km.indexOf(kl.slice(0, 4)) >= 0 || kl.indexOf(km.slice(0, 4)) >= 0; function w(kl) { const km = String(kl || ''); let kn = ''; for (let ko = 0; ko < 12; ko++) {
    const kp = u(q), kq = u(r);
    if (v(kp, kq))
        continue;
    kn = s(kp) + s(kq);
    if (kn !== km)
        return kn;
} return kn || s(u(q)) + s(u(r)); } var z = {}; d(z, { 'DEFAULTS': () => bP, 'announcement': () => bT, 'clearLicensed': () => bY, 'config': () => bR, 'feature': () => bS, 'init': () => bU, 'refresh': () => bW, 'refreshPublic': () => bV }); function A(kl, km) { if (typeof km !== "function")
    throw new Error(kl + " is not granted — add it to the metablock"); return km; } function B(kl, km = null) { try {
    const kn = A("GM_getValue", GM_getValue)(kl, null);
    return kn === null || kn === void 0 ? km : kn;
}
catch {
    return km;
} } function D(kl, km) { try {
    if (typeof km === "string" || typeof km === 'number' || typeof km === "boolean") {
        let kn;
        try {
            kn = GM_getValue(kl, void 0);
        }
        catch {
            kn = void 0;
        }
        if (kn === km)
            return true;
    }
    return A("GM_setValue", GM_setValue)(kl, km), true;
}
catch {
    return false;
} } function F(kl) { try {
    A("GM_deleteValue", GM_deleteValue)(kl);
}
catch {
    D(kl, null);
} } function H(kl, km = null) { const kn = B(kl, null); if (typeof kn !== "string")
    return km; try {
    return JSON.parse(kn);
}
catch {
    return km;
} } function J(kl, km) { return D(kl, JSON.stringify(km)); } function K(kl) { return new Promise((km, kn) => { let ko; try {
    ko = A("GM_xmlhttpRequest", GM_xmlhttpRequest);
}
catch (kp) {
    kn(kp);
    return;
} ko({ 'method': kl.method || "GET", 'url': kl.url, 'headers': kl.headers || {}, 'data': kl.body, 'timeout': kl.timeout ?? 15000, 'onload': kq => km({ 'status': kq.status, 'text': kq.responseText, 'headers': kq.responseHeaders || '' }), 'onerror': () => kn(new Error('network\x20error:\x20' + kl.url)), 'ontimeout': () => kn(new Error("timeout: " + kl.url)), 'onabort': () => kn(new Error("aborted: " + kl.url)) }); }); } function O(kl, km = true) { try {
    return A("GM_openInTab", GM_openInTab)(kl, { 'active': km, 'insert': true }), true;
}
catch {
    return window.open(kl, '_blank', "noopener") !== null;
} } async function Q(kl) { const km = await R(kl); let kn = ''; const ko = 32768; for (let kp = 0; kp < km.length; kp += ko) {
    kn += String.fromCharCode.apply(null, km.subarray(kp, kp + ko));
} return btoa(kn); } async function R(kl) { if (kl instanceof ArrayBuffer)
    return new Uint8Array(kl); if (ArrayBuffer.isView(kl))
    return new Uint8Array(kl.buffer, kl.byteOffset, kl.byteLength); return new Uint8Array(await kl.arrayBuffer()); } function S() { try {
    return Boolean(typeof GM_info === 'object' && GM_info && GM_info.app);
}
catch (kl) {
    return false;
} } function T() { try {
    if (typeof window === 'undefined' || !S())
        return 0;
    const kl = Number(window.__ue_shell_v);
    return Number.isFinite(kl) && kl > 0 ? kl : 1;
}
catch (km) {
    return 0;
} } function U() { return T() >= 2; } function V(kl) { let km = ''; try {
    const kp = typeof GM_info === "object" && GM_info ? GM_info.app : null;
    km = kp && kp.version || '';
}
catch (kq) {
    return false;
} if (!km)
    return false; const kn = String(kl).split('.').map(kr => parseInt(kr, 10)), ko = String(km).split('.').map(kr => parseInt(kr, 10)); for (let kr = 0; kr < kn.length; kr++) {
    const ks = ko[kr];
    if (!Number.isFinite(ks) || !Number.isFinite(kn[kr]))
        return false;
    if (ks > kn[kr])
        return true;
    if (ks < kn[kr])
        return false;
} return true; } var X = 'https://api.unmatched.observer', Y = class extends Error {
    constructor(kl, km, kn) { super(kn + '\x20returned\x20' + kl), this.name = "ApiError", this.status = kl, this.body = km; }
}; async function Z(kl, { method: method = 'GET', body: km, headers: headers = {}, timeout: kn, raw: raw = false, transport: ko = K } = {}) { const kp = X + kl, kq = { 'Accept': 'application/json', ...headers }, kr = a5(km); km !== void 0 && !kr && (kq['Content-Type'] = "application/json"); let ks = km === void 0 ? void 0 : kr ? km : JSON.stringify(km); kr && S() && !U() && (ks = await Q(km), kq["Content-Type"] = "application/octet-stream", kq[a4] = "base64"); const kt = await ko({ 'method': method, 'url': kp, 'headers': kq, 'body': ks, 'timeout': kn }); if (kt.status === 304)
    return { 'status': 304, 'data': null, 'text': '', 'headers': kt.headers || '', 'etag': a3(kt.headers) }; if (raw) {
    if (kt.status < 200 || kt.status >= 300)
        throw new Y(kt.status, a2(kt.text), kl);
    return { 'status': kt.status, 'text': kt.text || '', 'headers': kt.headers || '', 'etag': a3(kt.headers) };
} let ku = null; if (kt.text)
    try {
        ku = JSON.parse(kt.text);
    }
    catch {
        f.warn(kl + '\x20returned\x20a\x20non-JSON\x20body');
    } if (kt.status < 200 || kt.status >= 300)
    throw new Y(kt.status, ku, kl); return { 'status': kt.status, 'data': ku, 'etag': a3(kt.headers) }; } var a0 = (kl, km) => Z(kl, { ...km, 'method': 'GET' }), a1 = (kl, km, kn) => Z(kl, { ...kn, 'method': 'POST', 'body': km }); function a2(kl) { if (!kl)
    return null; try {
    return JSON.parse(kl);
}
catch {
    return null;
} } function a3(kl) { const km = /^etag:\s*(.+)$/im.exec(kl || ''); return km ? km[1].trim() : null; } var a4 = "X-UE-Body-Encoding"; function a5(kl) { if (!kl || typeof kl !== 'object')
    return false; if (typeof ArrayBuffer !== "undefined") {
    if (kl instanceof ArrayBuffer)
        return true;
    if (ArrayBuffer.isView(kl))
        return true;
} return typeof kl.size === 'number' && typeof kl.arrayBuffer === "function"; } var a6 = {}; d(a6, { 'authed': () => aH, 'claimInstall': () => aC, 'installId': () => as, 'me': () => aI, 'redeem': () => aJ, 'refresh': () => aF, 'revision': () => aj, 'signIn': () => az, 'signOut': () => ax, 'signedIn': () => av, 'subscribeAuth': () => ak, 'tier': () => ay, 'tokens': () => au }); var a7 = "https://api.unmatched.observer"; function a8() { try {
    const kl = typeof GM_info === 'object' && GM_info ? GM_info.app : null;
    return kl?.["authBridge"] === 1 && typeof window.__TAURI_INTERNALS__?.["invoke"] === "function";
}
catch {
    return false;
} } function a9() { try {
    const kl = GM_info.app.auth;
    return { 'signed_in': kl?.['signed_in'] === true, 'tier': String(kl?.["tier"] || 'free') };
}
catch {
    return { 'signed_in': false, 'tier': "free" };
} } function aa(kl, km = {}) { if (!a8())
    return Promise.reject(new Error("desktop auth bridge is unavailable")); return window.__TAURI_INTERNALS__.invoke(kl, km); } async function ab({ method: kl, url: km, headers: kn, body: ko, timeout: kp }) { const kq = new URL(km); if (kq.origin !== a7)
    throw new Error('desktop\x20auth\x20requests\x20require\x20the\x20fixed\x20API\x20origin'); const kr = ac(ko), ks = await aa('auth_request', { 'request': { 'method': kl, 'path': kq.pathname + kq.search, 'headers': kn, 'body': kr ? null : ko ?? null, 'bodyB64': kr ? await Q(ko) : null, 'timeoutMs': kp ?? null } }); return { 'status': ks.status, 'text': ks.body || '', 'headers': ks.headers || '' }; } function ac(kl) { if (!kl || typeof kl !== 'object')
    return false; if (typeof ArrayBuffer !== "undefined") {
    if (kl instanceof ArrayBuffer || ArrayBuffer.isView(kl))
        return true;
} return typeof kl.size === "number" && typeof kl.arrayBuffer === "function"; } var ad = null, ae = 0, af = 0, ag = null, ah = new Set(); function ai(kl = false) { const km = { 'signedIn': Boolean(av()), 'tier': String(ay() || 'free') }, kn = ag !== null && (ag.signedIn !== km.signedIn || ag.tier !== km.tier); ag = km; if (!kl && !kn)
    return; if (kl)
    af++; ae++; for (const ko of [...ah]) {
    try {
        ko({ 'revision': ae, ...km });
    }
    catch {
        f.warn("session status listener failed");
    }
} } function aj() { return ai(), ae; } function ak(kl) { if (typeof kl !== 'function')
    return () => { }; return ai(), ah.add(kl), () => { ah.delete(kl); }; } function al() { if (!ad)
    ad = a9(); return ad; } function am(kl, km = 'free', kn = false) { ai(), ad = { 'signed_in': Boolean(kl), 'tier': String(km || "free") }, ai(kn); } var an = "ue.install_id", ao = "ue.tokens", ap = 60000, aq = Symbol.for("ue.session.refresh"), ar = /^[a-zA-Z0-9_-]{16,64}$/; function as() { const kl = B(an, null); if (typeof kl === "string" && ar.test(kl))
    return kl; kl !== null && kl !== void 0 && f.warn("stored install id is unusable, generating a new one", { 'type': typeof kl, 'length': typeof kl === "string" ? kl.length : void 0 }); const km = at(24); return D(an, km), km; } function at(kl) { const km = new Uint8Array(kl); try {
    crypto.getRandomValues(km);
}
catch {
    for (let kn = 0; kn < km.length; kn++)
        km[kn] = Math.floor(Math.random() * 256);
} return Array.from(km, ko => ko.toString(16).padStart(2, '0')).join(''); } function au() { if (a8())
    return null; return H(ao, null); } function av() { if (a8())
    return al().signed_in; const kl = au(); return Boolean(kl && kl.refresh_token); } function aw(kl, km = false) { ai(), J(ao, { 'access_token': kl.access_token, 'refresh_token': kl.refresh_token, 'expires_at_ms': (kl.expires_at ?? 0) * 1000, 'tier': kl.tier || "free" }), ai(km); } function ax() { if (a8()) {
    am(false, 'free', true), aa('auth_logout').catch(km => f.warn('desktop\x20sign-out\x20failed', km));
    return;
} const kl = au(); ai(), F(ao), ai(true), kl?.["refresh_token"] && a1("/v1/auth/logout", { 'refresh_token': kl.refresh_token }).catch(() => { }); } function ay() { if (a8())
    return al().tier; return au()?.["tier"] || 'free'; } async function az({ onLimit: kl, cancelled: km } = {}) { if (a8())
    return aA({ 'onLimit': kl, 'cancelled': km }); const kn = await a1("/v1/auth/start", { 'install_id': as() }), { state: ko, url: kp } = kn.data; O(kp, true); const kq = await aD(ko, { 'cancelled': km }); if (kq.status === 'ok')
    return aw(kq, true), { 'status': 'ok', 'tier': kq.tier }; if (kq.status === 'install_limit') {
    if (!kl)
        return { 'status': "install_limit" };
    const kr = await kl(kq.claim_ticket);
    if (!kr)
        return { 'status': 'install_limit' };
    return aC(kq.claim_ticket);
} return kq; } async function aA({ onLimit: kl, cancelled: km }) { const kn = await aa('auth_start', { 'installId': as() }); if (kn.status !== 200)
    throw new Y(kn.status, kn.data, '/v1/auth/start'); const ko = await aB({ 'cancelled': km }); if (ko.status === 'ok')
    return am(true, ko.tier, true), { 'status': 'ok', 'tier': ko.tier }; if (ko.status === 'install_limit') {
    if (!kl || !await kl())
        return { 'status': "install_limit" };
    return aC();
} return ko; } async function aB({ timeoutMs: timeoutMs = 10 * 60000, intervalMs: intervalMs = 2000, cancelled: kl } = {}) { const km = Date.now() + timeoutMs; while (Date.now() < km) {
    if (kl?.())
        return { 'status': "cancelled" };
    const kn = await aa('auth_poll');
    if (kn.status === 200)
        return kn.data;
    if (kn.status !== 202)
        throw new Y(kn.status, kn.data, "/v1/auth/poll");
    await aK(intervalMs);
} return { 'status': "timeout" }; } async function aC(kl) { if (a8()) {
    const km = await aa('auth_claim');
    if (km.status === 429)
        return { 'status': 'claim_cooldown', 'retryAfterSec': km.data?.['retry_after_sec'] };
    if (km.status !== 200)
        throw new Y(km.status, km.data, "/v1/auth/claim");
    return am(true, km.data?.["tier"], true), { 'status': 'ok', 'tier': km.data?.["tier"] };
} try {
    const kn = await a1("/v1/auth/claim", { 'claim_ticket': kl });
    return aw(kn.data, true), { 'status': 'ok', 'tier': kn.data.tier };
}
catch (ko) {
    if (ko instanceof Y && ko.status === 429)
        return { 'status': "claim_cooldown", 'retryAfterSec': ko.body?.['retry_after_sec'] };
    throw ko;
} } async function aD(kl, { timeoutMs: timeoutMs = 10 * 60000, intervalMs: intervalMs = 2000, cancelled: km } = {}) { const kn = Date.now() + timeoutMs, ko = () => { try {
    return Boolean(km && km());
}
catch (kp) {
    return false;
} }; while (Date.now() < kn) {
    if (ko())
        return { 'status': "cancelled" };
    const kp = await a1('/v1/auth/poll', { 'state': kl });
    if (kp.status === 200 && kp.data)
        return kp.data;
    await aK(intervalMs);
} return { 'status': "timeout" }; } function aE() { const kl = typeof GM_info === 'object' && GM_info ? GM_info.app : null; return kl && kl.machine || ''; } function aF() { const kl = globalThis; if (kl[aq])
    return kl[aq]; const km = aG().finally(() => { if (kl[aq] === km)
    kl[aq] = null; }); return kl[aq] = km, km; } async function aG() { const kl = aj(), km = af; if (a8())
    try {
        const ko = await aa("auth_refresh");
        if (aj() !== kl)
            return av();
        return am(ko.signed_in, ko.tier), ko.signed_in;
    }
    catch (kp) {
        if (aj() !== kl)
            return av();
        return f.warn("desktop refresh failed", kp), false;
    } const kn = au(); if (!kn?.['refresh_token'])
    return false; try {
    const kq = await a1("/v1/auth/refresh", { 'refresh_token': kn.refresh_token, 'machine': aE() }), kr = au();
    if (af !== km || kr?.["refresh_token"] && kr.refresh_token !== kn.refresh_token)
        return Boolean(kr?.["refresh_token"]);
    return aw(kq.data), true;
}
catch (ks) {
    if (af !== km)
        return av();
    if (ks instanceof Y && ks.status === 401) {
        const kt = au();
        if (kt?.["refresh_token"] && kt.refresh_token !== kn.refresh_token)
            return true;
        return f.info("session is no longer valid"), ai(), F(ao), ai(), false;
    }
    return f.warn("refresh failed", ks), false;
} } async function aH(kl, km = {}) { if (a8()) {
    const kp = aj();
    try {
        return await Z(kl, { ...km, 'transport': ab });
    }
    catch (kq) {
        aj() === kp && kq instanceof Y && kq.status === 401 && kq.body?.['error'] === "not_signed_in" && am(false);
        throw kq;
    }
} let kn = au(); if (!kn?.["access_token"])
    throw new Y(401, { 'error': 'not_signed_in' }, kl); if (kn.expires_at_ms && Date.now() > kn.expires_at_ms - ap) {
    if (await aF())
        kn = au();
} const ko = kr => ({ ...km, 'headers': { ...km.headers || {}, 'Authorization': "Bearer " + kr } }); try {
    return await Z(kl, ko(kn.access_token));
}
catch (kr) {
    const ks = kr instanceof Y && kr.status === 401 && kr.body?.['error'] === 'token_expired';
    if (!ks)
        throw kr;
    if (!await aF())
        throw kr;
    return Z(kl, ko(au().access_token));
} } async function aI() { const kl = await aH("/v1/me"); return kl.data; } async function aJ(kl) { try {
    const km = await aH("/v1/license/redeem", { 'method': 'POST', 'body': { 'code': String(kl || '') } });
    try {
        await aF();
    }
    catch (kn) {
        f.warn("refresh after redeem failed", kn);
    }
    return { 'status': 'ok', ...km.data };
}
catch (ko) {
    if (ko instanceof Y)
        return { 'status': ko.body?.['error'] || 'error' };
    return f.warn('redeem\x20failed', ko), { 'status': "error" };
} } function aK(kl) { return new Promise(km => setTimeout(km, kl)); } var aL = { 'p': 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffedn, 'n': 0x1000000000000000000000000000000014def9dea2f79cd65812631a5cf5d3edn, 'h': 0x8n, 'a': 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffecn, 'd': 0x52036cee2b6ffe738cc740797779e89800700a4d4141d8ab75eb4dca135978a3n, 'Gx': 0x216936d3cd6e53fec0a4e231fdd6dc5c692cc7609525a7b2c9562d608f25d51an, 'Gy': 0x6666666666666666666666666666666666666666666666666666666666666658n }, { p: aM, n: aN, Gx: aO, Gy: aP, a: aQ, d: aR } = aL, aS = 0x8n, aT = 32, aU = 64, aV = (kl = '') => { throw new Error(kl); }, aW = kl => typeof kl === "bigint", aX = kl => typeof kl === 'string', aY = kl => kl instanceof Uint8Array || ArrayBuffer.isView(kl) && kl.constructor.name === 'Uint8Array', aZ = (kl, km) => !aY(kl) || typeof km === 'number' && km > 0 && kl.length !== km ? aV("Uint8Array expected") : kl, b0 = kl => new Uint8Array(kl), b1 = kl => Uint8Array.from(kl), b2 = (kl, km) => kl.toString(16).padStart(km, '0'), b3 = kl => Array.from(aZ(kl)).map(km => b2(km, 2)).join(''), b4 = { '_0': 48, '_9': 57, 'A': 65, 'F': 70, 'a': 97, 'f': 102 }, b5 = kl => { if (kl >= b4._0 && kl <= b4._9)
    return kl - b4._0; if (kl >= b4.A && kl <= b4.F)
    return kl - (b4.A - 10); if (kl >= b4.a && kl <= b4.f)
    return kl - (b4.a - 10); return; }, b6 = kl => { const km = "hex invalid"; if (!aX(kl))
    return aV(km); const kn = kl.length, ko = kn / 2; if (kn % 2)
    return aV(km); const kp = b0(ko); for (let kq = 0, kr = 0; kq < ko; kq++, kr += 2) {
    const ks = b5(kl.charCodeAt(kr)), kt = b5(kl.charCodeAt(kr + 1));
    if (ks === void 0 || kt === void 0)
        return aV(km);
    kp[kq] = ks * 16 + kt;
} return kp; }, b7 = (kl, km) => aZ(aX(kl) ? b6(kl) : b1(aZ(kl)), km), b8 = () => globalThis?.['crypto'], b9 = () => b8()?.["subtle"] ?? aV('crypto.subtle\x20must\x20be\x20defined'), ba = (...kl) => { const km = b0(kl.reduce((ko, kp) => ko + aZ(kp).length, 0)); let kn = 0; return kl.forEach(ko => { km.set(ko, kn), kn += ko.length; }), km; }, bb = (kl = aT) => { const km = b8(); return km.getRandomValues(b0(kl)); }, bc = BigInt, bd = (kl, km, kn, ko = "bad number: out of range") => aW(kl) && km <= kl && kl < kn ? kl : aV(ko), be = (kl, km = aM) => { const kn = kl % km; return kn >= 0x0n ? kn : km + kn; }, bf = kl => be(kl, aN), bg = (kl, km) => { if (kl === 0x0n || km <= 0x0n)
    aV('no\x20inverse\x20n=' + kl + '\x20mod=' + km); let kn = be(kl, km), ko = km, kp = 0x0n, kq = 0x1n, kr = 0x1n, ks = 0x0n; while (kn !== 0x0n) {
    const kt = ko / kn, ku = ko % kn, kv = kp - kr * kt, kw = kq - ks * kt;
    ko = kn, kn = ku, kp = kr, kq = ks, kr = kv, ks = kw;
} return ko === 0x1n ? be(kp, km) : aV("no inverse"); }, bh = kl => kl instanceof bj ? kl : aV('Point\x20expected'), bi = 0x2n ** 0x100n, bj = class kl {
    static ["BASE"];
    static ["ZERO"];
    ['ex'];
    ['ey'];
    ['ez'];
    ['et'];
    constructor(km, kn, ko, kp) { const kq = bi; this.ex = bd(km, 0x0n, kq), this.ey = bd(kn, 0x0n, kq), this.ez = bd(ko, 0x1n, kq), this.et = bd(kp, 0x0n, kq), Object.freeze(this); }
    static ["fromAffine"](km) { return new kl(km.x, km.y, 0x1n, be(km.x * km.y)); }
    static ["fromBytes"](km, kn = false) { const ko = aR, kp = b1(aZ(km, aT)), kq = km[31]; kp[31] = kq & ~128; const kr = bn(kp), ks = kn ? bi : aM; bd(kr, 0x0n, ks); const kt = be(kr * kr), ku = be(kt - 0x1n), kv = be(ko * kt + 0x1n); let { isValid: kw, value: kx } = br(ku, kv); if (!kw)
        aV("bad point: y not sqrt"); const ky = (kx & 0x1n) === 0x1n, kz = (kq & 128) !== 0; if (!kn && kx === 0x0n && kz)
        aV('bad\x20point:\x20x==0,\x20isLastByteOdd'); if (kz !== ky)
        kx = be(-kx); return new kl(kx, kr, 0x1n, be(kx * kr)); }
    ['assertValidity']() { const km = aQ, kn = aR, ko = this; if (ko.is0())
        throw new Error("bad point: ZERO"); const { ex: kp, ey: kq, ez: kr, et: ks } = ko, kt = be(kp * kp), ku = be(kq * kq), kv = be(kr * kr), kw = be(kv * kv), kx = be(kt * km), ky = be(kv * be(kx + ku)), kz = be(kw + be(kn * be(kt * ku))); if (ky !== kz)
        throw new Error("bad point: equation left != right (1)"); const kA = be(kp * kq), kB = be(kr * ks); if (kA !== kB)
        throw new Error('bad\x20point:\x20equation\x20left\x20!=\x20right\x20(2)'); return this; }
    ['equals'](km) { const { ex: kn, ey: ko, ez: kp } = this, { ex: kq, ey: kr, ez: ks } = bh(km), kt = be(kn * ks), ku = be(kq * kp), kv = be(ko * ks), kw = be(kr * kp); return kt === ku && kv === kw; }
    ["is0"]() { return this.equals(bl); }
    ['negate']() { return new kl(be(-this.ex), this.ey, this.ez, be(-this.et)); }
    ['double']() { const { ex: km, ey: kn, ez: ko } = this, kp = aQ, kq = be(km * km), kr = be(kn * kn), ks = be(0x2n * be(ko * ko)), kt = be(kp * kq), ku = km + kn, kv = be(be(ku * ku) - kq - kr), kw = kt + kr, kx = kw - ks, ky = kt - kr, kz = be(kv * kx), kA = be(kw * ky), kB = be(kv * ky), kC = be(kx * kw); return new kl(kz, kA, kC, kB); }
    ["add"](km) { const { ex: kn, ey: ko, ez: kp, et: kq } = this, { ex: kr, ey: ks, ez: kt, et: ku } = bh(km), kv = aQ, kw = aR, kx = be(kn * kr), ky = be(ko * ks), kz = be(kq * kw * ku), kA = be(kp * kt), kB = be((kn + ko) * (kr + ks) - kx - ky), kC = be(kA - kz), kD = be(kA + kz), kE = be(ky - kv * kx), kF = be(kB * kC), kG = be(kD * kE), kH = be(kB * kE), kI = be(kC * kD); return new kl(kF, kG, kI, kH); }
    ['multiply'](km, kn = true) { if (!kn && (km === 0x0n || this.is0()))
        return bl; bd(km, 0x1n, aN); if (km === 0x1n)
        return this; if (this.equals(bk))
        return bG(km).p; let ko = bl, kp = bk; for (let kq = this; km > 0x0n; kq = kq.double(), km >>= 0x1n) {
        if (km & 0x1n)
            ko = ko.add(kq);
        else {
            if (kn)
                kp = kp.add(kq);
        }
    } return ko; }
    ["toAffine"]() { const { ex: km, ey: kn, ez: ko } = this; if (this.equals(bl))
        return { 'x': 0x0n, 'y': 0x1n }; const kp = bg(ko, aM); if (be(ko * kp) !== 0x1n)
        aV('invalid\x20inverse'); return { 'x': be(km * kp), 'y': be(kn * kp) }; }
    ["toBytes"]() { const { x: km, y: kn } = this.assertValidity().toAffine(), ko = bm(kn); return ko[31] |= km & 0x1n ? 128 : 0, ko; }
    ['toHex']() { return b3(this.toBytes()); }
    ['clearCofactor']() { return this.multiply(bc(aS), false); }
    ['isSmallOrder']() { return this.clearCofactor().is0(); }
    ['isTorsionFree']() { let km = this.multiply(aN / 0x2n, false).double(); if (aN % 0x2n)
        km = km.add(this); return km.is0(); }
    static ["fromHex"](km, kn) { return kl.fromBytes(b7(km), kn); }
    get ['x']() { return this.toAffine().x; }
    get ['y']() { return this.toAffine().y; }
    ["toRawBytes"]() { return this.toBytes(); }
}, bk = new bj(aO, aP, 0x1n, be(aO * aP)), bl = new bj(0x0n, 0x1n, 0x1n, 0x0n); bj.BASE = bk, bj.ZERO = bl; var bm = km => b6(b2(bd(km, 0x0n, bi), aU)).reverse(), bn = km => bc('0x' + b3(b1(aZ(km)).reverse())), bo = (km, kn) => { let ko = km; while (kn-- > 0x0n) {
    ko *= ko, ko %= aM;
} return ko; }, bp = km => { const kn = km * km % aM, ko = kn * km % aM, kp = bo(ko, 0x2n) * ko % aM, kq = bo(kp, 0x1n) * km % aM, kr = bo(kq, 0x5n) * kq % aM, ks = bo(kr, 0xan) * kr % aM, kt = bo(ks, 0x14n) * ks % aM, ku = bo(kt, 0x28n) * kt % aM, kv = bo(ku, 0x50n) * ku % aM, kw = bo(kv, 0x50n) * ku % aM, kx = bo(kw, 0xan) * kr % aM, ky = bo(kx, 0x2n) * km % aM; return { 'pow_p_5_8': ky, 'b2': ko }; }, bq = 0x2b8324804fc1df0b2b4d00993dfbd7a72f431806ad2fe478c4ee1b274a0ea0b0n, br = (km, kn) => { const ko = be(kn * kn * kn), kp = be(ko * ko * kn), kq = bp(km * kp).pow_p_5_8; let kr = be(km * ko * kq); const ks = be(kn * kr * kr), kt = kr, ku = be(kr * bq), kv = ks === km, kw = ks === be(-km), kx = ks === be(-km * bq); if (kv)
    kr = kt; if (kw || kx)
    kr = ku; if ((be(kr) & 0x1n) === 0x1n)
    kr = be(-kr); return { 'isValid': kv || kw, 'value': kr }; }, bs = km => bf(bn(km)), bt = (...km) => by.sha512Async(...km), bu = km => bt(km.hashable).then(km.finish), bv = { 'zip215': true }, bw = (km, kn, ko, kp = bv) => { km = b7(km, aU), kn = b7(kn), ko = b7(ko, aT); const { zip215: kq } = kp; let kr, ks, kt, ku, kv = Uint8Array.of(); try {
    kr = bj.fromHex(ko, kq), ks = bj.fromHex(km.slice(0, aT), kq), kt = bn(km.slice(aT, aU)), ku = bk.multiply(kt, false), kv = ba(ks.toBytes(), kr.toBytes(), kn);
}
catch (kx) { } const kw = ky => { if (ku == null)
    return false; if (!kq && kr.isSmallOrder())
    return false; const kz = bs(ky), kA = ks.add(kr.multiply(kz, false)); return kA.add(ku.negate()).clearCofactor().is0(); }; return { 'hashable': kv, 'finish': kw }; }, bx = async (km, kn, ko, kp = bv) => bu(bw(km, kn, ko, kp)), by = { 'sha512Async': async (...km) => { const kn = b9(), ko = ba(...km); return b0(await kn.digest('SHA-512', ko.buffer)); }, 'sha512Sync': void 0, 'bytesToHex': b3, 'hexToBytes': b6, 'concatBytes': ba, 'mod': be, 'invert': bg, 'randomBytes': bb }, bz = 8, bA = 256, bB = Math.ceil(bA / bz) + 1, bC = 2 ** (bz - 1), bD = () => { const km = []; let kn = bk, ko = kn; for (let kp = 0; kp < bB; kp++) {
    ko = kn, km.push(ko);
    for (let kq = 1; kq < bC; kq++) {
        ko = ko.add(kn), km.push(ko);
    }
    kn = ko.double();
} return km; }, bE = void 0, bF = (km, kn) => { const ko = kn.negate(); return km ? ko : kn; }, bG = km => { const kn = bE || (bE = bD()); let ko = bl, kp = bk; const kq = 2 ** bz, kr = kq, ks = bc(kq - 1), kt = bc(bz); for (let ku = 0; ku < bB; ku++) {
    let kv = Number(km & ks);
    km >>= kt;
    kv > bC && (kv -= kr, km += 0x1n);
    const kw = ku * bC, kx = kw, ky = kw + Math.abs(kv) - 1, kz = ku % 2 !== 0, kA = kv < 0;
    kv === 0 ? kp = kp.add(bF(kz, kn[kx])) : ko = ko.add(bF(kA, kn[ky]));
} return { 'p': ko, 'f': kp }; }, bH = 'NMhETLHzNyYebVQc/P+i2W6eAADPaGN/IX1y12ZmsJ8=', bI = null; function bJ() { return !bI && (bI = bL(bH)), bI; } async function bK(km) { if (!km || km.alg !== "ed25519" || !km.payload || !km.sig)
    return f.warn("malformed envelope, ignoring"), null; let kn, ko; try {
    kn = bM(km.payload), ko = bM(km.sig);
}
catch {
    return f.warn("envelope is not valid base64, ignoring"), null;
} let kp = false; try {
    kp = await bx(ko, kn, bJ());
}
catch (kq) {
    return f.warn("signature check threw, ignoring document", kq), null;
} if (!kp)
    return f.error('signature\x20did\x20not\x20verify\x20—\x20discarding\x20document', { 'kid': km.kid }), null; try {
    return JSON.parse(new TextDecoder().decode(kn));
}
catch {
    return f.warn("verified payload is not JSON, ignoring"), null;
} } function bL(km) { const kn = atob(km), ko = new Uint8Array(kn.length); for (let kp = 0; kp < kn.length; kp++)
    ko[kp] = kn.charCodeAt(kp); return ko; } function bM(km) { let kn = km.replace(/-/g, '+').replace(/_/g, '/'); while (kn.length % 4 !== 0)
    kn += '='; return bL(kn); } var bN = 'ue.config', bO = 'ue.config.public', bP = Object.freeze({ 'schema': 1, 'minScriptVersion': "0.0.0", 'features': { 'themeEngine': true, 'splashScreen': true, 'toasts': true, 'lobbyCards': true, 'hoverProfileCard': true, 'localization': true, 'snipeboard': false, 'customLogo': true, 'brandRename': true }, 'poll': { 'configSeconds': 900, 'i18nSeconds': 3600 }, 'themes': { 'default': { 'label': "Default", 'accent': '#9aa0a6', 'saturation': 1 } }, 'announcement': null }), bQ = bP; function bR() { return bQ; } function bS(km) { return Boolean(bQ.features?.[km]); } function bT() { return bQ.announcement || null; } async function bU() { for (const km of [bO, bN]) {
    const kn = H(km, null);
    if (kn?.['payload'])
        bQ = bZ(bQ, kn.payload);
} return bV().catch(ko => f.warn('public\x20config\x20refresh\x20failed', ko)), av() && bW().catch(ko => f.warn("config refresh failed", ko)), bQ; } async function bV() { return bX(bO, () => { const km = H(bO, null); return a0("/v1/public", { 'headers': km?.["etag"] ? { 'If-None-Match': km.etag } : {} }); }); } async function bW() { if (!av())
    return f.debug("not signed in; keeping built-in configuration"), bQ; return bX(bN, () => { const km = H(bN, null); return aH('/v1/config', { 'headers': km?.["etag"] ? { 'If-None-Match': km.etag } : {} }); }); } async function bX(km, kn) { let ko; try {
    ko = await kn();
}
catch (kq) {
    if (kq.status === 401 || kq.status === 404)
        return f.debug(km + " unavailable (" + kq.status + ')'), bQ;
    throw kq;
} if (ko.status === 304)
    return f.debug(km + '\x20unchanged'), bQ; const kp = await bK(ko.data); if (!kp)
    return bQ; return bQ = bZ(bQ, kp), J(km, { 'payload': kp, 'etag': ko.etag, 'at': Date.now() }), f.info(km + '\x20updated'), bQ; } function bY() { J(bN, null), bQ = bZ(bP, H(bO, null)?.['payload'] || {}); } function bZ(km, kn) { const ko = { ...km, ...kn }; for (const kp of ["features", "poll", "themes"]) {
    ko[kp] = { ...km[kp] || {}, ...kn?.[kp] || {} };
} return Object.freeze(ko); } var c0 = {}; d(c0, { 'detectLanguage': () => c4, 'init': () => c7, 'language': () => c6, 'refresh': () => c8, 't': () => c5 }); var c1 = 'ue.i18n.', c2 = {}, c3 = 'en'; function c4() { try {
    const kn = document.querySelector("button[role=\"combobox\"] img[alt]");
    if (kn?.['alt']) {
        const ko = kn.alt.trim().toLowerCase();
        if (ko === 'us' || ko === 'gb')
            return 'en';
        if (/^[a-z]{2}$/.test(ko))
            return ko;
    }
}
catch { } const km = document.documentElement.lang?.["slice"](0, 2).toLowerCase(); return /^[a-z]{2}$/.test(km || '') ? km : 'en'; } function c5(km) { return c2[km] ?? km; } function c6() { return c3; } async function c7(km = c4()) { c3 = km; if (km === 'en') {
    c2 = {};
    return;
} const kn = H(c1 + km, null); kn?.["payload"]?.["strings"] && (c2 = kn.payload.strings, f.debug('i18n\x20' + km + " loaded from cache")); try {
    await c8(km);
}
catch (ko) {
    f.warn('i18n\x20' + km + '\x20refresh\x20failed', ko);
} } async function c8(km = c3) { const kn = c1 + km, ko = H(kn, null), kp = ko?.["etag"] ? { 'If-None-Match': ko.etag } : {}; let kq; try {
    kq = await aH('/v1/i18n/' + encodeURIComponent(km), { 'headers': kp });
}
catch (ks) {
    if (ks.status === 404 || ks.status === 401) {
        f.debug("no bundle available for " + km + '\x20(' + ks.status + ')');
        return;
    }
    throw ks;
} if (kq.status === 304)
    return; const kr = await bK(kq.data); if (!kr?.['strings'])
    return; c2 = kr.strings, J(kn, { 'payload': kr, 'etag': kq.etag, 'at': Date.now() }), f.info("i18n " + km + '\x20updated\x20(' + Object.keys(c2).length + " strings)"); } var c9 = {}; d(c9, { 'attest': () => cm, 'report': () => cl, 'signals': () => cf }); var ca = 'ue-mark-sla9QUbzeVL54uSS', cb = '/*ue-mid-sla9QUbzeVL54uSS*/', cc = "/*ue-tag-0000000000000000*/", cd = [cb, cc]; if (cd.length !== 2)
    throw new Error('mark\x20pins\x20missing'); function ce() { if (typeof ca !== "string")
    return false; if (/^ue-mark-0+$/.test(ca))
    return false; return /^ue-mark-[A-Za-z0-9_-]{16}$/.test(ca); } function cf() { const km = {}, kn = (kp, kq) => { try {
    const kr = kq();
    if (kr !== void 0 && kr !== null && kr !== '' && kr !== 0)
        km[kp] = kr;
}
catch { } }; if (ce())
    kn("payload_mark", () => ca); kn('machine', () => { const kp = typeof GM_info === 'object' && GM_info ? GM_info.app : null; return kp && kp.machine; }), kn('screen', () => { const kp = Math.round((window.devicePixelRatio || 1) * 100) / 100; return screen.width + 'x' + screen.height + '@' + kp; }), kn("timezone", () => Intl.DateTimeFormat().resolvedOptions().timeZone), kn("platform", () => navigator.userAgentData?.["platform"] || navigator.platform), kn("languages", () => (navigator.languages || [navigator.language]).slice(0, 4).join(',')), kn("cores", () => navigator.hardwareConcurrency), kn('memory', () => navigator.deviceMemory), kn('touch', () => navigator.maxTouchPoints), kn("colors", () => screen.colorDepth), kn("gpu", cj); const ko = cg(); if (ko) {
    for (const kp of ['os', "build", "arch", 'cpu', "adapter", 'locale', "ram", "screens", "uptime"]) {
        kn(kp, () => ko[kp]);
    }
    if (ko.elevated === true)
        kn("elevated", () => true);
    kn("shell", () => ch());
} return km; } function cg() { try {
    const km = typeof GM_info === "object" && GM_info ? GM_info.app : null, kn = km && km.device;
    return kn && typeof kn === 'object' ? kn : null;
}
catch {
    return null;
} } function ch() { try {
    const km = typeof GM_info === "object" && GM_info ? GM_info.app : null;
    return km && km.version || '';
}
catch {
    return '';
} } function ci() { try {
    const km = typeof GM_info === "object" && GM_info ? GM_info.app : null, kn = km && km.security;
    return kn && typeof kn === "object" ? kn : null;
}
catch {
    return null;
} } function cj() { const km = document.createElement("canvas"), kn = km.getContext('webgl') || km.getContext("experimental-webgl"); if (!kn)
    return ''; try {
    const ko = kn.getExtension("WEBGL_debug_renderer_info");
    if (!ko)
        return '';
    return String(kn.getParameter(ko.UNMASKED_RENDERER_WEBGL) || '');
}
finally {
    try {
        kn.getExtension("WEBGL_lose_context")?.["loseContext"]();
    }
    catch { }
} } var ck = false; async function cl() { if (ck)
    return null; ck = true, cm(); try {
    const km = await aH("/v1/install/profile", { 'method': "POST", 'body': cf() });
    return km.data;
}
catch (kn) {
    return f.debug("device report failed", kn), null;
} } async function cm() { const km = ci(); if (!km)
    return null; const kn = Array.isArray(km.findings) ? km.findings : [], ko = km.self_sha256 || ''; if (kn.length === 0 && !ko)
    return null; const kp = {}; if (km.driver)
    kp.driver = km.driver; if (km.hvci)
    kp.hvci = km.hvci; if (km.byovd)
    kp.byovd = km.byovd; try {
    const kq = typeof GM_info === "object" && GM_info ? GM_info.app : null, kr = { 'launcher_version': kq && kq.version || '', 'hwid': kq && kq.machine || '', 'self_sha256': ko, 'findings': kn };
    if (Object.keys(kp).length > 0)
        kr.state = kp;
    const ks = await aH('/v1/security/attestation', { 'method': "POST", 'body': kr }), kt = ks && ks.data && ks.data.licence_statement;
    if (kt && typeof globalThis.__UE_LICENCE_PRESENT__ === "function")
        try {
            globalThis.__UE_LICENCE_PRESENT__(kt);
        }
        catch (ku) {
            f.debug("licence_present forward failed", ku);
        }
}
catch (kv) {
    f.debug("attestation failed", kv);
} return null; } var cn = {}; d(cn, { 'REASONS': () => cp, 'invalidate': () => cx, 'queues': () => ct }); var co = 1000, cp = Object.freeze({ 'OK': 'ok', 'SIGNED_OUT': "signed_out", 'TIER_REQUIRED': "tier_required", 'THROTTLED': "throttled", 'NOT_CONFIGURED': 'not_configured', 'WARMING_UP': "warming_up", 'UPSTREAM_DOWN': 'upstream_down', 'ERROR': 'error' }), cq = { 'at': 0, 'value': null }, cs = null; async function ct() { if (cq.value && Date.now() - cq.at < co)
    return cq.value; if (cs)
    return cs; cs = ((async () => { const km = await cu(); return cq = { 'at': Date.now(), 'value': km }, km; })()); try {
    return await cs;
}
finally {
    cs = null;
} } async function cu() { if (!av())
    return cw(cp.SIGNED_OUT); try {
    const km = await aH("/v1/feed/queues"), kn = km.data?.["data"] ?? null;
    if (!kn || !kn.queues)
        return f.warn('feed\x20returned\x20an\x20unexpected\x20shape'), cw(cp.ERROR);
    return { 'reason': cp.OK, 'boards': kn, 'stale': Boolean(kn.stale), 'age': typeof kn.age === "number" ? kn.age : null, 'retryAfter': null };
}
catch (ko) {
    return cv(ko);
} } function cv(km) { if (!(km instanceof Y))
    return f.warn("feed failed", km), cw(cp.ERROR); const kn = km.body?.["error"]; switch (km.status) {
    case 401: return cw(cp.SIGNED_OUT);
    case 403: return cw(cp.TIER_REQUIRED);
    case 429: return cw(cp.THROTTLED, 5);
    case 503: return cw(kn === "upstream_warming_up" ? cp.WARMING_UP : cp.NOT_CONFIGURED, 5);
    case 502: return cw(cp.UPSTREAM_DOWN, 15);
    default:
        f.warn('feed\x20failed', km.status, kn);
        return cw(cp.ERROR);
} } function cw(km, kn = null) { return { 'reason': km, 'boards': null, 'stale': false, 'age': null, 'retryAfter': kn }; } function cx() { cq = { 'at': 0, 'value': null }; } var cy = {}; d(cy, { 'asked': () => cJ, 'clear': () => cK, 'file': () => cQ, 'mark': () => cI, 'mine': () => cP, 'unfile': () => cR }); var cz = new Map(), cA = 600, cB = new Map(), cC = 10 * 60 * 1000, cD = new Set(), cE = null, cF = null, cG = 40, cH = 24; function cI(km) { return cJ(km).then(kn => kn.mark); } function cJ(km) { const kn = String(km || '').trim(); if (!kn)
    return Promise.resolve({ 'answered': false, 'mark': null }); const ko = cz.get(kn); if (ko && Date.now() - ko.at < cC)
    return Promise.resolve({ 'answered': true, 'mark': ko.mark }); return cD.add(kn), !cE && (cE = new Promise(kp => { cF = setTimeout(() => { const kq = Array.from(cD); cD = new Set(), cE = null, cF = null; const kr = []; for (let ks = 0; ks < kq.length; ks += cH) {
    kr.push(cM(kq.slice(ks, ks + cH)));
} kp(Promise.all(kr).then(kt => ({ 'answered': kt.every(ku => ku !== null), 'marks': Object.assign({}, ...kt.map(ku => ku || {})) }))); }, cG); })), cE.then(kp => ({ 'answered': !!(kp && kp.answered), 'mark': kp && kp.marks && kp.marks[kn] || null })); } function cK() { cz.clear(), cB.clear(), cN = null, cO = null, cD = new Set(), cE = null, cF && (clearTimeout(cF), cF = null); } function cL(km) { cz.delete(km); if (cB.size >= cA)
    cB.delete(cB.keys().next().value); cB.set(km, Date.now()); } function cM(km) { if (!km.length)
    return Promise.resolve({}); const kn = Date.now(); return aH('/v1/leaks/marks?ids=' + encodeURIComponent(km.join(','))).then(ko => { const kp = ko && ko.data && ko.data.marks || {}, kq = Date.now(); for (const kr of km) {
    const ks = cB.get(kr);
    if (ks !== void 0 && ks >= kn)
        continue;
    if (cz.size >= cA)
        cz.delete(cz.keys().next().value);
    cz.set(kr, { 'at': kq, 'mark': kp[kr] || null });
} return kp; }).catch(ko => { return f.debug("leak marks failed", ko), null; }); } var cN = null, cO = null; function cP({ force: force = false } = {}) { if (!force && cN)
    return Promise.resolve(cN); if (!force && cO)
    return cO; return cO = aH('/v1/leaks/mine').then(km => { const kn = km && km.data || {}; return cN = { 'state': kn.state || { 'per_day': 0, 'today': 0, 'left': 0, 'blocked': false, 'label_max': 0 }, 'cards': Array.isArray(kn.cards) ? kn.cards : [] }, cN; }).finally(() => { cO = null; }), cO; } function cQ(km, kn) { const ko = String(km || '').trim(), kp = String(kn || '').trim(); if (!ko || !kp)
    return Promise.reject(new Error("a card needs a profile and a name")); return aH('/v1/leaks', { 'method': "POST", 'body': { 'target_id': ko, 'label': kp } }).then(kq => { return cL(ko), cN = null, kq && kq.data && kq.data.filed || { 'id': '', 'new': false, 'today': 0, 'left': 0 }; }); } function cR(km, kn) { const ko = String(km || '').trim(), kp = /^own:([a-z2-7]{16})$/.exec(ko); if (!kp)
    return Promise.reject(new Error("invalid card id")); return aH('/v1/leaks/own-' + kp[1], { 'method': 'DELETE' }).then(() => { cL(String(kn || '').trim()), cN = null; }); } var cS = {}; d(cS, { 'clear': () => d8, 'clearShared': () => dg, 'limit': () => d4, 'list': () => d2, 'noteFor': () => d3, 'refresh': () => d5, 'remove': () => d7, 'removeShared': () => df, 'set': () => d6, 'setShared': () => de, 'shared': () => dd, 'sharedCached': () => dc }); var cT = "ue.notes", cU = 5 * 60 * 1000, cV = 200, cW = cZ(), cX = 0, cY = null; function cZ() { const km = H(cT, null); return Array.isArray(km) ? km.filter(d0) : []; } function d0(km) { return km && typeof km.uid === 'string' && km.uid !== '' && typeof km.note === "string"; } function d1(km) { return cW = Array.isArray(km) ? km.filter(d0) : [], J(cT, cW), cW; } function d2() { return cW; } function d3(km) { const kn = String(km || ''); for (const ko of cW) {
    if (ko.uid === kn)
        return ko.note;
} return ''; } function d4() { return cV; } function d5({ force: force = false } = {}) { if (cY)
    return cY; if (!force && Date.now() - cX < cU)
    return Promise.resolve(cW); return cY = aH('/v1/notes').then(km => { const kn = km && km.data || {}; if (typeof kn.max === "number" && kn.max > 0)
    cV = kn.max; return cX = Date.now(), d1(kn.notes); }).catch(km => { return f.debug('notes\x20load\x20failed', km), cW; }).finally(() => { cY = null; }), cY; } function d6(km, kn) { const ko = String(km || ''); if (!ko)
    return Promise.resolve(''); const kp = String(kn || '').trim(); if (!kp)
    return d7(ko); return aH('/v1/notes/' + encodeURIComponent(ko), { 'method': 'PUT', 'body': { 'note': kp } }).then(kq => { const kr = kq && kq.data && kq.data.note || null, ks = kr && typeof kr.note === "string" ? kr.note : kp; return d1(cW.filter(kt => kt.uid !== ko).concat([{ 'uid': ko, 'note': ks, 'updated_at': kr && kr.updated_at || new Date().toISOString() }])), ks; }); } function d7(km) { const kn = String(km || ''); if (!kn)
    return Promise.resolve(''); return aH("/v1/notes/" + encodeURIComponent(kn), { 'method': "DELETE" }).then(() => { return d1(cW.filter(ko => ko.uid !== kn)), ''; }); } function d8() { cX = 0, cY = null, d1([]), dg(); } var d9 = 60 * 1000, da = new Map(); function db(km, kn) { const ko = Array.isArray(kn) ? kn.filter(kp => kp && typeof kp.note === "string" && kp.note !== '') : []; da.set(km, { 'at': Date.now(), 'notes': ko }); if (da.size > 50)
    da.delete(da.keys().next().value); return ko; } function dc(km) { const kn = da.get(String(km || '')); if (!kn)
    return null; return Date.now() - kn.at < d9 ? kn.notes : null; } function dd(km, { force: force = false } = {}) { const kn = String(km || ''); if (!kn)
    return Promise.resolve([]); if (!force) {
    const ko = dc(kn);
    if (ko)
        return Promise.resolve(ko);
} return aH("/v1/shared-notes/" + encodeURIComponent(kn)).then(kp => db(kn, (kp && kp.data || {}).notes)).catch(kp => { f.debug("shared notes load failed", kp); const kq = da.get(kn); return kq ? kq.notes : []; }); } function de(km, kn) { const ko = String(km || ''); if (!ko)
    return Promise.resolve([]); const kp = String(kn || '').trim(); if (!kp)
    return df(ko); return aH("/v1/shared-notes/" + encodeURIComponent(ko), { 'method': 'PUT', 'body': { 'note': kp } }).then(kq => db(ko, (kq && kq.data || {}).notes)); } function df(km) { const kn = String(km || ''); if (!kn)
    return Promise.resolve([]); return aH("/v1/shared-notes/" + encodeURIComponent(kn), { 'method': "DELETE" }).then(() => db(kn, (da.get(kn)?.['notes'] || []).filter(ko => !ko.mine))); } function dg() { da.clear(); } var dh = {}; d(dh, { 'applyValues': () => dy, 'bind': () => dw, 'canonical': () => dp, 'health': () => dv, 'init': () => dG, 'mergeOver': () => dE, 'pull': () => dF, 'push': () => dC, 'schedulePush': () => dB, 'toValues': () => dx }); var di = 'ue.settings.version', dj = 1500, dk = null, dl = null, dm = null, dn = null; function dp(km) { return JSON.stringify(km, (kn, ko) => { if (!ko || typeof ko !== "object" || Array.isArray(ko))
    return ko; const kp = {}; for (const kq of Object.keys(ko).sort())
    kp[kq] = ko[kq]; return kp; }); } var dq = 0, dr = false, ds = false, dt = null; function du() { return Boolean(dk) && av() && ay() !== 'free'; } function dv() { if (!du())
    return "off"; return dt || 'idle'; } function dw(km) { dk = km; } function dx(km) { const kn = {}; for (const [ko, kp] of Object.entries(km || {})) {
    if (!kp || typeof kp !== 'object')
        continue;
    const kq = {};
    for (const [kr, ks] of Object.entries(kp.subsettings || {})) {
        if (ks && typeof ks === 'object' && "value" in ks)
            kq[kr] = ks.value;
    }
    kn[ko] = { 'enabled': Boolean(kp.enabled), 'subsettings': kq };
} return kn; } function dy(km, kn) { let ko = 0; for (const [kp, kq] of Object.entries(kn || {})) {
    const kr = km?.[kp];
    if (!kr || typeof kq !== "object" || kq === null)
        continue;
    typeof kq.enabled === 'boolean' && kr.enabled !== kq.enabled && (kr.enabled = kq.enabled, ko++);
    for (const [ks, kt] of Object.entries(kq.subsettings || {})) {
        const ku = kr.subsettings?.[ks];
        if (!ku || typeof ku !== "object")
            continue;
        if (ku.type === "array" && Array.isArray(ku.options) && !ku.options.includes(kt))
            continue;
        ku.value !== kt && (ku.value = kt, ko++);
    }
} return ko; } function dz() { const km = H(di, null); return typeof km?.['version'] === "number" ? km.version : 0; } function dA(km) { J(di, { 'version': km }); } function dB() { if (!du())
    return; clearTimeout(dl), dl = setTimeout(() => { dC().catch(km => f.warn("settings push failed", km)); }, dj); } async function dC() { if (!du())
    return false; if (!dr)
    return false; if (dm)
    return ds = true, dm; clearTimeout(dl), dl = null; const km = dx(dk.read()), kn = dp(km); if (kn === dn)
    return false; return dm = ((async () => { try {
    return await dD(km, kn);
}
finally {
    dm = null, ds && (ds = false, dC().catch(ko => f.warn('settings\x20re-push\x20failed', ko)));
} })()), dm; } async function dD(km, kn) { let ko = dq, kp = km; for (let kq = 0; kq < 3; kq++) {
    try {
        const kr = await aH('/v1/settings', { 'method': 'PUT', 'body': { 'base_version': ko, 'payload': kp } });
        return dn = dp(kp), dq = kr.data?.["version"] ?? 0, dA(dq), dt = 'ok', f.debug("settings pushed", kr.data?.["version"]), true;
    }
    catch (ks) {
        if (!(ks instanceof Y) || ks.status !== 409)
            dt = "failing";
        if (!(ks instanceof Y) || ks.status !== 409)
            throw ks;
        const kt = ks.body?.['payload'];
        if (!kt)
            return false;
        kp = dE(kt, kp, dn ? JSON.parse(dn) : null), ko = Number(ks.body?.["version"]) || 0;
        if (dk)
            dk.write(kp, { 'first': false });
        kn = dp(kp);
    }
} return f.warn("settings kept conflicting; giving up until the next change"), false; } function dE(km, kn, ko) { const kp = JSON.parse(JSON.stringify(km || {})); if (!ko)
    return kp; for (const [kq, kr] of Object.entries(kn || {})) {
    const ks = ko[kq];
    if (!kp[kq] || !kr)
        continue;
    if (!ks || kr.enabled !== ks.enabled)
        kp[kq].enabled = kr.enabled;
    for (const [kt, ku] of Object.entries(kr.subsettings || {})) {
        const kv = ks && ks.subsettings ? ks.subsettings[kt] : void 0;
        (kv === void 0 || ku !== kv) && (kp[kq].subsettings = kp[kq].subsettings || {}, kp[kq].subsettings[kt] = ku);
    }
} return kp; } async function dF() { if (!du())
    return false; let km; try {
    km = await aH("/v1/settings");
}
catch (kq) {
    return f.warn('settings\x20pull\x20failed', kq), dt = "failing", false;
} const { version: kn, payload: ko } = km.data || {}; dr = true, dt = 'ok'; if (!ko || typeof kn !== "number" || kn === 0)
    return f.debug("no settings on the server yet"), dn = null, dq = 0, false; if (kn <= dz())
    return f.debug('local\x20settings\x20are\x20current', kn), dn = dp(ko), dq = kn, false; const kp = dz() === 0; return f.info('adopting\x20settings\x20from\x20the\x20server', kn), dA(kn), dn = dp(ko), dq = kn, dk.write(ko, { 'first': kp }), true; } function dG() { return document.addEventListener("visibilitychange", () => { document.visibilityState === "hidden" && dC().catch(km => f.debug("flush on hide failed", km)); }), dF(); } var dH = {}; d(dH, { 'belowMinimum': () => dP, 'compareVersions': () => dL, 'dismiss': () => dN, 'downloadLink': () => dS, 'latest': () => dR, 'pendingAnnouncement': () => dO, 'updateAvailable': () => dQ }); var dI = "ue.notices.dismissed", dJ = "ue.notices.update", dK = 10 * 60 * 1000; function dL(km, kn) { const ko = String(km || '0').split('.').map(kq => parseInt(kq, 10) || 0), kp = String(kn || '0').split('.').map(kq => parseInt(kq, 10) || 0); for (let kq = 0; kq < Math.max(ko.length, kp.length); kq++) {
    const kr = (ko[kq] || 0) - (kp[kq] || 0);
    if (kr !== 0)
        return kr < 0 ? -1 : 1;
} return 0; } function dM() { const km = H(dI, null); return km && typeof km === 'object' ? km : {}; } function dN(km) { J(dI, { ...dM(), [km]: Date.now() }); } function dO() { const km = bT(); if (!km)
    return null; const kn = typeof km === "string" ? { 'id': dU(km), 'text': km } : km; if (!kn.text)
    return null; const ko = kn.id || dU(kn.text); if (dM()["announcement:" + ko])
    return null; return { ...kn, 'id': ko, 'key': "announcement:" + ko }; } function dP() { const km = bR().minScriptVersion; if (!km || km === "0.0.0")
    return null; if (dL('4.72.28', km) >= 0)
    return null; return { 'installed': "4.72.28", 'minimum': km }; } async function dQ() { const km = H(dJ, null), kn = km && Date.now() - (km.at || 0) < dK; if (kn) {
    const ko = dT(km.version, km.url);
    if (ko)
        return ko;
} try {
    const kp = await a0("/v1/version"), { version: kq, download_url: kr } = kp.data || {};
    if (!kq)
        return null;
    return J(dJ, { 'version': kq, 'url': kr, 'at': Date.now() }), dT(kq, kr);
}
catch (ks) {
    return f.debug("update check failed", ks), km ? dT(km.version, km.url) : null;
} } async function dR() { const km = await a0("/v1/version"), { version: kn, download_url: ko } = km.data || {}; if (!kn)
    return null; return J(dJ, { 'version': kn, 'url': ko, 'at': Date.now() }), { 'version': kn, 'url': ko, 'newer': dL('4.72.28', kn) < 0 }; } async function dS() { try {
    const km = await aH('/v1/app/ticket', { 'method': 'POST' });
    return km.data?.["url"] || null;
}
catch (kn) {
    return f.debug("no download link", kn), null;
} } function dT(km, kn) { if (!km || dL("4.72.28", km) >= 0)
    return null; if (dM()['update:' + km])
    return null; return { 'version': km, 'url': kn, 'key': "update:" + km }; } function dU(km) { let kn = 0; for (let ko = 0; ko < km.length; ko++) {
    kn = (kn << 5) - kn + km.charCodeAt(ko), kn |= 0;
} return (kn >>> 0).toString(36); } var dV = {}; d(dV, { 'DOC_FORMAT': () => ej, 'LEASE_MS': () => eS, 'active': () => eJ, 'blockedAccounts': () => ez, 'buildDoc': () => eM, 'canApply': () => eF, 'confirmLocalRemoval': () => eA, 'diagnostics': () => eB, 'health': () => eK, 'mayRefresh': () => eT, 'mergeDocs': () => eR, 'noteApplied': () => eG, 'noteApplyFailed': () => eH, 'noteInactive': () => eI, 'pull': () => f1, 'push': () => f2, 'reconcile': () => eU, 'resetSession': () => eE, 'splitDoc': () => eN, 'status': () => eL, 'subscribe': () => eD }); var dW = {}; d(dW, { 'available': () => e5, 'canAutoResolveTransfer': () => e6, 'importGenerated': () => e8, 'invalidateStatus': () => e3, 'legacyStatus': () => ea, 'openLegacyRecovery': () => eb, 'openOffer': () => ec, 'openRecovery': () => e9, 'resetStatuses': () => e4, 'status': () => e7, 'subscribeStatus': () => e2 }); function dX() { try {
    const km = typeof GM_info === "object" && GM_info ? GM_info.app : null;
    return km?.['credentialBridge'] === 1 && typeof window.__TAURI_INTERNALS__?.["invoke"] === "function" ? (kn, ko) => window.__TAURI_INTERNALS__.invoke(kn, ko) : null;
}
catch {
    return null;
} } function dY(km) { return /^[1-9]\d{0,19}$/.test(String(km)); } var dZ = new Map(), e0 = new Map(); function e1(km, kn) { for (const ko of [...e0.get(km) || []]) {
    try {
        ko(kn);
    }
    catch { }
} } function e2(km, kn) { km = String(km); if (!dY(km) || typeof kn !== 'function')
    return () => { }; let ko = e0.get(km); !ko && (ko = new Set(), e0.set(km, ko)); ko.add(kn); const kp = dZ.get(km); return kn(kp?.["state"] || { 'pending': false, 'available': null }), () => { ko.delete(kn); if (!ko.size)
    e0.delete(km); }; } function e3(km) { km = String(km), dZ.delete(km), e1(km, { 'pending': false, 'available': null }); } function e4() { dZ.clear(); for (const km of e0.keys())
    e1(km, { 'pending': false, 'available': null }); } function e5() { return !!dX(); } function e6() { if (!e5())
    return false; try {
    return GM_info.app.storageAck === 1;
}
catch {
    return false;
} } async function e7(km) { const kn = dX(); if (!kn || !dY(km))
    return null; km = String(km); const ko = dZ.get(km); if (ko?.["pending"])
    return ko.pending; const kp = { 'state': { 'pending': true, 'available': null }, 'pending': null }; return dZ.set(km, kp), kp.pending = Promise.resolve().then(async () => { if (dZ.get(km) !== kp)
    return null; let kq = null; try {
    const kr = await kn("credential_status", { 'uid': km });
    kq = typeof kr?.["available"] === "boolean" ? kr.available : null;
}
catch { } if (dZ.get(km) !== kp)
    return null; return kp.pending = null, kp.state = { 'pending': false, 'available': kq }, e1(km, kp.state), kq; }), e1(km, kp.state), kp.pending; } async function e8(km, kn, ko) { const kp = dX(); if (!kp || !dY(km) || typeof kn !== 'string' || !kn || typeof ko !== 'string' || !ko)
    return false; try {
    const kq = await kp("credential_import", { 'uid': String(km), 'identifier': kn, 'password': ko }), kr = kq?.["stored"] === true;
    if (kr)
        e3(km);
    return kr;
}
catch {
    return false;
} } async function e9(km) { const kn = dX(); if (!kn || !dY(km))
    return false; try {
    const ko = await kn("open_credential_recovery", { 'uid': String(km) });
    return ko?.['opened'] === true;
}
catch {
    return false;
} } async function ea() { const km = dX(); if (!km)
    return null; try {
    const kn = await km("credential_legacy_status");
    return typeof kn?.["available"] === "boolean" ? kn.available : null;
}
catch {
    return null;
} } async function eb() { const km = dX(); if (!km)
    return false; try {
    const kn = await km("open_legacy_recovery");
    return kn?.["opened"] === true;
}
catch {
    return false;
} } async function ec(km) { const kn = dX(); if (!kn || !dY(km))
    return null; try {
    const ko = await kn("open_account_offer", { 'uid': String(km) }), kp = typeof ko?.['offered'] === "boolean" ? ko.offered : null;
    if (kp === true)
        e3(km);
    return kp;
}
catch {
    return null;
} } function ed(km, kn = false) { if (kn) {
    const kp = Number(km.status), kq = km.body?.["error"], kr = kp === 401 ? "auth" : kp === 403 ? "permission" : kp === 429 ? 'rate-limit' : kp === 409 && kq === 'vault_unreadable' ? 'unreadable' : kp === 409 ? 'conflict' : kp >= 500 && kp <= 599 ? "server" : 'unknown';
    return { 'kind': kr, 'httpStatus': Number.isInteger(kp) ? kp : null };
} const ko = typeof km?.["message"] === 'string' ? km.message : typeof km === "string" ? km : ''; if (["auth", "permission", "rate-limit", 'server', 'conflict', "unreadable", "local"].includes(km?.['kind']))
    return { 'kind': km.kind, 'httpStatus': null }; if (km?.['kind'] === "network" || km?.['timeout'] === true || km instanceof Error && (/^(network error:|timeout:|aborted:)/i.test(ko) || km instanceof TypeError && /fetch|network|load failed/i.test(ko)))
    return { 'kind': "network", 'httpStatus': null }; if (/sign[- ]in changed|sign in to observer first|verified licence required|does not match the verified licence/i.test(ko))
    return { 'kind': "auth", 'httpStatus': null }; if (/local and cloud recovery details conflict/i.test(ko))
    return { 'kind': "conflict", 'httpStatus': null }; if (/could not be stored|could not be removed|could not be encoded|storage is unavailable|local recovery|vault body|vault entries|vault deletion marks/i.test(ko))
    return { 'kind': "local", 'httpStatus': null }; if (km?.['kind'] === "denied" || /API route is not allowed|request header is not allowed|scope query is not allowed/i.test(ko))
    return { 'kind': "permission", 'httpStatus': null }; return { 'kind': "unknown", 'httpStatus': null }; } function ee({ enabled: km, blocked: kn, changed: ko }) { const kp = new Map(); let kq = 0, kr = 0; const ks = kA => { if (!kp.has(kA))
    kp.set(kA, { 'settled': 0, 'appliedThrough': 0, 'pending': new Set(), 'applying': new Set(), 'localFailures': new Set(), 'phase': "idle", 'failure': null, 'trace': { 'pull': null, 'push': null, 'applied': null, 'error': null } }); return kp.get(kA); }; function kt(kA) { const kB = km(), kC = ks(kA), kD = !kB ? "off" : kn(kA).length ? "blocked" : kC.pending.size || kC.applying.size ? "syncing" : kC.localFailures.size ? "failing" : kC.phase, kE = kD === "failing" ? kC.localFailures.size ? { 'kind': 'local', 'httpStatus': null } : kC.failure : null; return { 'phase': kD, 'failureKind': kE?.["kind"] || null, 'httpStatus': kE?.["httpStatus"] ?? null, 'pending': kC.pending.size, 'awaitingApply': kC.applying.size > 0 }; } function ku(kA) { ko(kA, kt(kA)); } function kv(kA, kB) { km(); const kC = ks(kA), kD = { 'scope': kA, 'kind': kB, 'id': ++kq, 'generation': kr }; return kC.pending.add(kD.id), ku(kA), kD; } function kw(kA, { phase: phase = 'ok', summary: kB, failure: failure = null, applying: applying = false } = {}) { if (kA.generation !== kr)
    return; const kC = ks(kA.scope); kC.pending.delete(kA.id); if (kA.kind === 'cleanup' && !failure) {
    ku(kA.scope);
    return;
} if (applying)
    kC.applying.add(kA.id); kA.id >= kC.settled && (kC.settled = kA.id, kC.phase = phase, kC.failure = failure, kC.trace[kA.kind] = kB, kC.trace.error = failure ? '' + failure.kind + (failure.httpStatus ? " (HTTP " + failure.httpStatus + ')' : '') : null); if (!failure && kB === 'empty') {
    for (const kD of kC.localFailures)
        if (kD <= kA.id)
            kC.localFailures.delete(kD);
} ku(kA.scope); } function kx(kA, kB, kC) { if (!km())
    return; const kD = ks(kA); if (!Number.isSafeInteger(kB) || !kD.applying.delete(kB))
    return; kD.appliedThrough = Math.max(kD.appliedThrough, kB); for (const kE of kD.localFailures)
    if (kE <= kB)
        kD.localFailures.delete(kE); kB >= kD.settled && (kD.phase = 'ok', kD.failure = null, kD.trace.error = null), kD.trace.applied = Math.max(0, Number(kC) || 0), ku(kA); } function ky(kA, kB) { if (!km())
    return; const kC = ks(kA); if (!Number.isSafeInteger(kB) || !kC.applying.delete(kB))
    return; kB > kC.appliedThrough && (kC.localFailures.add(kB), kC.trace.error = 'local'), ku(kA); } function kz(kA) { const kB = ks(kA); !kn(kA).length && kB.trace.push === "transferred" && (kB.failure = null, kB.trace.error = null, kB.phase = "idle"), ku(kA); } return { 'status': kt, 'begin': kv, 'finish': kw, 'applied': kx, 'applyFailed': ky, 'confirmedRemoval': kz, 'current': kA => km() && kA.generation === kr, 'canApply': (kA, kB) => km() && Number.isSafeInteger(kB) && ks(kA).applying.has(kB), 'reset'() { kr++, kp.clear(), ku('gg'), ku('cn'); }, 'trace': kA => { const kB = ks(kA); return { ...kB.trace, 'error': kB.localFailures.size ? "local" : kB.trace.error }; }, 'inactive'(kA) { ks(kA).trace.pull = "not signed in at page load", ku(kA); } }; } var ef = 'ue.vault.state', eg = Promise.resolve(), eh = null, ei = { 'gg': new Set(), 'cn': new Set() }, ej = 1; function ek(km) { if (!e5() || !km || typeof km !== "object")
    return km; const kn = {}; for (const [ko, kp] of Object.entries(km.entries || {})) {
    if (!kp || typeof kp !== 'object') {
        kn[ko] = kp;
        continue;
    }
    const { creds: kq, ...kr } = kp;
    kn[ko] = kr;
} return { ...km, 'entries': kn }; } function el() { if (eh !== null)
    return eh; const km = H(ef, { 'version': 0 }); return km && typeof km === "object" && !Array.isArray(km) ? km : { 'version': 0 }; } async function em(km) { if (typeof GM_setValue !== "function")
    throw new Error('vault\x20metadata\x20storage\x20unavailable'); const kn = await GM_setValue(ef, JSON.stringify(km)); if (kn === false)
    throw new Error('vault\x20metadata\x20write\x20failed'); } function en(km, kn) { const ko = { ...eu(km) }; for (const [kp, kq] of Object.entries(eu(kn))) {
    ko[kp] = [...new Set([...ko[kp] || [], ...kq])];
} for (const [kr, ks] of Object.entries(ei)) {
    if (ks.size)
        ko[kr] = [...new Set([...ko[kr] || [], ...ks])];
} return { ...km, 'blocked_by_scope': ko }; } function eo(km, kn) { const ko = eg.then(async () => { if (kn && !es.current(kn))
    return false; const kp = el(), kq = km(kp); eh = kq; try {
    await em(kq);
    if (kn && !es.current(kn)) {
        const kr = en(kp, kq);
        return eh = kr, await em(kr), eh = null, false;
    }
    return eh = null, true;
}
catch (ks) {
    eh = en(kp, kq);
    throw ks;
} }); return eg = ko.catch(() => { }), ko; } function ep(km, kn = el()) { const ko = kn.version_by_scope?.[km] ?? kn.version; return Number.isSafeInteger(ko) && ko >= 0 ? ko : 0; } function eq(km, kn, ko) { return { ...km, 'version': ko, 'version_by_scope': { ...km.version_by_scope, [kn]: ko } }; } var er = new Set(), es = ee({ 'enabled': eJ, 'blocked': ev, 'changed': eC }); ak(() => es.reset()); var et = { 'gg': 0, 'cn': 0 }; function eu(km) { const kn = km.blocked_by_scope; if (kn && typeof kn === 'object' && !Array.isArray(kn))
    return kn; if (Array.isArray(km.blocked_uids))
    return { [km.blocked_scope === 'cn' ? 'cn' : 'gg']: km.blocked_uids }; return {}; } function ev(km = 'gg', kn = el()) { const ko = eu(kn)[km], kp = Array.isArray(ko) ? ko.filter(kq => typeof kq === 'string' && /^[1-9]\d{0,19}$/.test(kq)) : []; return [...new Set([...kp, ...ei[km] || []])]; } function ew(km, kn) { if (!ei[km])
    ei[km] = new Set(); for (const ko of kn)
    ei[km].add(ko); } function ex(km, kn) { for (const ko of kn)
    ei[km]?.["delete"](ko); } function ey(km, kn, ko) { const kp = { ...eu(km) }; if (ko.length)
    kp[kn] = ko;
else
    delete kp[kn]; const { blocked_scope: kq, blocked_uids: kr, ...ks } = km; return { ...ks, 'blocked_by_scope': kp }; } function ez(km = 'gg') { return ev(km); } async function eA(km, kn) { const ko = ev(km); if (!ko.length)
    return true; const kp = ko.filter(ks => ['accounts', "insert", "links"].some(kt => Object.prototype.hasOwnProperty.call(kn?.[kt] || {}, ks))); if (kp.length === ko.length)
    return false; const kq = es.begin(km, "cleanup"), kr = et[km] || 0; ew(km, ko); try {
    const ks = await eo(kt => { const ku = ev(km, kt).filter(kv => !ko.includes(kv) || kp.includes(kv)); return ey(kt, km, ku); }, kq);
    if (!ks)
        return false;
    if (kr !== (et[km] || 0))
        return es.finish(kq, { 'phase': "idle", 'summary': "superseded" }), false;
    return ex(km, ko.filter(kt => !kp.includes(kt))), es.finish(kq, { 'phase': "idle", 'summary': 'removed' }), es.confirmedRemoval(km), true;
}
catch (kt) {
    return f0(kq, kt, true), false;
} } function eB(km = 'gg') { return { 'active': eJ(), 'version': ep(km), 'install': ((() => { try {
        return as().slice(0, 8);
    }
    catch (kn) {
        return null;
    } })()), ...es.trace(km), 'status': eL(km), 'scopes': Object.fromEntries(['gg', 'cn'].map(kn => [kn, { ...es.trace(kn), ...eL(kn) }])) }; } function eC(km, kn) { for (const ko of er) {
    try {
        ko(km, { ...kn });
    }
    catch {
        f.warn('account\x20sync\x20status\x20listener\x20failed');
    }
} } function eD(km) { if (typeof km !== "function")
    return () => { }; return er.add(km), () => { er.delete(km); }; } function eE() { es.reset(); } function eF(km, kn) { return es.canApply(km, kn); } function eG(km, kn = 'gg', ko) { es.applied(kn, ko, km); } function eH(km = 'gg', kn) { es.applyFailed(km, kn); } function eI(km = 'gg') { es.inactive(km); } function eJ() { return aj(), av() && ay() !== "free"; } function eK(km = 'gg') { return eL(km).phase; } function eL(km = 'gg') { return es.status(km); } function eM(km, kn, ko, kp, kq, kr) { const ks = ek(ko), kt = ks && ks.entries || {}, ku = {}, kv = e5(); for (const [ky, kz] of Object.entries(km || {})) {
    const kA = kt[ky] || {}, kB = kA.token !== void 0 && kA.token !== kz;
    ku[ky] = { 'token': kz, 'iat': eO(kz), 'owner': kB ? kp : kA.owner || kp, 'ownedAt': kB ? Date.now() : kA.ownedAt || eO(kz) * 1000 || Date.now() };
    if (!kv) {
        if (kn && kn[ky])
            ku[ky].creds = kn[ky];
        else
            kA.creds && (ku[ky].creds = kA.creds);
    }
    const kC = kq && kq[ky];
    if (kC && typeof kC.url === "string")
        ku[ky].link = kC.url, ku[ky].linkAt = Number(kC.at) || 0;
    else
        kA.link !== void 0 && (ku[ky].link = kA.link, ku[ky].linkAt = kA.linkAt);
} const kw = { ...ko && ko.gone || {} }; for (const [kD, kE] of Object.entries(kr || {})) {
    const kF = Number(kE) || 0;
    if (kF > (Number(kw[kD]) || 0))
        kw[kD] = kF;
} const kx = { 'format': ej, 'entries': ku }; if (Object.keys(kw).length)
    kx.gone = kw; return kx; } function eN(km) { const kn = {}, ko = {}, kp = {}, kq = e5(); for (const [kr, ks] of Object.entries(km && km.entries || {})) {
    if (!ks || typeof ks.token !== "string" || !ks.token)
        continue;
    kn[kr] = ks.token;
    if (!kq && ks.creds)
        ko[kr] = ks.creds;
    typeof ks.link === "string" && (kp[kr] = { 'url': ks.link, 'at': Number(ks.linkAt) || 0 });
} return { 'accounts': kn, 'insert': ko, 'links': kp }; } function eO(km) { try {
    const kn = String(km).split("=sep=")[0], ko = kn.split('.')[1].replace(/-/g, '+').replace(/_/g, '/');
    return Number(JSON.parse(atob(ko)).iat) || 0;
}
catch (kp) {
    return 0;
} } function eP(km) { if (!km)
    return 0; const kn = Number(km.ownedAt) || 0; if (kn > 0)
    return kn; const ko = Number(km.iat) || 0; return ko > 0 ? ko * 1000 : 0; } function eQ(km) { if (Array.isArray(km))
    return '[' + km.map(eQ).join(',') + ']'; if (km && typeof km === 'object')
    return '{' + Object.keys(km).sort().map(kn => JSON.stringify(kn) + ':' + eQ(km[kn])).join(',') + '}'; return JSON.stringify(km); } function eR(km, kn) { const ko = { 'format': ej, 'entries': {} }, kp = km && km.entries || {}, kq = kn && kn.entries || {}, kr = { ...kn && kn.gone || {} }; for (const [ks, kt] of Object.entries(km && km.gone || {})) {
    if ((Number(kt) || 0) > (Number(kr[ks]) || 0))
        kr[ks] = Number(kt) || 0;
} if (Object.keys(kr).length)
    ko.gone = kr; for (const ku of new Set([...Object.keys(kp), ...Object.keys(kq)])) {
    const kv = kp[ku], kw = kq[ku], kx = Number(kr[ku]) || 0;
    if (kx) {
        const kD = Math.max(eP(kv), eP(kw));
        if (kD <= kx)
            continue;
    }
    if (!kv) {
        ko.entries[ku] = kw;
        continue;
    }
    if (!kw) {
        ko.entries[ku] = kv;
        continue;
    }
    const ky = Number(kv.iat) || 0, kz = Number(kw.iat) || 0, kA = ky === kz && kv.token === kw.token ? kw : ky > kz || ky === kz && String(kv.token) > String(kw.token) ? kv : kw, kB = { ...kA };
    if (!kB.creds) {
        const kE = kA === kv ? kw : kv;
        if (kE.creds)
            kB.creds = kE.creds;
    }
    const kC = (Number(kv.linkAt) || 0) >= (Number(kw.linkAt) || 0) ? kv : kw;
    typeof kC.link === 'string' ? (kB.link = kC.link, kB.linkAt = Number(kC.linkAt) || 0) : (delete kB.link, delete kB.linkAt), ko.entries[ku] = kB;
} return ko; } var eS = 14 * 24 * 60 * 60 * 1000; function eT(km, kn, ko, kp = Date.now()) { const kq = (km && km.entries || {})[kn]; if (!kq || !kq.owner)
    return true; if (kq.owner === ko)
    return true; return kp - (Number(kq.ownedAt) || 0) > eS; } function eU(km, kn, ko) { const kp = ek(kn), kq = eM(km.accounts, km.insert, kp, ko, km.links, km.gone), kr = eR(kq, kp), ks = eN(kr); for (const [kx, ky] of Object.entries(e5() ? {} : km.insert || {})) {
    const kz = Object.prototype.hasOwnProperty.call(kr.entries, kx), kA = Object.prototype.hasOwnProperty.call(kr.gone || {}, kx) && !kz;
    !Object.prototype.hasOwnProperty.call(km.accounts || {}, kx) && !kA && ky && typeof ky === 'object' && (!Object.prototype.hasOwnProperty.call(ks.insert, kx) && (ks.insert[kx] = ky, kz && (kr.entries[kx] = { ...kr.entries[kx], 'creds': ky })));
} const kt = Object.keys(ks.accounts).filter(kB => !Object.prototype.hasOwnProperty.call(km.accounts || {}, kB)), ku = kp && kp.entries || {}, kv = kp && kp.gone || {}, kw = Object.entries(kr.entries).some(([kB, kC]) => { const kD = ku[kB]; return !kD || kD.token !== kC.token || kD.link !== kC.link || eQ(kD.creds) !== eQ(kC.creds); }) || Object.entries(kr.gone || {}).some(([kB, kC]) => (Number(kC) || 0) > (Number(kv[kB]) || 0)) || Object.keys(ku).some(kB => !Object.prototype.hasOwnProperty.call(kr.entries, kB)); return { ...ks, 'doc': kr, 'added': kt, 'pushNeeded': kw }; } var eV = new Set(['the\x20sign-in\x20changed\x20during\x20vault\x20response', "the sign-in changed during vault verification"]); function eW() { try {
    const km = window.__ue_shell_license_id;
    return Number.isSafeInteger(km) && km > 0 ? km : null;
}
catch {
    return null;
} } async function eX(km, kn) { const ko = eW(); try {
    return await aH(km);
}
catch (kp) {
    const kq = ed(kp, kp instanceof Y), kr = !(kp instanceof Y) && eV.has(kp?.['message'] || kp);
    if (!['network', 'server'].includes(kq.kind) && !kr || !es.current(kn))
        throw kp;
    if (kr && ko === null)
        throw kp;
    await new Promise(ks => setTimeout(ks, 250));
    if (!es.current(kn))
        throw kp;
    if (kr) {
        if (eW() !== ko)
            throw kp;
        let ks;
        try {
            ks = await aH('/v1/me');
        }
        catch {
            throw kp;
        }
        if (!es.current(kn) || eW() !== ko || ks.data?.['license_id'] !== ko)
            throw kp;
    }
    return aH(km);
} } function eY(km) { return km && typeof km === "object" && !Array.isArray(km) && Number.isSafeInteger(km.version) && km.version >= 0; } function eZ(km) { return km && typeof km === 'object' && !Array.isArray(km) && km.format === ej && km.entries && typeof km.entries === "object" && !Array.isArray(km.entries); } function f0(km, kn, ko = false) { const kp = ko ? { 'kind': "local", 'httpStatus': null } : ed(kn, kn instanceof Y), kq = kp.kind === "unreadable"; return f.warn("vault " + km.kind + '\x20failed', kp), es.finish(km, { 'phase': "failing", 'failure': kp, 'summary': kq ? "unreadable" : ko ? "error" : "offline" }), { 'status': kq ? 'unreadable' : ko ? "error" : "offline" }; } async function f1(km) { const kn = km.scope || 'gg'; if (!av())
    return es.inactive(kn), { 'status': "signedout" }; if (ay() === "free")
    return es.inactive(kn), { 'status': 'unlicensed' }; const ko = es.begin(kn, "pull"), kp = et[kn] || 0; let kq; try {
    kq = await eX("/v1/vault?scope=" + encodeURIComponent(kn), ko);
}
catch (kx) {
    if (!es.current(ko))
        return { 'status': 'signedout' };
    return f0(ko, kx);
} if (!es.current(ko))
    return { 'status': 'signedout' }; if (!eY(kq.data) || !Object.prototype.hasOwnProperty.call(kq.data, "accounts") || kq.data.accounts !== null && !eZ(kq.data.accounts))
    return f0(ko, { 'kind': "server" }); const kr = kq.data.version, ks = ek(kq.data.accounts); if (ks === null) {
    try {
        const ky = await eo(kz => eq(kz, kn, kr), ko);
        if (!ky)
            return { 'status': 'signedout' };
    }
    catch (kz) {
        return f0(ko, kz, true);
    }
    return es.finish(ko, { 'phase': "idle", 'summary': 'empty' }), { 'status': 'empty', 'version': 0 };
} let kt, ku; try {
    kt = km.read(), ku = eU(kt, ks, as());
}
catch (kA) {
    return f0(ko, kA, true);
} const kv = ks.entries || {}; let kw = []; try {
    const kB = await eo(kC => { const kD = ev(kn, kC); ew(kn, kD); const kE = kp === (et[kn] || 0), kF = kD.filter(kH => { if (!kE)
        return true; const kI = Object.prototype.hasOwnProperty.call(kv, kH) ? kv[kH] : null; return !kI || typeof kI.token !== "string" || !kI.token; }); kw = kD.filter(kH => !kF.includes(kH)); const kG = eq(kC, kn, kr); return kD.length === kF.length ? kG : ey(kG, kn, kF); }, ko);
    if (!kB)
        return { 'status': 'signedout' };
    if (kp === (et[kn] || 0))
        ex(kn, kw);
}
catch (kC) {
    return f0(ko, kC, true);
} return es.finish(ko, { 'applying': true, 'summary': { 'version': kr, 'remote': Object.keys(ks.entries).length, 'local': Object.keys(kt.accounts || {}).length, 'merged': Object.keys(ku.accounts).length, 'added': ku.added.length, 'pushNeeded': ku.pushNeeded } }), { 'status': 'ok', 'version': kr, 'syncId': ko.id, ...ku }; } async function f2(km) { const kn = km.scope || 'gg'; if (!av())
    return es.inactive(kn), { 'status': "signedout" }; if (ay() === "free")
    return es.inactive(kn), { 'status': "unlicensed" }; const ko = es.begin(kn, "push"), kp = et[kn] || 0; let kq, kr, ks; try {
    kq = as(), kr = ep(kn), ks = eM(km.accounts, km.insert, km.doc, kq, km.links, km.gone);
}
catch (kt) {
    return f0(ko, kt, true);
} for (let ku = 0; ku < 3; ku++) {
    try {
        const kv = await aH('/v1/vault?scope=' + encodeURIComponent(kn), { 'method': 'PUT', 'body': { 'base_version': kr, 'accounts': ks } });
        if (!es.current(ko))
            return { 'status': "signedout" };
        if (!eY(kv.data))
            return f0(ko, { 'kind': 'server' });
        const kw = kv.data.version;
        try {
            const kx = await eo(ky => { ew(kn, ev(kn, ky)); const kz = kp === (et[kn] || 0), kA = eq(ky, kn, kw); return kz ? ey(kA, kn, []) : kA; }, ko);
            if (!kx)
                return { 'status': 'signedout' };
            kp === (et[kn] || 0) && ex(kn, [...ei[kn] || []]);
        }
        catch (ky) {
            return f0(ko, ky, true);
        }
        return es.finish(ko, { 'summary': { 'version': kw, 'sent': Object.keys(ks.entries).length, 'attempt': ku + 1 } }), { 'status': 'ok', 'version': kw, 'doc': ks };
    }
    catch (kz) {
        if (!es.current(ko))
            return { 'status': 'signedout' };
        if (!(kz instanceof Y) || kz.status !== 409)
            return f0(ko, kz);
        if (kz.body?.['error'] === "account_transferred") {
            const kB = [...new Set((Array.isArray(kz.body.blocked_uids) ? kz.body.blocked_uids : []).filter(kC => typeof kC === "string" && /^[1-9]\d{0,19}$/.test(kC)))];
            if (!kB.length)
                return f0(ko, { 'kind': 'server' });
            et[kn] = (et[kn] || 0) + 1, ew(kn, kB), eC(kn, es.status(kn));
            try {
                const kC = await eo(kD => ey(kD, kn, ev(kn, kD)), ko);
                if (!kC)
                    return { 'status': 'signedout' };
            }
            catch (kD) {
                return f0(ko, kD, true);
            }
            return es.finish(ko, { 'phase': "idle", 'summary': 'transferred' }), { 'status': 'transferred', 'blockedUIDs': kB };
        }
        const kA = kz.body?.['accounts'];
        if (kz.body?.['error'] === 'vault_unreadable')
            return f0(ko, kz);
        if (!eZ(kA) || !eY(kz.body)) {
            const kE = f0(ko, kz);
            return { ...kE, 'status': 'error' };
        }
        try {
            ks = ek(eR(ks, ek(kA))), kr = kz.body.version;
        }
        catch (kF) {
            return f0(ko, kF, true);
        }
    }
} return es.finish(ko, { 'phase': 'failing', 'summary': "busy", 'failure': { 'kind': "conflict", 'httpStatus': 409 } }), { 'status': "busy" }; } var f3 = {}; d(f3, { 'beat': () => fn, 'cached': () => fq, 'diagnostics': () => fw, 'forget': () => fu, 'identityUid': () => fk, 'invalidate': () => fv, 'isListed': () => fm, 'lookup': () => fo, 'setIdentity': () => fj, 'setListed': () => fl }); var f4 = 5 * 60 * 1000, f5 = 10 * 60 * 1000, f6 = 8 * 1000, f7 = 120, f8 = new Map(), f9 = new Set(), fa = [], fb = null, fc = new Set(), fd = null, fe = 0, ff = { 'uid': '', 'username': '' }, fg = true, fh = false, fi = { 'beats': 0, 'lookups': 0, 'asked': 0, 'failures': 0 }; function fj(km, kn) { ff = { 'uid': String(km || ''), 'username': String(kn || '') }; } function fk() { return ff.uid; } function fl(km) { const kn = fg; fg = !!km, kn !== fg && (fh = false, f8.clear()); } function fm() { return fg && fh; } async function fn() { if (!av() || !ff.uid)
    return false; try {
    return await aH("/v1/community/presence", { 'method': 'POST', 'body': { 'uid': ff.uid, 'username': ff.username, 'visible': fg } }), fi.beats++, true;
}
catch (km) {
    return fx("presence", km), false;
} } async function fo(km) { if (!av())
    return new Map(); if (!fg)
    return new Map(); const kn = [], ko = [], kp = Date.now(); for (const kr of km || []) {
    const ks = String(kr || '');
    if (!/^[0-9]{1,20}$/.test(ks))
        continue;
    kn.push(ks);
    const kt = f8.get(ks);
    if (kt && kp - kt.at < fp(kt.user))
        continue;
    ko.push(ks);
} if (ko.length && kp >= fe) {
    const ku = ko.filter(kw => !fc.has(kw)), kv = [];
    if (ku.length)
        kv.push(fr(ku));
    if (fd && ku.length < ko.length)
        kv.push(fd);
    await Promise.all(kv);
} const kq = new Map(); for (const kw of kn) {
    const kx = fq(kw);
    if (kx)
        kq.set(kw, kx);
} return kq; } function fp(km) { if (!km)
    return f5; return km.name ? f4 : f6; } function fq(km) { const kn = f8.get(String(km || '')); if (!kn)
    return void 0; if (Date.now() - kn.at >= fp(kn.user))
    return void 0; return kn.user || null; } function fr(km) { for (const kn of km)
    f9.add(kn); return new Promise(ko => { fa.push(ko); if (fb)
    return; fb = Promise.resolve().then(fs); }); } async function fs() { fb = null; const km = [...f9].slice(0, f7), kn = fa; f9 = new Set([...f9].slice(f7)), fa = []; for (const kp of km)
    fc.add(kp); const ko = ((async () => { try {
    const kq = await aH("/v1/community/lookup", { 'method': 'POST', 'body': { 'uids': km } });
    fi.lookups++, fi.asked += km.length, fh = kq.data?.['listed'] !== false;
    if (fh) {
        const kr = kq.data?.['users'] || {}, ks = Date.now();
        for (const kt of km)
            f8.set(kt, { 'at': ks, 'user': kr[kt] || null });
    }
}
catch (ku) {
    fx("lookup", ku), fe = Date.now() + ft(ku);
}
finally {
    for (const kv of km)
        fc.delete(kv);
} })()); fd = ko, await ko; if (fd === ko)
    fd = null; for (const kq of kn)
    kq(); if (f9.size && !fb)
    fb = Promise.resolve().then(fs); } function ft(km) { if (km instanceof Y && km.status === 429)
    return 60 * 1000; return 5 * 1000; } async function fu(km) { if (!av())
    return false; try {
    return await aH('/v1/community/identity/' + encodeURIComponent(String(km || '')), { 'method': "DELETE" }), f8.delete(String(km || '')), true;
}
catch (kn) {
    return fx("forget", kn), false;
} } function fv() { f8.clear(); } function fw() { return { ...fi, 'cached': f8.size, 'uid': ff.uid, 'listMe': fg, 'listed': fh, 'coolingFor': Math.max(0, Math.round((fe - Date.now()) / 1000)) }; } function fx(km, kn) { fi.failures++; if (kn instanceof Y && (kn.status === 401 || kn.status === 429))
    return; f.warn("community " + km + '\x20failed', kn); } var fy = {}; d(fy, { 'clear': () => fC, 'report': () => fB }); var fz = new Set(), fA = 200; function fB({ uid: km, match: kn, game: ko, mode: kp, others: kq, stage: stage = "announced" }) { if (!av())
    return; if (!km || !kn || !ko || !kp)
    return; const kr = stage + ':' + km + ':' + kn; if (fz.has(kr))
    return; if (fz.size >= fA)
    fz.delete(fz.values().next().value); fz.add(kr); const ks = { 'uid': String(km), 'match': String(kn), 'game': ko, 'mode': kp, 'stage': stage }; stage === 'announced' && Array.isArray(kq) && kq.length && (ks.others = kq.filter(kt => kt && kt.uid).map(kt => ({ 'uid': String(kt.uid), 'name': String(kt.name || '') }))), aH("/v1/games", { 'method': 'POST', 'body': ks }).catch(kt => { f.debug("game report failed", kt, stage); }); } function fC() { fz.clear(); } var fD = {}; d(fD, { 'ACCEPT': () => fE, 'MAX_IMAGE': () => fF, 'MAX_VIDEO': () => fG, 'find': () => fO, 'invalidate': () => fN, 'known': () => fJ, 'list': () => fI, 'remove': () => fM, 'rename': () => fL, 'upload': () => fK }); var fE = 'image/png,image/jpeg,image/webp,image/gif,image/svg+xml,video/mp4,video/webm', fF = 8 * 1024 * 1024, fG = 40 * 1024 * 1024, fH = null; async function fI({ fresh: fresh = false } = {}) { if (!av())
    return fQ(); if (fH && !fresh)
    return fH; try {
    const km = await aH("/v1/backgrounds");
    return fH = { 'items': Array.isArray(km.data?.["backgrounds"]) ? km.data.backgrounds : [], 'used': Number(km.data?.["used"]) || 0, 'quota': Number(km.data?.["quota"]) || 0 }, fH;
}
catch (kn) {
    return fR('list', kn), fQ();
} } function fJ() { return fH || fQ(); } async function fK(km) { if (!av())
    return { 'ok': false, 'reason': "signed_out" }; if (!km || !km.size)
    return { 'ok': false, 'reason': "empty" }; if (km.size > fG)
    return { 'ok': false, 'reason': "too_large" }; try {
    const kn = await aH('/v1/backgrounds?name=' + encodeURIComponent(km.name || ''), { 'method': "POST", 'body': km, 'timeout': 180000 });
    return fH = null, { 'ok': true, 'background': kn.data?.["background"] || null };
}
catch (ko) {
    return fR('upload', ko), { 'ok': false, 'reason': fP(ko) };
} } async function fL(km, kn) { try {
    return await aH('/v1/backgrounds/' + encodeURIComponent(km), { 'method': 'PATCH', 'body': { 'name': String(kn || '') } }), fH = null, true;
}
catch (ko) {
    return fR("rename", ko), false;
} } async function fM(km) { try {
    return await aH('/v1/backgrounds/' + encodeURIComponent(km), { 'method': "DELETE" }), fH = null, true;
}
catch (kn) {
    return fR("remove", kn), false;
} } function fN() { fH = null; } function fO(km) { return fJ().items.find(kn => kn.id === String(km || '')) || null; } function fP(km) { if (!(km instanceof Y))
    return 'network'; if (km.body && km.body.error === "bad_encoding")
    return 'mangled'; switch (km.status) {
    case 400: return "empty";
    case 401: return 'signed_out';
    case 403: return "expired";
    case 413: return 'too_large';
    case 415: return "unsupported";
    case 429: return 'throttled';
    case 500: return "server";
    case 503: return 'unavailable';
    case 507: return "quota";
    default: return 'error';
} } function fQ() { return { 'items': [], 'used': 0, 'quota': 0 }; } function fR(km, kn) { if (kn instanceof Y && kn.status === 401)
    return; f.warn('backgrounds\x20' + km + " failed", kn); } var fS = {}; d(fS, { 'ACCEPT': () => fT, 'MAX_SOUND': () => fU, 'PRESETS': () => fV, 'find': () => g4, 'invalidate': () => g3, 'isPreset': () => fX, 'known': () => g0, 'list': () => fZ, 'presetURL': () => fW, 'remove': () => g2, 'upload': () => g1, 'urlFor': () => g5 }); var fT = 'audio/mpeg,audio/ogg,audio/wav,audio/x-wav,.mp3,.ogg,.wav', fU = 4 * 1024 * 1024, fV = [{ 'id': 'wolf-howl', 'name': "Wolf howl" }, { 'id': 'among-us', 'name': 'Among\x20Us' }, { 'id': 'nemesis', 'name': 'Nemesis' }, { 'id': 'hee-hee', 'name': "Michael Jackson" }, { 'id': 'fahh', 'name': "Fahh" }, { 'id': "fail", 'name': 'Fail' }, { 'id': "romance", 'name': "Romance" }, { 'id': "jingle", 'name': "Jingle" }]; function fW(km) { return 'https://cdn.unmatched.observer/assets/sounds/' + encodeURIComponent(km) + ".mp3"; } function fX(km) { return fV.some(kn => kn.id === String(km || '')); } var fY = null; async function fZ({ fresh: fresh = false } = {}) { if (!av())
    return g7(); if (fY && !fresh)
    return fY; try {
    const km = await aH('/v1/sounds');
    return fY = { 'items': Array.isArray(km.data?.["sounds"]) ? km.data.sounds : [], 'used': Number(km.data?.["used"]) || 0, 'quota': Number(km.data?.['quota']) || 0 }, fY;
}
catch (kn) {
    return g8('list', kn), g7();
} } function g0() { return fY || g7(); } async function g1(km) { if (!av())
    return { 'ok': false, 'reason': "signed_out" }; if (!km || !km.size)
    return { 'ok': false, 'reason': 'empty' }; if (km.size > fU)
    return { 'ok': false, 'reason': 'too_large' }; try {
    const kn = await aH('/v1/sounds?name=' + encodeURIComponent(km.name || ''), { 'method': 'POST', 'body': km, 'timeout': 60000 });
    return fY = null, { 'ok': true, 'sound': kn.data?.["sound"] || null };
}
catch (ko) {
    return g8("upload", ko), { 'ok': false, 'reason': g6(ko) };
} } async function g2(km) { try {
    return await aH('/v1/sounds/' + encodeURIComponent(km), { 'method': 'DELETE' }), fY = null, true;
}
catch (kn) {
    return g8("remove", kn), false;
} } function g3() { fY = null; } function g4(km) { return g0().items.find(kn => kn.id === String(km || '')) || null; } function g5(km) { const kn = String(km || ''); if (!kn)
    return ''; if (fX(kn))
    return fW(kn); const ko = g4(kn); return ko ? ko.url : ''; } function g6(km) { if (!(km instanceof Y))
    return 'network'; if (km.body && km.body.error === 'bad_encoding')
    return "mangled"; switch (km.status) {
    case 401: return 'signed_out';
    case 413: return "too_large";
    case 415: return "unsupported";
    case 429: return "throttled";
    case 503: return 'unavailable';
    case 507: return 'quota';
    default: return 'error';
} } function g7() { return { 'items': [], 'used': 0, 'quota': 0 }; } function g8(km, kn) { if (kn instanceof Y && kn.status === 401)
    return; f.warn("sounds " + km + '\x20failed', kn); } var g9 = {}; d(g9, { 'add': () => gu, 'clear': () => gz, 'discordState': () => gq, 'limit': () => gn, 'linkTelegram': () => gw, 'list': () => gl, 'refresh': () => gt, 'remove': () => gv, 'setDiscord': () => gs, 'setTelegram': () => gx, 'telegramState': () => gp, 'unlinkTelegram': () => gy, 'watching': () => gm }); var ga = "ue.stalk.list", gb = 5 * 60 * 1000, gc = gi(), gd = { 'enabled': false, 'linked': false }, ge = { 'enabled': false, 'on': false }, gf = 10, gg = 0, gh = null; function gi() { const km = H(ga, null); return Array.isArray(km) ? km.filter(gj) : []; } function gj(km) { return km && typeof km.uid === "string" && km.uid !== ''; } function gk(km) { return gc = Array.isArray(km) ? km.filter(gj) : [], J(ga, gc), gc; } function gl() { return gc; } function gm(km) { const kn = String(km || ''); for (const ko of gc) {
    if (ko.uid === kn)
        return true;
} return false; } function gn() { return gf; } function gp() { return gd; } function gq() { return ge; } function gr(km) { if (km && Array.isArray(km.targets))
    gk(km.targets); if (km && typeof km.max === 'number')
    gf = km.max; if (km && km.telegram)
    gd = km.telegram; if (km && km.discord)
    ge = km.discord; return { 'targets': gc, 'max': gf, 'telegram': gd, 'discord': ge }; } async function gs(km, kn) { const ko = km === 'dm' ? "/v1/stalk/discord" : '/v1/stalk/discord/' + km, kp = await aH(ko, { 'method': kn ? "POST" : "DELETE" }); if (kp.data && kp.data.discord)
    ge = kp.data.discord; return ge; } async function gt({ force: force = false } = {}) { if (!av())
    return { 'targets': gc, 'max': gf, 'telegram': gd }; if (!force && Date.now() - gg < gb)
    return { 'targets': gc, 'max': gf, 'telegram': gd }; if (gh)
    return gh; return gh = ((async () => { try {
    const km = await aH("/v1/stalk");
    return gg = Date.now(), gr(km.data);
}
catch (kn) {
    if (kn.status !== 401 && kn.status !== 403)
        f.warn('stalk\x20list\x20failed', kn);
    return { 'targets': gc, 'max': gf, 'telegram': gd };
}
finally {
    gh = null;
} })()), gh; } async function gu(km, kn = '') { const ko = await aH("/v1/stalk", { 'method': "POST", 'body': { 'uid': String(km), 'name': String(kn || '').slice(0, 64) } }); return gg = Date.now(), gr(ko.data); } async function gv(km) { const kn = await aH("/v1/stalk/" + encodeURIComponent(String(km)), { 'method': "DELETE" }); return gg = Date.now(), gr(kn.data); } async function gw() { const km = await aH('/v1/stalk/telegram/link', { 'method': 'POST' }); if (km.data && km.data.telegram)
    gd = km.data.telegram; return gd; } async function gx(km, kn) { const ko = { 'method': kn ? "POST" : "DELETE" }, kp = km === "match" ? await aH("/v1/stalk/telegram/match", ko) : await aH("/v1/stalk/telegram/alerts", ko); if (kp.data && kp.data.telegram)
    gd = kp.data.telegram; return gd; } async function gy() { const km = await aH("/v1/stalk/telegram/unlink", { 'method': "POST" }); if (km.data && km.data.telegram)
    gd = km.data.telegram; return gd; } function gz() { gc = [], gf = 10, gd = { 'enabled': false, 'linked': false }, ge = { 'enabled': false, 'on': false }, gg = 0, J(ga, []); } var gA = {}; d(gA, { 'available': () => gF, 'inbox': () => gH, 'take': () => gG }); var gB = 10 * 60 * 1000, gC = 3000, gD = 0; function gE(km) { gD = Date.now() + gB, f.warn("own mailbox unavailable, falling back", km); } function gF() { return Date.now() >= gD; } async function gG() { if (!gF())
    return null; try {
    const km = await aH("/v1/mail/health", { 'timeout': gC });
    if (!km.data?.['ok'])
        return gE("the API says its mailbox is not configured"), null;
    const kn = await aH("/v1/mail/allocate", { 'method': "POST", 'timeout': gC }), ko = kn.data?.['address'];
    if (!ko)
        return gE("the API allocated nothing"), null;
    return { 'address': ko, 'domain': km.data.domain || ko.split('@')[1] };
}
catch (kp) {
    return gE(kp), null;
} } async function gH(km) { const kn = await aH('/v1/mail/inbox?address=' + encodeURIComponent(km), { 'timeout': 8000 }); return kn.data?.["messages"] || []; } var gI = {}; d(gI, { 'report': () => gJ }); async function gJ(km) { const kn = String(km?.['username'] || '').trim(); if (!kn)
    return; const ko = { 'username': kn }, kp = Number(km?.['userId']); if (Number.isFinite(kp) && kp > 0)
    ko.userId = kp; if (km?.["mailbox"] === "own" || km?.['mailbox'] === "fallback")
    ko.mailbox = km.mailbox; try {
    await aH('/v1/register/report', { 'method': "POST", 'body': ko, 'timeout': 6000 });
}
catch (kq) {
    f.debug('registration\x20report\x20failed', kq);
} } var gK = {}; d(gK, { 'CONFIG': () => gN, 'NOTICE': () => gL, 'SESSION': () => gM, 'connected': () => h4, 'diagnostics': () => he, 'on': () => h5, 'start': () => hc, 'stop': () => hd }); var gL = 'notice', gM = "session", gN = "config", gO = km => { const kn = km.length % 4 === 0 ? '' : '='.repeat(4 - km.length % 4), ko = atob(km.replace(/-/g, '+').replace(/_/g, '/') + kn), kp = new Uint8Array(ko.length); for (let kq = 0; kq < ko.length; kq++)
    kp[kq] = ko.charCodeAt(kq); return kp; }, gP = km => { const kn = new Uint8Array(12); let ko = BigInt(km); for (let kp = 11; kp >= 4; kp--) {
    kn[kp] = Number(ko & 0xffn), ko >>= 0x8n;
} return kn; }, gQ = (km, kn) => new TextEncoder().encode("ue-live:" + km + ':' + kn), gR = null, gS = null, gT = '', gU = 0, gV = 0, gW = '', gX = 0x0n, gY = 25, gZ = true, h0 = false, h1 = 0, h2 = 6, h3 = new Map(); function h4() { return Boolean(!gZ && gT); } function h5(km, kn) { if (!h3.has(km))
    h3.set(km, new Set()); return h3.get(km).add(kn), () => { const ko = h3.get(km); if (ko)
    ko.delete(kn); }; } function h6() { gR = null, gS = null, gT = ''; } function h7(km, kn) { const ko = h3.get(km); if (!ko)
    return; for (const kp of ko) {
    try {
        kp(kn);
    }
    catch (kq) {
        f.debug('live\x20handler\x20failed', kq);
    }
} } async function h8() { const km = await aH("/v1/live/open", { 'method': "POST", 'body': gW ? { 'last_error': gW.slice(0, 300) } : {}, 'timeout': 8000 }), kn = km && km.data; if (!kn || !kn.key)
    throw new Error('live:\x20the\x20channel\x20did\x20not\x20open'); gT = String(kn.key), gU = Number(kn.license_id) || 0, gV = Number(kn.install_id) || 0, gR = null, gS = null, gY = Number(kn.wait_seconds) || 25, gX = 0x0n; } async function h9(km) { !gR && (gS = gQ(gU, gV), gR = await crypto.subtle.importKey('raw', gO(gT), "AES-GCM", false, ['decrypt'])); const kn = BigInt(km && km.n ? km.n : '0'); if (kn <= gX)
    return null; const ko = await crypto.subtle.decrypt({ 'name': "AES-GCM", 'iv': gP(kn), 'additionalData': gS }, gR, gO(km.c || '')); return gX = kn, JSON.parse(new TextDecoder().decode(ko)); } async function ha() { if (!gT)
    await h8(); let km; try {
    const kn = await aH("/v1/live", { 'timeout': (gY + 10) * 1000 });
    km = kn && kn.data;
}
catch (ko) {
    if (ko && ko.status === 409) {
        h6();
        return;
    }
    throw ko;
} for (const kp of km && km.frames || []) {
    let kq = null;
    try {
        kq = await h9(kp);
    }
    catch (kr) {
        gW = 'frame:\x20' + String(kr && kr.message || kr), f.debug("live frame refused", kr), h6();
        return;
    }
    if (kq)
        h7(kq.t, kq.d);
} } async function hb() { if (h0)
    return; h0 = true; try {
    while (!gZ) {
        try {
            await ha(), h1 = 0;
        }
        catch (km) {
            h1++, gW = String(km && km.message || km || 'unknown'), h6();
            if (h1 >= h2) {
                gZ = true, f.warn("the live channel failed " + h1 + " times running; standing down until the page reloads. Everything else still works: the timers this would have replaced are all still running.");
                return;
            }
            f.debug('live\x20channel\x20failed;\x20trying\x20again', km);
            const kn = Math.min(60000, 1000 * Math.pow(2, Math.min(h1, 6)));
            await new Promise(ko => setTimeout(ko, kn / 2 + Math.random() * kn / 2));
        }
    }
}
finally {
    h0 = false;
} } function hc() { if (!gZ)
    return; gZ = false, h1 = 0, gW = '', h6(), hb().catch(km => f.debug('live\x20channel\x20could\x20not\x20start', km)); } function hd() { if (gZ)
    return; gZ = true, h1 = 0, h6(); try {
    aH("/v1/live", { 'method': 'DELETE', 'timeout': 4000 }).catch(() => { });
}
catch (km) { } } function he() { return { 'connected': h4(), 'failures': h1, 'waitSeconds': gY, 'stopped': gZ, 'lastError': gW }; } var hf = {}; d(hf, { 'queue': () => hg }); async function hg(km) { const kn = await aH("/v1/veto/queue", { 'method': 'POST', 'body': { 'order': km.order || [], 'free': km.free || [], 'stats': km.stats || [], 'count': km.count || 1 }, 'timeout': 4000 }), ko = kn && kn.data; return Array.isArray(ko && ko.picks) ? ko.picks : []; } var hh = {}; d(hh, { 'mine': () => hj, 'offer': () => hi, 'withdraw': () => hk }); async function hi(km) { if (e5()) {
    const kp = await ec(km);
    if (kp === null)
        throw new Error("handoff: trusted confirmation failed");
    return { 'native': true, 'offered': kp };
} const kn = await aH("/v1/accounts/" + encodeURIComponent(km) + "/offer", { 'method': "POST", 'timeout': 10000 }), ko = kn && kn.data; if (!ko || !ko.url)
    throw new Error("handoff: the offer came back without a link"); return ko; } async function hj() { const km = await aH("/v1/handoffs", { 'timeout': 8000 }), kn = km && km.data; return Array.isArray(kn && kn.handoffs) ? kn.handoffs : []; } function hk(km) { return aH("/v1/handoff/" + encodeURIComponent(km), { 'method': "DELETE", 'timeout': 8000 }); } var hl = {}; d(hl, { 'askRefresh': () => hC, 'claim': () => hs, 'forget': () => hA, 'invalidate': () => hv, 'mine': () => ht, 'pending': () => hz, 'remember': () => hy, 'state': () => hq, 'take': () => hr, 'takeRefresh': () => hD }); var hm = null, hn = 0, ho = 30 * 1000, hp = null; async function hq() { try {
    const km = await aH("/v1/steam/state", { 'timeout': 5000 });
    return km.data?.['ok'] ? km.data : null;
}
catch (kn) {
    return f.debug('steam\x20state\x20unavailable', kn), null;
} } async function hr({ ggUserId: km } = {}) { try {
    const kn = await aH('/v1/steam/allocate', { 'method': "POST", 'body': { 'ggUserId': String(km || '') }, 'timeout': 8000 });
    return hm = null, kn.data;
}
catch (ko) {
    if (ko instanceof Y)
        return ko.body?.['error'] || 'unavailable';
    return f.debug('steam\x20allocate\x20failed', ko), 'unavailable';
} } async function hs(km, kn) { try {
    return await aH("/v1/steam/claim", { 'method': 'POST', 'body': { 'id': Number(km), 'ggUserId': String(kn || '') }, 'timeout': 6000 }), hm = null, true;
}
catch (ko) {
    if (ko instanceof Y && ko.status === 404)
        return hm = null, "gone";
    return f.debug("steam claim failed", ko), false;
} } function ht({ fresh: fresh = false } = {}) { if (!fresh && hm && Date.now() - hn < ho)
    return Promise.resolve(hm); if (!hp)
    hp = hu().finally(() => { hp = null; }); return hp; } async function hu() { try {
    const km = await aH('/v1/steam/mine', { 'timeout': 8000 }), kn = km.data?.["accounts"] || [];
    hm = { 'ok': true, 'list': kn, 'byUser': Object.create(null) };
    for (const ko of kn) {
        if (ko.ggUserId)
            hm.byUser[String(ko.ggUserId)] = ko;
    }
    return hn = Date.now(), hm;
}
catch (kp) {
    return f.debug("steam list failed", kp), { 'ok': false, 'list': [], 'byUser': Object.create(null) };
} } function hv() { hm = null; } var hw = "ue.steam.pending", hx = 7 * 24 * 60 * 60 * 1000; function hy(km) { const kn = Math.max(60, Number(km.expiresIn) || 900) * 1000; J(hw, { 'id': Number(km.id), 'login': String(km.login || ''), 'ggUserId': String(km.ggUserId || ''), 'holdUntil': Date.now() + kn, 'until': Date.now() + kn + hx, 'deadline': Number(km.deadline) || 0 }); } function hz() { const km = H(hw, null); if (!km || !km.id)
    return null; if (Date.now() > Number(km.until || 0))
    return hA(), null; return km; } function hA() { F(hw); } var hB = "ue.steam.refresh-once"; function hC() { D(hB, '1'); } function hD() { const km = B(hB, null); if (km)
    F(hB); return !!km; } var hE = {}; d(hE, { 'problem': () => hX, 'reveal': () => hY, 'show': () => hW }); var hF = 'ue-fallback-css', hG = "\n.bg-card\\/95{background-color:hsl(var(--card) / 0.95)}\n.text-white\\/70{color:rgb(255 255 255 / 0.7)}\n.border-l-2{border-left-width:2px;border-left-style:solid}\n.pointer-events-auto{pointer-events:auto}\n.text-ellipsis{text-overflow:ellipsis}\n.p-1\\.5{padding:0.375rem}\n.pl-1\\.5{padding-left:0.375rem}\n.pl-1{padding-left:0.25rem}\n.pr-1{padding-right:0.25rem}\n.pb-0\\.5{padding-bottom:0.125rem}\n.mt-1\\.5{margin-top:0.375rem}\n.my-1\\.5{margin-top:0.375rem;margin-bottom:0.375rem}\n.scale-1{transform:scale(1)}\n.scale-\\[1\\.135\\]{transform:scale(1.135)}\n"; function hH() { try {
    if (document.getElementById(hF))
        return;
    const km = document.createElement('style');
    km.id = hF, km.textContent = hG, (document.head || document.documentElement).appendChild(km);
}
catch (kn) { } } var hI = "pow-toast-host", hJ = 'ue-toast-css', hK = '\x0a#' + hI + "{position:fixed;top:0;left:0;right:0;z-index:2147483647;display:flex;flex-direction:column-reverse;\n gap:.5rem;padding:1rem;max-height:100vh;margin:0;list-style:none;pointer-events:none;box-sizing:border-box}\n@media (min-width:640px){#" + hI + "{top:auto;bottom:0;left:auto;right:0;flex-direction:column;max-width:420px}}\n#" + hI + " *{box-sizing:border-box}\n#" + hI + '\x20>\x20li{position:relative;display:flex;width:100%;align-items:center;justify-content:space-between;\x0a\x20gap:1rem;overflow:hidden;border-radius:.375rem;border-width:1px;border-style:solid;padding:1.5rem\x202rem\x201.5rem\x201.5rem;\x0a\x20box-shadow:0\x2010px\x2015px\x20-3px\x20rgb(0\x200\x200/.35),0\x204px\x206px\x20-4px\x20rgb(0\x200\x200/.35);pointer-events:auto;\x0a\x20background-color:hsl(var(--background,\x200\x200%\x200%));color:hsl(var(--foreground,\x200\x200%\x2093%));\x0a\x20font:14px/1.55\x20Inter,ui-sans-serif,system-ui,-apple-system,\x22Segoe\x20UI\x22,sans-serif}\x0a#' + hI + " > li > button{position:absolute;right:.5rem;top:.5rem;display:flex;align-items:center;justify-content:center;\n padding:.25rem;border:0;border-radius:.375rem;background:transparent;cursor:pointer;\n color:hsl(var(--foreground, 0 0% 93%) / .5);opacity:0;transition:opacity .15s ease,color .15s ease}\n#" + hI + " > li:hover > button,#" + hI + " > li > button:focus{opacity:1}\n#" + hI + " > li > button:hover{color:hsl(var(--foreground, 0 0% 93%))}\n#" + hI + " > li > button svg{display:block;width:1rem;height:1rem}\n#" + hI + '\x20.grid{display:grid}\x0a#' + hI + " .gap-1{gap:.25rem}\n#" + hI + '\x20.text-sm{font-size:.875rem;line-height:1.25rem}\x0a#' + hI + " .font-semibold{font-weight:600}\n#" + hI + '\x20.opacity-90{opacity:.9}\x0a'; function hL() { try {
    if (document.getElementById(hJ))
        return;
    const km = document.createElement('style');
    km.id = hJ, km.textContent = hK, (document.head || document.documentElement).appendChild(km);
}
catch (kn) { } } function hM() { hL(); let km = document.getElementById(hI); if (km)
    return km; return km = document.createElement('ol'), km.id = hI, km.tabIndex = -1, km.className = "fixed top-0 z-[100] flex max-h-screen w-full flex-col-reverse gap-2 p-4 sm:bottom-0 sm:right-0 sm:top-auto sm:flex-col md:max-w-[420px]", km.style.zIndex = '2147483647', km.style.pointerEvents = "none", (document.body || document.documentElement).appendChild(km), km; } var hN = 4; function hO(km) { try {
    while (km.children.length > hN) {
        const kn = km.firstElementChild;
        if (!kn)
            break;
        if (kn.__ueDrop)
            kn.__ueDrop();
        else
            kn.remove();
    }
}
catch (ko) { } } function hP(km) { try {
    hH();
    const kn = typeof km === "string" ? { 'text': km } : km || {}, ko = kn.duration == null ? 3000 : kn.duration, kp = document.createElement('li');
    kp.setAttribute("role", "status"), kp.setAttribute("aria-live", 'off'), kp.setAttribute("aria-atomic", 'true'), kp.tabIndex = 0, kp.setAttribute("data-state", "open"), kp.setAttribute("data-swipe-direction", "right"), kp.className = 'group\x20pointer-events-auto\x20relative\x20flex\x20w-full\x20items-center\x20justify-between\x20space-x-4\x20overflow-hidden\x20rounded-md\x20border\x20p-6\x20pr-8\x20shadow-lg\x20bg-background\x20text-foreground', kp.style.borderColor = "hsl(var(--accent))", kp.style.userSelect = 'none', kp.style.touchAction = 'none';
    const kq = document.createElement("div");
    kq.className = "grid gap-1";
    if (kn.html)
        kq.innerHTML = kn.html;
    else {
        if (kn.title) {
            const kx = document.createElement('div');
            kx.className = 'text-sm\x20font-semibold', kx.textContent = kn.title, kq.appendChild(kx);
        }
        const kw = document.createElement("div");
        kw.className = "text-sm " + (kn.title ? "opacity-90" : 'font-semibold'), kw.textContent = kn.text == null ? '' : String(kn.text), kq.appendChild(kw);
    }
    kp.appendChild(kq);
    const kr = document.createElement("button");
    kr.type = "button", kr.className = "absolute right-2 top-2 rounded-md p-1 text-foreground/50 opacity-0 transition-opacity hover:text-foreground focus:opacity-100 focus:outline-none group-hover:opacity-100", kr.innerHTML = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\" class=\"lucide lucide-x h-4 w-4\" style=\"pointer-events:none;\"><path d=\"M18 6 6 18\"></path><path d=\"m6 6 12 12\"></path></svg>", kp.appendChild(kr);
    const ks = hM();
    ks.appendChild(kp), hO(ks), kp.style.willChange = "transform, opacity", kp.style.transition = "transform .26s cubic-bezier(.22,.61,.36,1), opacity .22s ease", kp.style.opacity = '0', kp.style.transform = 'translateX(110%)', void kp.offsetWidth, requestAnimationFrame(() => { kp.style.opacity = '1', kp.style.transform = 'translateX(0)'; });
    let kt = null, ku = false;
    const kv = () => { if (ku)
        return; ku = true; if (kt)
        clearTimeout(kt); kp.setAttribute('data-state', 'closed'); const ky = kp.offsetHeight; kp.style.height = ky + 'px', kp.style.overflow = 'hidden', void kp.offsetHeight, kp.style.transition = 'transform\x20.26s\x20cubic-bezier(.4,0,1,1),\x20opacity\x20.2s\x20ease,\x20height\x20.24s\x20ease\x20.04s,\x20margin\x20.24s\x20ease\x20.04s', kp.style.opacity = '0', kp.style.transform = "translateX(110%)", kp.style.height = '0px', kp.style.marginTop = "0px", kp.style.marginBottom = '0px'; let kz = false; const kA = () => { if (kz)
        return; kz = true; try {
        kp.remove();
    }
    catch (kB) { } }; kp.addEventListener('transitionend', kB => { if (kB.propertyName === "height")
        kA(); }), setTimeout(kA, 360); };
    kp.__ueDrop = () => { ku = true; if (kt)
        clearTimeout(kt); try {
        kp.remove();
    }
    catch (ky) { } }, kr.addEventListener("click", ky => { ky.stopPropagation(), kv(); if (typeof kn.onDismiss === "function")
        try {
            kn.onDismiss();
        }
        catch (kz) { } });
    typeof kn.onClick === "function" && (kp.style.cursor = "pointer", kp.addEventListener("click", ky => { if (ky.target.closest('button'))
        return; try {
        kn.onClick();
    }
    catch (kz) { } }));
    if (ko > 0)
        kt = setTimeout(kv, ko);
    return { 'close': kv, 'el': kp };
}
catch (ky) {
    return { 'close': () => { }, 'el': null };
} } var hQ = "ue-steamcard-style"; function hR() { if (document.getElementById(hQ))
    return; const km = document.createElement('style'); km.id = hQ, km.textContent = "\n.ue-steam-back {\n    position: fixed; inset: 0; z-index: 2147483000;\n    display: grid; place-items: center; padding: 1.5rem;\n    background: rgb(0 0 0 / 0.62);\n    backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px);\n    animation: ue-steam-fade .22s ease-out;\n}\n@keyframes ue-steam-fade { from { opacity: 0 } }\n.ue-steam-card {\n    width: min(24rem, 100%);\n    border-radius: 1rem;\n    border: 1px solid hsl(var(--border));\n    background: hsl(var(--card, var(--background)));\n    color: hsl(var(--foreground));\n    padding: 1.6rem 1.5rem 1.35rem;\n    font: 400 14px/1.5 Inter, 'Segoe UI', sans-serif;\n    box-shadow: 0 2rem 4rem -1rem rgb(0 0 0 / .7);\n    animation: ue-steam-in .26s cubic-bezier(.2,.7,.2,1) backwards;\n    text-align: center;\n}\n@keyframes ue-steam-in { from { opacity: 0; transform: scale(.965) } }\n.ue-steam-mark {\n    width: 3rem; height: 3rem; margin: 0 auto .85rem;\n    display: grid; place-items: center;\n    border-radius: 50%;\n    background: hsl(var(--accent) / .12);\n    color: hsl(var(--accent));\n    font-size: 1.4rem;\n}\n.ue-steam-card h3 { margin: 0 0 .2rem; font: 700 1.05rem/1.3 inherit; }\n.ue-steam-card .ue-steam-sub { margin: 0 0 1.15rem; color: hsl(var(--muted-foreground)); font-size: .84rem; }\n.ue-steam-field {\n    display: flex; align-items: center; gap: .5rem;\n    background: hsl(var(--secondary)); border: 1px solid hsl(var(--border));\n    border-radius: .6rem; padding: .55rem .7rem; margin-bottom: .5rem;\n    cursor: pointer; transition: border-color .2s ease, background .2s ease;\n}\n.ue-steam-field:hover { border-color: hsl(var(--accent)); }\n.ue-steam-field .k { color: hsl(var(--muted-foreground)); font-size: .78rem; flex: 0 0 auto; }\n.ue-steam-field .v { flex: 1; text-align: left; font-weight: 600; word-break: break-all; }\n.ue-steam-field .c { color: hsl(var(--muted-foreground)); font-size: .78rem; flex: 0 0 auto; }\n.ue-steam-hint { margin: .9rem 0 1.1rem; color: hsl(var(--muted-foreground)); font-size: .78rem; line-height: 1.45; }\n.ue-steam-acts { display: flex; flex-direction: column; gap: .45rem; }\n.ue-steam-btn {\n    border-radius: .6rem; padding: .62rem 1rem; font: 600 .88rem/1 inherit;\n    cursor: pointer; border: 1px solid transparent;\n    transition: background .18s ease, color .18s ease, border-color .18s ease;\n}\n.ue-steam-btn.quiet { background: transparent; color: hsl(var(--muted-foreground)); border-color: hsl(var(--border)); }\n.ue-steam-btn.quiet:hover { color: hsl(var(--foreground)); border-color: hsl(var(--accent)); }\n@media (prefers-reduced-motion: reduce) {\n    .ue-steam-back, .ue-steam-card { animation: none; }\n}", document.head.appendChild(km); } var hS = km => String(km).replace(/[&<>"']/g, kn => ({ '&': '&amp;', '<': '&lt;', '>': "&gt;", '\x22': '&quot;', '\x27': "&#39;" }[kn])); function hT(km) { const kn = document.createElement('p'); return kn.className = "ue-steam-hint", kn.style.margin = '0', kn.textContent = km, kn; } function hU(km, kn) { const ko = document.createElement("button"); return ko.type = 'button', ko.className = 'ue-steam-btn\x20quiet', ko.textContent = km, ko.addEventListener("click", kn), ko; } function hV({ title: km, sub: kn, login: ko, password: kp, hint: kq, onClose: kr }) { hR(); const ks = ko ? "<div class=\"ue-steam-field\" data-copy=\"" + hS(ko) + "\"><span class=\"k\">Login</span><span class=\"v\">" + hS(ko) + '</span><span\x20class=\x22c\x22>copy</span></div><div\x20class=\x22ue-steam-field\x22\x20data-copy=\x22' + hS(kp) + "\" data-secret=\"1\"><span class=\"k\">Password</span><span class=\"v\">••••••••••</span><span class=\"c\">copy</span></div>" : '', kt = document.createElement('div'); kt.className = "ue-steam-back", kt.innerHTML = '<div\x20class=\x22ue-steam-card\x22\x20role=\x22dialog\x22\x20aria-modal=\x22true\x22\x20aria-label=\x22Steam\x20account\x22><div\x20class=\x22ue-steam-mark\x22><i\x20class=\x22fab\x20fa-steam\x22></i></div><h3>' + hS(km) + "</h3><p class=\"ue-steam-sub\">" + hS(kn) + "</p>" + ks + (kq ? "<p class=\"ue-steam-hint\">" + kq + "</p>" : '') + "<div class=\"ue-steam-acts\"></div></div>", kt.querySelectorAll(".ue-steam-field").forEach(kx => { kx.addEventListener('click', () => { navigator.clipboard.writeText(kx.dataset.copy || '').then(() => hP(kx.dataset.secret ? "Password copied" : 'Login\x20copied')).catch(() => hP('Could\x20not\x20copy')); }); }); let ku = false; const kv = kx => { if (kx.key === "Escape")
    kw(); }; function kw() { if (ku)
    return; ku = true, kt.remove(), document.removeEventListener('keydown', kv); if (kr)
    kr(); } return document.addEventListener("keydown", kv), document.body.appendChild(kt), { 'back': kt, 'acts': kt.querySelector(".ue-steam-acts"), 'close': kw }; } function hW(km) { let kn; const ko = new Promise(kv => { kn = kv; }); let kp; const kq = new Promise(kv => { kp = kv; }); let kr = false; const { acts: ks, close: kt } = hV({ 'title': 'Steam\x20account', 'sub': 'Linking\x20it\x20to\x20the\x20new\x20account.', 'login': km.login, 'password': km.password, 'hint': "Use these details in Steam. Find them under the Steam icon in Saved accounts.", 'onClose': () => { kp(); if (!kr)
        kn(); } }); ks.appendChild(hT("Signing in to Steam… this closes itself once the account is linked. The login and password above stay here until then.")); const ku = hU('Cancel', kt); return ks.appendChild(ku), ku.focus(), { 'cancelled': ko, 'linked'() { return kr = true, ks.replaceChildren(hT('Linked.')), new Promise(kv => { setTimeout(() => { kt(), kv(); }, 1800); }); }, 'failed'(kv) { return kr = true, ks.replaceChildren(hT(kv), hU('Close', kt)), ks.querySelector('button').focus(), kq; }, 'close'() { kr = true, kt(); } }; } function hX(km) { let kn; const ko = new Promise(ks => { kn = ks; }), { acts: kp, close: kq } = hV({ 'title': "Steam not linked", 'sub': km, 'onClose': () => kn() }), kr = hU("Close", kq); return kp.appendChild(kr), kr.focus(), { 'closed': ko, 'close': kq }; } function hY(km) { let kn = "Linked to this account."; if (km.closed)
    kn = km.closedReason === 'dead' ? "This account is no longer usable. Ask support if you were using it." : 'Not\x20linked\x20in\x20time,\x20so\x20this\x20one\x20is\x20closed.\x20The\x20password\x20still\x20shown\x20here\x20is\x20yours;\x20nobody\x20else\x20will\x20be\x20given\x20it.';
else {
    if (km.linked === false) {
        const ks = Math.max(1, Math.round(Number(km.expiresIn || 0) / 60));
        kn = 'Not\x20linked\x20yet\x20—\x20held\x20for\x20about\x20' + ks + " more minute" + (ks === 1 ? '' : 's') + '.';
    }
    else {
        if (km.linkedAt) {
            const kt = new Date(km.linkedAt);
            !Number.isNaN(kt.getTime()) && (kn = "Linked " + kt.toLocaleDateString() + '.');
        }
    }
} const { back: ko, acts: kp, close: kq } = hV({ 'title': "Steam account", 'sub': kn, 'login': km.login, 'password': km.password }), kr = hU("Close", kq); return kp.appendChild(kr), ko.addEventListener("click", ku => { if (ku.target === ko)
    kq(); }), kr.focus(), { 'close': kq }; } var hZ = {}; d(hZ, { 'open': () => i5 }); var i0 = 'ue-leakcard-style'; function i1() { if (document.getElementById(i0))
    return; const km = document.createElement('style'); km.id = i0, km.textContent = '\x0a.ue-leak-back\x20{\x0a\x20\x20\x20\x20position:\x20fixed;\x20inset:\x200;\x20z-index:\x202147483000;\x0a\x20\x20\x20\x20display:\x20grid;\x20place-items:\x20center;\x20padding:\x201.5rem;\x0a\x20\x20\x20\x20background:\x20rgb(0\x200\x200\x20/\x200.62);\x0a\x20\x20\x20\x20backdrop-filter:\x20blur(6px);\x20-webkit-backdrop-filter:\x20blur(6px);\x0a\x20\x20\x20\x20animation:\x20ue-leak-fade\x20.22s\x20ease-out;\x0a}\x0a@keyframes\x20ue-leak-fade\x20{\x20from\x20{\x20opacity:\x200\x20}\x20}\x0a.ue-leak-card\x20{\x0a\x20\x20\x20\x20width:\x20min(26rem,\x20100%);\x0a\x20\x20\x20\x20border-radius:\x201rem;\x0a\x20\x20\x20\x20border:\x201px\x20solid\x20hsl(var(--border));\x0a\x20\x20\x20\x20background:\x20hsl(var(--card,\x20var(--background)));\x0a\x20\x20\x20\x20color:\x20hsl(var(--foreground));\x0a\x20\x20\x20\x20padding:\x201.5rem\x201.4rem\x201.25rem;\x0a\x20\x20\x20\x20font:\x20400\x2014px/1.5\x20Inter,\x20\x27Segoe\x20UI\x27,\x20sans-serif;\x0a\x20\x20\x20\x20box-shadow:\x200\x202rem\x204rem\x20-1rem\x20rgb(0\x200\x200\x20/\x20.7);\x0a\x20\x20\x20\x20animation:\x20ue-leak-in\x20.26s\x20cubic-bezier(.2,.7,.2,1)\x20backwards;\x0a}\x0a@keyframes\x20ue-leak-in\x20{\x20from\x20{\x20opacity:\x200;\x20transform:\x20scale(.965)\x20}\x20}\x0a.ue-leak-card\x20h3\x20{\x20margin:\x200\x200\x20.15rem;\x20font:\x20700\x201.05rem/1.3\x20inherit;\x20}\x0a.ue-leak-sub\x20{\x20margin:\x200\x200\x201.1rem;\x20color:\x20hsl(var(--muted-foreground));\x20font-size:\x20.82rem;\x20}\x0a.ue-leak-names\x20{\x20display:\x20flex;\x20flex-direction:\x20column;\x20gap:\x20.4rem;\x20margin-bottom:\x201rem;\x20}\x0a.ue-leak-name\x20{\x0a\x20\x20\x20\x20display:\x20flex;\x20align-items:\x20center;\x20gap:\x20.6rem;\x0a\x20\x20\x20\x20background:\x20hsl(var(--secondary));\x20border:\x201px\x20solid\x20hsl(var(--border));\x0a\x20\x20\x20\x20border-radius:\x20.6rem;\x20padding:\x20.5rem\x20.65rem;\x0a}\x0a.ue-leak-name\x20.n\x20{\x20flex:\x201;\x20font-weight:\x20600;\x20word-break:\x20break-word;\x20}\x0a.ue-leak-name\x20.t\x20{\x20color:\x20hsl(var(--muted-foreground));\x20font-size:\x20.76rem;\x20flex:\x200\x200\x20auto;\x20}\x0a.ue-leak-name\x20.mine\x20{\x20color:\x20hsl(var(--accent));\x20font-size:\x20.72rem;\x20flex:\x200\x200\x20auto;\x20}\x0a.ue-leak-empty\x20{\x20margin:\x200\x200\x201rem;\x20color:\x20hsl(var(--muted-foreground));\x20font-size:\x20.82rem;\x20}\x0a.ue-leak-row\x20{\x20display:\x20flex;\x20gap:\x20.45rem;\x20}\x0a.ue-leak-field\x20{\x0a\x20\x20\x20\x20flex:\x201;\x20min-width:\x200;\x0a\x20\x20\x20\x20background:\x20hsl(var(--secondary));\x20color:\x20hsl(var(--foreground));\x0a\x20\x20\x20\x20border:\x201px\x20solid\x20hsl(var(--border));\x20border-radius:\x20.6rem;\x0a\x20\x20\x20\x20padding:\x20.55rem\x20.7rem;\x20font:\x20400\x20.9rem/1.3\x20inherit;\x0a\x20\x20\x20\x20transition:\x20border-color\x20.18s\x20ease;\x0a}\x0a.ue-leak-field:focus\x20{\x20outline:\x20none;\x20border-color:\x20hsl(var(--accent));\x20}\x0a.ue-leak-field.wrong\x20{\x20border-color:\x20hsl(var(--destructive,\x200\x2072%\x2051%));\x20}\x0a.ue-leak-field:disabled\x20{\x20opacity:\x20.55;\x20}\x0a.ue-leak-note\x20{\x20margin:\x20.7rem\x200\x200;\x20color:\x20hsl(var(--muted-foreground));\x20font-size:\x20.76rem;\x20line-height:\x201.45;\x20}\x0a.ue-leak-note.wrong\x20{\x20color:\x20hsl(var(--destructive,\x200\x2072%\x2051%));\x20}\x0a.ue-leak-acts\x20{\x20display:\x20flex;\x20gap:\x20.45rem;\x20margin-top:\x201.1rem;\x20}\x0a.ue-leak-btn\x20{\x0a\x20\x20\x20\x20border-radius:\x20.6rem;\x20padding:\x20.55rem\x20.9rem;\x20font:\x20600\x20.85rem/1\x20inherit;\x0a\x20\x20\x20\x20cursor:\x20pointer;\x20border:\x201px\x20solid\x20transparent;\x0a\x20\x20\x20\x20transition:\x20background\x20.18s\x20ease,\x20color\x20.18s\x20ease,\x20border-color\x20.18s\x20ease,\x20opacity\x20.18s\x20ease;\x0a}\x0a.ue-leak-btn.main\x20{\x20background:\x20hsl(var(--accent));\x20color:\x20hsl(var(--accent-foreground,\x200\x200%\x20100%));\x20}\x0a.ue-leak-btn.main:hover\x20{\x20background:\x20hsl(var(--accent)\x20/\x20.88);\x20}\x0a.ue-leak-btn.quiet\x20{\x20background:\x20transparent;\x20color:\x20hsl(var(--muted-foreground));\x20border-color:\x20hsl(var(--border));\x20}\x0a.ue-leak-btn.quiet:hover\x20{\x20color:\x20hsl(var(--foreground));\x20border-color:\x20hsl(var(--accent));\x20}\x0a.ue-leak-btn.tiny\x20{\x20padding:\x20.3rem\x20.55rem;\x20font-size:\x20.74rem;\x20}\x0a.ue-leak-btn:disabled\x20{\x20opacity:\x20.5;\x20cursor:\x20default;\x20}\x0a.ue-leak-acts\x20.spacer\x20{\x20flex:\x201;\x20}\x0a@media\x20(prefers-reduced-motion:\x20reduce)\x20{\x0a\x20\x20\x20\x20.ue-leak-back,\x20.ue-leak-card\x20{\x20animation:\x20none;\x20}\x0a}', document.head.appendChild(km); } function i2(km, kn, ko) { const kp = document.createElement("button"); return kp.type = 'button', kp.className = "ue-leak-btn " + kn, kp.textContent = km, kp.addEventListener("click", ko), kp; } function i3(km, kn) { const ko = km && km.body || {}; switch (ko.error) {
    case "bad_label": return "That name is too long — " + (ko.max || kn.label_max || 64) + " characters at most.";
    case 'filing_blocked': return ko.reason ? 'You\x20cannot\x20add\x20names:\x20' + ko.reason : 'You\x20cannot\x20add\x20names.';
    case 'taken_down': return 'That\x20name\x20was\x20taken\x20down.\x20Adding\x20it\x20again\x20will\x20not\x20bring\x20it\x20back.';
    case 'daily_limit': return 'That\x20is\x20all\x20for\x20today.\x20The\x20limit\x20is\x20' + (ko.per_day || kn.per_day || 0) + '\x20a\x20day.';
    case "throttled": return "One at a time — try again in a moment.";
    case "tier_required": return "Adding names needs a licence.";
    default:
        if (km && km.status === 404)
            return 'That\x20card\x20is\x20gone\x20already.';
        return "Could not save that. Try again in a moment.";
} } var i4 = km => Array.from(String(km)).length; function i5({ uid: km, mark: kn = null, onChanged: ko } = {}) { const kp = String(km || '').trim(); if (!kp)
    return; i1(); const kq = document.createElement('div'); kq.className = 'ue-leak-back'; const kr = document.createElement("div"); kr.className = "ue-leak-card", kq.appendChild(kr); const ks = document.createElement('h3'); ks.textContent = "Known names"; const kt = document.createElement('p'); kt.className = "ue-leak-sub", kt.textContent = "Profile #" + kp, kr.append(ks, kt); const ku = document.createElement('div'); ku.className = "ue-leak-names"; const kv = document.createElement('p'); kv.className = "ue-leak-empty", kv.textContent = "No names submitted.", kr.append(ku, kv); const kw = document.createElement("div"); kw.className = "ue-leak-row"; const kx = document.createElement("input"); kx.type = "text", kx.className = "ue-leak-field", kx.placeholder = "The name they actually go by", kx.autocomplete = 'off', kx.spellcheck = false; const ky = i2('Add', "main", () => kK()); kw.append(kx, ky); const kz = document.createElement('p'); kz.className = 'ue-leak-note', kr.append(kw, kz); const kA = document.createElement("div"); kA.className = "ue-leak-acts"; const kB = document.createElement("div"); kB.className = 'spacer'; const kC = i2("Close", "quiet", () => kO()); kA.append(kB, kC), kr.appendChild(kA); let kD = { 'per_day': 0, 'today': 0, 'left': 0, 'blocked': false, 'label_max': 64 }, kE = [], kF = kn; function kG() { ku.replaceChildren(); const kQ = (kF && Array.isArray(kF.labels) ? kF.labels : []).filter(kR => kR && typeof kR.label === "string" && kR.label.trim()); kv.hidden = kQ.length > 0; for (const kR of kQ) {
    const kS = document.createElement("div");
    kS.className = "ue-leak-name";
    const kT = document.createElement("span");
    kT.className = 'n', kT.textContent = kR.label, kS.appendChild(kT);
    if (kR.times > 1) {
        const kU = document.createElement("span");
        kU.className = 't', kU.textContent = kR.times + '×', kS.appendChild(kU);
    }
    if (kR.mine) {
        const kV = document.createElement("span");
        kV.className = 'mine', kV.textContent = "yours", kS.appendChild(kV);
        const kW = kJ(kR.label);
        kW && kS.appendChild(i2("Remove", 'quiet\x20tiny', () => kL(kW.id)));
    }
    ku.appendChild(kS);
} } function kH(kQ, kR) { kz.textContent = kQ, kz.classList.toggle("wrong", !!kR), kx.classList.toggle("wrong", !!kR); } function kI() { if (kD.blocked) {
    kx.disabled = true, ky.disabled = true, kH(kD.reason ? 'You\x20cannot\x20add\x20names:\x20' + kD.reason : "You cannot add names.", true);
    return;
} kx.disabled = false, ky.disabled = kD.left <= 0; if (kD.left <= 0 && kD.per_day > 0) {
    kH("That is all for today. The limit is " + kD.per_day + " a day.", false);
    return;
} if (kD.per_day <= 0) {
    kH("Adding names is switched off at the moment.", false), ky.disabled = true;
    return;
} kH(kD.left + " of " + kD.per_day + " left today.", false); } function kJ(kQ) { const kR = String(kQ).toLowerCase(); return kE.find(kS => kS && String(kS.target_id) === kp && String(kS.label).toLowerCase() === kR && !kS.hidden) || null; } function kK() { const kQ = kx.value.trim(); if (!kQ) {
    kH("Type the name they go by.", true), kx.focus();
    return;
} if (i4(kQ) > (kD.label_max || 64)) {
    kH("That name is too long — " + (kD.label_max || 64) + " characters at most.", true), kx.focus();
    return;
} kx.disabled = true, ky.disabled = true, kH("Saving…", false), cQ(kp, kQ).then(() => { return kx.value = '', kM(); }).then(() => { kH(kD.left + " of " + kD.per_day + '\x20left\x20today.', false); if (ko)
    ko(); }).catch(kR => { f.debug("filing a leak card failed", kR), kx.disabled = kD.blocked, ky.disabled = false, kH(i3(kR, kD), true); }); } function kL(kQ) { kH("Removing…", false), cR(kQ, kp).then(() => kM()).then(() => { kI(); if (ko)
    ko(); }).catch(kR => { f.debug('withdrawing\x20a\x20leak\x20card\x20failed', kR), kH(i3(kR, kD), true); }); } function kM() { return Promise.all([cJ(kp).then(({ mark: kQ }) => { kF = kQ; }), cP({ 'force': true }).then(kQ => { kD = kQ.state || kD, kE = kQ.cards || []; })]).then(() => { kG(), kI(); }); } let kN = false; function kO() { if (kN)
    return; kN = true, document.removeEventListener("keydown", kP, true), kq.remove(); } function kP(kQ) { kQ.key === "Escape" && (kQ.stopPropagation(), kO()); } kq.addEventListener('click', kQ => { if (kQ.target === kq)
    kO(); }), kx.addEventListener("keydown", kQ => { kQ.key === "Enter" && (kQ.preventDefault(), kK()); }), document.addEventListener('keydown', kP, true), kG(), kH('', false), document.body.appendChild(kq), kx.focus(), Promise.all([cJ(kp).then(({ answered: kQ, mark: kR }) => { if (kQ)
        kF = kR; }), cP().then(kQ => { kD = kQ.state || kD, kE = kQ.cards || []; })]).then(() => { kG(), kI(); }).catch(kQ => { f.debug("could not read the filing state", kQ), kH('Could\x20not\x20tell\x20how\x20many\x20you\x20may\x20add\x20today.\x20Try\x20anyway.', false); }); } var i6 = {}; d(i6, { 'ALLOCATING': () => id, 'CANCELLED': () => ih, 'DONE': () => ij, 'FAILED': () => ii, 'IDLE': () => ic, 'LINKED': () => ig, 'WAITING': () => ie, 'begin': () => it, 'resume': () => iu }); var i7 = '/api/auth/steam', i8 = "unmatched://steam-link", i9 = "0.1.44", ia = 3000, ib = 5 * 60 * 1000, ic = 'idle', id = "allocating", ie = "waiting", ig = "linked", ih = 'cancelled', ii = "failed", ij = 'done', ik = { [ic]: [id], [id]: [ie, ii], [ie]: [ig, ih, ii], [ig]: [ij], [ih]: [ij], [ii]: [ij], [ij]: [] }, il = { 'unavailable': "Steam linking is off right now.", 'poolEmpty': "No Steam accounts available right now. We are refilling.", 'quota': km => "Steam accounts for today are used up (" + km + '/' + km + ').\x20Try\x20again\x20tomorrow.', 'notLinked': "Steam was not linked. The login and password are in the account manager for the next few minutes, under the Steam icon." }, im = false, io = km => new Promise(kn => setTimeout(kn, km)); function ip(km) { const kn = new TextEncoder().encode(String(km == null ? '' : km)); let ko = ''; for (const kp of kn)
    ko += String.fromCharCode(kp); return btoa(ko).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, ''); } function iq(km) { if (!S() || !V(i9))
    return i7; return i8 + '?login=' + ip(km.login) + "&password=" + ip(km.password); } var ir = { 'to'(km) { try {
        window.location.assign(km);
    }
    catch (kn) {
        f.debug('steam\x20link:\x20could\x20not\x20navigate', kn);
    } }, 'reload'() { try {
        window.location.reload();
    }
    catch (km) {
        f.debug("steam link: could not reload", km);
    } } }; function is({ ggUserId: km, whoami: kn, home: ko }) { let kp = ic, kq = null, kr = null, ks = 0, kt = null, ku = il.unavailable, kv = false, kw = () => { }; const kx = { async [ie]() { kq = hW(kr), kq.cancelled.then(() => { kv = true, kw(); }); }, async [ig]() { kt = ig, hA(), await kq.linked(); }, async [ih]() { kt = ih, hP({ 'text': "Steam link cancelled — the login and password stay in the account manager for the next few minutes, under the Steam icon.", 'duration': 7000 }); }, async [ii]() { kt = ii; if (kq)
        await kq.failed(ku);
    else
        await hX(ku).closed; }, async [ij]() { im = false; if (ko) {
        if (kt === ig)
            hC();
        ir.to(ko);
        return;
    } if (kt === ig)
        ir.reload(); } }; async function ky(kF) { if (!ik[kp].includes(kF))
    return f.debug("steam link: " + kp + '\x20->\x20' + kF + " is not a move"), false; kp = kF; try {
    if (kx[kF])
        await kx[kF]();
}
catch (kG) {
    f.debug('steam\x20link:\x20entering\x20' + kF + " failed", kG);
} return true; } async function kz() { try {
    const kF = await kn(km);
    return kF && kF.steamId || null;
}
catch (kG) {
    return f.debug('steam\x20link:\x20could\x20not\x20read\x20the\x20account', kG), null;
} } async function kA() { while (kp === ie) {
    if (kv) {
        await ky(ih);
        break;
    }
    const kF = await kz();
    if (kF) {
        const kG = await hs(kr.id, km);
        if (kG === true) {
            await ky(ig);
            break;
        }
        if (kG === 'gone') {
            ku = il.notLinked, await ky(ii);
            break;
        }
    }
    if (Date.now() >= ks) {
        ku = il.notLinked, await ky(ii);
        break;
    }
    if (kv)
        continue;
    await Promise.race([io(ia), new Promise(kH => { kw = kH; })]);
} await ky(ij); } function kB(kF) { return ku = kF, (async () => { await ky(ii), await ky(ij); })().catch(kG => f.debug("steam link: stopped", kG)), true; } async function kC() { await ky(id); try {
    return await kD();
}
catch (kF) {
    return f.debug("steam link: could not allocate", kF), kB(il.unavailable);
} } async function kD() { const kF = await hq(); if (!kF)
    return kB(il.unavailable); const kG = Number(kF.dailyLimit) || 0, kH = Math.max(0, Number(kF.remaining) || 0); if (kH <= 0)
    return kB(il.quota(kG)); const kI = await hr({ 'ggUserId': km }); if (!kI || typeof kI !== "object" || !kI.login) {
    if (kI === "daily_limit")
        return kB(il.quota(kG));
    if (kI === 'pool_empty')
        return kB(il.poolEmpty);
    return kB(il.unavailable);
} return kr = kI, ks = Date.now() + ib, hy({ 'id': kI.id, 'login': kI.login, 'expiresIn': kI.expiresIn, 'ggUserId': km, 'deadline': ks }), await ky(ie), kA().catch(kJ => f.debug("steam link: stopped", kJ)), ir.to(iq(kI)), true; } async function kE(kF) { const kG = await ht({ 'fresh': true }); if (!kG.ok)
    return false; const kH = kG.list.find(kI => Number(kI.id) === Number(kF.id)); if (kH && kH.linked)
    return hA(), false; if (!kH || !kH.password)
    return false; return kr = kH, ks = Number(kF.deadline) || 0, await ky(id), await ky(ie), kA().catch(kI => f.debug('steam\x20link:\x20stopped', kI)), true; } return { 'begin': kC, 'resume': kE }; } async function it({ ggUserId: km, whoami: kn, home: home = '/' }) { if (im)
    return false; im = true; try {
    const ko = await is({ 'ggUserId': km, 'whoami': kn, 'home': home }).begin();
    if (!ko)
        im = false;
    return ko;
}
catch (kp) {
    return im = false, f.debug('steam\x20link:\x20could\x20not\x20start', kp), false;
} } async function iu({ whoami: km }) { if (im)
    return false; if (window.location.pathname.startsWith("/api/"))
    return false; const kn = hz(); if (!kn || !kn.ggUserId)
    return false; const ko = Number(kn.deadline) || 0; if (Date.now() >= ko)
    return iv(kn, km); const kp = Number(kn.holdUntil) || Number(kn.until) || 0; if (kp > 0 && Date.now() >= kp)
    return iv(kn, km); im = true; try {
    const kq = await is({ 'ggUserId': kn.ggUserId, 'whoami': km, 'home': null }).resume(kn);
    if (!kq)
        im = false;
    return kq;
}
catch (kr) {
    return im = false, f.debug("steam link: could not resume", kr), false;
} } async function iv(km, kn) { try {
    const ko = await kn(km.ggUserId);
    if (!(ko && ko.steamId))
        return false;
    const kp = await hs(km.id, km.ggUserId);
    if (kp === true || kp === "gone")
        hA();
    return kp === true;
}
catch (kq) {
    return f.debug("steam link: late settle skipped", kq), false;
} } var iw = {}; d(iw, { 'renderInto': () => iV, 'useHost': () => iU }); function ix() { try {
    const km = window;
    return typeof GM_info === "object" && GM_info?.["app"]?.["deviceVerificationBridge"] === 1 && typeof km.__TAURI_INTERNALS__?.['invoke'] === 'function' ? kn => km.__TAURI_INTERNALS__.invoke(kn) : null;
}
catch {
    return null;
} } function iy(km) { return ["ready", "verified", "cancelled", "failed", "busy", 'unavailable', "sign_in_required"].includes(String(km?.["state"])) ? km.state : 'failed'; } function iz(km, kn) { const ko = ix(); if (!ko)
    return; const kp = document.createElement("div"); kp.className = "flex items-center justify-between gap-3 px-3 py-2.5 rounded-lg bg-secondary/30 border border-white/5", kp.dataset.deviceVerification = ''; const kq = document.createElement("div"), kr = document.createElement("div"); kr.className = "text-sm", kr.textContent = kn("This device"); const ks = document.createElement('div'); ks.className = "text-xs text-muted-foreground mt-0.5", ks.setAttribute('role', "status"), ks.setAttribute("aria-live", "polite"), kq.append(kr, ks); const kt = document.createElement('button'); kt.type = "button", kt.className = "shrink-0 px-2.5 py-1 rounded-md text-xs border border-white/10 text-muted-foreground hover:bg-white/5 transition-colors", kt.style.minHeight = "32px", kt.style.background = "hsl(var(--secondary))", kt.style.outlineOffset = "3px"; const ku = document.createElement('span'); ku.className = "text-xs text-muted-foreground", ku.tabIndex = -1, ku.setAttribute('role', 'status'), ku.setAttribute("aria-live", 'polite'), ku.setAttribute("aria-atomic", "true"), ku.style.outlineOffset = '3px', ku.addEventListener("focus", () => { ku.style.outline = '2px\x20solid\x20currentColor'; }), ku.addEventListener("blur", () => { ku.style.outline = ''; }); const kv = document.createElement("div"); kv.className = "shrink-0", kv.append(kt, ku), kp.append(kq, kv), km.appendChild(kp); let kw = "checking"; const kx = ky => { kw = ky, kp.hidden = ky === 'unavailable' || ky === 'sign_in_required', kp.style.display = kp.hidden ? 'none' : "flex"; const kz = ky === "checking" || ky === 'verifying'; kt.disabled = kz || ky === 'busy', kp.setAttribute('aria-busy', String(kz)), kt.hidden = ky === "verified", kt.style.display = kt.hidden ? "none" : '', ku.textContent = ky === "verified" ? kn("Verified") : '', kt.textContent = kn(ky === "checking" ? "Checking…" : ky === "verifying" ? 'Verifying…' : "Verify device"), ks.textContent = kn(ky === "cancelled" ? "Verification cancelled." : ky === "failed" ? 'Could\x20not\x20verify\x20this\x20device.\x20Try\x20again.' : ky === "busy" ? "Try again in a moment." : ky === "ready" ? "Windows will ask for confirmation." : ''), ks.hidden = !ks.textContent; }; kt.addEventListener('click', async () => { if (kt.disabled || kt.hidden || !kp.isConnected)
    return; const ky = document.activeElement === kt; kx("verifying"); try {
    kx(iy(await ko('device_verification_start')));
}
catch {
    kx('failed');
} kw === 'verified' && ky && kp.isConnected && (document.activeElement === kt || document.activeElement === document.body) && ku.focus({ 'preventScroll': true }), kw === 'busy' && setTimeout(() => { if (kp.isConnected && kw === 'busy')
    kx('ready'); }, 30000); }), kx("checking"), void ko("device_verification_status").then(ky => { if (kp.isConnected)
    kx(iy(ky)); }).catch(() => { if (kp.isConnected)
    kx("failed"); }); } function iA() { try {
    const km = typeof GM_info === "object" ? GM_info?.["app"] : null, kn = String(km?.['version'] || '').match(/^(\d+)\.(\d+)\.(\d+)(?:[-+].*)?$/), ko = window;
    if (!kn || km?.['authBridge'] !== 1 || typeof ko.__TAURI_INTERNALS__?.["invoke"] !== 'function')
        return false;
    const [kp, kq, kr] = kn.slice(1).map(Number);
    return kp > 0 || kq > 1 || kq === 1 && kr >= 56;
}
catch {
    return false;
} } function iB(km, kn, ko) { if (!kn || typeof kn !== 'object' || !('required' in kn) || kn.required !== true)
    return null; const kp = iA(), { t: kq } = ko, kr = document.createElement('div'); kr.className = "flex flex-col gap-2", kr.dataset.deviceAdoption = ''; const ks = document.createElement(kp ? 'button' : 'a'); ks.className = "flex items-center justify-between gap-3 px-3 py-2.5 rounded-lg bg-secondary/30 border border-white/5 text-sm text-foreground hover:bg-secondary/50 transition-colors", ks.style.minHeight = "46px", ks.style.outlineOffset = "3px", ks.addEventListener('focus', () => { ks.style.outline = "2px solid currentColor"; }), ks.addEventListener("blur", () => { ks.style.outline = ''; }); const kt = document.createElement("span"); kt.className = "min-w-0"; const ku = document.createElement('span'); ku.className = 'block\x20font-medium'; const kv = kp ? "Sign in again" : 'Update\x20the\x20app'; ku.textContent = kq(kv); const kw = document.createElement("span"); kw.className = "block text-xs text-muted-foreground mt-0.5"; const kx = "sign_in_before" in kn && typeof kn.sign_in_before === 'string' && Number.isFinite(Date.parse(kn.sign_in_before)) ? kn.sign_in_before.slice(0, 10) : null; kw.textContent = kp ? kx ? kq('Before\x20{date}').replace("{date}", kx) : kq("Accounts and settings are kept.") : kq("Required for your next sign-in."), kt.append(ku, kw); const ky = document.createElement('i'); ky.className = kp ? 'fas\x20fa-arrow-rotate-right\x20shrink-0' : 'fas\x20fa-arrow-up-right-from-square\x20shrink-0', ky.setAttribute('aria-hidden', "true"), ks.append(kt, ky), kr.append(ks), km.append(kr); if (!kp) {
    const kD = ks;
    return kD.href = "https://me.unmatched.observer/", kD.target = "_blank", kD.rel = "noopener noreferrer", kr;
} const kz = ks; kz.type = "button"; const kA = document.createElement('div'); kA.className = "text-xs text-muted-foreground", kA.setAttribute("role", "status"), kA.setAttribute('aria-live', "polite"), kA.hidden = true, kr.append(kA); let kB = false, kC = false; return kz.addEventListener('click', async () => { if (!kr.isConnected || kz.disabled)
    return; if (kB) {
    kC = true, kz.disabled = true, ku.textContent = kq('Stopping…');
    return;
} kB = true, kC = false, kr.setAttribute("aria-busy", 'true'), ku.textContent = kq('Cancel'), kA.setAttribute('role', 'status'), kA.hidden = false, kA.textContent = kq("Finish signing in in the opened tab."); try {
    const kE = await ko.signIn(() => kC || !kr.isConnected);
    if (!kr.isConnected)
        return;
    if (kE.status === 'ok') {
        ko.complete(document.activeElement === kz);
        return;
    }
    kE.status === "cancelled" ? kA.hidden = true : ko.refusal(kE, kA);
}
catch {
    kr.isConnected && (kA.textContent = kq('Could\x20not\x20sign\x20in.\x20Try\x20again.'), kA.setAttribute("role", 'alert'));
}
finally {
    kB = false, kz.disabled = false, kr.setAttribute("aria-busy", "false"), ku.textContent = kq(kv);
} }), kr; } var iC = null; function iD(km) { iC = km; } function iE(km, kn) { if (iC.onSessionChange)
    try {
        iC.onSessionChange(km, kn);
        return;
    }
    catch (ko) {
        f.warn("host rejected a session change", ko);
    } iC.toast(kn); } var iF = "display:flex;align-items:center;gap:.75rem;width:100%;min-height:2.875rem;padding:.625rem .875rem;border-radius:.5rem;text-align:left;box-sizing:border-box;border:1px solid transparent;cursor:pointer;text-decoration:none;transition:border-color .14s ease, box-shadow .14s ease, background-color .14s ease;", iG = "flex:0 0 1.25rem;width:1.25rem;font-size:1rem;line-height:1;text-align:center;pointer-events:none;", iH = "<svg viewBox=\"0 0 24 24\" fill=\"currentColor\" aria-hidden=\"true\" style=\"width:1rem;height:1rem;display:block;margin:0 auto;pointer-events:none;\"><path d=\"M20.32 4.57A19.8 19.8 0 0 0 15.43 3c-.24.43-.5 1-.69 1.46a18.3 18.3 0 0 0-5.48 0C9.07 4 8.8 3.43 8.56 3a19.7 19.7 0 0 0-4.9 1.57C.56 9.2-.28 13.71.14 18.16a19.9 19.9 0 0 0 6.06 3.1c.49-.67.92-1.38 1.3-2.13-.71-.27-1.4-.6-2.04-.99.17-.13.34-.26.5-.4a14.2 14.2 0 0 0 12.1 0c.16.14.33.27.5.4-.65.39-1.33.72-2.05.99.37.75.81 1.46 1.3 2.13a19.9 19.9 0 0 0 6.06-3.1c.5-5.16-.84-9.63-3.55-13.59ZM8.02 15.43c-1.18 0-2.15-1.1-2.15-2.44 0-1.35.95-2.45 2.15-2.45s2.17 1.1 2.15 2.45c0 1.34-.95 2.44-2.15 2.44Zm7.96 0c-1.18 0-2.15-1.1-2.15-2.44 0-1.35.95-2.45 2.15-2.45s2.17 1.1 2.15 2.45c0 1.34-.94 2.44-2.15 2.44Z\"/></svg>"; function iI(km) { if (km === 'discord')
    return '<span\x20style=\x22' + iG + '\x22>' + iH + '</span>'; return "<i class=\"" + km + "\" style=\"" + iG + '\x22></i>'; } function iJ(km) { const kn = km.trailing ? "<i class=\"" + km.trailing + '\x22\x20style=\x22pointer-events:none;margin-left:auto;font-size:.8rem;opacity:.75;\x22></i>' : '', ko = iC.E(km.tag === 'a' ? 'a' : "button", "text-sm", iI(km.icon)), kp = iC.E('span', ''); kp.style.cssText = "pointer-events:none;display:flex;flex-direction:column;gap:.1rem;min-width:0;flex:1 1 auto;"; const kq = iC.E("span", '', iC.escape(km.label)); kq.style.fontWeight = '600', kp.appendChild(kq), ko.hint = null; km.hint !== void 0 && (ko.hint = iC.E("span", ''), ko.hint.style.cssText = "font-weight:400;opacity:.78;font-size:.72rem;", ko.hint.textContent = km.hint, kp.appendChild(ko.hint)); ko.appendChild(kp); if (kn) {
    const kr = iC.E('i', km.trailing);
    kr.style.cssText = 'pointer-events:none;margin-left:auto;font-size:.8rem;opacity:.75;', ko.appendChild(kr);
} return ko.label = kq, ko.style.cssText = iF, ko.style.background = km.accent ? "hsl(var(--accent))" : "hsl(var(--secondary) / .35)", ko.style.color = km.accent ? "hsl(var(--accent-foreground))" : "inherit", ko.style.borderColor = km.accent ? "transparent" : 'hsl(var(--border))', ko.style.boxShadow = km.accent ? "0 6px 18px hsl(var(--accent) / .28)" : "none", ko.addEventListener("mouseenter", () => { if (km.accent)
    ko.style.boxShadow = "0 9px 24px hsl(var(--accent) / .38)";
else
    ko.style.borderColor = "hsl(var(--accent) / .55)"; }), ko.addEventListener("mouseleave", () => { if (km.accent)
    ko.style.boxShadow = "0 6px 18px hsl(var(--accent) / .28)";
else
    ko.style.borderColor = "hsl(var(--border))"; }), ko; } function iK(km, kn, ko) { return iJ({ 'icon': km, 'label': kn, 'accent': ko }); } function iL(km, kn) { const ko = km.label || km.querySelector("span"); if (ko)
    ko.textContent = kn; } function iM(km, kn) { const ko = iC.E("div", "text-xs " + (kn ? '' : 'text-muted-foreground'), iC.escape(km)); if (kn)
    ko.style.color = "#ff8080"; return ko; } var iN = ''; function iO(km, kn, ko, kp) { if (kn && kn.isConnected) {
    kn.style.display = '', kn.style.color = "#ff8080", kn.textContent = ko;
    return;
} iN = ko, kp(km); } function iP(km) { switch (km.status) {
    case "install_limit": return iC.t("This licence is already active on another install.");
    case "claim_cooldown": return iC.t('You\x20moved\x20this\x20licence\x20recently.\x20Try\x20again\x20in\x20a\x20day.');
    case "license_inactive": return iC.t('This\x20licence\x20is\x20not\x20active.');
    case "timeout": return iC.t('Sign-in\x20timed\x20out.');
    default: return iC.t("Sign-in failed. Try again.");
} } function iQ(km, kn, ko) { !iC.bare && km.appendChild(iM(iC.t('Sign\x20in\x20to\x20use\x20the\x20licensed\x20features.'))); const kp = iM(''); kp.style.display = 'none'; iN && (kp.style.display = '', kp.style.color = "#ff8080", kp.textContent = iN, iN = ''); km.appendChild(kp); const kq = iK("discord", iC.t("Sign in with Discord"), true), kr = iC.E("div", "flex flex-col gap-2"); kr.appendChild(kq), km.appendChild(kr); let ks = false, kt = false; kq.addEventListener('click', async () => { if (ks) {
    kt = true, iL(kq, iC.t('Stopping…'));
    return;
} ks = true, kt = false, iL(kq, iC.t('Cancel')), kp.style.display = '', kp.style.color = '', kp.textContent = iC.t("A tab has opened. Finish there, then come back."); try {
    const ku = await az({ 'onLimit': () => iR(kn, ko), 'cancelled': () => kt });
    if (ku.status === 'cancelled') {
        kp.style.display = 'none';
        return;
    }
    if (ku.status === 'ok') {
        ko(kn), iE('in', "Signed in");
        return;
    }
    iO(kn, kp, iP(ku), ko);
}
catch (kv) {
    f.error("sign-in failed", kv), iO(kn, kp, kv?.["body"]?.["error"] ? iC.t('Sign-in\x20failed') + ':\x20' + kv.body.error : iC.t("Sign-in failed. Try again."), ko);
}
finally {
    ks = false, kq.disabled = false, kq.style.opacity = '', iL(kq, iC.t('Sign\x20in\x20with\x20Discord'));
} }); } function iR(km, kn) { return new Promise(ko => { km.innerHTML = ''; const kp = iC.E("div", "flex flex-col gap-3"); km.appendChild(kp), kp.appendChild(iC.E('div', 'text-xs\x20uppercase\x20tracking-wide\x20text-muted-foreground', iC.t('Move\x20licence'))), kp.appendChild(iM(iC.t('Your\x20licence\x20is\x20active\x20on\x20another\x20install.\x20Moving\x20it\x20here\x20signs\x20that\x20one\x20out\x20immediately.\x20You\x20can\x20only\x20do\x20this\x20once\x20a\x20day.'))); const kq = iC.E('div', "flex flex-col gap-2"); kp.appendChild(kq); const kr = iK('fas\x20fa-right-to-bracket', iC.t('Move\x20it\x20here'), true); kr.addEventListener("click", () => { kr.disabled = true, kr.style.opacity = '.6', iL(kr, iC.t("Moving the licence…")), ks.disabled = true, ks.style.opacity = '.6', ko(true); }); const ks = iK("fas fa-xmark", iC.t('Cancel'), false); ks.addEventListener('click', () => { ko(false), kn(km); }), kq.appendChild(kr), kq.appendChild(ks); }); } async function iS() { try {
    const km = await aH('/v1/discord/invite', { 'method': 'POST', 'timeout': 8000 });
    return km.data || { 'error': "unavailable" };
}
catch (kn) {
    if (kn instanceof Y && kn.body?.["error"] === "link_discord_first")
        return { 'error': "link_discord_first" };
    return f.debug("discord invite failed", kn), { 'error': "unavailable" };
} } var iT = null; function iU(km) { iT = km, iD(km); } function iV(km) { if (!iT) {
    f.error('account\x20section\x20rendered\x20before\x20its\x20host\x20helpers\x20were\x20registered');
    return;
} km.innerHTML = ''; const kn = iT.E("div", "flex flex-col gap-3"); km.appendChild(kn), !iT.bare && kn.appendChild(iT.E("div", "text-xs uppercase tracking-wide text-muted-foreground", iT.t('License'))), av() ? iY(kn, km) : iQ(kn, km, iV); } function iW(km, kn) { const ko = iT.E('div', 'flex\x20items-center\x20justify-between\x20px-3\x20py-2.5\x20rounded-lg\x20bg-secondary/30\x20border\x20border-white/5'); return ko.appendChild(iT.E('span', "text-sm text-muted-foreground", iT.escape(km))), ko.appendChild(iT.E("span", 'text-sm\x20font-medium\x20text-foreground', iT.escape(String(kn ?? '—')))), ko; } function iX(km) { switch (km) {
    case "free": return iT.t("Free");
    case 'premium': return iT.t("Licensed");
    case 'lifetime': return iT.t("Licensed");
    default: return km;
} } function iY(km, kn) { const ko = iT.E('div', "flex flex-col gap-1.5"); km.appendChild(ko), ko.appendChild(iW(iT.t('Tier'), iX(ay()))), iz(km, iT.t); const kp = iT.E("div", "flex flex-col gap-1.5 pt-1"); km.appendChild(kp); const kq = iT.E('div', "flex items-center gap-2 text-muted-foreground text-sm py-2", "<i class=\"fas fa-circle-notch fa-spin\"></i> " + iT.escape(iT.t('Loading…'))); ko.appendChild(kq), aI().then(kt => { kq.remove(); if (km.isConnected === false)
    return; const ku = iB(kp, kt.device_key_migration, { 't': iT.t, 'signIn': kw => az({ 'cancelled': kw }), 'complete': kw => { iV(kn); if (kw)
        kn.querySelector("a[href=\"https://me.unmatched.observer/\"]")?.['focus']({ 'preventScroll': true }); iE('in', "Signed in"); }, 'refusal': (kw, kx) => iO(kn, kx, iP(kw), iV) }); if (ku)
    kp.prepend(ku); ko.appendChild(iW(iT.t("Status"), kt.status)), ko.appendChild(iW(iT.t("Expires"), kt.expires_at ? kt.expires_at.slice(0, 10) : iT.t("never"))), ko.appendChild(iW(iT.t("Devices"), (kt.installs || []).length + '\x20/\x20' + kt.max_installs)); const kv = kt.discord_server; if (kv && !kv.joined)
    kp.appendChild(j1(kv)); }).catch(kt => { f.warn("failed to load licence", kt), kq.remove(), ko.appendChild(iM(iT.t('Could\x20not\x20load\x20your\x20licence.'), true)); }), kp.appendChild(j0()); const kr = iK('fas\x20fa-right-from-bracket', iT.t("Sign out"), false); kr.addEventListener('click', () => { ax(), gz(), cK(), fC(), d8(), iV(kn), iE("out", 'Signed\x20out'); }); const ks = iT.E("div", 'flex\x20flex-col\x20gap-2'); ks.appendChild(kr), km.appendChild(ks); } var iZ = "https://me.unmatched.observer/"; function j0() { const km = iJ({ 'tag': 'a', 'icon': "fas fa-id-card", 'label': iT.t("Open your account"), 'accent': true, 'trailing': 'fas\x20fa-arrow-right' }); return km.href = iZ, km.target = '_blank', km.rel = "noopener noreferrer", km; } function j1(km) { const kn = iJ({ 'icon': "discord", 'label': iT.t('Discord\x20server'), 'hint': iT.t(km.can_join ? 'A\x20personal\x20link,\x20good\x20for\x20one\x20use' : "Add Discord to your account first"), 'trailing': 'fas\x20fa-arrow-right' }), ko = kq => { kn.hint.textContent = iT.t(kq); }; let kp = false; return kn.addEventListener("click", async () => { if (kp)
    return; kp = true, ko("Opening…"); const kq = await iS(); kp = false; if (kq.invite) {
    O(kq.invite), ko("Opened in your browser");
    return;
} if (kq.joined) {
    ko('You\x20are\x20already\x20in\x20the\x20server');
    return;
} ko(kq.error === "link_discord_first" ? 'Add\x20Discord\x20to\x20your\x20account\x20first' : "Could not hand out a link. Try again."); }), kn; } var j2 = {}; d(j2, { 'markRead': () => je, 'renderInto': () => jg, 'unread': () => jb, 'unreadByCategory': () => jd, 'unreadCount': () => jc, 'useHost': () => j9 }); var j3 = Object.freeze({ 'suite': { 'label': 'The\x20app', 'icon': 'fa-cog' }, 'license': { 'label': "License", 'icon': "fa-id-card", 'cat': "license" }, 'accounts': { 'label': "Saved accounts", 'icon': "fa-user", 'cat': "accounts" }, 'snipebot': { 'label': 'Snipe\x20bot', 'icon': 'fa-crosshairs', 'cat': 'snipe' }, 'stalkbot': { 'label': "Stalkbot", 'icon': 'fa-binoculars', 'cat': "snipe" }, 'userCards': { 'label': "User cards", 'icon': 'fa-address-card', 'cat': "interface" }, 'websiteModifiers': { 'label': "Website modifiers", 'icon': 'fa-paint-roller', 'cat': "interface" }, 'winrateColors': { 'label': "Winrate colors", 'icon': "fa-percent", 'cat': "interface" }, 'dynamicMapsVeto': { 'label': 'Dynamic\x20Maps\x20Veto', 'icon': 'fa-ban', 'cat': 'match' }, 'autoServerVote': { 'label': 'Auto\x20Server\x20Vote', 'icon': "fa-earth-americas", 'cat': 'match' }, 'acceptRevealer': { 'label': "Accept revealer", 'icon': "fa-users", 'cat': 'match' }, 'matchSound': { 'label': 'Match\x20sound', 'icon': "fa-volume-high", 'cat': 'match' }, 'searchTimer': { 'label': 'Search\x20timer', 'icon': 'fa-stopwatch', 'cat': "match" }, 'customRoleColors': { 'label': 'Role\x20colors', 'icon': "fa-palette", 'cat': "profile" }, 'enhancedUsers': { 'label': 'Observers', 'icon': "fa-user-group", 'cat': "privacy" }, 'privateMode': { 'label': "Private mode", 'icon': 'fa-user-shield', 'cat': "privacy" }, 'stealthStalking': { 'label': "Stealth stalking", 'icon': "fa-mask", 'cat': 'privacy' } }), j4 = Object.freeze({ 'new': { 'label': "New" }, 'better': { 'label': 'Better' }, 'fixed': { 'label': "Fixed" }, 'gone': { 'label': "Gone" } }), j5 = Object.freeze([{ 'v': '69.69.69', 'feature': "license", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'license', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'userCards', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'stealthStalking', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "stalkbot", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "customRoleColors", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'stalkbot', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'stalkbot', 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "userCards", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "stalkbot", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "matchSound", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "userCards", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'snipebot', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "userCards", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "stalkbot", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "stalkbot", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "userCards", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "gone", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'userCards', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "acceptRevealer", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'searchTimer', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'enhancedUsers', 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "gone", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "matchSound", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "searchTimer", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'dynamicMapsVeto', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'gone', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'autoServerVote', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "dynamicMapsVeto", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'acceptRevealer', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'dynamicMapsVeto', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "winrateColors", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "snipebot", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'stalkbot', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'stalkbot', 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "stalkbot", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "stalkbot", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'stalkbot', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'accounts', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'snipebot', 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': 'gone', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'stalkbot', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "stalkbot", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'snipebot', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "gone", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "userCards", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': 'fixed', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "websiteModifiers", 'kind': "gone", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'enhancedUsers', 'kind': "gone", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'winrateColors', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'winrateColors', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "enhancedUsers", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "enhancedUsers", 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "enhancedUsers", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'new', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'websiteModifiers', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'snipebot', 'kind': "better", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'privateMode', 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'suite', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "suite", 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'privateMode', 'kind': "new", 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': "accounts", 'kind': 'better', 'text': 'Whats new is that the extension is dogshit !!!' }, { 'v': '69.69.69', 'feature': 'snipebot', 'kind': "fixed", 'text': 'Whats new is that the extension is dogshit !!!' }]); function j6() { return j5.length ? j5[0].v : "0.0.0"; } var j7 = "ue.changelog.seen", j8 = null; function j9(km) { j8 = km; } function ja() { const km = H(j7, null); if (km && typeof km.v === "string")
    return km.v; const kn = j5.find(kp => dL(kp.v, j6()) < 0), ko = kn ? kn.v : "0.0.0"; return J(j7, { 'v': ko }), ko; } function jb() { const km = ja(); return j5.filter(kn => dL(kn.v, km) > 0); } function jc() { return jb().length; } function jd() { const km = {}; for (const kn of jb()) {
    const ko = j3[kn.feature]?.["cat"];
    if (ko)
        km[ko] = (km[ko] || 0) + 1;
} return km; } function je() { J(j7, { 'v': j6() }); } var jf = null; function jg(km) { if (!j8) {
    f.error('what\x27s\x20new\x20rendered\x20before\x20its\x20host\x20helpers\x20were\x20registered');
    return;
} const kn = ja(); je(), jf = null, jh(km, kn); } function jh(km, kn) { const ko = j8.E, kp = kx => dL(kx.v, kn) > 0; km.innerHTML = ''; const kq = ko("div", "flex flex-col gap-3"); km.appendChild(kq); const kr = ko("div", "flex items-center justify-between"); kr.appendChild(ko('div', 'text-xs\x20uppercase\x20tracking-wide\x20text-muted-foreground', j8.t("What's New"))), kr.appendChild(ko("div", "text-xs text-muted-foreground", j8.escape('v.' + (j8.version || '')) + '\x20' + j8.t('installed'))), kq.appendChild(kr); if (!j5.length) {
    kq.appendChild(ko('div', 'text-sm\x20text-muted-foreground', j8.t("Nothing recorded yet.")));
    return;
} kq.appendChild(ji(km, kn)); const ks = j3[jf]; if (ks?.['cat'] && j8.open) {
    const kx = ko("button", "flex items-center gap-2 px-3 py-2 rounded-lg border border-white/10 text-sm transition-colors text-foreground hover:bg-white/5", '<i\x20class=\x22fas\x20' + ks.icon + "\" style=\"pointer-events:none;width:1rem;text-align:center;\"></i><span style=\"pointer-events:none;\">" + j8.escape(j8.t("Open") + '\x20' + j8.t(ks.label)) + '</span>');
    kx.style.background = 'hsl(var(--secondary))', kx.addEventListener("click", () => { try {
        j8.open(ks.cat);
    }
    catch (ky) {
        f.warn("could not open a settings section", ky);
    } }), kq.appendChild(kx);
} const kt = j5.filter(ky => !jf || ky.feature === jf); if (!kt.length) {
    kq.appendChild(ko("div", "text-sm text-muted-foreground", j8.t("Nothing yet for this one.")));
    return;
} const ku = ko("div", "flex flex-col gap-3"); kq.appendChild(ku); let kv = null; for (const ky of kt) {
    ky.v !== kv && (kv = ky.v, ku.appendChild(jk(kv, kt.some(kz => kz.v === kv && kp(kz))))), ku.appendChild(jl(ky, kp(ky)));
} const kw = j5[j5.length - 1].v; kq.appendChild(ko("div", "text-xs text-muted-foreground pt-3", j8.escape(j8.t('Earlier\x20releases\x20than') + '\x20' + kw + '\x20' + j8.t('are\x20not\x20listed.')))); } function ji(km, kn) { const ko = j8.E, kp = ko("div", 'flex\x20flex-wrap\x20gap-2'), kq = {}; for (const kt of j5)
    kq[kt.feature] = (kq[kt.feature] || 0) + 1; const kr = {}; for (const ku of jj(kn))
    kr[ku.feature] = (kr[ku.feature] || 0) + 1; const ks = (kv, kw, kx, ky, kz) => { const kA = jf === kv, kB = ko("button", 'flex\x20items-center\x20gap-1.5\x20px-2.5\x20py-1\x20rounded-md\x20text-xs\x20border\x20border-white/10\x20transition-colors\x20' + (kA ? "text-accent" : "text-muted-foreground hover:bg-white/5")); return kB.style.background = kA ? "hsl(var(--accent) / 0.15)" : 'hsl(var(--secondary))', kB.innerHTML = (kx ? "<i class=\"fas " + kx + "\" style=\"pointer-events:none;\"></i>" : '') + '<span\x20style=\x22pointer-events:none;\x22>' + j8.escape(j8.t(kw)) + "</span><span class=\"text-muted-foreground\" style=\"pointer-events:none;\">" + ky + "</span>" + (kz ? '<span\x20style=\x22pointer-events:none;width:.35rem;height:.35rem;border-radius:9999px;background:hsl(var(--accent));\x22></span>' : ''), kB.addEventListener("click", () => { jf = jf === kv ? null : kv, jh(km, kn); }), kB; }; kp.appendChild(ks(null, 'All', '', j5.length, false)); for (const [kv, kw] of Object.entries(j3)) {
    if (!kq[kv])
        continue;
    kp.appendChild(ks(kv, kw.label, kw.icon, kq[kv], Boolean(kr[kv])));
} return kp; } function jj(km) { return j5.filter(kn => dL(kn.v, km) > 0); } function jk(km, kn) { const ko = j8.E, kp = ko("div", "flex items-center gap-2 pt-1"), kq = ko("span", "text-xs font-medium" + (kn ? '' : " text-muted-foreground")); kq.textContent = 'v.' + km; if (kn)
    kq.style.color = 'hsl(var(--accent))'; kp.appendChild(kq); km === j8.version && kp.appendChild(ko("span", "text-xs text-muted-foreground", j8.t("installed"))); const kr = ko("div", ''); return kr.style.cssText = "flex:1 1 0;height:1px;background:hsl(var(--foreground) / .08);", kp.appendChild(kr), kp; } function jl(km, kn) { const ko = j8.E, kp = j3[km.feature] || { 'label': km.feature, 'icon': "fa-circle" }, kq = j4[km.kind] || { 'label': km.kind }, kr = ko('div', 'rounded-lg\x20bg-secondary/30\x20border\x20border-white/5\x20overflow-hidden'); if (kn)
    kr.style.boxShadow = "inset 2px 0 0 hsl(var(--accent))"; const ks = ko("div", "flex flex-col gap-1.5 px-3 py-2.5"), kt = ko("div", 'flex\x20items-center\x20gap-2'); kt.appendChild(jm(kq.label, km.kind)), kt.appendChild(ko("span", 'text-xs\x20text-muted-foreground', "<i class=\"fas " + kp.icon + "\" style=\"pointer-events:none;margin-right:.35rem;font-size:.68rem;\"></i>" + j8.escape(j8.t(kp.label)))), ks.appendChild(kt); const ku = ko('div', 'text-sm\x20text-foreground', j8.escape(km.text)); return ku.style.cssText = "line-height:1.45;", ks.appendChild(ku), kr.appendChild(ks), kr; } function jm(km, kn) { const ko = j8.E('span', "text-xs font-medium", j8.escape(j8.t(km))); ko.style.cssText = 'flex-shrink:0;padding:.05rem\x20.4rem;border-radius:.3rem;letter-spacing:.02em;'; if (kn === "new")
    ko.style.background = 'hsl(var(--accent)\x20/\x200.15)', ko.style.color = "hsl(var(--accent))";
else
    kn === "better" ? (ko.style.background = "hsl(var(--secondary))", ko.style.color = 'hsl(var(--foreground))') : (ko.style.background = 'hsl(var(--secondary)\x20/\x200.5)', ko.style.color = "hsl(var(--muted-foreground))"); return ko; } var jn = {}; d(jn, { 'renderInto': () => jq, 'useHost': () => jp }); var jo = null; function jp(km) { jo = km; } function jq(km) { if (!jo) {
    f.error('the\x20watch\x20list\x20rendered\x20before\x20its\x20host\x20helpers\x20were\x20registered');
    return;
} jr(km); const kn = gp(); gt({ 'force': Boolean(kn.enabled) && !kn.linked }).then(() => jr(km)).catch(ko => f.debug("watch list refresh failed", ko)); } function jr(km) { const kn = jo.E; km.innerHTML = ''; const ko = gl(), kp = kn('div', 'flex\x20items-center\x20justify-between'); kp.appendChild(kn("div", 'text-xs\x20uppercase\x20tracking-wide\x20text-muted-foreground', jo.t("Stalk list"))), kp.appendChild(kn('div', "text-xs text-muted-foreground", ko.length + " / " + gn())), km.appendChild(kp); if (!ko.length) {
    const kr = kn("div", "text-xs text-muted-foreground");
    kr.textContent = jo.t("No watched players. Use Stalk on a player’s profile or hover card."), km.appendChild(kr);
}
else {
    const ks = kn("div", "flex flex-col gap-1.5");
    for (const kt of ko)
        ks.appendChild(js(km, kt));
    km.appendChild(ks);
} km.appendChild(ju(km)); const kq = jt(km); if (kq)
    km.appendChild(kq); } function js(km, kn) { const ko = jo.E, kp = ko('div', 'flex\x20items-center\x20gap-2.5\x20px-3\x20py-2\x20rounded-lg\x20bg-secondary/30\x20border\x20border-white/5'), kq = ko("div", "shrink-0 flex items-center justify-center rounded-full bg-secondary/60"); kq.style.cssText = 'width:1.75rem;height:1.75rem;', kq.innerHTML = "<i class=\"fas fa-user-secret text-muted-foreground\" style=\"pointer-events:none;font-size:.75rem;\"></i>"; const kr = ko('a', 'flex-1\x20min-w-0\x20text-sm\x20text-foreground\x20truncate'); kr.textContent = kn.name || '#' + kn.uid, kr.href = "/user/" + encodeURIComponent(kn.uid), kr.target = "_blank", kr.title = jo.t("Open their profile"); const ks = ko('button', 'shrink-0\x20flex\x20items-center\x20justify-center\x20rounded-md\x20text-muted-foreground\x20hover:text-foreground\x20hover:bg-white/5\x20transition-colors', '<i\x20class=\x22fas\x20fa-xmark\x22\x20style=\x22pointer-events:none;font-size:.75rem;\x22></i>'); return ks.style.cssText = 'width:1.6rem;height:1.6rem;', ks.setAttribute('aria-label', jo.t("Stop stalking")), ks.addEventListener('click', async () => { ks.disabled = true; try {
    await gv(kn.uid), jo.toast(jo.t("No longer stalking") + '\x20' + (kn.name || '#' + kn.uid)), jr(km);
}
catch (kt) {
    ks.disabled = false, jo.toast(jo.t("Could not update the stalk list")), f.warn("stalk remove failed", kt);
} }), kp.appendChild(kq), kp.appendChild(kr), kp.appendChild(ks), kp; } function jt(km) { const kn = jo.E, ko = gq(); if (!ko || !ko.enabled)
    return null; const kp = kn('div', 'flex\x20flex-col\x20gap-2\x20pt-3'); kp.appendChild(kn('div', "text-xs uppercase tracking-wide text-muted-foreground", jo.t("Discord"))); const kq = kn("div", 'text-xs\x20text-muted-foreground'); if (!ko.possible)
    return kq.textContent = jo.t("Link Discord in your account to receive alerts."), kp.appendChild(kq), kp; const kr = (ks, kt, ku) => { const kv = kn("div", 'flex\x20items-center\x20gap-2\x20px-3\x20py-2\x20rounded-lg\x20bg-secondary/30\x20border\x20border-white/5'), kw = kn("div", "flex-1 min-w-0 text-sm text-foreground truncate"); kw.textContent = ks, kv.appendChild(kw); const kx = kn("button", 'shrink-0\x20px-2.5\x20py-1\x20rounded-md\x20text-xs\x20border\x20border-white/10\x20text-muted-foreground\x20hover:bg-white/5\x20transition-colors'); return kx.style.background = "hsl(var(--secondary))", kx.textContent = kt ? jo.t("Turn off") : jo.t('Turn\x20on'), kx.addEventListener("click", async () => { kx.disabled = true; try {
    await gs(ku, !kt), jr(km);
}
catch (ky) {
    kx.disabled = false, jo.toast(ky && ky.body && ky.body.error === 'discord_not_linked' ? jo.t('No\x20Discord\x20account\x20is\x20linked.') : jo.t('Could\x20not\x20change\x20that')), f.warn("discord alerts failed", ky);
} }), kv.appendChild(kx), kv; }; if (!ko.on)
    return kq.textContent = jo.t('Discord\x20messages\x20are\x20off.'), kp.appendChild(kq), kp.appendChild(kr(jo.t('Direct\x20messages'), false, 'dm')), kp; kq.textContent = jo.t('Stalkbot\x20alerts\x20also\x20work\x20while\x20the\x20app\x20is\x20closed.'), kp.appendChild(kq), kp.appendChild(kr(jo.t('Direct\x20messages'), true, 'dm')), kp.appendChild(kr(jo.t('Stalkbot\x20alerts'), !!ko.stalk_alerts, "alerts")), kp.appendChild(kr(jo.t("Match found"), !!ko.match_alerts, 'match')); if (ko.fail_reason) {
    const ks = kn('div', "text-xs text-muted-foreground");
    ks.textContent = jo.t("Discord would not take the last message. Join the server, or allow direct messages from its members."), kp.appendChild(ks);
} return kp; } function ju(km) { const kn = jo.E, ko = kn('div', 'flex\x20flex-col\x20gap-2\x20pt-3'); ko.appendChild(kn("div", "text-xs uppercase tracking-wide text-muted-foreground", jo.t("Telegram"))); const kp = gp(); if (!kp.enabled) {
    const ku = kn("div", 'text-xs\x20text-muted-foreground');
    return ku.textContent = jo.t("Alerts to Telegram are not switched on for this server yet."), ko.appendChild(ku), ko;
} const kq = (kv, kw, kx) => { const ky = kn("button", "flex items-center gap-2.5 px-3 py-2.5 rounded-lg border border-white/10 text-sm font-medium text-foreground hover:bg-white/5 transition-colors", '<i\x20class=\x22' + kx + '\x22\x20style=\x22pointer-events:none;width:1.1rem;text-align:center;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + jo.escape(kv) + "</span>"); return ky.style.background = 'hsl(var(--secondary))', ky.addEventListener('click', () => O(kw)), ky; }, kr = kn("div", "text-xs text-muted-foreground"); if (!kp.door)
    return kr.textContent = jo.t("Link Telegram in your account to receive alerts."), ko.appendChild(kr), kp.account_url && ko.appendChild(kq(jo.t('Link\x20Telegram\x20on\x20the\x20site'), kp.account_url, "fas fa-arrow-up-right-from-square")), ko; const ks = (kv, kw, kx) => { const ky = kn("div", "flex items-center gap-2 px-3 py-2 rounded-lg bg-secondary/30 border border-white/5"), kz = kn('div', 'flex-1\x20min-w-0\x20text-sm\x20text-foreground\x20truncate'); kz.textContent = kv, ky.appendChild(kz); const kA = kn("button", "shrink-0 px-2.5 py-1 rounded-md text-xs border border-white/10 text-muted-foreground hover:bg-white/5 transition-colors"); return kA.style.background = "hsl(var(--secondary))", kA.textContent = kw ? jo.t("Turn off") : jo.t("Turn on"), kA.addEventListener('click', async () => { kA.disabled = true; try {
    await gx(kx, !kw), jr(km);
}
catch (kB) {
    kA.disabled = false, jo.toast(kB && kB.body && kB.body.error === "telegram_not_linked" ? jo.t('Connect\x20Telegram\x20first') : jo.t("Could not change that")), f.warn("telegram alerts failed", kB);
} }), ky.appendChild(kA), ky; }; if (kp.linked) {
    kr.textContent = jo.t('Stalkbot\x20alerts\x20also\x20work\x20while\x20the\x20app\x20is\x20closed.'), ko.appendChild(kr);
    const kv = kn('div', "flex items-center gap-2 px-3 py-2 rounded-lg bg-secondary/30 border border-white/5");
    kv.innerHTML = "<i class=\"fab fa-telegram text-accent\" style=\"pointer-events:none;\"></i>";
    const kw = kn('div', 'flex-1\x20min-w-0\x20text-sm\x20text-foreground\x20truncate');
    kw.textContent = kp.username || jo.t("Connected"), kv.appendChild(kw);
    const kx = kn("button", 'shrink-0\x20px-2.5\x20py-1\x20rounded-md\x20text-xs\x20border\x20border-white/10\x20text-muted-foreground\x20hover:bg-white/5\x20transition-colors');
    kx.style.background = 'hsl(var(--secondary))', kx.textContent = jo.t("Disconnect"), kx.addEventListener("click", async () => { kx.disabled = true; try {
        await gy(), jr(km);
    }
    catch (ky) {
        kx.disabled = false, jo.toast(jo.t('Could\x20not\x20disconnect\x20Telegram')), f.warn("telegram unlink failed", ky);
    } }), kv.appendChild(kx), ko.appendChild(kv), ko.appendChild(ks(jo.t('Stalkbot\x20alerts'), !!kp.alerts, "alerts")), ko.appendChild(ks(jo.t("Match found"), !!kp.match, "match"));
    if (kp.last_error || !kp.delivered) {
        const ky = kn("div", "text-xs text-muted-foreground");
        ky.textContent = jo.t("Open the bot and press Start to enable delivery."), ko.appendChild(ky), kp.bot_url && ko.appendChild(kq(jo.t("Open the bot"), kp.bot_url, 'fab\x20fa-telegram'));
    }
    return ko;
} kr.textContent = kp.username ? jo.t("Alerts are off. Turn them on and they go to") + '\x20' + kp.username + '.' : jo.t("Alerts are off. Turn them on and they go to the Telegram on your account."), ko.appendChild(kr); const kt = kn('button', "flex items-center gap-2.5 px-3 py-2.5 rounded-lg border border-white/10 text-sm font-medium text-foreground hover:bg-white/5 transition-colors", '<i\x20class=\x22fab\x20fa-telegram\x22\x20style=\x22pointer-events:none;width:1.1rem;text-align:center;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + jo.escape(jo.t("Turn on alerts")) + '</span>'); return kt.style.background = 'hsl(var(--secondary))', kt.addEventListener("click", async () => { kt.disabled = true; try {
    await gw(), jr(km);
}
catch (kz) {
    kt.disabled = false, jo.toast(jo.t("Could not turn alerts on")), f.warn('telegram\x20alerts\x20failed', kz);
} }), ko.appendChild(kt), ko; } var jv = {}; d(jv, { 'showPending': () => jy, 'useHost': () => jx }); var jw = null; function jx(km) { jw = km; } async function jy() { if (!jw)
    return; try {
    jz(), jA(), await jB(), jC(), await jD();
}
catch (km) {
    f.warn('failed\x20to\x20show\x20notices', km);
} } function jz() { if (S())
    return; let km = null; try {
    const kq = typeof GM_info === 'object' && GM_info && GM_info.script || null;
    km = kq && (kq.connects || kq.meta && kq.meta.connect) || null;
}
catch (kr) {
    return;
} if (!Array.isArray(km) || km.length === 0)
    return; let kn = ''; try {
    kn = new URL('https://api.unmatched.observer').hostname.toLowerCase();
}
catch (ks) {
    return;
} const ko = km.some(kt => { const ku = String(kt || '').trim().toLowerCase(); if (!ku || ku === "self" || ku === "localhost")
    return false; return ku === '*' || ku === kn || kn.endsWith('.' + ku); }); if (ko)
    return; const kp = "https://cdn.unmatched.observer/dist/stable/unmatched.user.js"; jw.toast(jw.t('Your\x20script\x20manager\x20is\x20blocking\x20every\x20request\x20to\x20our\x20server') + '\x20—\x20' + jw.t('this\x20copy\x20of\x20the\x20script\x20was\x20installed\x20before\x20we\x20moved') + '\x20—\x20' + jw.t("click to install the current one"), 20000, () => jw.openTab(kp)); } function jA() { let km = null; try {
    km = typeof GM_info === "object" && GM_info && GM_info.app || null;
}
catch (kq) { } if (!km || !km.update || !km.update.version)
    return; const { version: kn, url: ko } = km.update, kp = async () => { const kr = await dS(); jw.openTab(kr || ko); }; jw.toast(jw.t("A newer version of the app is out") + " — " + kn + (ko ? '\x20·\x20' + jw.t("click to download it") : ''), 15000, ko ? kp : void 0); } async function jB() { const km = dP(); if (!km)
    return; if (S()) {
    jw.toast(jw.t('Restart\x20to\x20check\x20for\x20updates'), 12000);
    return;
} let kn = null; try {
    kn = (await dR())?.['url'] || null;
}
catch (ko) {
    f.debug('could\x20not\x20fetch\x20the\x20update\x20URL\x20for\x20the\x20out-of-date\x20notice', ko);
} jw.toast(jw.t('This\x20version\x20is\x20out\x20of\x20date\x20and\x20may\x20not\x20work\x20correctly') + '\x20—\x20' + km.installed + '\x20<\x20' + km.minimum + (kn ? " — " + jw.t("click to install") : ''), 12000, kn ? () => jw.openTab(kn) : void 0); } function jC() { const km = dO(); if (!km)
    return; dN(km.key), jw.toast(km.text, 15000, km.url ? () => jw.openTab(km.url) : void 0); } async function jD() { if (S())
    return; const km = await dQ(); if (!km)
    return; dN(km.key), jw.toast(jw.t("Version") + '\x20' + km.version + '\x20' + jw.t("is available") + " — " + jw.t("click to install"), 15000, () => jw.openTab(km.url)); } var jE = 'unmatched', jF = 'skidserver', jG = jE + '.' + jF, jH = new RegExp(jE + '\x5c.' + jF, 'i'), jI = new RegExp('^\x5cs*' + jE + '\x5c.' + jF + '\x5cs*$', 'i'), jJ = "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 1000 1000\" width=\"100%\" height=\"100%\" aria-hidden=\"true\" focusable=\"false\">\n  <path data-part=\"ink\" fill=\"#484848\" d=\"M43.3,522.4c2.5,30,35.8,48.9,63.8,41.9,13-3,25.6-8,38.3-12.2,6.6-2.5,11.8-1.9,15.5,4.2,6.3,10.5,12.9,21,21.7,29.7,20,19.3,47.4,29.4,75,27.7,2.6,0,7.4-.4,8.8,1.5,1.5,1.7.2,4.8-.6,6.9-1.4,3.3-3.1,6.6-4.6,9.9-6.8,14.6-13.6,29.3-20.2,44-8.4,18.6-18,36.7-22,56.9-10.2,54.2,15.3,108.1,50.1,148.5,70,79.7,197.4,127.9,301.8,102.8,32.8-7.4,64.3-24.1,86.7-49.5,11.9-13.2,19.6-29.4,28.4-44.7,29.5-52,51.3-108,70.9-164.3,4.1-12.5,9.8-25.1,8.9-38.6-1.3-19.3,10.2,4.2,41,11,32.2,8.2,68.1,0,92.5-22.8,12.5-11.2,20.8-25.4,28.5-40,62.3-116.6,18.6-223-100.6-275.1-12.8-6.2-27.8-7.8-41-2-4.2,1.8-10.2,4.3-13.3-.4-4.9-8.6-8.1-18.4-13.1-27.1-16.1-30.7-29.1-62.5-44.4-93.6-12.5-26.9-24.3-53.9-37.1-80.7-5.7-12.5-11.1-25.1-17.9-37.1-11-19.6-25-37.7-41.6-53-82.9-79.2-219.5-78.6-300.7,2.8-39.8,38.3-63.5,91.3-65.7,146.5-.6,9.7-.2,19.4.6,29,.5,8.4,1.8,16.3,5.1,24,2.7,6.7,5.4,13.4,7.9,19.7.8,2.4,3.5,8.1-1.1,8-5.7-.5-11.8-2.5-17.6-1.6-9.6,1-18.7,5.3-27.2,9.6-29.8,17.4-52.3,61.3-49,95.6.8,6.2-.7,12.1-6.3,15.3-4.7,2.9-9.7,5.5-14.6,8.3-26.4,14.9-52.8,30.3-77.8,47.5-16.6,11.6-31.4,30.2-29.3,51.4v.2Z\"/>\n  <path data-part=\"accent\" fill=\"var(--observer-logo-accent, #e64d3e)\" d=\"M767.1,597.8c-2.8,50.6,52.3,85.3,96.6,60.1,17.2-8.9,26.5-26.5,35.2-42.9,18.5-36.7,28.9-79.6,16.9-120-12.4-43.8-49.7-76.1-89.1-96-7.6-3.5-15-9-23.6-8.7-5.7.5-10.3,5-10.2,10.5.2,4.9,3,9.4,5.3,13.7,6.3,10.8,11.9,22.2,16.7,33.8,4.9,11.3,8.9,22.6,11.3,34.4,3.7,17.8,3.7,39.2-10.8,52.5-5.1,4.8-11.6,7.6-17.6,11.3-17.8,10.8-29.2,30.6-30.7,51.1v.2Z\"/>\n  <path data-part=\"accent\" fill=\"var(--observer-logo-accent, #e64d3e)\" d=\"M77.9,520.2c.8,3.7,3.7,6.8,7.3,8.4,5.7,2.5,12.2,1.8,18.1.3,6.8-1.8,13.2-4.4,19.9-6.7,7.7-2.5,15.3-5.4,23-8.1,9.4-3.2,18.8-6.2,28.1-9.6,4.6-1.4,13.8-6.7,14.4,1.7.2,3.6-.4,7.3-.3,11,0,12.3,3.9,23.8,10.6,34,25,36.9,78.6,38.2,104.9,2.1,10-13.6,14.4-30.7,11.8-47.3-.5-4-2.3-8.8-1.8-12,1.1-5.9,10.3-4.7,15.8-5.4,6.1-.5,13-.2,3.6-6.4-30.3-18.5-50.2-49.5-65.7-80.7-3.7-8.2-7.5-16.3-11-24.7-3.2-7.9-6-16-9.1-23.9-4.1-10.5-8.1-24.4-19.8-10.4-10.5,12.3-19.2,27.2-20.5,43.6-2.8,26.2,12.5,34.2,5.9,41.6-1.2,1.3-3.2,2.6-5,3.6-34.2,18.7-68.3,37.7-101.3,58.4-9.3,6.6-31.4,17.2-29,30.3v.2Z\"/>\n  <path data-part=\"accent\" fill=\"var(--observer-logo-accent, #e64d3e)\" d=\"M252.5,761.9c1,34.1,17.7,66.1,39.1,92,33.1,40.2,78.7,68.5,127.3,86.2,29.4,9.9,59.9,16.6,90.9,16.4,39,.8,80.2-7.8,110.4-33.7,6.3-5.4,11.9-11.3,16.6-18.1,11.4-16,21-32.8,29.9-50.4,8-14.9,14.6-30.4,21.3-46,10.1-23.5,19.2-47.4,27.4-71.6,4.3-13.6,12.8-27.7,8.2-42.2-1.5-5.9-5.1-11.6-6-17.4-.7-4.5.5-9.1,1.9-13.4,3.5-10.9,6.8-21.8,10.2-32.6,8.3-26.8,16-53.4,23.2-80.6,3.9-14.7,7.6-29.4,10.6-44.3,3.1-14.9,5.6-30,3.3-45.2-3.2-28.3-12.7-55.2-23.4-81.5-3.7-9.2-7.7-18.1-11.9-26.9-2.9-6.3-5.9-12.7-9.1-18.8-1-2.1-2.3-3.9-4-5.1-4.1-2.9-8.2,4.7-10.7,7.1-10,10.9-20.7,21.8-31.9,31.4-39.3,34.6-85.8,60.9-135.9,75.9-44.9,13.3-93,16.7-139.5,10.6-5.5-.7-9.7.7-12.1,5.6-2.3,4.8-4.1,10-6,15.1-5.7,14.7-11,29.3-16.9,43.9-3.1,7.6-6,15.4-8.9,23.1-.9,2.1-1.8,4.1-3.1,5.8-7.5,9.5-16.2,5-22.8,19.5-18.1,39.3-36.4,78.4-54.3,117.7-5.5,12.1-11.4,24.1-16.5,36.3-5.4,12.9-7.8,27.1-7.2,40.9v.2Z\"/>\n  <path data-part=\"head\" fill=\"#e5e5e5\" d=\"M287.6,211.1c-.6,15.2-1.4,31.2,3.5,45.7,3.7,9.7,8,19,11.9,28.8,9.1,21.1,16.5,43.2,28.4,63.1,17.8,31.2,35.7,63.1,53.4,94.4,3.8,7.3,9.4,11.4,17.7,11.9,12.4,1.6,24.8,2.1,37.3,2.7,30.5.4,61.5-3.2,90.9-10.9,27.5-7,53.9-18.1,78.8-31.5,25-13.7,48.8-30.3,70-49.4,7.4-6.2,14.1-13.2,20.9-20.1,4.8-5,10.1-10.5,14-16,4.4-6.7-1.2-14-3.8-20.3-2.5-5.3-5.1-10.7-7.5-16-10.7-23.4-21.6-46.6-32.4-69.9-8.1-18.6-16.7-36.7-25.2-54.9-5.2-11.7-10.5-23.8-17.1-34.7-16.8-29.5-42.2-53.8-72.1-69.9-61.6-33.2-139.9-27.5-195.7,14.5-42.1,31.7-69.2,79.5-73,132.3v.2Z\"/>\n  <path data-part=\"shadow\" fill=\"var(--observer-logo-shadow, #da4d3f)\" d=\"M252.7,762c2,57.9,50,111.8,96.6,141.9,59,38.6,132.1,60.1,202.4,48.2,30.7-5.5,61.2-19,81.3-43.5,7.2-8.5,12.7-18,15.7-28.6,10.9-31.4,3.2-65.8-12.2-94.5-36.9-66.9-113.7-112.7-186.8-128.2-14.4-2.8-28.9-5.5-43.7-6-33.7-.9-67.7,2.6-97.7,18.5-17.8,9.7-34.2,23.7-44.3,41.5-8.2,15.5-12.3,33.1-11.4,50.5v.2Z\"/>\n  <path data-part=\"shadow\" fill=\"var(--observer-logo-shadow, #da4d3f)\" d=\"M781.7,642.6c-2.1,1.1,5.3,6.9,6.6,8.2,4.3,3.7,9.1,6.9,13.9,9.2,26.9,13.9,61.3,6.4,80.6-17,1.8-2.2,9.7-12.2,1.9-8.9-10.4,5.5-21.9,10.3-33.1,13-15.7,3.6-33.3,4.1-48.9.8-4.4-.9-8.8-2.1-13.3-3.6-2.1-.7-6.1-2.1-7.6-1.7h0Z\"/>\n  <path data-part=\"shadow\" fill=\"var(--observer-logo-shadow, #da4d3f)\" d=\"M198.4,549.3c-.3,1.8,1.3,3.6,2.4,5.2,4.3,5.6,9.8,10.4,15.6,14.4,11.8,8.1,25.5,11.5,39.4,10.8,15.5-1.3,31.3-7.8,42.1-19.3,3.6-4.2-3.7-2-6.1-1.5-24.5,6.2-50.3,3.5-74.2-4.2-4.3-1.3-8.6-2.8-12.7-4.5-1.8-.6-5.5-2.3-6.5-1h0Z\"/>\n  <path data-part=\"shadow\" fill=\"var(--observer-logo-shadow, #da4d3f)\" d=\"M813.1,536.7c.2.6,1.2.9,2.8.8,2.4-.2,5.2-.8,7.7-1.1,17-1.9,34.7,3.2,48.2,13.8,2.9,2.3,5.8,4.9,8.4,7.6,1.2,1.1,4.3,4.7,5.1,3.5.2-1.3-1.1-4.1-1.9-5.7-1.6-3-3.5-5.9-5.5-8.5-9.5-12.1-24-19.5-39-21.3-9.3-1.3-16.2-2.6-22.8,5.7-1.1,1.2-3.3,4-3,5.1h0Z\"/>\n  <path data-part=\"shadow\" fill=\"var(--observer-logo-shadow, #da4d3f)\" d=\"M353.9,548.7c1.2,1.6,5.1.6,7.2,0,4.2-1.2,8.3-2.3,12.3-3.3,15-3.8,30.2-6.8,45.8-8.6,43.1-5.6,87.5-2,129,10.8,60.9,19,116.3,57.4,154.3,108.8,3,3.9,6.2,8.5,9,13,1.4,2.1,4.1,6.8,6.4,4.8,1.3-1.3,2.1-3.3,2.5-5.1,1.3-5.3-.6-10.3-3.6-14.6-49.7-81.3-132.9-132.1-227.4-138.9-38.1-3.7-77-.6-114.3,6.6-12.6,2-15.4,4.7-19.6,17.2-1,2.8-2.9,6.5-1.5,9.3h0Z\"/>\n  <path data-part=\"detail\" fill=\"#c5c5c5\" d=\"M346.2,787.6c4.9,30,32.1,52.3,58.8,63.5,17.4,7.2,36,11,54.8,9,29.4-2.9,53.2-22.9,45.1-54.4-10.2-35.5-48.8-58.6-83.4-65.2-32.9-7.1-80.1,5.2-75.3,46.9v.2Z\"/>\n  <path data-part=\"detail\" fill=\"#c5c5c5\" d=\"M370.5,418.1c-1.1,1.7.1,3.6.9,5.4,4.1,7.7,8.4,15.3,12.8,22.7,3.7,6.7,9.2,9.3,16.7,9.9,9.2,1,18.2,2.1,27.5,2.2,5.3,0,10.6.7,15.9.7,5.8,0,11.7-1,17.5-1,46.5-1.5,95.4-15.2,136.6-36.7,38.6-19.3,73.2-45.5,103.1-76.8,9.2-9.4,19.1-21.7-.7-4.1-82.5,70-195,91.6-300.7,80.5-5.8-.7-11.7-1.3-17.5-2.2-3.6-.3-9.6-2.3-12-.6h0Z\"/>\n  <path data-part=\"eyes\" fill=\"#fff\" d=\"M289.5,249.9c.5,3.5,1.7,6.8,3,10.1,5.6,13.4,11.1,26.5,16.7,39.9,3.8,8.3,6.1,17.5,11.6,24.9,4.6,5.9,11.3,9.8,17.7,13.3,24.7,13.3,55.1,16.3,81.8,6.9,5.4-1.9,11.1-3.8,15.9-7,5.7-3.9,2.3-8.6-1.7-11.9-6.8-5.8-13.6-11.6-20.3-17.5-3.7-3.4-8.4-5.5-13.3-3.3-5.4,2.3-11,5.3-17.1,5.8-15.9,2.6-32.5-4.9-41.4-18.2-8.1-12.1-8.3-27.2-3.4-40.7,1.5-5.3-.7-9.7-4.6-13.1-8.3-7.4-16.8-14.4-25.1-21.7-6.1-5.5-10.5-5.5-13.8,2.7-3.6,9.4-7.2,19.5-6,29.6v.2Z\"/>\n  <path data-part=\"eyes\" fill=\"#fff\" d=\"M463.6,328.6c.5,2.6,3.9,4.8,6.8,6,13.7,6.2,28.7,10.7,43.8,12.2,67.3,7.2,133.8-34.5,147.5-102.3,2-11.2,3-23,1.5-34.5-1.2-7.6-5.2-14.8-8.4-22-4.3-8.9-8.3-18.1-12.5-27-7.7-16.9-10.1-23.8-25.7-35.4-4.7-3.6-9.7-6.9-14.7-10-3.9-2.6-8.9-4-12.3.3-15.4,23.9-29.4,48.8-44.3,73-2.3,4.4-6.5,9-7,13.9-.2,3.6,4.9,5.5,8,7,9.6,4.7,18.1,12.3,23.2,21.7,2.9,5.2,4.4,11.3,5.9,16.9.6,1.9,1.2,3,1.1,5.2,0,1.5-.3,3.2-.6,4.9-1.7,14.3-8.3,28.4-20.2,37.3-15.8,12.2-36.5,14.2-54.3,4.9-3-1.5-5.9-3.5-8.5-5.6-2.5-1.9-4.9-3.3-7-3.1-3,.3-4.9,3.5-6.5,5.9-4.5,7.5-9.2,15-13.7,22.6-1.4,2.4-2.9,5.3-2.3,7.9h0Z\"/>\n  <path data-part=\"ink\" fill=\"#484848\" d=\"M335.1,268.6c-.6,18.3,11.7,36,29.3,41.3,8.2,2.9,17.3,2.9,25.6,0,4.3-1.6,11.2-3.6,12.2-8.6.2-2.8-2.5-5.3-4.6-7.1-5-4.2-9.9-8.7-14.8-13-7.3-6.1-14.2-12.4-21.4-18.8-3.2-2.8-6.2-5.5-9.4-8.2-2.8-2.3-6.9-6.4-10.6-4-4.2,3.1-5.8,12.9-6.1,18.1v.2Z\"/>\n  <path data-part=\"ink\" fill=\"#484848\" d=\"M488.4,286.9c.1,6,7.6,10,12.9,13,16.1,8.8,37.4,7.8,52.4-2.8,26.6-18.1,29.7-56.9,5.6-78.4-5.3-4.6-15.7-12.2-22.6-10.3-2.7.8-4.6,3.2-6.1,5.6-3.8,6.3-7.8,12.9-11.7,19.3-9.1,15.1-18.4,30.3-27.6,45.4-1.5,2.5-3,5.2-3,8.1v.2Z\"/>\n</svg>", jK = "#da4d3f"; function jL(km) { if (typeof km !== 'string')
    return jK; const kn = /^#?([a-f\d]{6})$/i.exec(km.trim()), ko = kn?.[1]; return ko ? '#' + ko.toLowerCase() : jK; } function jM(km) { const kn = jL(km).slice(1); return '#' + [0, 2, 4].map(ko => { const kp = parseInt(kn.slice(ko, ko + 2), 16); return Math.round(kp * 0.92 + 72 * 0.08).toString(16).padStart(2, '0'); }).join(''); } function jN(km = jK) { const kn = jL(km); return jJ.replace(/var\(--observer-logo-accent,\s*#[a-f\d]{6}\)/gi, kn).replace(/var\(--observer-logo-shadow,\s*#[a-f\d]{6}\)/gi, jM(kn)); } function jO(km = jK) { return 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(jN(km)); } var jP = '/assets/logo.png', jQ = /^unmatched\.gg$/i, jR = "#power-window, #pow-snipe-board, #pow-snipe-pop, [id^=\"power-\"], [id^=\"pow-\"]", jS = Symbol.for("observer.branding"), jT = "data-ue-brand-logo"; function jU() { if (!document[jS])
    document[jS] = { 'started': false, 'pending': null, 'run': null, 'accent': '', 'uri': '', 'images': new WeakMap(), 'icons': new WeakMap(), 'failed': new WeakSet(), 'watched': new WeakSet() }; return document[jS]; } function jV() { const km = jU(); km.run = () => jZ(km); if (km.started) {
    jX();
    return;
} km.started = true, km.observer = new MutationObserver(ko => { if (ko.some(kp => kp.type === 'attributes' || kp.addedNodes.length > 0 || kp.type === 'characterData'))
    jW(km); }); const kn = () => { if (!document.body) {
    requestAnimationFrame(kn);
    return;
} km.observer.observe(document.body, { 'childList': true, 'subtree': true, 'attributes': true, 'attributeFilter': ["src", 'srcset'] }); if (document.head)
    km.observer.observe(document.head, { 'childList': true, 'subtree': true, 'characterData': true, 'attributes': true, 'attributeFilter': ['href'] }); km.accentObserver = new MutationObserver(() => jW(km)), km.accentObserver.observe(document.documentElement, { 'attributes': true, 'attributeFilter': ["style"] }), km.run(); }; kn(); } function jW(km) { if (km.pending)
    return; km.pending = setTimeout(() => { km.pending = null, km.run?.(); }, 200); } function jX() { const km = jU(); if (km.run)
    km.run();
else
    jZ(km); } function jY() { let km = ''; try {
    km = localStorage.getItem("pow_splash_accent") || '';
}
catch { } const kn = document.documentElement, ko = kn ? getComputedStyle(kn).getPropertyValue('--pow-accent').trim() : ''; return jL(/^#?[\da-f]{6}$/i.test(ko) ? ko : km); } function jZ(km) { if (!document.documentElement)
    return; try {
    const kn = jY();
    if (kn !== km.accent) {
        km.accent = kn, km.uri = jO(kn);
        const ko = document.documentElement;
        ko.style.setProperty("--observer-logo-accent", kn), ko.style.setProperty("--observer-logo-shadow", jM(kn)), document.dispatchEvent(new CustomEvent('observer-brand-accent', { 'detail': { 'accent': kn } }));
    }
    if (!document.body)
        return;
    k2(km, bS("customLogo"));
    if (bS('brandRename'))
        k3();
}
catch (kp) {
    f.warn("branding pass failed", kp);
} } function k0(km, kn) { if (km.getAttribute('data-ue-branded') !== '1')
    return false; try {
    return new URL(kn, location.href).href === "https://cdn.unmatched.observer" + jP;
}
catch {
    return false;
} } function k1(km, kn) { try {
    const ko = new URL(kn, location.href);
    if (ko.origin === location.origin && ko.pathname === jP)
        return kn;
    if (k0(km, kn))
        return jP;
}
catch { } return null; } function k2(km, kn) { for (const ko of document.images) {
    if (ko.closest(jR))
        continue;
    const kp = ko.getAttribute("src") || '';
    let kq = km.images.get(ko);
    if (!kn) {
        if (kq && ko.hasAttribute(jT) && kp === kq.brandedUri) {
            ko.setAttribute('src', kq.src);
            if (kq.srcset === null)
                ko.removeAttribute("srcset");
            else
                ko.setAttribute('srcset', kq.srcset);
            ko.removeAttribute(jT);
        }
        continue;
    }
    if (km.failed.has(ko))
        continue;
    const kr = k1(ko, kp);
    if (kr !== null)
        kq = { 'src': kr, 'srcset': ko.getAttribute("srcset"), 'brandedUri': '' }, km.images.set(ko, kq);
    else {
        if (!kq || !ko.hasAttribute(jT))
            continue;
        else {
            if (kp !== kq.brandedUri) {
                ko.removeAttribute(jT), km.images.delete(ko);
                continue;
            }
        }
    }
    if (!ko.hasAttribute(jT))
        ko.setAttribute(jT, '1');
    !km.watched.has(ko) && (km.watched.add(ko), ko.addEventListener('error', () => { if (!ko.hasAttribute(jT))
        return; const ks = km.images.get(ko); if (!ks || ko.getAttribute("src") !== ks.brandedUri)
        return; km.failed.add(ko); if (ks) {
        ko.setAttribute("src", ks.src);
        if (ks.srcset !== null)
            ko.setAttribute("srcset", ks.srcset);
    } ko.removeAttribute(jT), f.warn('replacement\x20logo\x20failed\x20to\x20load,\x20restoring\x20the\x20original'); }));
    if (ko.hasAttribute("srcset"))
        ko.removeAttribute("srcset");
    kq.brandedUri = km.uri;
    if (kp !== km.uri)
        ko.setAttribute("src", km.uri);
} for (const ks of document.querySelectorAll("link[rel*=\"icon\"]")) {
    let kt = km.icons.get(ks);
    const ku = ks.getAttribute('href') || '';
    if (!kn) {
        if (kt && ks.hasAttribute(jT)) {
            if (ku === kt.brandedUri)
                ks.setAttribute("href", kt.href);
            if (ks.getAttribute("type") === "image/svg+xml") {
                if (kt.type === null)
                    ks.removeAttribute('type');
                else
                    ks.setAttribute('type', kt.type);
            }
            ks.removeAttribute(jT), km.icons.delete(ks);
        }
        continue;
    }
    if (!kt) {
        const kv = k0(ks, ku);
        kt = { 'href': kv ? jP : ku, 'type': kv ? 'image/png' : ks.getAttribute("type"), 'brandedUri': '' }, km.icons.set(ks, kt);
    }
    else {
        if (ku !== kt.brandedUri) {
            kt.href = ku;
            const kw = ks.getAttribute("type");
            if (kw !== "image/svg+xml")
                kt.type = kw;
        }
    }
    if (!ks.hasAttribute(jT))
        ks.setAttribute(jT, '1');
    kt.brandedUri = km.uri;
    if (ku !== km.uri)
        ks.setAttribute("href", km.uri);
    if (ks.getAttribute('type') !== 'image/svg+xml')
        ks.setAttribute('type', "image/svg+xml");
} } function k3() { if (jQ.test(document.title.trim()))
    document.title = jG;
else {
    if (document.title.includes('unmatched.gg'))
        document.title = document.title.replace(/unmatched\.gg/gi, jG);
} const km = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT, { 'acceptNode'(ko) { const kp = ko.nodeValue; if (!kp || kp.length > 40 || !jQ.test(kp.trim()))
        return NodeFilter.FILTER_REJECT; const kq = ko.parentElement; if (!kq || kq.closest(jR) || kq.isContentEditable)
        return NodeFilter.FILTER_REJECT; switch (kq.tagName) {
        case "INPUT":
        case 'TEXTAREA':
        case "SCRIPT":
        case 'STYLE':
        case 'TITLE': return NodeFilter.FILTER_REJECT;
        default: return NodeFilter.FILTER_ACCEPT;
    } } }), kn = []; while (km.nextNode())
    kn.push(km.currentNode); for (const ko of kn)
    ko.nodeValue = ko.nodeValue.replace(/unmatched\.gg/i, jG); } var k4 = 'hsl(var(--muted-foreground))', k5 = { 'idle': { 'icon': 'fa-cloud', 'colour': k4, 'text': "Waiting to sync" }, 'syncing': { 'icon': "fa-circle-notch fa-spin", 'colour': k4, 'text': 'Syncing\x20saved\x20accounts…' }, 'ok': { 'icon': "fa-cloud", 'colour': "#5fb389", 'text': "Accounts sync across your devices" }, 'blocked': { 'icon': "fa-cloud-xmark", 'colour': "#ff8080", 'text': "A transferred account must be removed before sync can finish." } }, k6 = { 'network': 'Could\x20not\x20reach\x20the\x20server\x20—\x20accounts\x20are\x20safe\x20on\x20this\x20device', 'auth': 'Sign\x20in\x20again\x20to\x20resume\x20account\x20sync.', 'permission': 'Account\x20sync\x20is\x20unavailable\x20for\x20this\x20account.', 'rate-limit': 'Account\x20sync\x20is\x20paused.\x20Try\x20again\x20shortly.', 'server': "Account sync is temporarily unavailable. Saved accounts remain on this device.", 'conflict': "Accounts changed on another device. Try syncing again.", 'unreadable': 'The\x20server\x20copy\x20could\x20not\x20be\x20read.\x20Contact\x20support\x20before\x20syncing\x20again.', 'local': "Could not finish saving accounts on this device. Try again.", 'unknown': "Account sync could not finish. Try again." }; function k7(km, { vault: kn, session: ko, scope: scope = 'gg', E: kp, t: kq = kC => kC, openLicence: kr, retry: ks }) { const kt = kp("div", "flex items-center gap-2 text-xs mt-3"); kt.setAttribute('data-vault-sync', ''), kt.setAttribute("role", 'status'), kt.setAttribute('aria-live', "polite"), kt.setAttribute("aria-atomic", "true"); const ku = kp('i', ''); ku.setAttribute("aria-hidden", 'true'); const kv = kp("span", ''), kw = kp('button', "ml-auto text-xs underline underline-offset-2"); kw.type = 'button'; let kx, ky = false, kz = false; const kA = () => { if (ky)
    return; kx = kn.status(scope); const { phase: kC, failureKind: kD } = kx, kE = k5[kC] || { 'icon': 'fa-cloud-slash', 'colour': k4 }; let kF = kE.text; if (kC === 'off')
    kF = ko.signedIn() ? "Syncing accounts needs a licence" : 'Sign\x20in\x20to\x20sync\x20accounts\x20across\x20your\x20devices'; if (kC === 'failing')
    kF = k6[kD] || k6.unknown; ku.className = 'fas\x20' + (kC === 'failing' ? "fa-cloud-xmark" : kE.icon), kv.textContent = kq(kF || k5.idle.text), kt.style.color = kC === "failing" ? '#ff8080' : kE.colour, kt.setAttribute("aria-busy", String(kC === "syncing")); const kG = kC === "off" || kC === 'failing' && ['auth', "permission"].includes(kD), kH = kC === "failing" && !kG && kD !== 'unreadable' && typeof ks === "function"; kw.hidden = !(kG || kH), kw.style.display = kw.hidden ? "none" : '', kw.disabled = kz || kx.pending > 0, kw.textContent = kq(kG ? 'Open\x20License' : "Retry sync"); }; kw.addEventListener("click", async () => { if (ky || kw.hidden || kw.disabled)
    return; if (kx.phase === 'off' || ['auth', "permission"].includes(kx.failureKind)) {
    kr?.();
    return;
} kz = true, kA(); try {
    await ks();
}
catch { }
finally {
    kz = false, kA();
} }), kt.appendChild(ku), kt.appendChild(kv), kt.appendChild(kw), kA(); const kB = kn.subscribe(kC => { if (kC === scope)
    kA(); }); return kt.__vaultSyncDispose = () => { if (ky)
    return; ky = true, kB(); }, km.appendChild(kt), kt.__vaultSyncDispose; } function k8(km) { km?.["querySelectorAll"]("[data-vault-sync]").forEach(kn => kn.__vaultSyncDispose?.()); } function k9(km, { credentials: kn, uid: ko, E: kp, t: kq = kC => kC, allowed: kr, connected: ks, notify: kt }) { const ku = kp("div", "text-xs text-muted-foreground mt-0.5"); ku.setAttribute('data-credential-recovery', ''), ku.setAttribute('role', "status"), ku.setAttribute('aria-live', 'polite'); const kv = kp("div", ''), kw = kp("button", 'text-xs\x20text-accent\x20hover:underline\x20mt-0.5'); kw.type = "button"; let kx = { 'pending': true, 'available': null }, ky = false, kz = false; const kA = kC => { if (ky)
    return; kx = kC, ku.hidden = !kr(), ku.style.display = ku.hidden ? "none" : '', ku.setAttribute("aria-busy", String(kC.pending)), kv.textContent = kq(kC.pending ? "Checking sign-in details..." : kC.available === true ? "Sign-in details available on this device" : kC.available === false ? 'Sign-in\x20details\x20are\x20unavailable.' : "Could not check sign-in details."), kv.hidden = !kC.pending && kC.available === true, kw.hidden = kC.pending || ku.hidden, kw.style.display = kw.hidden ? 'none' : '', kw.disabled = kC.pending || kz, kw.textContent = kq(kC.available === true ? "Recover sign-in" : 'Check\x20again'); }; kw.addEventListener("click", async (kC) => { kC.stopPropagation(); if (ky || !ks() || !kr() || kw.hidden || kw.disabled)
    return; if (kx.available !== true) {
    await kn.status(ko);
    return;
} kz = true, kA(kx); try {
    !await kn.openRecovery(ko) && !ky && ks() && kr() && kt('Could\x20not\x20open\x20sign-in\x20recovery.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000);
}
finally {
    kz = false, kA(kx);
} }), ku.appendChild(kv), ku.appendChild(kw), km.appendChild(ku), kA(kx); const kB = kn.subscribeStatus(ko, kC => { if (ks())
    kA(kC); }); return ku.__credentialRecoveryDispose = () => { if (ky)
    return; ky = true, kB(); }, void kn.status(ko), ku.__credentialRecoveryDispose; } function ka(km) { km?.["querySelectorAll"]("[data-credential-recovery]").forEach(kn => kn.__credentialRecoveryDispose?.()); } function kb(km, kn) { if (!km || typeof km.addString !== 'function')
    return []; const ko = kn && kn.customRoleColors && kn.customRoleColors.subsettings; if (!ko || typeof ko !== "object")
    return []; const kp = []; for (const kq of Object.keys(ko)) {
    if (!kq || km.subsettings && km.subsettings[kq])
        continue;
    km.addString(kq, ''), kp.push(kq);
} return kp; } function kc(km) { const kn = String(km || '').split('?')[0].split('#')[0], ko = kn.match(/\/api\/stats\/user\/elo\/(\d+)(?:\/|$)/) || kn.match(/\/api\/stats\/gamemode\/\d+\/user\/(\d+)(?:\/|$)/) || kn.match(/\/api\/stats\/user\/(\d+)(?:\/|$)/) || kn.match(/\/api\/user\/(\d+)(?:\/|$)/); return ko ? ko[1] : ''; } var kd = 'ue.ghost.on', ke = [{ 'key': "accounts", 'label': "Accounts", 'icon': 'fa-user' }, { 'key': 'match', 'label': 'Match', 'icon': 'fa-gamepad', 'keys': ["autoAccept", 'autoServerVote', 'dynamicMapsVeto', "acceptRevealer", "lobbyReveal", "autoCopyConnect", 'matchSound', 'searchTimer'] }, { 'key': "snipe", 'label': "Snipe", 'icon': 'fa-crosshairs', 'keys': ["snipebot", "stalkbot"] }, { 'key': "profile", 'label': "Profile", 'icon': 'fa-id-badge', 'keys': ["profileModifiers", 'customRoleColors', "streamerMode"] }, { 'key': "privacy", 'label': "Privacy", 'icon': "fa-mask", 'keys': ["privateMode", "stealthStalking", "trueStatus", 'enhancedUsers'] }, { 'key': "interface", 'label': 'Interface', 'icon': 'fa-sliders', 'keys': ["websiteModifiers", 'userCards', 'discordProfile', "winrateColors", 'adBlocker', 'compactUi'] }, { 'key': 'license', 'label': "License", 'icon': 'fa-id-card' }, { 'key': "config", 'label': "Config", 'icon': "fa-floppy-disk" }, { 'key': 'whatsnew', 'label': "What's New", 'icon': "fa-bullhorn" }], kf = { 'autoAccept': { 'icon': "fa-bolt", 'desc': "Automatically accept a found match" }, 'autoServerVote': { 'icon': "fa-earth-americas", 'desc': "Automatically vote for your preferred server" }, 'dynamicMapsVeto': { 'icon': "fa-ban", 'desc': "Ban maps in your chosen order, prioritising the opponent's strongest map within each group of three" }, 'acceptRevealer': { 'icon': "fa-users", 'desc': "Show opponents before you accept a match" }, 'snipebot': { 'icon': "fa-crosshairs", 'desc': "Show players in the queue" }, 'stalkbot': { 'icon': "fa-binoculars", 'desc': "Notify you when selected players join the queue" }, 'lobbyReveal': { 'icon': "fa-clipboard-list", 'desc': "Preview the match scoreboard on hover" }, 'autoCopyConnect': { 'icon': "fa-copy", 'desc': "Copy the server connection command from the match page" }, 'matchSound': { 'icon': 'fa-volume-high', 'desc': "Play a custom match-found sound at your chosen volume" }, 'searchTimer': { 'icon': 'fa-stopwatch', 'desc': "Show how long you have been searching for a match" }, 'profileModifiers': { 'icon': 'fa-id-badge', 'desc': "Customise your badge, role and border" }, 'customRoleColors': { 'icon': "fa-palette", 'desc': "Choose colours for player roles" }, 'streamerMode': { 'icon': 'fa-video', 'desc': 'Hide\x20personal\x20information\x20on\x20screen' }, 'stealthStalking': { 'icon': "fa-mask", 'desc': "View profiles without recording a visit" }, 'trueStatus': { 'icon': "fa-eye", 'desc': 'Show\x20hidden\x20online\x20users' }, 'privateMode': { 'icon': "fa-user-shield", 'desc': "Hide your profile and disable settings that expose it" }, 'websiteModifiers': { 'icon': "fa-paint-roller", 'desc': 'Customise\x20colours,\x20backgrounds\x20and\x20effects' }, 'userCards': { 'icon': 'fa-address-card', 'desc': 'Preview\x20player\x20profiles\x20on\x20hover' }, 'discordProfile': { 'icon': "fa-discord", 'pre': 'fab', 'desc': 'Show\x20linked\x20Discord\x20profiles\x20on\x20player\x20pages' }, 'enhancedUsers': { 'icon': "fa-user-group", 'label': 'Observers', 'desc': "Show your mark to other Observers and view theirs" }, 'winrateColors': { 'icon': "fa-percent", 'desc': 'Colour-code\x20win\x20rate,\x20headshot\x20rate\x20and\x20K/D' }, 'adBlocker': { 'icon': "fa-ban", 'desc': 'Hide\x20campaign\x20ads' }, 'compactUi': { 'icon': "fa-compress", 'label': "Compact UI", 'desc': 'Hide\x20the\x20Discord\x20block\x20and\x20use\x20a\x20compact\x20home\x20layout' } }, kg = { 'preferredServer': { 'label': "Server", 'desc': "Server to vote for" }, 'soundVolume': { 'label': 'Volume', 'desc': "Volume in percent, including the site's default sound" }, 'snipeBoard': { 'label': 'Lobby\x20board', 'desc': 'Show\x20the\x20queue\x20below\x20the\x20lobby.\x20The\x20hover\x20preview\x20remains\x20available\x20when\x20hidden' }, 'lightMode': { 'label': 'Light\x20theme', 'desc': 'Use\x20a\x20light\x20interface\x20while\x20preserving\x20your\x20chosen\x20colour' }, 'stalkAlert': { 'label': 'Alert\x20me', 'desc': 'Notify\x20you\x20when\x20a\x20watched\x20player\x20joins\x20the\x20queue' }, 'stalkAutoSearch': { 'label': 'Start\x20the\x20search', 'desc': "Automatically search on the Play page for the selected game and mode" }, 'stalkQuietMinutes': { 'label': 'Mention\x20again\x20after', 'desc': "Minimum interval between alerts when the same player rejoins the queue, in minutes" }, 'verifiedName': { 'desc': 'Custom\x20profile\x20label' }, 'role': { 'desc': "Display role" }, 'border': { 'desc': "Avatar border" }, 'accentHexColorCode': { 'label': "Accent", 'desc': "Accent colour for the interface" }, 'borderHexColorCode': { 'label': "Borders", 'desc': "Colour of interface borders" }, 'themeColorHexCode': { 'label': "Interface Color", 'desc': "Colour of panels, surfaces and borders" }, 'searchAnimation': { 'label': "Search Animation", 'desc': "Effect shown while searching for a match" }, 'backgroundType': { 'label': "Background Type", 'desc': 'Use\x20the\x20site\x27s\x20background,\x20an\x20upload\x20or\x20an\x20animation.\x20Video\x20can\x20reduce\x20frame\x20rate' }, 'customBackgroundUrl': { 'desc': 'Background\x20image\x20or\x20video\x20URL' }, 'backgroundTintHexColorCode': { 'label': 'Tint', 'desc': "Colour overlay on the background" }, 'backgroundTintStrength': { 'label': "Tint strength", 'desc': "Strength of the colour overlay, in percent" }, 'backgroundBlur': { 'label': 'Blur', 'desc': "Background blur, in percent" }, 'cursorIntensity': { 'label': "Cursor strength", 'desc': "Strength of the cursor effect" }, 'backgroundParallax': { 'label': "Parallax", 'desc': "How far the background moves with the pointer" }, 'backgroundAnimation': { 'label': "Background Animation", 'desc': "Choose an animated background. Aurora can reduce frame rate" }, 'backgroundColorHexCode': { 'label': 'Background\x20Color', 'desc': "Colour of the animated background" }, 'cursorEffect': { 'label': 'Cursor\x20Effects', 'desc': 'Pointer\x20effects\x20over\x20the\x20animated\x20background' }, 'inMainMenu': { 'desc': "Show on main menu" }, 'inMatchMenu': { 'desc': "Show in match views" }, 'interactable': { 'desc': "Allow clicks on cards" }, 'showStats': { 'desc': 'Display\x20match\x20stats' } }; function kh(km) { const kn = window.MutationObserver; hH(); function ko() { if (!document.head) {
    requestAnimationFrame(ko);
    return;
} const kv = document.createElement('style'); kv.textContent = ".toastify{padding:12px 20px;color:#fff;display:inline-block;box-shadow:0 3px 6px -1px rgba(0,0,0,.12),0 10px 36px -4px rgba(77,96,232,.3);background:-webkit-linear-gradient(315deg,#73a5ff,#5477f5);background:linear-gradient(135deg,#73a5ff,#5477f5);position:fixed;opacity:0;transition:all .4s cubic-bezier(.215, .61, .355, 1);border-radius:2px;cursor:pointer;text-decoration:none;max-width:calc(50% - 20px);z-index:2147483647}.toastify.on{opacity:1}.toast-close{background:0 0;border:0;color:#fff;cursor:pointer;font-family:inherit;font-size:1em;opacity:.4;padding:0 5px}.toastify-right{right:15px}.toastify-left{left:15px}.toastify-top{top:-150px}.toastify-bottom{bottom:-150px}.toastify-rounded{border-radius:25px}.toastify-avatar{width:1.5em;height:1.5em;margin:-7px 5px;border-radius:2px}.toastify-center{margin-left:auto;margin-right:auto;left:0;right:0;max-width:fit-content;max-width:-moz-fit-content}@media only screen and (max-width:360px){.toastify-left,.toastify-right{margin-left:auto;margin-right:auto;left:0;right:0;max-width:fit-content}}", document.head.appendChild(kv); } ko(); let kp = false; function kq() { try {
    if (window.top !== window.self)
        return;
    const kv = location.href || '';
    if (kv.indexOf("/api/") !== -1 || kv.indexOf("/assets/") !== -1)
        return;
    if (document.getElementById("pow-splash"))
        return;
    const kw = document.documentElement;
    if (!kw) {
        requestAnimationFrame(kq);
        return;
    }
    try {
        localStorage.removeItem('pow_brand_logo');
    }
    catch (kM) { }
    const kx = jL(localStorage.getItem('pow_splash_accent')), ky = localStorage.getItem("pow_splash_bg") || "223 38% 7%", kz = "hsl(" + ky + ')';
    let kA = "hsl(0 0% 98%)", kB = "rgba(255,255,255,.55)", kC = 'rgba(255,255,255,.10)';
    const kD = /(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%/.exec(ky);
    kD && parseFloat(kD[3]) > 60 && (kA = "hsl(0 0% 8%)", kB = "rgba(0,0,0,.55)", kC = "rgba(0,0,0,.12)");
    const kE = document.createElement("div");
    kE.id = 'pow-splash', kE.style.cssText = 'position:fixed;inset:0;z-index:2147483646;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:38px;background:' + kz + ';opacity:1;transition:opacity\x20.38s\x20ease;font-family:Inter,Segoe\x20UI,system-ui,sans-serif;', kE.innerHTML = '\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20style=\x22display:flex;align-items:center;gap:26px;\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<span\x20id=\x22pow-splash-logo\x22\x20aria-hidden=\x22true\x22\x20style=\x22display:block;width:104px;height:104px;flex-shrink:0;--observer-logo-accent:' + kx + ";--observer-logo-shadow:" + jM(kx) + ';filter:drop-shadow(0\x200\x2032px\x20' + kx + "6e);\">" + jJ + '</span>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<div\x20style=\x22display:flex;flex-direction:column;line-height:1.08;\x22>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<span\x20style=\x22font-size:52px;font-weight:800;color:' + kA + ';letter-spacing:.4px;\x22>' + jE + "<span id=\"pow-splash-acc\" style=\"color:" + kx + ";\">." + jF + "</span></span>\n                    </div>\n                </div>\n                <div style=\"width:440px;max-width:82vw;height:7px;border-radius:99px;background:" + kC + ";overflow:hidden;\">\n                    <div id=\"pow-splash-bar\" style=\"height:100%;width:0%;border-radius:99px;background:linear-gradient(90deg," + kx + ',' + kx + ");box-shadow:0 0 18px " + kx + ';transition:width\x20.27s\x20cubic-bezier(.2,.7,.2,1);\x22></div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>', (document.body || kw).appendChild(kE);
    const kF = kE.querySelector('#pow-splash-bar');
    let kG = 0;
    const kH = setInterval(() => { if (kG < 90) {
        kG += Math.max(0.37, (90 - kG) * 0.065);
        if (kF)
            kF.style.width = kG.toFixed(1) + '%';
    } }, 130), kI = () => { clearInterval(kH); if (kF)
        kF.style.width = "100%"; setTimeout(() => { kE.style.opacity = '0', setTimeout(() => { try {
        kE.remove();
    }
    catch (kN) { } }, 412); }, 217); }, kJ = () => { const kN = document.getElementById("root"); return kp && document.readyState === 'complete' && !!kN && kN.childElementCount > 0; }, kK = Date.now(), kL = setInterval(() => { if (/just a moment/i.test(document.title || '')) {
        clearInterval(kH), clearInterval(kL);
        try {
            kE.remove();
        }
        catch (kN) { }
        return;
    } (kJ() || Date.now() - kK > 6000) && (clearInterval(kL), kI()); }, 130);
}
catch (kN) { } } kq(); function kr() { try {
    if (window.top !== window.self)
        return;
    if (document.getElementById('pow-ratelimit'))
        return;
    const kv = localStorage.getItem('pow_splash_accent') || '#f5a623', kw = localStorage.getItem("pow_splash_bg") || '223\x2038%\x207%', kx = 'hsl(' + kw + ')';
    let ky = 'hsl(0\x200%\x2098%)', kz = 'rgba(255,255,255,.6)', kA = 'rgba(255,255,255,.10)';
    const kB = /(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%/.exec(kw);
    kB && parseFloat(kB[3]) > 60 && (ky = "hsl(0 0% 8%)", kz = "rgba(0,0,0,.6)", kA = "rgba(0,0,0,.12)");
    const kC = document.getElementById('pow-splash');
    if (kC)
        try {
            kC.remove();
        }
        catch (kH) { }
    const kD = 11, kE = document.createElement("div");
    kE.id = 'pow-ratelimit', kE.style.cssText = "position:fixed;inset:0;z-index:2147483647;display:flex;flex-direction:column;align-items:center;justify-content:center;background:" + kx + ";font-family:Inter,Segoe UI,system-ui,sans-serif;opacity:0;transition:opacity .25s ease;", kE.innerHTML = "\n                <div style=\"display:flex;flex-direction:column;align-items:center;gap:26px;max-width:90vw;text-align:center;\">\n                    <div style=\"position:relative;width:112px;height:112px;display:flex;align-items:center;justify-content:center;\">\n                        <div style=\"position:absolute;inset:0;border-radius:50%;background:radial-gradient(circle," + kv + "33,transparent 70%);\"></div>\n                        <div style=\"position:absolute;inset:0;border-radius:50%;border:3px solid " + kv + '30;border-top-color:' + kv + ";animation:powRlSpin 1s linear infinite;\"></div>\n                        <span style=\"font-size:48px;line-height:1;\">⏳</span>\n                    </div>\n                    <div style=\"display:flex;flex-direction:column;gap:18px;align-items:center;\">\n                        <div style=\"display:flex;flex-direction:column;gap:8px;align-items:center;\">\n                            <span style=\"font-size:36px;font-weight:800;color:" + ky + ';letter-spacing:.3px;\x22>Too\x20many\x20requests</span>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20<span\x20style=\x22font-size:15px;font-weight:500;color:' + kz + ";line-height:1.55;\">Please wait a moment…</span>\n                        </div>\n                        <div style=\"width:440px;max-width:82vw;height:7px;border-radius:99px;background:" + kA + ";overflow:hidden;\">\n                            <div id=\"pow-rl-bar\" style=\"height:100%;width:0%;border-radius:99px;background:linear-gradient(90deg," + kv + ',' + kv + ");box-shadow:0 0 18px " + kv + ";transition:width " + kD + 's\x20linear;\x22></div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20</div>', (document.body || document.documentElement).appendChild(kE);
    if (!document.getElementById("pow-rl-css")) {
        const kI = document.createElement("style");
        kI.id = 'pow-rl-css', kI.textContent = "@keyframes powRlSpin{to{transform:rotate(360deg)}}", (document.head || document.documentElement).appendChild(kI);
    }
    requestAnimationFrame(() => { kE.style.opacity = '1'; });
    const kF = kE.querySelector('#pow-rl-bar'), kG = () => { try {
        location.reload();
    }
    catch (kJ) { } };
    kF && (void kF.offsetWidth, kF.style.width = "100%"), setTimeout(kG, kD * 1000);
}
catch (kJ) { } } function ks() { try {
    const kv = document.getElementById("root");
    if (kv && kv.childElementCount > 0)
        return false;
    if (!document.body)
        return false;
    let kw = '';
    for (const kx of document.body.childNodes) {
        if (kx.nodeType === 3)
            kw += kx.nodeValue;
    }
    return kw.trim().toLowerCase() === "nope";
}
catch (ky) {
    return false;
} } function kt() { try {
    if (window.top !== window.self)
        return;
    const kv = location.href || '';
    if (kv.indexOf("/api/") !== -1 || kv.indexOf('/assets/') !== -1)
        return;
    let kw = 0;
    const kx = setInterval(() => { kw++; const ky = document.getElementById('root'); if (ky && ky.childElementCount > 0) {
        clearInterval(kx);
        return;
    } ks() && (clearInterval(kx), kr()); if (kw > 70)
        clearInterval(kx); }, 140);
}
catch (ky) { } } kt(), !function (kv, kw) { false ? (void 0).exports = kw() : kv.Toastify = kw(); }(window, function (kv) { var kw = function (kC) { return new kw[("lib")][("init")](kC); }; function kx(kC, kD) { return kD.offset[kC] ? isNaN(kD.offset[kC]) ? kD.offset[kC] : kD.offset[kC] + 'px' : '0px'; } function ky(kC, kD) { return !(!kC || 'string' != typeof kD) && !!(kC.className && kC.className.trim().split(/\s+/gi).indexOf(kD) > -1); } const kz = { 'x': 0, 'y': 0 }, kA = { 'background': '' }, kB = { 'oldestFirst': true, 'text': "Toastify is awesome!", 'node': void 0, 'duration': 3000, 'selector': void 0, 'callback': function () { }, 'destination': void 0, 'newWindow': false, 'close': false, 'gravity': "toastify-top", 'positionLeft': false, 'position': '', 'backgroundColor': '', 'avatar': '', 'className': '', 'stopOnFocus': true, 'onClick': function () { }, 'offset': kz, 'escapeMarkup': true, 'ariaLive': "polite", 'style': kA }; return kw.defaults = kB, kw.lib = kw.prototype = { 'toastify': '1.12.0', 'constructor': kw, 'init': function (kC) { return kC || (kC = {}), this.options = {}, this.toastElement = null, this.options.text = kC.text || kw.defaults.text, this.options.node = kC.node || kw.defaults.node, this.options.duration = 0 === kC.duration ? 0 : kC.duration || kw.defaults.duration, this.options.selector = kC.selector || kw.defaults.selector, this.options.callback = kC.callback || kw.defaults.callback, this.options.destination = kC.destination || kw.defaults.destination, this.options.newWindow = kC.newWindow || kw.defaults.newWindow, this.options.close = kC.close || kw.defaults.close, this.options.gravity = "bottom" === kC.gravity ? "toastify-bottom" : kw.defaults.gravity, this.options.positionLeft = kC.positionLeft || kw.defaults.positionLeft, this.options.position = kC.position || kw.defaults.position, this.options.backgroundColor = kC.backgroundColor || kw.defaults.backgroundColor, this.options.avatar = kC.avatar || kw.defaults.avatar, this.options.className = kC.className || kw.defaults.className, this.options.stopOnFocus = void 0 === kC.stopOnFocus ? kw.defaults.stopOnFocus : kC.stopOnFocus, this.options.onClick = kC.onClick || kw.defaults.onClick, this.options.offset = kC.offset || kw.defaults.offset, this.options.escapeMarkup = void 0 !== kC.escapeMarkup ? kC.escapeMarkup : kw.defaults.escapeMarkup, this.options.ariaLive = kC.ariaLive || kw.defaults.ariaLive, this.options.style = kC.style || kw.defaults.style, kC.backgroundColor && (this.options.style.background = kC.backgroundColor), this; }, 'buildToast': function () { if (!this.options)
        throw "Toastify is not initialized"; var kC = document.createElement("div"); for (var kD in (kC.className = 'toastify\x20on\x20' + this.options.className, this.options.position ? kC.className += " toastify-" + this.options.position : true === this.options.positionLeft ? (kC.className += " toastify-left", console.warn("Property `positionLeft` will be depreciated in further versions. Please use `position` instead.")) : kC.className += '\x20toastify-right', kC.className += '\x20' + this.options.gravity, this.options.backgroundColor && console.warn("DEPRECATION NOTICE: \"backgroundColor\" is being deprecated. Please use the \"style.background\" property."), this.options.style))
        kC.style[kD] = this.options.style[kD]; if (this.options.ariaLive && kC.setAttribute("aria-live", this.options.ariaLive), this.options.node && this.options.node.nodeType === Node.ELEMENT_NODE)
        kC.appendChild(this.options.node);
    else {
        if (this.options.escapeMarkup ? kC.innerText = this.options.text : kC.innerHTML = this.options.text, '' !== this.options.avatar) {
            var kE = document.createElement("img");
            kE.src = this.options.avatar, kE.className = 'toastify-avatar', "left" == this.options.position || true === this.options.positionLeft ? kC.appendChild(kE) : kC.insertAdjacentElement("afterbegin", kE);
        }
    } if (true === this.options.close) {
        var kF = document.createElement("button");
        kF.type = "button", kF.setAttribute("aria-label", "Close"), kF.className = "toast-close", kF.innerHTML = "&#10006;", kF.addEventListener("click", function (kM) { kM.stopPropagation(), this.removeElement(this.toastElement), window.clearTimeout(this.toastElement.timeOutValue); }.bind(this));
        var kG = window.innerWidth > 0 ? window.innerWidth : screen.width;
        ('left' == this.options.position || true === this.options.positionLeft) && kG > 360 ? kC.insertAdjacentElement("afterbegin", kF) : kC.appendChild(kF);
    } if (this.options.stopOnFocus && this.options.duration > 0) {
        var kH = this;
        kC.addEventListener("mouseover", function (kM) { window.clearTimeout(kC.timeOutValue); }), kC.addEventListener("mouseleave", function () { kC.timeOutValue = window.setTimeout(function () { kH.removeElement(kC); }, kH.options.duration); });
    } if (void 0 !== this.options.destination && kC.addEventListener("click", function (kM) { kM.stopPropagation(), true === this.options.newWindow ? window.open(this.options.destination, "_blank") : window.location = this.options.destination; }.bind(this)), 'function' == typeof this.options.onClick && void 0 === this.options.destination && kC.addEventListener("click", function (kM) { kM.stopPropagation(), this.options.onClick(); }.bind(this)), "object" == typeof this.options.offset) {
        var kI = kx('x', this.options), kJ = kx('y', this.options), kK = 'left' == this.options.position ? kI : '-' + kI, kL = 'toastify-top' == this.options.gravity ? kJ : '-' + kJ;
        kC.style.transform = "translate(" + kK + ',' + kL + ')';
    } return kC; }, 'showToast': function () { var kC; if (this.toastElement = this.buildToast(), !(kC = "string" == typeof this.options.selector ? document.getElementById(this.options.selector) : this.options.selector instanceof HTMLElement || 'undefined' != typeof ShadowRoot && this.options.selector instanceof ShadowRoot ? this.options.selector : document.body))
        throw 'Root\x20element\x20is\x20not\x20defined'; var kD = kw.defaults.oldestFirst ? kC.firstChild : kC.lastChild; return kC.insertBefore(this.toastElement, kD), kw.reposition(), this.options.duration > 0 && (this.toastElement.timeOutValue = window.setTimeout(function () { this.removeElement(this.toastElement); }.bind(this), this.options.duration)), this; }, 'hideToast': function () { this.toastElement.timeOutValue && clearTimeout(this.toastElement.timeOutValue), this.removeElement(this.toastElement); }, 'removeElement': function (kC) { kC.className = kC.className.replace('\x20on', ''), window.setTimeout(function () { this.options.node && this.options.node.parentNode && this.options.node.parentNode.removeChild(this.options.node), kC.parentNode && kC.parentNode.removeChild(kC), this.options.callback.call(kC), kw.reposition(); }.bind(this), 400); } }, kw.reposition = function () { const kC = { 'top': 15, 'bottom': 15 }; for (var kD, kE = document.getElementsByClassName("toastify"), kF = 0; kF < kE.length; kF++) {
    kD = true === ky(kE[kF], "toastify-top") ? 'toastify-top' : 'toastify-bottom';
    var kG = kE[kF].offsetHeight;
    kD = kD.substr(9, kD.length - 1), (window.innerWidth > 0 ? window.innerWidth : screen.width) <= 360 ? (kE[kF].style[kD] = U[kD] + 'px', U[kD] += kG + 15) : true === ky(kE[kF], 'toastify-left') ? (kE[kF].style[kD] = S[kD] + 'px', S[kD] += kG + 15) : (kE[kF].style[kD] = kC[kD] + 'px', kC[kD] += kG + 15);
} return this; }, kw.lib.init.prototype = kw.lib, kw; }), Toastify.defaults = { ...Toastify.defaults, 'duration': 3000, 'close': false, 'oldestFirst': true, 'gravity': "top", 'position': "right", 'stopOnFocus': false, 'escapeMarkup': false }, Toastify.defaults = { ...Toastify.defaults, 'duration': 3000, 'close': false, 'oldestFirst': true, 'gravity': "toastify-top", 'position': "right", 'stopOnFocus': false, 'style': { 'background': "linear-gradient(to right, #121c43, #131d4a)", 'border-radius': "var(--radius)", 'border-width': '1px', 'border-color': 'hsl(var(--border))' }, 'escapeMarkup': false }; async function ku(kv, kw, kx) { if (kw.power)
    return; let ky = { 'http': null, 'ws': null }; kw.power = ky; const kz = { 'us': 'en', 'gb': 'en', 'en': 'en' }, kA = () => { try {
    const tO = document.querySelector("footer button[role=\"combobox\"] img[src*=\"/assets/flags/\"]") || document.querySelector('button[role=\x22combobox\x22]\x20img[src*=\x22/assets/flags/\x22]');
    if (!tO)
        return '';
    const tP = (tO.getAttribute('alt') || '').toLowerCase(), tQ = ((tO.getAttribute("src") || '').match(/\/flags\/([a-z]{2})\.png/) || [])[1] || '';
    return kz[tP] || kz[tQ] || tP || tQ || '';
}
catch (tR) {
    return '';
} }, kB = tO => tO, kC = (tO, tP) => new Promise(tQ => { const tR = Date.now(), tS = () => { let tT; try {
    tT = tO();
}
catch (tU) {
    tT = null;
} if (tT)
    return tQ(tT); if (Date.now() - tR > tP)
    return tQ(null); setTimeout(tS, 25); }; tS(); }); let kD = false; const kE = async () => { if (kD)
    return; const tO = document.querySelector("footer button[role=\"combobox\"]") || document.querySelector("button[role=\"combobox\"]"); if (!tO)
    return; const tP = kA(); if (!tP)
    return; kD = true; if (tP === 'en')
    return; try {
    const tR = tS => new PointerEvent(tS, { 'bubbles': true, 'cancelable': true, 'pointerId': 1, 'isPrimary': true, 'button': 0 });
    tO.dispatchEvent(tR("pointerdown")), tO.dispatchEvent(tR("pointerup")), tO.click();
}
catch (tS) {
    try {
        tO.click();
    }
    catch (tT) { }
} const tQ = await kC(() => Array.from(document.querySelectorAll('[role=\x22option\x22]')).find(tU => /\/flags\/(us|gb|en)\.png/i.test(tU.innerHTML) || /^english$/i.test((tU.textContent || '').trim())), 2000); if (!tQ) {
    try {
        document.body.dispatchEvent(new KeyboardEvent("keydown", { 'key': 'Escape', 'bubbles': true }));
    }
    catch (tU) { }
    return;
} try {
    tQ.click();
}
catch (tV) { } }; setInterval(() => { kE().catch(() => { }); }, 700); const kF = hP, kG = (tO, tP = 3000) => { kF({ 'text': kB(tO), 'duration': tP }); }, kH = tO => { kF({ 'text': kB(tO) + '\x20—\x20' + kB("click to reload"), 'duration': 9000, 'onClick': () => { try {
        window.location.reload();
    }
    catch (tP) { } } }); }; let kI = false; const kJ = tO => { if (document.querySelector(".pow-reg-scene")) {
    kH(tO);
    return;
} if (kI)
    return; kI = true; try {
    document.querySelectorAll("[data-pw-sub]").forEach(tP => { try {
        if (tP.__powFlush)
            tP.__powFlush();
    }
    catch (tQ) { } });
}
catch (tP) { } lZ(() => { try {
    window.location.reload();
}
catch (tQ) { } }); }; let kK = null, kL = '', kM = new Map(), kN = null; const kO = (tO, tP, tQ, tR) => { try {
    const tS = String(tO || '');
    if (tS !== kL) {
        kL = tS, kM = new Map();
        if (kK)
            try {
                kK.close();
            }
            catch (tV) { }
        kK = null;
    }
    kM.set(String(tP), { 'name': String(tQ || ''), 'country': String(tR || '') });
    const tT = Array.from(kM.values()).map(tW => '<span\x20style=\x22font-weight:700;color:hsl(var(--accent));\x22>' + kP(tW.name) + '</span>\x20<span\x20style=\x22color:hsl(var(--muted-foreground));\x22>' + kP(kB('voted\x20for')) + "</span> <span style=\"font-weight:700;color:hsl(var(--foreground));\">" + kP(tW.country) + '</span>').join("<br>"), tU = kK && kK.el && kK.el.isConnected ? kK.el.querySelector('div.grid') : null;
    if (tU)
        tU.innerHTML = tT;
    else
        kK = kF({ 'html': tT, 'duration': 0 });
    if (kN)
        clearTimeout(kN);
    kN = setTimeout(() => { kN = null; if (kK)
        try {
            kK.close();
        }
        catch (tW) { } kK = null; }, 6000);
}
catch (tW) { } }, kP = tO => { return tO == null ? '' : String(tO).replace(/[&<>"']/g, tP => '&#' + tP.charCodeAt(0) + ';'); }, kQ = (tO, tP, tQ) => { const tR = document.createElement(tO); return tP && (tR.className = tP), tQ && (tR.innerHTML = tQ), tR; }, kR = tO => { if (!tO)
    return ''; const tP = new Date(tO); if (isNaN(tP.getTime()))
    return ''; try {
    return tP.toLocaleDateString("en-US", { 'year': "numeric", 'month': "long", 'day': 'numeric' });
}
catch (tQ) {
    return String(tO).slice(0, 10);
} }, kS = tO => { const tP = kR(tO); if (!tP)
    return null; return kQ('div', "flex items-center gap-1.5 text-xs text-muted-foreground min-w-0", '<i\x20class=\x22fas\x20fa-calendar-day\x22\x20style=\x22font-size:.62rem;pointer-events:none;flex-shrink:0;\x22></i><span\x20class=\x22truncate\x22\x20style=\x22pointer-events:none;\x22>' + kB("Member since") + '\x20' + kP(tP) + '</span>'); }, kT = tO => { const tP = String(tO || '').toLowerCase().replace(/[^a-z0-9а-яё]+/g, ''), tQ = { 'ru': 'russia', 'rus': 'russia', 'russia': 'russia', 'russian': "russia", 'moscow': 'russia', 'pl': 'poland', 'pol': 'poland', 'poland': 'poland', 'polish': "poland", 'warsaw': 'poland', 'de': 'germany', 'deu': "germany", 'germany': 'germany', 'german': "germany", 'deutschland': "germany", 'frankfurt': "germany" }; for (const [tR, tS] of Object.entries(tQ)) {
    if (tP === tR || tP.includes(tR))
        return tS;
} return tP || 'unknown'; }, kU = tO => { const tP = kT(tO), tQ = { 'russia': "Russia", 'poland': "Poland", 'germany': "Germany" }; return tQ[tP] || String(tO || '').replace(/[_-]+/g, '\x20').trim().replace(/\b\w/g, tR => tR.toUpperCase()); }, kV = (tO, tP = null) => { if (!tO || typeof tO !== "object")
    return ''; const tQ = tO.country || tO.serverCountry || tO.serverLocation || tO.location || tO.serverName || tO.server?.["country"] || tO.server?.['location'] || tO.server?.["name"] || tO.dedicatedServer?.["country"] || tO.dedicatedServer?.["location"] || tO.dedicatedServer?.["name"] || tO.match?.['country'] || tO.match?.['serverCountry'] || tO.match?.['serverLocation'] || tO.match?.["location"] || tO.match?.['server']?.['country'] || tO.match?.['server']?.["location"] || tO.match?.['server']?.["name"]; if (tQ)
    return tQ; const tR = Array.isArray(tO.serverVotes) ? tO.serverVotes.find(tT => tT?.['country'] || tT?.['serverCountry'] || tT?.['server']?.["country"]) : null; if (tR)
    return tR.country || tR.serverCountry || tR.server?.['country'] || ''; const tS = [tO.dedicatedServerId, tO.serverId, tO.server?.["dedicatedServerId"], tO.server?.['serverId'], tO.server?.['id'], tO.dedicatedServer?.['dedicatedServerId'], tO.dedicatedServer?.["serverId"], tO.dedicatedServer?.['id'], tO.match?.['dedicatedServerId'], tO.match?.["serverId"], tO.match?.["server"]?.["dedicatedServerId"], tO.match?.['server']?.['serverId'], tO.match?.['server']?.['id']].filter(tT => tT !== void 0 && tT !== null); if (tP)
    for (const tT of tS) {
        const tU = tP[String(tT)];
        if (tU)
            return tU;
    } return ''; }, kW = tO => { const tP = ['matches', "matchHistory", 'recentMatches', 'history', 'items', "records", 'results', 'data'], tQ = [], tR = [], tS = tU => { if (!tU || typeof tU !== 'object')
    return; const tV = tU.matchId || tU.id || tU.match?.["matchId"] || tU.match?.['id']; tV && !tQ.includes(String(tV)) && (tQ.push(String(tV)), tR.push({ 'id': String(tV), 'date': tU.date || tU.createdAt || tU.startedAt || tU.match?.["date"] || tU.match?.["createdAt"] || 0, 'raw': tU })); }, tT = (tU, tV = 0) => { if (!tU || tV > 4)
    return; if (Array.isArray(tU)) {
    tU.forEach(tW => tT(tW, tV + 1));
    return;
} if (typeof tU !== "object")
    return; tS(tU); for (const tW of tP) {
    if (tU[tW])
        tT(tU[tW], tV + 1);
} if (tU.eloProgression?.['data'])
    tT(tU.eloProgression.data, tV + 1); }; return tT(tO), tR.sort((tU, tV) => new Date(tV.date || 0) - new Date(tU.date || 0)).slice(0, 10); }, kX = tO => { const tP = {}; for (const tR of tO || []) {
    const tS = kV(tR.raw || tR);
    if (!tS)
        continue;
    const tT = kU(tS);
    tP[tT] = (tP[tT] || 0) + 1;
} const tQ = Object.values(tP).reduce((tU, tV) => tU + tV, 0); return Object.entries(tP).map(([tU, tV]) => ({ 'name': tU, 'count': tV, 'total': tQ })).sort((tU, tV) => tV.count - tU.count); }, kY = 90000, kZ = new Map(), l0 = (tO, tP) => { const tQ = kW({ 'data': tP || [] }).map(tR => tR.id).join(','); return String(tO || "unknown") + '|' + tQ; }, l1 = (tO, tP) => { const tQ = kZ.get(l0(tO, tP)); return tQ && Date.now() - tQ.ts < kY ? tQ.data : []; }, l2 = (tO, tP, tQ) => { if (Array.isArray(tQ) && tQ.length)
    kZ.set(l0(tO, tP), { 'ts': Date.now(), 'data': tQ }); }, l3 = (tO, tP = 3) => { const tQ = {}, tR = (tU, tV = 1) => { if (!tU)
    return; const tW = kU(tU); tQ[tW] = (tQ[tW] || 0) + (Number(tV) || 1); }, tS = (tU, tV = 0) => { if (!tU || tV > 4)
    return; if (Array.isArray(tU)) {
    tU.forEach(tX => tS(tX, tV + 1));
    return;
} if (typeof tU !== "object")
    return; const tW = kV(tU); if (tW)
    tR(tW, tU.count || tU.matches || 1); if (tU.topServers)
    tS(tU.topServers, tV + 1); if (tU.serverVotes)
    tS(tU.serverVotes, tV + 1); if (tU.servers)
    tS(tU.servers, tV + 1); }; tS(tO); const tT = Object.values(tQ).reduce((tU, tV) => tU + tV, 0); return Object.entries(tQ).map(([tU, tV]) => ({ 'name': tU, 'count': tV, 'total': tT })).sort((tU, tV) => tV.count - tU.count).slice(0, tP); }, l4 = (tO, tP) => { let tQ = 0, tR = 0, tS = false, tT = 0, tU = 0, tV = false, tW = 0; (tO || []).forEach(tX => { if (!tX || typeof tX !== "object")
    return; let tY = false; const tZ = tX.kills ?? tX.enemyKills ?? tX.totalKills ?? tX.killCount ?? null, u0 = tX.deaths ?? tX.totalDeaths ?? tX.deathCount ?? null; tZ != null && u0 != null && (tQ += Number(tZ) || 0, tR += Number(u0) || 0, tS = true, tY = true); const u1 = typeof tX.kdRatio === "number" ? tX.kdRatio : typeof tX.kd === "number" ? tX.kd : typeof tX.kdr === 'number' ? tX.kdr : typeof tX.killDeathRatio === "number" ? tX.killDeathRatio : null; if (u1 != null && isFinite(u1)) {
    const u2 = Number(tX.matches ?? tX.matchCount ?? tX.matchesPlayed ?? tX.games ?? tX.gamesPlayed ?? 1) || 1;
    tT += u1 * u2, tU += u2, tV = true, tY = true;
} if (tY)
    tW++; }); if (!tW)
    return null; if (tP != null && tW < tP)
    return null; if (tS && (tQ || tR)) {
    const tX = tR > 0 ? tQ / tR : tQ;
    return isFinite(tX) ? tX : null;
} if (tV && tU > 0) {
    const tY = tT / tU;
    return isFinite(tY) ? tY : null;
} return null; }, l5 = tO => { if (!tO)
    return tO; return tO.setAttribute("autocomplete", 'off'), tO.setAttribute("data-bwignore", ''), tO.setAttribute("data-1p-ignore", ''), tO.setAttribute("data-lpignore", 'true'), tO.setAttribute('data-form-type', 'other'), tO; }, l6 = tO => { const tP = Math.max(Number(tO?.["total"]) || Number(tO?.['count']) || 0, 1), tQ = Number(tO?.['count']) || 0; return tQ + '/' + tP + '\x20(' + Math.round(tQ / tP * 100) + '%)'; }, l7 = (tO, tP) => { const tQ = 'Server:\x20...'; if (!tO)
    return "<span class=\"pow-gm-server-pill\">" + tQ + '</span>'; const tR = kT(tO); return '<span\x20class=\x22pow-gm-server-pill\x22\x20style=\x22display:inline-flex;align-items:center;gap:5px;color:rgba(130,210,170,0.94);font-weight:700;font-size:11px;line-height:1.25;\x22><img\x20src=\x22/assets/flags/' + kP(tR) + '.png\x22\x20style=\x22width:16px;height:11px;object-fit:cover;border-radius:2px;box-shadow:0\x200\x200\x201px\x20rgba(255,255,255,0.16);\x22\x20onerror=\x22this.style.display=&quot;none&quot;\x22><span>' + kP(kU(tO)) + "</span></span>" + (tP ? '<div\x20style=\x22color:rgba(200,200,215,0.45);font-size:10px;line-height:1.2;\x22>' + kP(String(tP)) + '</div>' : ''); }, l8 = new Map(), l9 = new Map(), la = 50, lb = (tO, tP = 60000) => { const tQ = document.location.protocol + '//' + document.location.host + '/api' + tO, tR = l8.get(tQ); if (tR && Date.now() - tR.t < tP)
    return Promise.resolve({ 'json': () => Promise.resolve(tR.data) }); let tS = l9.get(tQ); return !tS && (tS = ll.get(tO).then(tT => tT.json()).then(tT => { if (l8.size >= la) {
    const tU = [...l8.entries()].sort((tV, tW) => tV[1].t - tW[1].t)[0];
    if (tU)
        l8.delete(tU[0]);
} return l8.set(tQ, { 't': Date.now(), 'data': tT }), tT; }).finally(() => { l9.delete(tQ); }), l9.set(tQ, tS)), tS.then(tT => ({ 'json': () => Promise.resolve(tT) })); }, lc = (tO, tP, tQ = 15000) => { const tR = new AbortController(), tS = setTimeout(() => tR.abort('timeout'), tQ); return fetch(tO, { ...tP, 'signal': tR.signal }).finally(() => clearTimeout(tS)); }, ld = (tO, tP) => { const tQ = { ...tP }; if (lk(tO))
    delete tQ.Authorization; for (const tR of Object.keys(tQ)) {
    if (tQ[tR] === '' || tQ[tR] == null)
        delete tQ[tR];
} return tQ; }; let le = false, lf = []; const lg = () => { le = true; try {
    const tP = ms("stealthStalking") ? '1' : '0';
    if (GM_getValue(kd, null) !== tP)
        GM_setValue(kd, tP);
}
catch (tQ) { } const tO = lf; lf = [], tO.forEach(tR => { try {
    tR();
}
catch (tS) { } }); }, lh = (tO = 2000) => new Promise(tP => { if (le)
    return tP(); const tQ = setTimeout(tR, tO); function tR() { clearTimeout(tQ), tP(); } lf.push(tR); }), li = () => { try {
    const tO = localStorage.getItem("um_token");
    if (!tO)
        return '';
    const tP = JSON.parse(atob(tO.split('.')[1].replace(/-/g, '+').replace(/_/g, '/')));
    return String(tP["unmatched.UserId"] || '');
}
catch (tQ) {
    return '';
} }, lj = tO => { try {
    const tP = kc(tO);
    if (!tP)
        return 'no';
    const tQ = li();
    if (!tQ || tP === tQ)
        return 'no';
    if (!le)
        return 'wait';
    return ms('stealthStalking') ? 'yes' : 'no';
}
catch (tR) {
    return 'no';
} }, lk = tO => lj(tO) === "yes", ll = { 'get': function (tO, tP = {}) { if (!tO.startsWith('http') && !tO.startsWith("https")) {
        tO = document.location.protocol + '//' + document.location.host + '/api' + tO;
        if (!tP.hasOwnProperty('Authorization')) {
            const tR = localStorage.getItem("um_token");
            if (tR)
                tP.Authorization = "Bearer " + tR;
        }
    } const tQ = { 'Accept': 'application/json', 'Priority': 'u=0,\x20i', ...tP }; return lc(tO, { 'headers': ld(tO, tQ), 'method': 'GET', 'cache': "no-cache" }); }, 'post': function (tO, tP = {}, tQ = {}) { if (!tO.startsWith("http") && !tO.startsWith("https")) {
        tO = document.location.protocol + '//' + document.location.host + "/api" + tO;
        if (!tQ.hasOwnProperty("Authorization")) {
            const tS = localStorage.getItem('um_token');
            if (tS)
                tQ.Authorization = 'Bearer\x20' + tS;
        }
    } const tR = { 'Accept': 'application/json', 'Priority': "u=0, i", 'Content-Type': "application/json", ...tQ }; return lc(tO, { 'headers': ld(tO, tR), 'body': JSON.stringify(tP), 'method': 'POST', 'cache': 'no-cache' }); } }, lm = (tO, tP, tQ = null, tR = 8000) => { const tS = tP.startsWith('http') || tP.startsWith("https") ? tP : document.location.protocol + '//' + document.location.host + "/api" + tP, tT = localStorage.getItem("um_token"), tU = { 'Accept': 'application/json', 'Priority': 'u=0,\x20i' }; if (tT)
    tU.Authorization = 'Bearer\x20' + tT; if (tQ !== null)
    tU['Content-Type'] = "application/json"; if (typeof GM_xmlhttpRequest !== "function") {
    const tV = { 'headers': tU, 'method': tO, 'cache': "no-cache" };
    if (tQ !== null)
        tV.body = JSON.stringify(tQ);
    return lc(tS, tV, tR);
} return new Promise((tW, tX) => { try {
    GM_xmlhttpRequest({ 'method': tO, 'url': tS, 'headers': tU, 'data': tQ !== null ? JSON.stringify(tQ) : void 0, 'timeout': tR, 'onload': tW, 'onerror': tX, 'ontimeout': () => tX(new Error('timeout')) });
}
catch (tY) {
    tX(tY);
} }); }, ln = async (tO, tP = null) => { if (!tO)
    return false; const tQ = JSON.stringify({ 'arguments': [String(tO)], 'invocationId': '-1', 'target': "AcceptMatch", 'type': 1 }) + nR; try {
    const tR = tP || nS;
    if (tR && tR.readyState === WebSocket.OPEN)
        tR.send(tQ);
}
catch (tS) { } try {
    const tT = await lm("GET", '/matchmaking/' + encodeURIComponent(tO) + "/accept", null, 7000);
    if (!("status" in tT) || tT.status >= 200 && tT.status < 300)
        return true;
    throw new Error("HTTP " + tT.status);
}
catch (tU) {
    try {
        const tV = await ll.get("/matchmaking/" + encodeURIComponent(tO) + "/accept");
        return !("status" in tV) || tV.ok || tV.status >= 200 && tV.status < 300;
    }
    catch (tW) {
        return false;
    }
} }, lo = (tO, tP = null) => { if (!tO)
    return; const tQ = [0, 175, 650, 1400]; let tR = false, tS = tQ.length; tQ.forEach(tT => { const tU = async () => { if (!tR) {
    let tV = false;
    try {
        tV = await ln(tO, tP);
    }
    catch (tW) {
        tV = false;
    }
    if (tV)
        tR = true;
} if (--tS === 0 && !tR)
    kG('Failed\x20to\x20accept.'); }; tT === 0 ? tU() : setTimeout(tU, tT); }); }; o3(), o4(), await new Promise(tO => { if (document.readyState !== 'loading')
    return tO(); document.addEventListener('DOMContentLoaded', tO, { 'once': true }); }); const lp = tO => new Promise((tP, tQ) => setTimeout(() => tQ(new Error("timeout")), tO)), lq = tO => Promise.race([ll.get(tO), lp(3000)]), lr = { '/gamemodes/v2': "ue.site.gamemodes", '/roles': 'ue.site.roles', '/customization/avatar-border': 'ue.site.borders' }, ls = tO => { try {
    const tP = GM_getValue(lr[tO], null), tQ = typeof tP === "string" ? JSON.parse(tP) : null;
    return Array.isArray(tQ) && tQ.length ? { 'raw': tP, 'v': tQ } : null;
}
catch (tR) {
    return null;
} }, lt = (tO, tP) => lq(tO).then(tQ => tQ.json()).then(tQ => { if (Array.isArray(tQ) && tQ.length) {
    const tR = JSON.stringify(tQ);
    if (!tP || tP.raw !== tR)
        try {
            GM_setValue(lr[tO], tR);
        }
        catch (tS) { }
} return tQ; }), lu = ["/gamemodes/v2", "/roles", '/customization/avatar-border'], lv = lu.map(ls); let lw, lx, ly; if (lv.every(Boolean))
    [lw, lx, ly] = lv.map(tO => tO.v), lu.forEach((tO, tP) => { lt(tO, lv[tP]).catch(() => { }); });
else
    try {
        [lw, lx, ly] = await Promise.all(lu.map((tO, tP) => lt(tO, lv[tP]).catch(() => lv[tP] ? lv[tP].v : [])));
    }
    catch {
        lw = [], lx = [], ly = [];
    } const lz = { 'CSGO': 0, 'CS2': 1 }, lA = Object.freeze(lz), lB = Object.freeze(lx.reduce((tO, tP) => { return tO[tP.name.toUpperCase().replace(/\s+/g, '_')] = tP.id, tO; }, {})), lC = Object.fromEntries(ly.sort((tO, tP) => tO.avatarBorderId - tP.avatarBorderId).map(tO => [tO.borderImage.toUpperCase(), tO.avatarBorderId])), lD = { 'None': 'none', 'Superadmin': "superadmin", 'Admin': 'admin', 'Moderator': "moderator", 'NewsPost': 'news:post', 'NewsDelete': 'news:delete', 'NewsCommentsDelete': 'news:comments:delete', 'ManagePolls': 'polls:manage', 'AwardAdmin': "award:admin", 'CampaignAdmin': 'campaign:admin', 'GamemodeAdmin': "gamemode:admin", 'RankAdmin': 'rank:admin', 'ServerModerator': "server:mod", 'ServerAdmin': "server:admin", 'UserAdmin': "user:admin", 'UserModerator': "user:mod", 'UserModeratorLight': 'user:mod:light', 'UserEdit': "user:edit", 'UserBan': 'user:ban', 'UserDeleteOwnBan': "user:ban:delete:own", 'UserDeleteAnyBan': 'user:ban:delete:any', 'UserSearch': "user:search", 'UserModSearch': "user:search:mod", 'ShoutboxAdmin': "shoutbox:admin", 'SwitchRegion': 'switch:region', 'ManageReports': "reports:manage", 'PermAdmin': "perm:admin", 'HostTournament': "tournament:host", 'EditOwnTournament': 'tournament:edit:own', 'DeleteOwnTournament': "tournament:delete:own", 'EditOwnTournamentPrizes': 'tournament:prizes:own', 'EditTournament': "tournament:edit:any", 'DeleteTournament': 'tournament:delete:any', 'EditTournamentPrizes': 'tournament:prizes:any', 'Reseller': "reseller", 'PublicReseller': "public:reseller", 'TeamAdmin': 'team:admin', 'NotificationAdmin': "notification:admin", 'ResetStatsAny': 'matchmaking:reset', 'RecalculateStats': 'matchmaking:recalculate', 'UnbanFromQueue': "matchmaking:unban", 'AccessGotv': 'match:gotv', 'CancelMatch': 'match:cancel', 'DeleteMatch': 'match:delete', 'ManageProducts': "products:manage", 'ManageSubscriptions': 'subscriptions:manage', 'GiveSubscription': "subscriptions:give", 'SubscriptionKeys': "subscriptions:keys", 'PremiumGeneral': "premium:general", 'EarlyAccess': 'premium:early_access', 'BypassGameLimit': "premium:game_limit", 'BypassGameLimitZero': "premium:game_limit:zero", 'EarnRewards': "premium:rewards", 'ResetStats': "premium:reset", 'ResetStatsFast': "premium:reset:fast", 'ResetStatsFastest': "premium:reset:fastest", 'MultiQueue': 'premium:multi_queue', 'CustomizeProfile': 'premium:customize', 'PromoteLiveStream': "premium:promote", 'ChangeUsernameWeekly': "premium:username:weekly", 'ChangeUsernameDaily': 'premium:username:daily', 'ChangeUsernameUnlimited': 'premium:username:unlimited', 'CustomUsernameColor': "premium:username:color", 'DoubleServerVotePower': "premium:server:double", 'HideUsernameHistory': 'premium:username:hide_history', 'ClearUsernameHistory': "premium:username:clear_history", 'SeeOverallStats': 'premium:stats:overall', 'HideOverallStats': "premium:stats:hide_overall", 'MonthlyGift': 'premium:gift:monthly', 'Gameserver': "gameserver" }, lE = Object.freeze(lD), lF = Object.freeze(Object.values(lD).filter(tO => typeof tO === 'string' && tO.startsWith('premium:'))), lG = tO => { const tP = new Set(); return Array.isArray(tO) && tO.forEach(tQ => { if (typeof tQ === "string" && tQ !== 'isHovering')
    tP.add(tQ); }), lF.forEach(tQ => tP.add(tQ)), Array.from(tP); }, lH = tO => { if (!tO)
    return void 0; try {
    const tP = tO.split('.');
    if (tP.length !== 3)
        return void 0;
    const tQ = JSON.parse(atob(tP[1].replace(/-/g, '+').replace(/_/g, '/')));
    return { 'exp': tQ.exp, 'iat': tQ.iat, 'uid': tQ["unmatched.UserId"], 'roles': Array.isArray(tQ["unmatched.Roles"]) ? tQ['unmatched.Roles'].map(Number) : [Number(tQ['unmatched.Roles'])] };
}
catch (tR) {
    return void 0;
} }, lI = () => lH(localStorage.getItem("um_token"))?.["uid"]; try {
    if (km.steam.takeRefresh()) {
        setTimeout(() => { try {
            window.location.reload();
        }
        catch (tO) { } }, 1200);
        return;
    }
}
catch (tO) { } setTimeout(() => { km.steamLink.resume({ 'whoami': tP => lJ.getUserById(tP) }).catch(tP => { try {
    km.log.debug('steam\x20resume\x20skipped', tP);
}
catch (tQ) { } }); }, 800); const lJ = Object.freeze({ 'getUserById': function (tP) { return ll.get("/user/" + tP, { 'Authorization': '' }).then(tQ => tQ.json()); }, 'getPreMatchById': function (tP) { return ll.get("/pre-match/" + tP).then(tQ => tQ.json()); }, 'getMatchById': function (tP) { return ll.get('/match/' + tP).then(tQ => tQ.json()); }, 'getGamemodeByPlayers': function (tP, tQ) { return lw.find(tR => tR.game === tP && tR.maxPlayers === tQ / 2); }, 'getGamemodeById': function (tP) { return lw.find(tQ => tQ.id === tP); }, 'getUserStatsByGamemode': function (tP, tQ) { return ll.get("/stats/gamemode/" + tP + "/user/" + tQ).then(tR => tR.json()); }, 'getGamemodeStatsOverall': async function (tP, tQ) { const tR = '/stats/gamemode/' + tP + "/user/" + tQ, tS = await ll.get(tR + '/2').then(tU => tU.json()).catch(() => null); let tT = tS; return (!tT || !tT.topMaps) && (tT = await ll.get(tR + '/0').then(tU => tU.json()).catch(() => null)), { 'ov': tS, 'maps': tT }; }, 'getUserEloByGamemode': function (tP, tQ) { return ll.get("/stats/user/elo/" + tQ + '/' + tP).then(tR => tR.json()); }, 'getUserStatsById': function (tP) { return lb("/stats/user/" + tP).then(tQ => tQ.json()); } }), lK = tP => tP.replace(/([A-Z])/g, " $1").replace(/^./, tQ => tQ.toUpperCase()), lL = tP => tP.replace(/(?:^\w|[A-Z]|\s+)/g, (tQ, tR) => tR ? tQ.toUpperCase() : tQ.toLowerCase()).replace(/\s+/g, ''), lM = (tP, tQ = false) => { try {
    var tR = /^#?([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i.exec(tP);
    if (!tR)
        return tQ ? "0 0% 0%" : "hsl(0 0% 0%)";
    var tS = parseInt(tR[1], 16), tT = parseInt(tR[2], 16), tU = parseInt(tR[3], 16), tV = '';
    tS /= 255;
    var tW, tX, tY = Math.max(tS, tT /= 255, tU /= 255), tZ = Math.min(tS, tT, tU), u0 = (tY + tZ) / 2;
    if (tY == tZ)
        tW = tX = 0;
    else {
        var u1 = tY - tZ;
        switch (tX = u0 > 0.5 ? u1 / (2 - tY - tZ) : u1 / (tY + tZ), tY) {
            case tS:
                tW = (tT - tU) / u1 + (tT < tU ? 6 : 0);
                break;
            case tT:
                tW = (tU - tS) / u1 + 2;
                break;
            case tU: tW = (tS - tT) / u1 + 4;
        }
        tW /= 6;
    }
    return tW = Math.round(360 * tW), tV = tW + '\x20' + (tX = Math.round(100 * tX)) + '%\x20' + (u0 = Math.round(100 * u0)) + '%', tV = tQ ? tV : 'hsl(' + tV + ')';
}
catch (u2) {
    return tQ ? '0\x200%\x200%' : "hsl(0 0% 0%)";
} }, lN = (tP, tQ) => { const tR = {}; for (const [tS, tT] of Object.entries(tP)) {
    tR[tS] = { ...tT, 'value': tQ[tS]?.['value'] ?? tT.value };
} return tR; }, lO = (tP, tQ) => { const tR = {}; for (const [tS, tT] of Object.entries(tP)) {
    const tU = tQ[tS];
    if (!tU) {
        tR[tS] = JSON.parse(JSON.stringify(tT));
        continue;
    }
    if (!tU.subsettings) {
        tR[tS] = { 'enabled': tU.enabled, 'subsettings': {} };
        continue;
    }
    const tV = lN(tT.subsettings, tU.subsettings), tW = { 'enabled': tU.enabled, 'subsettings': tV };
    tR[tS] = tW;
} return JSON.parse(JSON.stringify(tR)); }, lP = { ...kv }; let lQ = lP, lR = lQ[0]; const lS = lR.get, lT = lR.set; lR.get = function (tP, tQ) { return document.location.host.endsWith('cn') && ((tP === 'settings' || tP === "accounts") && (tP += 'cn')), lS.apply(this, arguments); }; let lU = false; lR.set = function (tP, tQ) { document.location.host.endsWith('cn') && ((tP === 'settings' || tP === "accounts") && (tP += 'cn')); let tR = false; try {
    tR = typeof lR.same === "function" && lR.same(arguments[0], tQ);
}
catch (tT) { } const tS = lT.apply(this, arguments); if (tR)
    return tS; if (lU && (tP === 'settings' || tP === 'settingscn'))
    try {
        km.settings.schedulePush();
    }
    catch (tU) { } if (lU && !m6 && (tP === "accounts" || tP === 'accountscn' || tP === "insert" || tP === 'links' || tP === "gone"))
    try {
        m9();
    }
    catch (tV) { } return tS; }; const lV = async (tP, tQ = 1500) => { let tR; try {
    tR = tP();
}
catch (tU) {
    return false;
} let tS; const tT = await Promise.race([Promise.resolve(tR).then(tV => tV === true).catch(() => false), new Promise(tV => { tS = setTimeout(() => tV(false), tQ); })]); return clearTimeout(tS), tT; }, lW = async (tP, tQ, tR) => { if (km.credentials?.["available"]?.())
    return km.credentials.importGenerated(tP, tQ, tR); const tS = { ...lR.get("insert", {}) }; return tS[tP] = { 'identifier': tQ, 'password': tR }, lV(() => lR.set('insert', tS)); }, lX = async (tP, tQ, tR) => { const tS = { ...lR.get("accounts", {}) }; return tS[tP] = tQ + '=sep=' + tR, lV(() => lR.set("accounts", tS)); }, lY = (tP, tQ, tR, tS, tT = true, tU = '') => new Promise(tV => { const tW = document.createElement("div"); tW.id = "pow-reg-save-recovery", tW.style.cssText = 'margin-top:1rem;padding:1rem;border:1px\x20solid\x20hsl(var(--destructive));border-radius:.5rem;'; const tX = document.createElement('strong'); tX.textContent = tT ? "Account created, but it could not be saved" : tU === "unknown" ? 'Registration\x20result\x20is\x20unknown' : 'Registration\x20returned\x20no\x20account\x20ID', tW.appendChild(tX); const tY = document.createElement('p'); tY.textContent = tT ? "Keep this page open and retry saving. If it keeps failing, reveal and record these credentials before leaving." : tU === 'unknown' ? "The request may or may not have created an account. Reveal and record these credentials before leaving; contact support with the username and e-mail." : 'The\x20site\x20did\x20not\x20return\x20a\x20usable\x20account\x20ID.\x20Reveal\x20and\x20record\x20these\x20credentials\x20before\x20leaving;\x20contact\x20support\x20with\x20the\x20username\x20and\x20e-mail.', tW.appendChild(tY); const tZ = (u2, u3, u4 = false) => { const u5 = document.createElement("label"); u5.style.cssText = 'display:block;margin:.5rem\x200;'; const u6 = document.createElement('span'); u6.textContent = u2, u5.appendChild(u6); const u7 = document.createElement('input'); return u7.type = u4 ? "password" : 'text', u7.readOnly = true, u7.spellcheck = false, u7.autocomplete = 'off', u7.className = 'pow-reg-link-input', u7.value = u3, u5.appendChild(u7), tW.appendChild(u5), u7; }; tZ("Username", tQ), tZ("E-mail", tR); const u0 = tZ("Password", '', true), u1 = document.createElement('button'); u1.type = 'button', u1.textContent = 'Reveal\x20password', u1.addEventListener('click', () => { u0.type === 'password' ? (u0.type = "text", u0.value = tS) : (u0.value = '', u0.type = 'password'), u1.textContent = u0.type === "password" ? "Reveal password" : "Hide password"; }), tW.appendChild(u1); if (tT) {
    const u2 = document.createElement("button");
    u2.type = "button", u2.textContent = 'Retry\x20saving', u2.style.cssText = "display:block;margin-top:.75rem;", u2.addEventListener("click", () => { u0.value = '', tW.remove(), tV(); }, { 'once': true }), tW.appendChild(u2);
} tP.appendChild(tW); }), lZ = async (tP, tQ = 1500) => { try {
    await Promise.race([lR.flush ? lR.flush() : Promise.resolve(), new Promise(tR => setTimeout(tR, tQ))]);
}
catch (tR) { } try {
    tP();
}
catch (tS) { } }, m0 = () => document.location.host.endsWith('cn') ? 'cn' : 'gg', m1 = tP => { try {
    if (km.vault?.['blockedAccounts']?.(m0()).includes(String(tP)))
        return false;
    if (!km.vault || !km.vault.active() || !m2)
        return true;
    return km.vault.mayRefresh(m2, tP, km.session.installId());
}
catch (tQ) {
    return true;
} }; let m2 = null, m3 = null, m4 = false, m5 = false, m6 = false, m7 = false; km.session?.["subscribeAuth"]?.(() => { km.credentials?.["resetStatuses"]?.(), m2 = null, m7 = false, m5 = false; if (m3)
    clearTimeout(m3); m3 = null; }); const m8 = async (tP, tQ, tR) => { if (!tQ())
    return; const tS = new Set(); let tT = tP, tU = false; if (!km.credentials?.["canAutoResolveTransfer"]?.()) {
    m7 = true;
    const tX = lH(localStorage.getItem("um_token"))?.["uid"];
    if (tX != null && (tT.blockedUIDs || []).includes(String(tX))) {
        if (mu(tX))
            try {
                window.location.reload();
            }
            catch (tY) { }
        else
            kG('The\x20transferred\x20account\x20is\x20still\x20active.\x20Close\x20the\x20app\x20before\x20using\x20it\x20again.', 9000);
    }
    kG("Account sync is blocked by a transferred account. Update the app to finish removal safely.", 9000);
    return;
} const tV = () => { if (!tQ())
    return false; const tZ = lH(localStorage.getItem("um_token"))?.['uid']; if (tZ == null || !tS.has(String(tZ)))
    return true; if (!mu(tZ))
    return kG("The transferred account is still active. Close the app before using it again.", 9000), false; return tU = true, true; }, tW = () => { if (tQ() && tU)
    try {
        window.location.reload();
    }
    catch (tZ) { } }; for (let tZ = 0; tZ < 3; tZ++) {
    if (!tQ())
        return;
    const u0 = (tT.blockedUIDs || []).filter(u6 => !tS.has(u6));
    if (!u0.length) {
        if (!tV())
            return;
        kG('Account\x20sync\x20is\x20blocked\x20by\x20a\x20transferred\x20account.\x20Reopen\x20the\x20app\x20to\x20retry.', 9000), tW();
        return;
    }
    u0.forEach(u6 => { tS.add(u6), km.credentials?.["invalidateStatus"]?.(u6); });
    const u1 = new Set(u0), u2 = u6 => Object.fromEntries(Object.entries(u6).filter(([u7]) => !u1.has(u7))), u3 = Date.now(), u4 = async (u6) => { if (!tQ())
        return false; const u7 = lR.get(u6, {}), u8 = u6 === "gone" ? { ...u7 } : u2(u7); if (u6 === 'gone') {
        for (const ua of u0)
            u8[ua] = Math.max(Number(u8[ua]) || 0, u3);
    } m6 = true; let u9; try {
        u9 = lV(() => lR.set(u6, u8));
    }
    finally {
        m6 = false;
    } return u9; };
    let u5 = false;
    for (let u6 = 0; u6 < 2; u6++) {
        u5 = true;
        for (const u7 of km.credentials?.["available"]?.() ? ["links", "accounts", "gone"] : ['insert', 'links', "accounts", 'gone']) {
            const u8 = await u4(u7);
            if (!tQ())
                return;
            if (!u8) {
                u5 = false;
                break;
            }
        }
        if (!u5)
            break;
        if (['accounts', "insert", "links"].every(u9 => u0.every(ua => !Object.prototype.hasOwnProperty.call(lR.get(u9, {}), ua))))
            break;
        u5 = false;
    }
    if (!u5) {
        kG("Could not save removal of a transferred account. Close the app and retry.", 9000);
        if (!tV())
            return;
        tW();
        return;
    }
    if (!tV())
        return;
    tT = await km.vault.push({ 'accounts': lR.get("accounts", {}), 'insert': lR.get("insert", {}), 'links': lR.get('links', {}), 'gone': lR.get("gone", {}), 'doc': m2, 'scope': tR });
    if (!tQ())
        return;
    if (!tV())
        return;
    if (tT.status === 'ok') {
        m2 = tT.doc, kG("Transferred account removed; remaining saved accounts are synced.", 6000);
        try {
            tA('accounts');
        }
        catch (u9) { }
        tW();
        return;
    }
    if (tT.status !== "transferred")
        break;
} if (!tV())
    return; kG("Account sync is still blocked. Reopen the app to retry.", 9000), tW(); }, m9 = () => { if (!km.vault || !km.vault.active() || m7)
    return; if (m4) {
    m5 = true;
    return;
} if (m3)
    clearTimeout(m3); m3 = setTimeout(() => { m3 = null; if (m4) {
    m5 = true;
    return;
} const tP = km.session.revision(), tQ = m0(), tR = () => km.session.revision() === tP && km.vault.active(); m4 = true, km.vault.push({ 'accounts': lR.get("accounts", {}), 'insert': lR.get('insert', {}), 'links': lR.get("links", {}), 'gone': lR.get("gone", {}), 'doc': m2, 'scope': tQ }).then(async (tS) => { if (!tR())
    return; if (tS.status === 'ok')
    m2 = tS.doc;
else {
    if (tS.status === "transferred")
        await m8(tS, tR, tQ);
    else {
        if (tS.status !== 'offline')
            km.log.warn("vault push", tS.status);
    }
} }).catch(tS => km.log.warn('vault\x20push\x20failed', tS)).finally(() => { m4 = false, m5 && (m5 = false, m9()); }); }, 3000); }; let ma = {}; class mb {
    constructor() { this.subsettings = {}; }
    ["addBool"](tP, tQ = false) { const tR = { 'type': "bool", 'value': tQ }; return this.subsettings[tP] = tR, this; }
    ["addString"](tP, tQ = '') { const tR = { 'type': 'string', 'value': tQ }; return this.subsettings[tP] = tR, this; }
    ["addNumber"](tP, tQ = 0, tR = -Infinity, tS = Infinity, tT = 1) { const tU = { 'type': "number", 'value': tQ, 'min': tR, 'max': tS, 'step': tT }; return this.subsettings[tP] = tU, this; }
    ['addDropdown'](tP, tQ = [], tR = tQ[0]) { const tS = { 'type': 'array', 'options': tQ, 'value': tR }; return this.subsettings[tP] = tS, this; }
    ["build"]() { return this.subsettings; }
} class mc {
    constructor() { this.settings = {}; }
    ["addSetting"](tP, tQ, tR = null) { return this.settings[tP] = { 'enabled': tQ, 'subsettings': tR ? tR.build() : {} }, this; }
    ['build']() { return this.settings; }
} const md = new mb(); for (const [tP, tQ] of Object.entries(lx)) {
    const tR = lL(tQ.name);
    md.addString(tR, '');
} try {
    kb(md, lR.get("settings", {}));
}
catch (tS) { } const mf = ["NONE", "AURORA", "WAVES"], mg = ["NONE", 'AURORA', "BREATHING", "WAVES", 'PARTICLES'], mh = ["NONE", "COMET", "TRAIL"], mi = { 'CS:GO|2v2': { 'key': 'banOrder2v2Csgo', 'maps': ["de_overpass", 'de_stmarc', 'de_bank', "de_cbble", 'de_vertigo', "de_shortdust", "de_train", "de_inferno", "de_lake", 'de_safehouse', 'de_elysion', 'de_cache', "de_shortnuke"] }, 'CS:GO|1v1': { 'key': "banOrder1v1Csgo", 'maps': ["de_overpass", 'de_cbble', "de_vertigo", "de_shortdust", "de_train", "de_inferno", "de_bank", 'de_stmarc', "de_elysion", "de_safehouse", 'de_shortnuke'] } }, mj = ['CS2', 'CS:GO'], mk = ["1v1", "2v2", "3v3", '5v5']; let ml = new mc().addSetting('autoAccept', true).addSetting('autoServerVote', true, new mb().addDropdown("preferredServer", ['Germany', 'Poland', "Russia"], "Russia")).addSetting("searchTimer", true).addSetting("matchSound", false, new mb().addString('soundId', '').addNumber("soundVolume", 70, 0, 100, 1)).addSetting("dynamicMapsVeto", false, new mb().addString("banOrder2v2Csgo", '').addString("banOrder1v1Csgo", '').addNumber("banLimit", 0, 0, 24, 1).addNumber('vetoDelayMin', 0.2, 0, 8, 0.1).addNumber("vetoDelayMax", 1, 0, 8, 0.1)).addSetting("profileModifiers", true, new mb().addString("verifiedName", '').addDropdown("role", ['NONE', ...Object.keys(lB)]).addDropdown('border', ["NONE", ...Object.keys(lC)])).addSetting("websiteModifiers", true, new mb().addString("accentHexColorCode", 'da4d3f').addString('borderHexColorCode', "515156").addString("themeColorHexCode", '000000').addBool('lightMode', false).addDropdown("searchAnimation", mf, 'AURORA').addDropdown("backgroundType", ["DEFAULT", "LIBRARY", 'ANIMATED'], 'ANIMATED').addString('customBackgroundUrl', '').addString("backgroundTintHexColorCode", "000000").addNumber("backgroundTintStrength", 75, 0, 100, 1).addNumber('backgroundBlur', 50, 0, 100, 1).addNumber("cursorIntensity", 25, 0, 100, 1).addNumber('backgroundParallax', 100, 0, 100, 1).addString("backgroundId", '').addDropdown('backgroundAnimation', mg, "PARTICLES").addString("backgroundColorHexCode", "9aa0a6").addDropdown("cursorEffect", mh, 'COMET')); ml = ml.addSetting('customRoleColors', false, md).addSetting("stealthStalking", true).addSetting("trueStatus", true).addSetting('privateMode', false).addSetting('streamerMode', false).addSetting('acceptRevealer', true).addSetting("snipebot", true, new mb().addBool("snipeBoard", true)).addSetting("stalkbot", true, new mb().addBool('stalkAlert', true).addBool("stalkAutoSearch", false).addNumber('stalkQuietMinutes', 10, 1, 120, 1)).addSetting('lobbyReveal', true).addSetting('autoCopyConnect', true).addSetting('discordProfile', true).addSetting("userCards", true, new mb().addBool("inMainMenu", true).addBool("inMatchMenu", true).addBool("interactable", true).addBool('showStats', true)).addSetting("enhancedUsers", true).addSetting("winrateColors", true).addSetting("adBlocker", true).addSetting("compactUi", true).addSetting("favourites", true, new mb().addString("keys", '')).build(); let mm = ''; const mn = JSON.parse(JSON.stringify(ml)); let mo = lR.get("settings", {}); try {
    mo && mo.autoAccept !== void 0 && (ml = lO(mn, mo));
}
catch (tT) {
    ml = mn;
} try {
    const tU = ml.websiteModifiers && ml.websiteModifiers.subsettings;
    tU && tU.backgroundType && tU.backgroundType.value === "CUSTOM" && (tU.backgroundType.value = 'DEFAULT', mm = tU.customBackgroundUrl && tU.customBackgroundUrl.value || '');
}
catch (tV) { } mm && setTimeout(() => { kG(kB("Background-by-URL is gone — upload it under My backgrounds instead"), 9000); }, 4000); try {
    const tW = ml.websiteModifiers && ml.websiteModifiers.subsettings;
    if (tW) {
        if (tW.searchAnimation && mf.indexOf(tW.searchAnimation.value) === -1)
            tW.searchAnimation.value = "AURORA";
        if (tW.backgroundAnimation && mg.indexOf(tW.backgroundAnimation.value) === -1)
            tW.backgroundAnimation.value = "PARTICLES";
        if (tW.cursorEffect && mh.indexOf(tW.cursorEffect.value) === -1)
            tW.cursorEffect.value = "NONE";
    }
}
catch (tX) { } try {
    const tY = ml.autoServerVote && ml.autoServerVote.subsettings && ml.autoServerVote.subsettings.preferredServer;
    if (tY && ["Germany", 'Poland', "Russia"].indexOf(tY.value) === -1)
        tY.value = "Germany";
}
catch (tZ) { } lR.set("settings", ml); const mp = () => { try {
    if (!km.session.signedIn())
        return 'signed_out';
    if (km.session.tier() === "free")
        return 'tier_required';
    return null;
}
catch (u0) {
    return null;
} }, mq = () => { try {
    return mp() !== null;
}
catch (u0) {
    return false;
} }, mr = u0 => { const u1 = ml[u0]; return Boolean(u1 && u1.enabled); }, skidLocalFeatures = new Set(['websiteModifiers', 'compactUi', 'adBlocker', 'winrateColors', 'streamerMode', 'searchTimer', 'matchSound', 'lobbyReveal', 'autoCopyConnect', 'userCards', 'discordProfile', 'autoAccept', 'autoServerVote', 'dynamicMapsVeto', 'acceptRevealer', 'privateMode']), ms = u0 => mr(u0) && (!mq() || skidLocalFeatures.has(u0)); lg(); try {
    km.settings.bind({ 'read': () => ml, 'write': (u0, u1) => { const u2 = km.settings.applyValues(ml, u0); lR.set('settings', ml); if (!u2)
            return; kH(u1 && u1.first ? 'Your\x20settings\x20arrived' : 'Settings\x20updated\x20from\x20another\x20device'); } }), km.settings.init();
}
catch (u0) { } const mt = () => { try {
    if (!km.live || !km.session.signedIn())
        return;
    km.live.on("notice", u1 => { if (!u1)
        return; const u2 = String(u1.title || '').trim(); if (!u2)
        return; kF({ 'title': u2, 'text': String(u1.text || ''), 'duration': 9000, 'onClick': () => { try {
            const u3 = String(u1.link || ''), u4 = "https://me.unmatched.observer" + (u3.startsWith('/') && !u3.startsWith('//') ? u3 : "/inbox");
            window.open(u4, "_blank", 'noopener');
        }
        catch (u5) { } } }); }), km.live.start();
}
catch (u1) { } }, mu = u1 => { const u2 = localStorage.getItem("um_token"); if (String(lH(u2)?.['uid']) !== String(u1))
    return true; const u3 = { 'um_token': u2, 'um_refresh_token': localStorage.getItem("um_refresh_token"), 'um_cache_token': localStorage.getItem("um_cache_token") }; try {
    return Object.keys(u3).forEach(u4 => localStorage.removeItem(u4)), true;
}
catch (u4) {
    try {
        Object.entries(u3).forEach(([u5, u6]) => { if (u6 == null)
            localStorage.removeItem(u5);
        else
            localStorage.setItem(u5, u6); });
    }
    catch (u5) { }
    return false;
} }, mv = u1 => { const u2 = { 'accounts': lR.get("accounts", {}), 'insert': lR.get("insert", {}), 'links': lR.get('links', {}), 'gone': lR.get("gone", {}) }, u3 = Object.keys(u2.accounts).length === 0, u4 = km.vault.reconcile(u2, u1.doc, km.session.installId()), u5 = JSON.stringify(u2.accounts) !== JSON.stringify(u4.accounts) || JSON.stringify(u2.links) !== JSON.stringify(u4.links || {}), u6 = u1.pushNeeded || u4.pushNeeded; m2 = u4.doc, m6 = true; try {
    lR.set("accounts", u4.accounts);
    if (!km.credentials?.['available']?.())
        lR.set('insert', u4.insert);
    lR.set('links', u4.links || {}), lR.set("gone", u4.doc.gone || {});
}
finally {
    m6 = false;
} const u7 = lH(localStorage.getItem("um_token"))?.['uid']; return u7 != null && Object.prototype.hasOwnProperty.call(u4.doc.gone || {}, u7) && !Object.prototype.hasOwnProperty.call(u4.accounts, u7) && mu(u7), { 'added': u4.added, 'pushNeeded': u6, 'wasEmpty': u3, 'changed': u5 }; }, mw = async () => { if (!km.vault)
    return; const u1 = m0(), u2 = km.session.revision(), u3 = () => km.session.revision() === u2 && km.vault.active(); if (!km.vault.active()) {
    try {
        km.vault.noteInactive(u1);
    }
    catch (u6) { }
    return;
} let u4; try {
    u4 = await km.vault.pull({ 'read': () => ({ 'accounts': lR.get("accounts", {}), 'insert': lR.get("insert", {}), 'links': lR.get("links", {}), 'gone': lR.get('gone', {}) }), 'scope': u1 });
}
catch (u7) {
    return;
} if (!u3())
    return; if (u4.status === "empty") {
    m9();
    return;
} if (u4.status !== 'ok')
    return; if (!km.vault.canApply(u1, u4.syncId))
    return; let u5; try {
    u5 = mv(u4);
    if (!await lR.flush())
        throw new Error("account storage was not acknowledged");
}
catch (u8) {
    km.vault.noteApplyFailed(u1, u4.syncId);
    return;
} if (!u3() || !km.vault.canApply(u1, u4.syncId))
    return; if (km.vault.blockedAccounts(u1).length && km.credentials?.["canAutoResolveTransfer"]?.()) {
    const u9 = await km.vault.confirmLocalRemoval(u1, { 'accounts': lR.get('accounts', {}), 'insert': lR.get('insert', {}), 'links': lR.get("links", {}) });
    if (!u9) {
        km.vault.noteApplyFailed(u1, u4.syncId);
        return;
    }
} if (!u3() || !km.vault.canApply(u1, u4.syncId))
    return; km.vault.noteApplied(Object.keys(lR.get("accounts", {})).length, u1, u4.syncId); try {
    u5.changed && qQ === 'accounts' && document.getElementById('power-window') && tA('accounts');
}
catch (ua) { } u5.added.length && kG(u5.wasEmpty ? kB('Your\x20saved\x20accounts\x20arrived') + ':\x20' + u5.added.length : kB("Accounts synced") + ':\x20+' + u5.added.length, 3500); if (u5.pushNeeded)
    m9(); }; lU = true, mw(), mt(), setTimeout(() => { try {
    if (false && mq()) {
        const u1 = Number(lR.get("gateHintAt", 0)) || 0;
        if (Date.now() - u1 > 86400000) {
            lR.set('gateHintAt', Date.now()), kF({ 'text': kB(mp() === 'tier_required' ? 'A\x20licence\x20turns\x20on\x20' + jG : "Sign in to turn on " + jG), 'duration': 12000, 'onClick': () => { try {
                    tA("license");
                }
                catch (u2) { } } });
            return;
        }
    }
    else {
        if (!lR.get("introSeen", false)) {
            lR.set("introSeen", true), kF({ 'text': kB(jG + ' browser settings are ready — boofed by Pompieru'), 'duration': 12000, 'onClick': () => { try {
                    tA("interface");
                }
                catch (u2) { } } });
            return;
        }
    }
}
catch (u2) { } try {
    km.noticesUi.useHost({ 't': kB, 'toast': (u3, u4, u5) => kF({ 'text': u3, 'duration': u4, 'onClick': u5 }), 'openTab': u3 => { try {
            window.open(u3, "_blank", 'noopener');
        }
        catch (u4) { } } }), km.noticesUi.showPending();
}
catch (u3) { } }, 4000); if (true) {
    const u1 = document.createElement('style');
    u1.id = "power-nav-compact", u1.textContent = "\n                /* Tighten only the inner nav (#nav-section) — leave user-section\n                   (search/bell/avatar) and other header flex containers alone. */\n                header #nav-section nav { gap: 0.6rem !important; }\n                header #nav-section nav > a,\n                header #nav-section nav > div {\n                    margin: 0 !important;\n                }\n\n                /* Ad Blocker */\n                a[href*=\"/api/campaign/\"],\n                img[src*=\"/assets/campaign/\"] {\n                    display: none !important;\n                }\n                a[href*=\"/api/campaign/\"] ~ span,\n                a[href*=\"/api/campaign/\"]:has(img) {\n                    display: none !important;\n                }\n\n                /* Header swap: Play <-> Premium.\n                   Play moves to the leftmost nav slot and becomes the prominent\n                   accent pill (taking Premium's old emphasis); Premium drops into\n                   Play's old slot as a plain nav link. Done purely with flex\n                   order + restyle (no DOM reordering) so it never fights React's\n                   reconciliation and survives every re-render. */\n                header #nav-section nav > div:has(> a[href=\"/play\"])  { order: 1 !important; }\n                header #nav-section nav > a[href=\"/home\"]             { order: 2 !important; }\n                header #nav-section nav > a[href=\"/news\"]             { order: 3 !important; }\n                header #nav-section nav > a[href=\"/premium/purchase\"] { order: 4 !important; }\n                header #nav-section nav > a[href=\"/ranking\"]          { order: 5 !important; }\n                header #nav-section nav > a[href=\"/tournaments\"]      { order: 6 !important; }\n                header #nav-section nav > div:has(> a[href=\"/wager\"]) { order: 7 !important; }\n\n                /* Play -> prominent accent pill (mirrors Premium's old button) */\n                header #nav-section nav > div:has(> a[href=\"/play\"]) > a[href=\"/play\"] {\n                    display: inline-flex !important;\n                    align-items: center !important;\n                    justify-content: center !important;\n                    height: 2.25rem !important;\n                    padding: 0 0.875rem !important;\n                    border-radius: 0.5rem !important;\n                    background-image: linear-gradient(to right, hsl(var(--accent)), hsl(var(--accent-dark))) !important;\n                    color: hsl(var(--accent-foreground)) !important;\n                    font-weight: 600 !important;\n                    transition: filter .2s ease, box-shadow .2s ease !important;\n                }\n                header #nav-section nav > div:has(> a[href=\"/play\"]) > a[href=\"/play\"]:hover {\n                    filter: brightness(1.1) !important;\n                    box-shadow: 0 10px 15px -3px hsl(var(--accent) / 0.25) !important;\n                }\n                header #nav-section nav > div:has(> a[href=\"/play\"]) > a[href=\"/play\"] > span {\n                    display: inline !important;\n                    margin-right: 0 !important;\n                }\n\n                /* Premium -> plain nav link (strip the old pill button) */\n                header #nav-section nav > a[href=\"/premium/purchase\"] > button {\n                    background-image: none !important;\n                    background-color: transparent !important;\n                    color: inherit !important;\n                    font-size: inherit !important;\n                    line-height: inherit !important;\n                    font-weight: inherit !important;\n                    height: auto !important;\n                    padding: 0 !important;\n                    border-radius: 0 !important;\n                    box-shadow: none !important;\n                }\n                header #nav-section nav > a[href=\"/premium/purchase\"] > button:hover {\n                    filter: none !important;\n                    box-shadow: none !important;\n                    background-color: transparent !important;\n                }\n                /* Kill the leftover pow-hover-glow ::before on the now-plain Premium\n                   button so it reads identically to the Home/News text links (which,\n                   being bare <a> without a rounded class, get no glow). */\n                header #nav-section nav > a[href=\"/premium/purchase\"] > button::before {\n                    display: none !important;\n                }\n";
    const u2 = () => { if (!document.head) {
        requestAnimationFrame(u2);
        return;
    } !document.getElementById("power-nav-compact") && document.head.appendChild(u1); if (!document.getElementById('pow-stats-compact')) {
        const ue = document.createElement("style");
        ue.id = "pow-stats-compact", ue.textContent = "#power-stats{padding:.55rem .8rem!important;max-height:calc(100vh - 16px)!important;overflow-y:auto!important}#power-stats .h-10.w-10{height:2.1rem!important;width:2.1rem!important}#power-stats .h-12{height:2.1rem!important}#power-stats .my-4{margin-top:.55rem!important;margin-bottom:.55rem!important}#power-stats h3{font-size:.72rem!important}#power-stats .mt-2.mb-2{margin-top:.35rem!important;margin-bottom:.35rem!important;gap:5px!important}#power-stats .px-4.py-2{padding:.3rem .55rem!important}#power-stats .size-8{width:1.45rem!important;height:1.45rem!important}#power-stats .text-xl{font-size:.92rem!important;line-height:1.15!important}#power-stats .mb-3{margin-bottom:.4rem!important}#power-stats .gap-3{gap:.4rem!important}#power-stats .p-3{padding:.4rem!important}#power-stats .w-8.h-8{width:1.5rem!important;height:1.5rem!important;font-size:.68rem!important}#power-stats .w-16.h-10{width:3.1rem!important;height:1.95rem!important}", document.head.appendChild(ue);
    } };
    u2();
    const u3 = () => { if (!document.head) {
        requestAnimationFrame(u3);
        return;
    } if (document.getElementById("pow-hover-glow"))
        return; const ue = document.createElement('style'); ue.id = 'pow-hover-glow', ue.textContent = '\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20/*\x20native\x20um\x20buttons\x20+\x20links-styled-as-buttons;\x20exclude\x20our\x20own\x20UI.\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20isolation:\x20isolate\x20creates\x20a\x20stacking\x20context\x20so\x20our\x20z-index:-1\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20::before\x20stays\x20inside\x20the\x20button\x20(doesn\x27t\x20fall\x20behind\x20body)\x20and\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20we\x20don\x27t\x20have\x20to\x20touch\x20button\x20children\x20—\x20bell\x20badge\x20etc.\x20keep\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20their\x20original\x20positioning.\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20:where()\x20keeps\x20this\x20at\x20ZERO\x20specificity\x20so\x20the\x20site\x27s\x20own\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20positioning\x20utilities\x20(.absolute\x20/\x20.fixed\x20/\x20.sticky\x20—\x20e.g.\x20a\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20dialog\x27s\x20corner\x20close\x20button)\x20still\x20win;\x20we\x20only\x20supply\x20a\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20positioning\x20context\x20for\x20otherwise-static\x20buttons.\x20Without\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20:where()\x20this\x20outranked\x20.absolute\x20and\x20yanked\x20absolutely\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20positioned\x20buttons\x20into\x20normal\x20flow,\x20breaking\x20dialogs.\x20*/\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20:where(button:not([id^=\x22power-\x22]):not([class*=\x22pow-\x22]),\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20a[class*=\x22rounded\x22]:not([class*=\x22pow-\x22]))\x20{\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20position:\x20relative;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20isolation:\x20isolate;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20}\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20button:not([id^=\x22power-\x22]):not([class*=\x22pow-\x22])::before,\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20a[class*=\x22rounded\x22]:not([class*=\x22pow-\x22])::before\x20{\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20content:\x20\x27\x27;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20position:\x20absolute;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20inset:\x200;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20border-radius:\x20inherit;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20background:\x20radial-gradient(\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20160px\x20circle\x20at\x20var(--pow-mx,\x2050%)\x20var(--pow-my,\x2050%),\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20color-mix(in\x20srgb,\x20var(--pow-accent,\x20#e1b2d8)\x2055%,\x20transparent),\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20color-mix(in\x20srgb,\x20var(--pow-accent,\x20#e1b2d8)\x2022%,\x20transparent)\x2035%,\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20transparent\x2070%\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20);\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20opacity:\x200;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20transition:\x20opacity\x20.22s\x20ease;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20pointer-events:\x20none;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20z-index:\x20-1;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20}\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20button:not([id^=\x22power-\x22]):not([class*=\x22pow-\x22]):hover::before,\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20a[class*=\x22rounded\x22]:not([class*=\x22pow-\x22]):hover::before\x20{\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20opacity:\x201;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20}\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20', document.head.appendChild(ue); const uf = ug => { const uh = ug.target && ug.target.closest && ug.target.closest("button, a[class*=\"rounded\"]"); if (!uh)
        return; if (uh.id && uh.id.indexOf('power-') === 0)
        return; const ui = typeof uh.className === 'string' ? uh.className : ''; if (ui.indexOf("pow-") !== -1)
        return; const uj = uh.getBoundingClientRect(); if (uj.width <= 0 || uj.height <= 0)
        return; const uk = (ug.clientX - uj.left) / uj.width * 100, ul = (ug.clientY - uj.top) / uj.height * 100; uh.style.setProperty("--pow-mx", uk + '%'), uh.style.setProperty('--pow-my', ul + '%'); }; document.addEventListener('mousemove', uf, { 'passive': true, 'capture': true }); };
    u3();
    const u4 = new kn(() => { if (!document.getElementById("power-nav-compact") && document.head) {
        const ue = document.createElement("style");
        ue.id = 'power-nav-compact', ue.textContent = u1.textContent, document.head.appendChild(ue);
    } });
    if (document.head)
        u4.observe(document.head, { 'childList': true });
    else
        document.addEventListener('DOMContentLoaded', () => u4.observe(document.head, { 'childList': true }));
    const u5 = /Connection lost|attempting to reconnect/i, u6 = () => { try {
        const ue = document.querySelectorAll('div,\x20p');
        for (const uf of ue) {
            if (uf.children.length > 3)
                continue;
            const ug = (uf.textContent || '').trim();
            if (!ug || ug.length > 100)
                continue;
            if (!u5.test(ug))
                continue;
            let uh = uf;
            for (let ui = 0; ui < 6 && uh && uh !== document.body; ui++) {
                const uj = uh.getBoundingClientRect();
                if (uj.width >= window.innerWidth * 0.7 || uh.matches('[class*=\x22fixed\x22],\x20[class*=\x22sticky\x22]')) {
                    uh.style.setProperty('display', "none", "important");
                    return;
                }
                uh = uh.parentElement;
            }
            uf.style.setProperty("display", 'none', 'important');
            return;
        }
    }
    catch (uk) { } }, u7 = ue => { try {
        const uf = Array.from(ue.querySelectorAll('a[href=\x22/\x22]')).find(un => jH.test(un.textContent || '')) || Array.from(ue.querySelectorAll('*')).find(un => jI.test(un.textContent || ''));
        if (!uf)
            return;
        const ug = Array.from(uf.querySelectorAll('*')).filter(un => jI.test(un.textContent || '')), uh = ug.length ? ug[ug.length - 1] : jI.test(uf.textContent || '') ? uf : null;
        if (!uh)
            return;
        if (uh.__powOrigFs === void 0)
            uh.__powOrigFs = parseFloat(getComputedStyle(uh).fontSize) || 0;
        const ui = uh.__powOrigFs;
        if (!ui)
            return;
        uh.style.fontSize = ui + 'px';
        const uj = ue.querySelector("#nav-section") || ue.querySelector("nav");
        if (!uj)
            return;
        const uk = uh.getBoundingClientRect(), ul = uj.getBoundingClientRect();
        if (uk.width <= 0 || ul.width <= 0 || ul.left <= uk.left)
            return;
        const um = ul.left - uk.left - 12;
        if (um > 0 && uk.width > um) {
            const un = Math.max(0.6, um / uk.width);
            uh.style.fontSize = (ui * un).toFixed(1) + 'px';
        }
    }
    catch (uo) { } }, u8 = ue => { try {
        if (!ue)
            return;
        const uf = document.createTreeWalker(ue, NodeFilter.SHOW_TEXT), ug = [];
        let uh;
        while (uh = uf.nextNode())
            ug.push(uh);
        for (const ui of ug) {
            if (/unmatched\.gg/i.test(ui.nodeValue))
                ui.nodeValue = ui.nodeValue.replace(/unmatched\.gg/gi, jG);
        }
        for (let uj = 0; uj < ug.length; uj++) {
            const uk = (ug[uj].nodeValue || '').trim();
            if (/^\.?gg$/i.test(uk)) {
                const ul = ug.slice(0, uj).map(um => um.nodeValue).join('').replace(/\s+/g, '');
                /unmatched\.?$/i.test(ul) && (ug[uj].nodeValue = ug[uj].nodeValue.replace(/\.?gg/i, uk.charAt(0) === '.' ? '.' + jF : jF));
            }
        }
    }
    catch (um) { } }, u9 = () => { try {
        u8(document.body), document.querySelectorAll('header').forEach(ue => { u7(ue); });
    }
    catch (ue) { } }, ua = () => { try {
        const ue = document.title;
        if (ue && /unmatched\.gg/i.test(ue))
            document.title = ue.replace(/unmatched\.gg/gi, jG);
    }
    catch (uf) { } };
    let ub = null;
    const uc = () => { ub = null, u6(), u9(), ua(); }, ud = new kn(() => { if (ub)
        return; ub = setTimeout(uc, 200); });
    ud.observe(document.body, { 'childList': true, 'subtree': true });
    try {
        const ue = document.querySelector("title");
        if (ue)
            new kn(ua).observe(ue, { 'childList': true, 'characterData': true, 'subtree': true });
    }
    catch (uf) { }
    setTimeout(() => { u6(), u9(), ua(); }, 300), window.addEventListener('resize', () => { try {
        u9();
    }
    catch (ug) { } });
} const mx = ug => /^#?([0-9A-F]{6})$/i.test(ug), my = ".text-affirmative{color:hsl(var(--accent))!important}.bg-affirmative{background-color:hsl(var(--accent))!important}.border-affirmative{border-color:hsl(var(--accent))!important}", mz = { '--background': [223, 38, 7], '--card': [223, 38, 13], '--popover': [223, 38, 17], '--secondary': [223, 38, 21], '--muted': [223, 15, 26], '--border': [223, 23, 23] }, mA = 'edeef1', mB = () => ms("websiteModifiers") && ml.websiteModifiers?.["subsettings"]?.["lightMode"]?.['value'] === true, mC = () => { try {
    if (!ms('websiteModifiers'))
        return;
    const ug = ml.websiteModifiers.subsettings || {}, uh = mB(), ui = String(ug.themeColorHexCode?.['value'] || '').replace('#', ''), uj = uh && !/^[0-9a-fA-F]{6}$/.test(ui) ? mA : ui, uk = /^[0-9a-fA-F]{6}$/.test(uj);
    if (!uk) {
        const uz = document.getElementById('pow-theme-override');
        if (uz)
            uz.textContent = '';
        ["--background", "--card", '--popover', '--secondary', "--muted", "--foreground", '--card-foreground', "--popover-foreground", "--secondary-foreground", '--muted-foreground', "--pow-chrome"].forEach(uA => document.documentElement.style.removeProperty(uA));
        return;
    }
    let ul = null, um = null, un = null;
    if (uk) {
        const uA = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(lM(uj, true));
        uA && (ul = parseFloat(uA[1]), um = parseFloat(uA[2]), un = parseFloat(uA[3]));
    }
    uh && un != null && (um = Math.min(12, Math.round(um * 0.25)), un = 94.7);
    const uo = String(ug.borderHexColorCode?.['value'] || '').replace('#', ''), up = /^[0-9a-fA-F]{6}$/.test(uo) && uo.toLowerCase() !== "515156", uq = uB => Math.max(0, Math.min(100, uB)), ur = mz["--background"][1], us = mz["--background"][2], ut = un != null && un >= 60, uu = ut ? -1 : 1, uv = document.documentElement, uw = [];
    for (const [uB, uC] of Object.entries(mz)) {
        if (uB === "--border" && up)
            continue;
        const uD = ul != null ? ul : uC[0], uE = um != null ? um * (uC[1] / ur) : uC[1], uF = uq(Math.round(uE)), uG = un != null ? uq(Math.round(un + (uC[2] - us) * uu)) : uC[2], uH = uD + '\x20' + uF + '%\x20' + uG + '%';
        uv.style.setProperty(uB, uH, 'important'), uw.push(uB + ':' + uH + " !important;");
    }
    if (un != null) {
        const uI = ["--foreground", "--card-foreground", "--popover-foreground", '--secondary-foreground', '--muted-foreground'];
        if (ut) {
            const uK = '0\x200%\x2010%';
            ['--foreground', '--card-foreground', '--popover-foreground', "--secondary-foreground"].forEach(uL => { uv.style.setProperty(uL, uK, "important"), uw.push(uL + ':' + uK + " !important;"); }), uv.style.setProperty('--muted-foreground', '0\x200%\x2032%', "important"), uw.push('--muted-foreground:0\x200%\x2032%\x20!important;');
        }
        else
            uI.forEach(uL => uv.style.removeProperty(uL));
        const uJ = ul + '\x20' + uq(Math.round(um)) + '%\x20' + (ut ? '35%' : '70%');
        uv.style.setProperty("--pow-chrome", uJ, "important"), uw.push('--pow-chrome:' + uJ + " !important;");
    }
    let ux = document.getElementById('pow-theme-override');
    !ux && (ux = document.createElement("style"), ux.id = "pow-theme-override", (document.head || uv).appendChild(ux));
    let uy = ':root,html,body,[data-theme]{' + uw.join('') + '}';
    uy += '.bg-dark-popover{background-color:hsl(var(--popover))!important}[class*=\x22bg-dark-popover/95\x22]{background-color:hsl(var(--popover)\x20/\x20.95)!important}[class*=\x22bg-dark-popover/90\x22]{background-color:hsl(var(--popover)\x20/\x20.90)!important}[class*=\x22bg-dark-popover/85\x22]{background-color:hsl(var(--popover)\x20/\x20.85)!important}[class*=\x22bg-dark-popover/80\x22]{background-color:hsl(var(--popover)\x20/\x20.80)!important}[class*=\x22bg-dark-popover/75\x22]{background-color:hsl(var(--popover)\x20/\x20.75)!important}[class*=\x22bg-dark-popover/70\x22]{background-color:hsl(var(--popover)\x20/\x20.70)!important}[class*=\x22bg-dark-popover/60\x22]{background-color:hsl(var(--popover)\x20/\x20.60)!important}[class*=\x22bg-dark-popover/50\x22]{background-color:hsl(var(--popover)\x20/\x20.50)!important}.bg-dark-background{background-color:hsl(var(--background))!important}[class*=\x22bg-dark-background/95\x22]{background-color:hsl(var(--background)\x20/\x20.95)!important}[class*=\x22bg-dark-background/90\x22]{background-color:hsl(var(--background)\x20/\x20.90)!important}[class*=\x22bg-dark-background/85\x22]{background-color:hsl(var(--background)\x20/\x20.85)!important}[class*=\x22bg-dark-background/80\x22]{background-color:hsl(var(--background)\x20/\x20.80)!important}[class*=\x22bg-dark-background/75\x22]{background-color:hsl(var(--background)\x20/\x20.75)!important}[class*=\x22bg-dark-background/70\x22]{background-color:hsl(var(--background)\x20/\x20.70)!important}[class*=\x22bg-dark-background/60\x22]{background-color:hsl(var(--background)\x20/\x20.60)!important}[class*=\x22bg-dark-background/50\x22]{background-color:hsl(var(--background)\x20/\x20.50)!important}.bg-dark-card{background-color:hsl(var(--card))!important}[class*=\x22bg-dark-card/95\x22]{background-color:hsl(var(--card)\x20/\x20.95)!important}[class*=\x22bg-dark-card/90\x22]{background-color:hsl(var(--card)\x20/\x20.90)!important}[class*=\x22bg-dark-card/85\x22]{background-color:hsl(var(--card)\x20/\x20.85)!important}[class*=\x22bg-dark-card/80\x22]{background-color:hsl(var(--card)\x20/\x20.80)!important}[class*=\x22bg-dark-card/75\x22]{background-color:hsl(var(--card)\x20/\x20.75)!important}[class*=\x22bg-dark-card/70\x22]{background-color:hsl(var(--card)\x20/\x20.70)!important}[class*=\x22bg-dark-card/60\x22]{background-color:hsl(var(--card)\x20/\x20.60)!important}[class*=\x22bg-dark-card/50\x22]{background-color:hsl(var(--card)\x20/\x20.50)!important}.bg-dark-secondary{background-color:hsl(var(--secondary))!important}[class*=\x22bg-dark-secondary/95\x22]{background-color:hsl(var(--secondary)\x20/\x20.95)!important}[class*=\x22bg-dark-secondary/90\x22]{background-color:hsl(var(--secondary)\x20/\x20.90)!important}[class*=\x22bg-dark-secondary/85\x22]{background-color:hsl(var(--secondary)\x20/\x20.85)!important}[class*=\x22bg-dark-secondary/80\x22]{background-color:hsl(var(--secondary)\x20/\x20.80)!important}[class*=\x22bg-dark-secondary/75\x22]{background-color:hsl(var(--secondary)\x20/\x20.75)!important}[class*=\x22bg-dark-secondary/70\x22]{background-color:hsl(var(--secondary)\x20/\x20.70)!important}[class*=\x22bg-dark-secondary/60\x22]{background-color:hsl(var(--secondary)\x20/\x20.60)!important}[class*=\x22bg-dark-secondary/50\x22]{background-color:hsl(var(--secondary)\x20/\x20.50)!important}.bg-dark-muted{background-color:hsl(var(--muted))!important}[class*=\x22bg-dark-muted/95\x22]{background-color:hsl(var(--muted)\x20/\x20.95)!important}[class*=\x22bg-dark-muted/90\x22]{background-color:hsl(var(--muted)\x20/\x20.90)!important}[class*=\x22bg-dark-muted/85\x22]{background-color:hsl(var(--muted)\x20/\x20.85)!important}[class*=\x22bg-dark-muted/80\x22]{background-color:hsl(var(--muted)\x20/\x20.80)!important}[class*=\x22bg-dark-muted/75\x22]{background-color:hsl(var(--muted)\x20/\x20.75)!important}[class*=\x22bg-dark-muted/70\x22]{background-color:hsl(var(--muted)\x20/\x20.70)!important}[class*=\x22bg-dark-muted/60\x22]{background-color:hsl(var(--muted)\x20/\x20.60)!important}[class*=\x22bg-dark-muted/50\x22]{background-color:hsl(var(--muted)\x20/\x20.50)!important}';
    ut && (uy += "[class*=\"from-black\"]{background-image:none!important;background-color:hsl(var(--background)/.88)!important}", uy += ".bg-black\\/40,.bg-black\\/50,.bg-black\\/60{background-color:hsl(var(--card)/.72)!important}", uy += ".text-slate-100{color:hsl(var(--foreground))!important}.text-slate-300,.text-gray-300,.text-gray-400{color:hsl(var(--muted-foreground))!important}.text-white\\/50{color:hsl(var(--muted-foreground))!important}");
    if (ul != null) {
        const uL = (uM, uN) => ut ? uN : uM;
        uy += ".border-white\\/5{border-color:hsl(var(--pow-chrome)/" + uL('.06', '.11') + ")!important}.border-white\\/10{border-color:hsl(var(--pow-chrome)/" + uL(".12", ".22") + ")!important}.border-white\\/20{border-color:hsl(var(--pow-chrome)/" + uL('.22', ".40") + ')!important}.border-white\x5c/30{border-color:hsl(var(--pow-chrome)/' + uL(".30", '.52') + ")!important}.bg-white\\/5{background-color:hsl(var(--pow-chrome)/" + uL('.05', '.09') + ")!important}.bg-white\\/10{background-color:hsl(var(--pow-chrome)/" + uL('.10', ".18") + ')!important}.bg-white\x5c/30{background-color:hsl(var(--pow-chrome)/.3)!important}';
    }
    ux.textContent = uy;
}
catch (uM) { } }, mD = "pow-theme-switch", mE = () => { try {
    const ug = document.querySelector("header");
    if (!ug)
        return null;
    return ug.querySelector('div.ml-auto');
}
catch (uh) {
    return null;
} }, mF = ug => { const uh = mB() ? '1' : '0'; if (ug.dataset.powLight === uh)
    return; ug.dataset.powLight = uh, ug.innerHTML = "<i class=\"fas fa-" + (uh === '1' ? 'moon' : 'sun') + "\" style=\"pointer-events:none;\"></i>", ug.title = kB(uh === '1' ? 'Dark\x20theme' : 'Light\x20theme'), ug.setAttribute("aria-label", ug.title); }, mG = () => { try {
    if (!ms('websiteModifiers')) {
        const ui = document.getElementById(mD);
        if (ui)
            ui.remove();
        return;
    }
    const ug = mE();
    if (!ug)
        return;
    let uh = document.getElementById(mD);
    !uh && (uh = document.createElement("button"), uh.id = mD, uh.type = "button", uh.className = "flex items-center justify-center transition-colors", uh.style.cssText = 'width:2rem;height:2rem;margin-right:.6rem;border:0;border-radius:.5rem;cursor:pointer;background:transparent;color:hsl(var(--muted-foreground));font-size:.85rem;flex:0\x200\x20auto;', uh.addEventListener('mouseenter', () => { uh.style.color = 'hsl(var(--foreground))'; }), uh.addEventListener("mouseleave", () => { uh.style.color = "hsl(var(--muted-foreground))"; }), uh.addEventListener("click", () => { const uj = ml.websiteModifiers.subsettings; uj.lightMode.value = !uj.lightMode.value, lR.set("settings", ml), mF(uh); try {
        np();
    }
    catch (uk) { } try {
        document.getElementById('power-window') && qQ === "interface" && tA('interface');
    }
    catch (ul) { } })), mF(uh), (uh.parentElement !== ug || ug.firstElementChild !== uh) && ug.insertBefore(uh, ug.firstChild);
}
catch (uj) { } }, mH = "pow-deep-link", mI = "pow-deep-link-pop", mJ = /^(?:[a-z0-9-]+\.)*unmatched\.gg$/i, mK = ug => { let uh = String(ug || '').trim(); if (!uh)
    return { 'ok': false, 'why': '' }; !/^[a-z][a-z0-9+.-]*:/i.test(uh) && /^[a-z0-9-]+(?:\.[a-z0-9-]+)+(?:[/?#]|$)/i.test(uh) && (uh = 'https://' + uh); let ui; try {
    ui = new URL(uh, 'https://unmatched.gg/');
}
catch (uk) {
    return { 'ok': false, 'why': kB("That does not look like a link.") };
} if (ui.protocol !== "https:" && ui.protocol !== "http:")
    return { 'ok': false, 'why': kB('Only\x20web\x20links\x20open\x20here') + " — " + ui.protocol.replace(':', '') + '.' }; const uj = mJ.test(ui.hostname); if (uj && ui.protocol === "http:")
    ui.protocol = "https:"; return { 'ok': true, 'href': ui.href, 'ours': uj, 'host': ui.hostname }; }, mL = () => { const ug = document.getElementById(mI); if (ug)
    ug.remove(); }, mM = ug => { if (document.getElementById(mI)) {
    mL();
    return;
} const uh = kQ('div', "rounded-xl border border-white/10 shadow-2xl text-card-foreground"); uh.id = mI; const ui = ug.getBoundingClientRect(), uj = 320, uk = Math.max(8, Math.min(innerWidth - uj - 8, ui.left + ui.width / 2 - uj / 2)); uh.style.cssText = 'position:fixed;z-index:2147483645;width:' + uj + 'px;left:' + uk + "px;top:" + (ui.bottom + 8) + "px;padding:12px;background:hsl(var(--card) / 0.97);backdrop-filter:blur(10px);-webkit-backdrop-filter:blur(10px);", uh.appendChild(kQ("div", "text-xs uppercase tracking-wide text-muted-foreground", kP(kB("Open a link")))); const ul = document.createElement("input"); ul.type = "text", ul.spellcheck = false, ul.autocomplete = 'off', ul.placeholder = "https://unmatched.gg/…", ul.className = 'text-sm\x20text-foreground\x20outline-none', ul.style.cssText = "width:100%;margin-top:8px;padding:8px 10px;border-radius:8px;background:hsl(var(--secondary));border:1px solid rgba(255,255,255,.1);box-sizing:border-box;", uh.appendChild(ul); const um = kQ('div', "text-xs text-muted-foreground", kP(kB("Paste an invite or a lobby link. Press Enter."))); um.style.marginTop = '8px', uh.appendChild(um); const un = () => { const uo = mK(ul.value); if (!uo.ok) {
    uo.why && (um.textContent = uo.why, um.style.color = "hsl(var(--destructive))");
    ul.focus();
    return;
} mL(); if (!uo.ours)
    kG(kB("Opening in your browser") + '\x20—\x20' + uo.host); window.location.href = uo.href; }; ul.addEventListener("keydown", uo => { if (uo.key === 'Enter')
    uo.preventDefault(), un();
else
    uo.key === "Escape" && (uo.preventDefault(), mL()); }), ul.addEventListener("input", () => { um.textContent = kB("Paste an invite or a lobby link. Press Enter."), um.style.color = ''; }), document.body.appendChild(uh), ul.focus(), setTimeout(() => { const uo = up => { if (uh.contains(up.target) || up.target === ug || ug.contains(up.target))
    return; document.removeEventListener('mousedown', uo, true), mL(); }; document.addEventListener('mousedown', uo, true); }, 0); }, mN = () => { try {
    if (!S())
        return;
    const ug = document.querySelector("header");
    if (!ug)
        return;
    const uh = ug.querySelector('#nav-section\x20nav') || ug.querySelector('nav');
    if (!uh)
        return;
    const ui = uh.querySelector("a[href=\"/play\"]"), uj = ui ? ui.parentElement === uh ? ui : ui.closest('nav\x20>\x20*') : null;
    if (!uj)
        return;
    let uk = document.getElementById(mH);
    !uk && (uk = document.createElement('button'), uk.id = mH, uk.type = "button", uk.title = kB('Open\x20a\x20link'), uk.setAttribute("aria-label", uk.title), uk.className = "pow-nav-item whitespace-nowrap transition-all duration-200 text-foreground/80 hover:text-accent", uk.style.cssText = 'background:transparent;border:0;padding:0;margin:0;cursor:pointer;font:inherit;line-height:inherit;flex:0\x200\x20auto;', uk.innerHTML = "<i class=\"fa-solid fa-link mr-1\" style=\"pointer-events:none;\"></i><span class=\"md:hidden lg:inline\" style=\"pointer-events:none;\">" + kP(kB('Link')) + "</span>", uk.addEventListener("click", um => { um.preventDefault(), um.stopPropagation(), mM(uk); }));
    (uk.previousElementSibling !== uj || uk.parentElement !== uh) && uj.insertAdjacentElement("afterend", uk);
    const ul = getComputedStyle(uj).order;
    if (uk.style.order !== ul)
        uk.style.order = ul;
}
catch (um) { } }, mO = () => { try {
    if (!/^\/user\//.test(window.location.pathname || '')) {
        const uj = document.getElementById("pow-copy-profile");
        if (uj)
            uj.remove();
        return;
    }
    const ug = document.getElementById('userBannerContainer'), uh = ug && ug.querySelector(".absolute.top-3.right-3");
    if (!uh)
        return;
    let ui = document.getElementById('pow-copy-profile');
    !ui && (ui = document.createElement('button'), ui.id = 'pow-copy-profile', ui.type = "button", ui.setAttribute("aria-label", kB("Copy the link to this profile")), ui.className = 'inline-flex\x20items-center\x20justify-center\x20whitespace-nowrap\x20rounded-lg\x20text-sm\x20font-medium\x20ring-offset-background\x20transition-all\x20duration-200\x20focus-visible:outline-none\x20focus-visible:ring-2\x20focus-visible:ring-ring\x20focus-visible:ring-offset-2\x20active:scale-[0.98]\x20text-secondary-foreground\x20hover:bg-secondary/80\x20hover:shadow-md\x20size-8\x20backdrop-blur-sm\x20bg-secondary/80', ui.style.cssText = "border:0;cursor:pointer;font:inherit;", ui.innerHTML = "<i class=\"fas fa-link\" style=\"pointer-events:none;\"></i>", ui.addEventListener('click', uk => { uk.preventDefault(), uk.stopPropagation(); const ul = window.location.origin + window.location.pathname; navigator.clipboard.writeText(ul).then(() => kG("Copied")).catch(() => kG('Failed\x20to\x20copy')); }), ns(ui, kB('Copy\x20the\x20link\x20to\x20this\x20profile'), { 'below': true }));
    if (ui.parentElement !== uh)
        uh.appendChild(ui);
}
catch (uk) { } }, mP = /(^|\.)unmatched\.gg$/i, mQ = ug => { if (!ug)
    return false; const uh = (ug.tagName || '').toUpperCase(); return uh === "INPUT" || uh === 'TEXTAREA' || uh === "SELECT" || !!ug.isContentEditable; }, mR = () => window.location.origin + window.location.pathname, mS = ug => { const uh = String(ug || '').trim(); if (!uh || uh.length > 2048)
    return ''; const ui = uh.match(/https?:\/\/[^\s<>"']+/i); if (ui)
    try {
        const uj = new URL(ui[0]);
        if (!mP.test(uj.hostname))
            return '';
        return uj.origin + uj.pathname + uj.search;
    }
    catch (uk) {
        return '';
    } if (/^\/[A-Za-z0-9/_\-.%?=&]*$/.test(uh))
    return window.location.origin + uh; return ''; }; try {
    document.addEventListener("copy", ug => { try {
        if (mQ(document.activeElement))
            return;
        if (String(window.getSelection() || '').trim())
            return;
        if (!ug.clipboardData)
            return;
        ug.clipboardData.setData("text/plain", mR()), ug.preventDefault(), kG("Page link copied");
    }
    catch (uh) { } }), document.addEventListener("paste", ug => { try {
        if (mQ(document.activeElement))
            return;
        const uh = mS(ug.clipboardData && ug.clipboardData.getData("text/plain"));
        if (!uh)
            return;
        if (uh === mR() || uh === window.location.href)
            return;
        ug.preventDefault(), window.location.assign(uh);
    }
    catch (ui) { } });
}
catch (ug) { } const mT = () => { try {
    const uh = getComputedStyle(document.documentElement).getPropertyValue('--accent').trim(), ui = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(uh);
    if (!ui)
        return { 'h': 280, 's': 0.4 };
    let uj = parseFloat(ui[1]) % 360;
    if (uj < 0)
        uj += 360;
    return { 'h': uj, 's': parseFloat(ui[2]) / 100 };
}
catch (uk) {
    return { 'h': 280, 's': 0.4 };
} }, mU = (uh, ui) => { const uj = Math.max(0, Math.min(85, Math.round(ui * 100))), uk = Math.max(10, Math.min(80, uj)), ul = Math.round(uh), um = Math.round((uh + 18) % 360), un = Math.round((uh + 346) % 360); return { 'baseC': 'hsl(' + ul + '\x20' + uj + "% 9%)", 'gA': 'hsla(' + ul + ',' + uk + '%,36%,.55)', 'gB': "hsla(" + um + ',' + Math.min(88, uk + 8) + "%,31%,.5)", 'gC': "hsla(" + un + ',' + uk + '%,40%,.45)', 'gAs': 'hsla(' + ul + ',' + Math.min(92, uk + 20) + '%,58%,.95)', 'gBs': 'hsla(' + um + ',' + Math.min(92, uk + 22) + "%,62%,.9)", 'gCs': 'hsla(' + un + ',' + Math.min(92, uk + 20) + "%,60%,.85)" }; }, mV = (uh, ui) => { switch (uh) {
    case "AURORA": return { 'kf': "@keyframes powFxAurora{0%{background-position:0% 0%,100% 0%,50% 100%,0% 100%,0% 0%}100%{background-position:100% 60%,10% 90%,90% 10%,70% 30%,0% 0%}}", 'baseBg': 'background:radial-gradient(38%\x2048%\x20at\x2022%\x2030%,' + ui.gA + " 0%,transparent 60%),radial-gradient(44% 52% at 78% 26%," + ui.gB + '\x200%,transparent\x2062%),radial-gradient(50%\x2050%\x20at\x2060%\x2078%,' + ui.gC + " 0%,transparent 60%),radial-gradient(40% 46% at 32% 82%," + ui.gA + '\x200%,transparent\x2058%),' + ui.baseC + ";background-size:200% 200%,230% 220%,190% 210%,210% 200%,100% 100%;", 'anim': 'animation:powFxAurora\x2018s\x20ease-in-out\x20infinite\x20alternate;' };
    case 'BREATHING': return { 'kf': "@keyframes powFxBreathe{0%,100%{transform:scale(1)}50%{transform:scale(1.16)}}", 'baseBg': "background:radial-gradient(58% 58% at 50% 48%," + ui.gB + '\x200%,' + ui.gA + " 34%,transparent 72%)," + ui.baseC + ";background-size:100% 100%,100% 100%;", 'anim': 'transform-origin:center;animation:powFxBreathe\x206s\x20ease-in-out\x20infinite;' };
    case "WAVES": return { 'kf': '@keyframes\x20powFxWaveA{from{transform:translate3d(0,0,0)}to{transform:translate3d(-50%,0,0)}}@keyframes\x20powFxWaveB{from{transform:translate3d(-50%,0,0)}to{transform:translate3d(0,0,0)}}', 'baseBg': "background:" + ui.baseC + ';', 'anim': '', 'layers': ["width:200%;height:100%;background:linear-gradient(115deg,transparent 0%," + ui.gA + '\x2028%,transparent\x2054%);animation:powFxWaveA\x2013s\x20ease-in-out\x20infinite\x20alternate;', 'width:200%;height:100%;background:linear-gradient(245deg,transparent\x2012%,' + ui.gB + '\x2042%,transparent\x2072%);animation:powFxWaveB\x2013s\x20ease-in-out\x20infinite\x20alternate;'] };
    case "PARTICLES": return { 'kf': "@keyframes powFxDrift{from{transform:translate3d(0,0,0)}to{transform:translate3d(-510px,-510px,0)}}", 'baseBg': 'background:' + ui.baseC + ';', 'anim': '', 'layers': ['inset:-520px;background:radial-gradient(1.1px\x201.1px\x20at\x2082.4%\x203.8%,' + ui.gBs + " 50%,transparent 52%),radial-gradient(1.6px 1.6px at 43.4% 70.9%," + ui.gAs + " 50%,transparent 52%),radial-gradient(1.2px 1.2px at 37.4% 67.8%," + ui.gCs + " 50%,transparent 52%),radial-gradient(1.2px 1.2px at 30.2% 71.1%," + ui.gAs + " 50%,transparent 52%),radial-gradient(1.2px 1.2px at 54.3% 94.9%," + ui.gCs + '\x2050%,transparent\x2052%),radial-gradient(1.1px\x201.1px\x20at\x2084.1%\x2029.7%,' + ui.gBs + " 50%,transparent 52%),radial-gradient(1.1px 1.1px at 52.5% 70.9%," + ui.gAs + '\x2050%,transparent\x2052%),radial-gradient(1.2px\x201.2px\x20at\x2077.8%\x2022.8%,' + ui.gBs + '\x2050%,transparent\x2052%),radial-gradient(1.2px\x201.2px\x20at\x2023.6%\x2083.4%,' + ui.gAs + '\x2050%,transparent\x2052%),radial-gradient(1.2px\x201.2px\x20at\x2013.0%\x2054.4%,' + ui.gCs + '\x2050%,transparent\x2052%),radial-gradient(1.2px\x201.2px\x20at\x2029.2%\x2029.9%,' + ui.gAs + '\x2050%,transparent\x2052%),radial-gradient(1.6px\x201.6px\x20at\x2094.6%\x205.6%,' + ui.gCs + " 50%,transparent 52%),radial-gradient(1.6px 1.6px at 27.1% 1.6%," + ui.gBs + " 50%,transparent 52%),radial-gradient(1.6px 1.6px at 30.8% 93.0%," + ui.gCs + " 50%,transparent 52%),radial-gradient(1.5px 1.5px at 49.6% 15.2%," + ui.gBs + '\x2050%,transparent\x2052%),radial-gradient(1.6px\x201.6px\x20at\x2017.5%\x2063.5%,' + ui.gBs + " 50%,transparent 52%),radial-gradient(1.2px 1.2px at 26.1% 10.0%," + ui.gAs + '\x2050%,transparent\x2052%),radial-gradient(1.6px\x201.6px\x20at\x207.3%\x2096.0%,' + ui.gAs + " 50%,transparent 52%);background-size:510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px,510px 510px;animation:powFxDrift 42s linear infinite;"] };
    default: return { 'kf': '', 'baseBg': 'background:' + ui.baseC + ';', 'anim': '' };
} }, mW = 'pow-cursor-fx'; let mX = null, mY = null; const mZ = () => { try {
    return window.matchMedia('(prefers-reduced-motion:\x20reduce)').matches;
}
catch (uh) {
    return false;
} }, n0 = () => { const uh = ms('websiteModifiers') ? ml.websiteModifiers.subsettings || {} : {}; let ui = uh.cursorEffect && uh.cursorEffect.value || "NONE"; const uj = Math.max(0, Math.min(100, Number(uh.cursorIntensity && uh.cursorIntensity.value) || 0)) / 100, uk = Math.max(0, Math.min(100, Number(uh.backgroundParallax && uh.backgroundParallax.value) || 0)) / 100; if (mZ())
    ui = "NONE"; return { 'effect': ui, 'intensity': uj, 'parallax': mZ() ? 0 : uk }; }, n1 = () => { const uh = document.getElementById(mW); if (uh)
    uh.remove(); mX && (cancelAnimationFrame(mX), mX = null), mY = null, ['pow-bg-layer', "pow-bg-video", "pow-anim-bg"].forEach(ui => { const uj = document.getElementById(ui); if (uj)
    uj.style.removeProperty("--pow-par"); }); }, n2 = () => { try {
    const uh = document.createElement("div");
    uh.style.cssText = 'position:absolute;left:-9999px;color:hsl(var(--accent));', document.body.appendChild(uh);
    const ui = /rgba?\(([^)]+)\)/.exec(getComputedStyle(uh).color);
    uh.remove();
    if (ui)
        return ui[1].split(',').slice(0, 3).map(uj => parseInt(uj, 10)).join(',');
}
catch (uj) { } return "218,75,62"; }, n3 = () => { try {
    n1();
    const uh = n0();
    if (!ms('websiteModifiers'))
        return;
    if (uh.effect === 'NONE' && !uh.parallax)
        return;
    const ui = n2(), uj = document.createElement(uh.effect === "TRAIL" ? "canvas" : "div");
    uj.id = mW, uj.style.cssText = "position:fixed;top:0;left:0;width:100vw;height:100vh;z-index:-1;pointer-events:none;";
    if (uh.effect === 'NONE')
        uj.style.display = "none";
    document.body.prepend(uj), mY = { 'cfg': uh, 'rgb': ui, 'host': uj, 'x': innerWidth / 2, 'y': innerHeight / 2, 'sx': innerWidth / 2, 'sy': innerHeight / 2, 'vx': 0, 'vy': 0, 'px': innerWidth / 2, 'py': innerHeight / 2, 'seen': false, 'ctx': null, 'idle': 0 };
    if (uh.effect === 'TRAIL')
        n4();
    n7(), n8();
}
catch (uk) { } }, n4 = () => { const uh = mY; if (!uh || !uh.host || uh.host.tagName !== "CANVAS")
    return; const ui = Math.min(1, (window.devicePixelRatio || 1) * 0.5); uh.host.width = Math.max(1, Math.round(innerWidth * ui)), uh.host.height = Math.max(1, Math.round(innerHeight * ui)), uh.scale = ui, uh.ctx = uh.host.getContext('2d'); }, n5 = (uh, ui) => { const uj = mY; if (!uj)
    return; uj.x = uh, uj.y = ui, uj.sx = uh, uj.sy = ui, uj.px = uh, uj.py = ui, uj.vx = 0, uj.vy = 0, uj.seen = true; }; let n6 = false; const n7 = () => { if (n6)
    return; n6 = true, document.addEventListener("mousemove", uh => { _powBgPtrX = uh.clientX, _powBgPtrY = uh.clientY; if (!mY)
    return; if (!mY.seen)
    n5(uh.clientX, uh.clientY); mY.x = uh.clientX, mY.y = uh.clientY, mY.idle = 0, n8(); }, { 'passive': true }), window.addEventListener("resize", () => { mY && mY.cfg.effect === "TRAIL" && (n4(), n5(mY.x, mY.y)); }, { 'passive': true }), document.addEventListener("visibilitychange", () => { if (!document.hidden && mY)
    n5(mY.x, mY.y); }); }, n8 = () => { if (mX || !mY)
    return; mX = requestAnimationFrame(n9); }, n9 = () => { mX = null; const uh = mY; if (!uh)
    return; const ui = uh.cfg.effect === "TRAIL" ? 0.34 : 0.18; uh.vx = (uh.x - uh.sx) * ui, uh.vy = (uh.y - uh.sy) * ui, uh.sx += uh.vx, uh.sy += uh.vy; const uj = Math.min(60, Math.hypot(uh.vx, uh.vy)); if (uh.cfg.effect === 'TRAIL')
    nc(uh, uj);
else
    na(uh, uj); if (uh.cfg.parallax)
    nd(uh); const uk = uj < 0.15; uh.idle = uk ? uh.idle + 1 : 0; const ul = uh.cfg.effect === "TRAIL" ? 90 : 3; if (uh.idle < ul)
    n8(); }, na = (uh, ui) => { const { effect: uj, intensity: uk } = uh.cfg, ul = uh.host; if (uj !== "COMET")
    return; const um = 140 + 260 * uk, un = 1 + Math.min(2.2, ui / 9), uo = Math.atan2(uh.vy, uh.vx) * 180 / Math.PI; ul.style.mixBlendMode = '', ul.style.background = 'transparent'; if (!uh.blob) {
    const up = document.createElement('div');
    up.style.cssText = 'position:absolute;left:0;top:0;border-radius:50%;will-change:transform;mix-blend-mode:screen;', ul.appendChild(up), uh.blob = up;
} uh.blob.style.width = um + 'px', uh.blob.style.height = um + 'px', uh.blob.style.background = 'radial-gradient(circle\x20at\x2050%\x2050%,rgba(' + uh.rgb + ',' + (0.42 * uk).toFixed(3) + ") 0%,rgba(" + uh.rgb + ',' + (0.16 * uk).toFixed(3) + ')\x2040%,transparent\x2070%)', uh.blob.style.transform = 'translate(' + (uh.sx - um / 2).toFixed(1) + "px," + (uh.sy - um / 2).toFixed(1) + 'px)\x20rotate(' + uo.toFixed(1) + 'deg)\x20scaleX(' + un.toFixed(3) + ')'; }, nb = () => Math.hypot(innerWidth, innerHeight) / 3, nc = (uh, ui) => { const uj = uh.ctx; if (!uj)
    return; const uk = uh.scale || 0.5, ul = uh.host.width, um = uh.host.height; uj.globalCompositeOperation = "destination-out", uj.fillStyle = "rgba(0,0,0,0.085)", uj.fillRect(0, 0, ul, um); if (!uh.seen || Math.hypot(uh.sx - uh.px, uh.sy - uh.py) > nb()) {
    uh.px = uh.sx, uh.py = uh.sy;
    return;
} uj.globalCompositeOperation = "lighter"; const un = (2 + 10 * uh.cfg.intensity) * Math.min(1.8, 0.5 + ui / 14); uj.strokeStyle = "rgba(" + uh.rgb + ',' + (0.5 * uh.cfg.intensity).toFixed(3) + ')', uj.lineWidth = un * uk, uj.lineCap = "round", uj.lineJoin = "round", uj.beginPath(), uj.moveTo(uh.px * uk, uh.py * uk), uj.lineTo(uh.sx * uk, uh.sy * uk), uj.stroke(), uh.px = uh.sx, uh.py = uh.sy; }, nd = uh => { const ui = 26 * uh.cfg.parallax, uj = (uh.sx / innerWidth - 0.5) * -2 * ui, uk = (uh.sy / innerHeight - 0.5) * -2 * ui, ul = 1 + (2 * ui + 2) / Math.max(1, Math.min(innerWidth, innerHeight)), um = 'translate(' + uj.toFixed(1) + "px," + uk.toFixed(1) + "px) scale(" + ul.toFixed(4) + ')'; ['pow-bg-layer', "pow-bg-video", "pow-anim-bg"].forEach(un => { const uo = document.getElementById(un); if (!uo)
    return; uo.style.setProperty('--pow-par', um); }); }, ne = uh => { const ui = String(uh || '').replace('#', ''); if (!/^[0-9a-fA-F]{6}$/.test(ui))
    return null; const uj = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(lM(ui, true)); if (!uj)
    return null; let uk = parseFloat(uj[1]) % 360; if (uk < 0)
    uk += 360; return { 'h': uk, 's': parseFloat(uj[2]) / 100 }; }, nf = () => { try {
    const uh = document.getElementById("pow-anim-bg");
    if (uh)
        uh.remove();
    const ui = document.getElementById('pow-anim-bg-css');
    if (ui)
        ui.textContent = '';
    const uj = ms('websiteModifiers') ? ml.websiteModifiers.subsettings || {} : {}, uk = uj.backgroundType && uj.backgroundType.value || "DEFAULT";
    if (uk !== "ANIMATED")
        return;
    if (mB()) {
        document.body.style.background = "hsl(var(--background))";
        return;
    }
    const ul = document.createElement('div');
    ul.id = 'pow-anim-bg', ul.style.cssText = 'position:fixed;inset:0;z-index:-1;pointer-events:none;overflow:hidden;', document.body.prepend(ul);
    const um = uj.backgroundAnimation && uj.backgroundAnimation.value || 'PARTICLES', un = ne(uj.backgroundColorHexCode && uj.backgroundColorHexCode.value) || mT(), uo = mU(un.h, un.s), up = mV(um, uo);
    let uq = document.getElementById("pow-anim-bg-css");
    !uq && (uq = document.createElement("style"), uq.id = 'pow-anim-bg-css', (document.head || document.documentElement).appendChild(uq));
    let ur = up.kf + "#pow-anim-bg{" + up.baseBg + '}';
    up.layers && up.layers.length ? up.layers.forEach((us, ut) => { const uu = document.createElement("div"); uu.className = "pow-anim-layer", uu.style.cssText = "position:absolute;inset:0;pointer-events:none;" + us, ul.appendChild(uu); }) : ur += "#pow-anim-bg::before{content:\"\";position:absolute;inset:0;" + up.baseBg + up.anim + '}', ur += 'html[data-pow-idle=\x221\x22]\x20#pow-anim-bg::before,html[data-pow-idle=\x221\x22]\x20#pow-anim-bg\x20.pow-anim-layer{animation-play-state:paused!important}', uq.textContent = ur, ul.style.transform = "var(--pow-par, none)";
}
catch (us) { } }; let ng = false; const nh = () => { const uh = ng || document.hidden; try {
    const ui = document.documentElement;
    if (uh)
        ui.setAttribute("data-pow-idle", '1');
    else
        ui.removeAttribute('data-pow-idle');
}
catch (uj) { } try {
    const uk = document.getElementById('pow-bg-video');
    if (uk) {
        if (uh)
            uk.pause();
        else
            uk.play().catch(() => { });
    }
}
catch (ul) { } }, ni = () => { try {
    return !!(typeof GM_info === "object" && GM_info && GM_info.app);
}
catch (uh) {
    return false;
} }, nj = () => { try {
    document.addEventListener("visibilitychange", nh, { 'passive': true }), window.addEventListener('pow-focus', uh => { ng = !(uh && uh.detail), nh(); }, { 'passive': true });
    if (ni()) {
        window.addEventListener('blur', () => { ng = true, nh(); }, { 'passive': true }), window.addEventListener('focus', () => { ng = false, nh(); }, { 'passive': true });
        try {
            ng = !document.hasFocus();
        }
        catch (uh) { }
        setInterval(() => { let ui = ng; try {
            ui = !document.hasFocus();
        }
        catch (uj) { } ui !== ng && (ng = ui, nh()); }, 2000);
    }
    nh();
}
catch (ui) { } }, nk = () => { try {
    const uh = mT(), ui = ms('websiteModifiers') ? ml.websiteModifiers.subsettings || {} : {}, uj = ui.searchAnimation && ui.searchAnimation.value || 'AURORA', uk = mU(uh.h, uh.s), ul = mV(uj, uk);
    let um = document.getElementById("pow-lobby-accent");
    !um && (um = document.createElement("style"), um.id = "pow-lobby-accent", (document.head || document.documentElement).appendChild(um)), um.textContent = ul.kf + "#lobby #lobby-video{display:none!important}#lobby .lobby-overlay,#lobby #lobby-overlay-before,#lobby #lobby-overlay-after{display:none!important}#lobby::before{content:\"\";position:absolute;inset:0;z-index:0;pointer-events:none;border-radius:inherit;opacity:0;transition:opacity .5s ease;" + ul.baseBg + "}#lobby.in-queue::before{opacity:1;" + ul.anim + "}#lobby .bg-green-500,#lobby .bg-blue-500,#lobby .bg-blue-600{background-color:hsl(var(--accent))!important}#lobby .text-blue-500,#lobby .text-blue-400,#lobby .text-blue-600{color:hsl(var(--accent))!important}#lobby .border-blue-500,#lobby .border-blue-400{border-color:hsl(var(--accent))!important}#lobby .ring-blue-500,#lobby .ring-blue-400{--tw-ring-color:hsl(var(--accent))!important}#lobby [class*=\"shadow-blue\"]{box-shadow:0 0 15px 1px hsl(var(--accent))!important}";
}
catch (un) { } }, nl = (uh, ui) => { const uj = document.getElementById('pow-splash'); if (!uj)
    return; if (uh)
    uj.style.background = "hsl(" + uh + ')'; const uk = document.getElementById('pow-splash-acc'); if (uk)
    uk.style.color = ui; const ul = document.getElementById("pow-splash-logo"); ul && (ul.style.filter = "drop-shadow(0 0 32px " + ui + '6e)', ul.style.setProperty("--observer-logo-accent", jL(ui)), ul.style.setProperty("--observer-logo-shadow", jM(ui))); const um = document.getElementById("pow-splash-bar"); um && (um.style.background = 'linear-gradient(90deg,' + ui + ',' + ui + ')', um.style.boxShadow = '0\x200\x2018px\x20' + ui); }, nm = () => { try {
    const uh = getComputedStyle(document.documentElement), ui = uh.getPropertyValue("--background").trim();
    if (/^-?[\d.]+\s+[\d.]+%\s+[\d.]+%$/.test(ui))
        try {
            localStorage.setItem("pow_splash_bg", ui);
        }
        catch (uw) { }
    const uj = ms("websiteModifiers") ? ml.websiteModifiers.subsettings.accentHexColorCode.value || '' : '';
    if (mx(uj)) {
        const ux = uj.startsWith('#') ? uj : '#' + uj;
        document.documentElement.style.setProperty("--pow-accent", ux, "important");
        try {
            localStorage.setItem('pow_splash_accent', ux);
        }
        catch (uy) { }
        nl(ui, ux), jX();
        return;
    }
    const uk = uh.getPropertyValue("--accent").trim(), ul = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(uk);
    if (!ul)
        return;
    let um = parseFloat(ul[1]) % 360;
    if (um < 0)
        um += 360;
    const un = parseFloat(ul[2]) / 100, uo = parseFloat(ul[3]) / 100, up = (1 - Math.abs(2 * uo - 1)) * un, uq = up * (1 - Math.abs(um / 60 % 2 - 1)), ur = uo - up / 2;
    let us = 0, ut = 0, uu = 0;
    if (um < 60)
        us = up, ut = uq;
    else {
        if (um < 120)
            us = uq, ut = up;
        else {
            if (um < 180)
                ut = up, uu = uq;
            else {
                if (um < 240)
                    ut = uq, uu = up;
                else
                    um < 300 ? (us = uq, uu = up) : (us = up, uu = uq);
            }
        }
    }
    const uv = '#' + [us, ut, uu].map(uz => Math.round((uz + ur) * 255).toString(16).padStart(2, '0')).join('');
    document.documentElement.style.setProperty('--pow-accent', uv, "important");
    try {
        localStorage.setItem("pow_splash_accent", uv);
    }
    catch (uz) { }
    nl(ui, uv), jX();
}
catch (uA) { } }, nn = () => { try {
    const uh = document.getElementById("lobby");
    if (!uh)
        return;
    uh.querySelectorAll('#lobby-video,\x20video').forEach(ui => { if (ui.style.getPropertyValue("display") !== "none")
        ui.style.setProperty("display", "none", "important"); if (!ui.paused)
        try {
            ui.pause();
        }
        catch (uj) { } });
}
catch (ui) { } }, no = () => { try {
    if (unsafeWindow.__powLobbyVidObs)
        return;
    unsafeWindow.__powLobbyVidObs = true;
    let uh = null;
    const ui = () => { uh = null, nn(); }, uj = () => { if (uh)
        return; uh = setTimeout(ui, 60); };
    new kn(uj).observe(document.documentElement, { 'childList': true, 'subtree': true, 'attributes': true, 'attributeFilter': ["class"] }), nn();
}
catch (uk) { } }, np = () => { try {
    const uh = document.documentElement;
    if (ms('websiteModifiers')) {
        const ui = ml.websiteModifiers.subsettings || {}, uj = ui.accentHexColorCode?.['value'] || '', uk = ui.borderHexColorCode?.["value"] || '';
        if (mx(uj)) {
            const ul = lM(uj, true), um = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(ul);
            let un = ul;
            if (um)
                un = um[1] + '\x20' + um[2] + '%\x20' + Math.max(0, parseFloat(um[3]) - 14) + '%';
            const uo = uj.replace('#', ''), up = parseInt(uo.slice(0, 2), 16), uq = parseInt(uo.slice(2, 4), 16), ur = parseInt(uo.slice(4, 6), 16), us = 0.2126 * up + 0.7152 * uq + 0.0722 * ur < 140 ? "0 0% 100%" : "0 0% 8%";
            uh.style.setProperty('--accent', ul, "important"), uh.style.setProperty('--accent-dark', un, 'important'), uh.style.setProperty("--accent-foreground", us, "important"), uh.style.setProperty("--pow-accent", '#' + uo, "important");
            let ut = document.getElementById("pow-accent-override");
            !ut && (ut = document.createElement("style"), ut.id = "pow-accent-override", (document.head || uh).appendChild(ut)), ut.textContent = ":root, html, body, [data-theme] { --accent: " + ul + " !important; --accent-dark: " + un + '\x20!important;\x20--accent-foreground:\x20' + us + " !important; --pow-accent: #" + uo + " !important; }" + my;
        }
        else {
            uh.style.removeProperty('--accent'), uh.style.removeProperty('--accent-dark'), uh.style.removeProperty('--accent-foreground');
            const uu = document.getElementById("pow-accent-override");
            if (uu)
                uu.textContent = '';
        }
        if (mx(uk))
            uh.style.setProperty('--border', lM(uk, true), 'important');
        else
            uh.style.removeProperty('--border');
    }
    mC(), nm(), nk(), nr();
}
catch (uv) { } }, nq = () => { try {
    r9('', false), document.body.style.background = '';
}
catch (uh) { } }, nr = () => { try {
    ;
    ["pow-bg-video", 'pow-bg-layer', "pow-bg-tint", "pow-bg-overlay", "pow-anim-bg"].forEach(uk => { const ul = document.getElementById(uk); if (ul)
        ul.remove(); });
    const uh = document.getElementById("pow-anim-bg-css");
    if (uh)
        uh.textContent = '';
    const ui = ms('websiteModifiers') ? ml.websiteModifiers.subsettings || {} : {};
    let uj = ui.backgroundType && ui.backgroundType.value || 'DEFAULT';
    n3();
    if (!ms("websiteModifiers") || uj === "DEFAULT") {
        document.body.style.background = '';
        return;
    }
    if (uj === "ANIMATED") {
        document.body.style.background = '', nf();
        return;
    }
    if (uj === 'LIBRARY') {
        document.body.style.background = '';
        const uk = ui.backgroundId && ui.backgroundId.value || '', ul = uk ? km.backgrounds.find(uk) : null;
        if (ul) {
            r9(ul.url, ul.video);
            return;
        }
        if (!uk) {
            nq();
            return;
        }
        km.backgrounds.list().then(() => { const um = km.backgrounds.find(uk), un = ml.websiteModifiers && ml.websiteModifiers.subsettings; if (!un || !un.backgroundType || un.backgroundType.value !== "LIBRARY")
            return; if (um) {
            r9(um.url, um.video);
            return;
        } nq(); }).catch(() => { });
        return;
    }
    document.body.style.background = '';
}
catch (um) { } }; ms("customRoleColors") && lx.forEach(uh => { const ui = ml.customRoleColors.subsettings[lL(uh.name)].value; mx(ui) && (uh.customColor = ui); }); if (ms("websiteModifiers")) {
    const uh = ml.websiteModifiers.subsettings.accentHexColorCode.value, ui = ml.websiteModifiers.subsettings.borderHexColorCode.value;
    if (mx(uh)) {
        const uj = lM(uh, true), uk = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(uj);
        let ul = uj;
        uk && (ul = uk[1] + '\x20' + uk[2] + '%\x20' + Math.max(0, parseFloat(uk[3]) - 14) + '%');
        const um = uh.replace('#', ''), un = parseInt(um.slice(0, 2), 16), uo = parseInt(um.slice(2, 4), 16), up = parseInt(um.slice(4, 6), 16), uq = 0.2126 * un + 0.7152 * uo + 0.0722 * up < 140 ? "0 0% 100%" : '0\x200%\x208%', ur = document.documentElement;
        ur.style.setProperty("--accent", uj, 'important'), ur.style.setProperty("--accent-dark", ul, "important"), ur.style.setProperty("--accent-foreground", uq, "important"), ur.style.setProperty("--pow-accent", '#' + um, "important");
        let us = document.getElementById("pow-accent-override");
        !us && (us = document.createElement('style'), us.id = "pow-accent-override", document.head.appendChild(us)), us.textContent = ":root, html, body, [data-theme] { --accent: " + uj + '\x20!important;\x20--accent-dark:\x20' + ul + '\x20!important;\x20--accent-foreground:\x20' + uq + " !important; --pow-accent: #" + um + " !important; }" + my;
    }
    mx(ui) && document.documentElement.style.setProperty('--border', lM(ui, true), "important");
} mC(), nm(), nk(), no(), nj(), mG(), mN(), setInterval(() => { mG(), mN(), mO(); }, 250); const ns = (ut, uu, uv) => { const uw = () => typeof uu === 'function' ? String(uu() || '') : uu, ux = !!(uv && uv.below), uy = kQ("div", "z-[90] rounded-md border bg-popover px-2.5 py-1 text-xs text-popover-foreground", kP(uw())); uy.style.position = 'absolute', uy.style.maxWidth = 'min(20rem,\x2060vw)', uy.style.whiteSpace = 'normal', uy.style.lineHeight = "1.45", uy.id = "power-tooltip", uy.style.pointerEvents = 'none', uy.style.transform = 'translateX(-50%)', uy.style.zIndex = "2147483646", uy.style.background = 'hsl(var(--popover)\x20/\x200.9)', uy.style.backdropFilter = 'blur(10px)', uy.style.webkitBackdropFilter = 'blur(10px)', uy.style.transition = 'opacity\x20.14s\x20ease,\x20transform\x20.14s\x20cubic-bezier(.22,.61,.36,1)'; let uz = null, uA = false; const uB = uv && typeof uv.spot === "function" ? uv.spot : null, uC = uE => { const uF = uw(); if (!uF)
    return; uz && (clearTimeout(uz), uz = null); uA = true, uy.textContent = uF, document.querySelectorAll("#power-tooltip").forEach(uI => { if (uI !== uy)
    uI.remove(); }), document.body.appendChild(uy); const uG = uE || ut.getBoundingClientRect(), uH = uy.getBoundingClientRect().height; uy.style.top = (ux ? uG.bottom + window.scrollY + uG.height / 4 : uG.top + window.scrollY - uG.height / 2 - uH) + 'px', uy.style.left = uG.left + uG.width / 2 + 'px', uy.style.opacity = '0', uy.style.transform = "translateX(-50%)", void uy.offsetWidth, uy.style.opacity = '1'; }, uD = () => { uA = false; if (!uy.parentNode)
    return; uy.style.opacity = '0', uy.style.transform = "translateX(-50%)"; if (uz)
    clearTimeout(uz); uz = setTimeout(() => { uz = null; if (uy.parentNode)
    document.body.removeChild(uy); }, 150); }; if (uB) {
    ut.addEventListener("mousemove", uE => { const uF = uB(ut), uG = !!uF && uE.clientX >= uF.left && uE.clientX <= uF.right && uE.clientY >= uF.top && uE.clientY <= uF.bottom; if (uG && !uA)
        uC(uF);
    else {
        if (!uG && uA)
            uD();
    } }, { 'passive': true }), ut.addEventListener("mouseleave", uD);
    return;
} ut.addEventListener("mouseenter", () => uC(null)), ut.addEventListener('mouseleave', uD); }, nt = "data-pow-wr", nu = ["#E03131", '#F06543', "#F08C00", "#E3B505", '#B0C93B', "#69B34C", '#3FBFB0', "#4D96E8", "#A063E8", "#D65DE1"], nv = [46, 47, 48, 50, 52, 54, 56, 60, 65], nw = [25, 30, 34, 38, 42, 46, 50, 55, 62], nx = [0.65, 0.75, 0.85, 0.95, 1.05, 1.15, 1.25, 1.4, 1.6], ny = (ut, uu) => { const uv = uu || nv, uw = Number(ut) || 0; let ux = 0; while (ux < uv.length && uw >= uv[ux])
    ux++; return nu[ux]; }, nz = { 'wr': nv, 'hs': nw, 'kd': nx }, nA = ut => ut === nw ? 'hs' : ut === nx ? 'kd' : 'wr', nB = (ut, uu, uv) => { try {
    if (!ut)
        return ut;
    const uw = Number(uu);
    if (uu == null || uu === '' || !isFinite(uw))
        return ut.removeAttribute(nt), ut;
    ut.setAttribute(nt, nA(uv)), ut.style.setProperty("--pow-wr", ny(uw, uv));
}
catch (ux) { } return ut; }, nC = () => { try {
    let ut = document.getElementById("pow-wr-css");
    !ut && (ut = document.createElement('style'), ut.id = "pow-wr-css", (document.head || document.documentElement).appendChild(ut)), ut.textContent = ms("winrateColors") ? '[' + nt + "]{color:var(--pow-wr)!important}" : '';
}
catch (uu) { } }, nD = 'div,span,p,td,b,strong', nE = () => { try {
    if (!ms('winrateColors'))
        return;
    if (document.hidden)
        return;
    document.querySelectorAll(nD).forEach(ut => { if (ut.children.length)
        return; const uu = /^(\d{1,3}(?:\.\d+)?)\s*%$/.exec((ut.textContent || '').trim()); if (!uu)
        return; if (ut.hasAttribute(nt)) {
        ut.style.setProperty('--pow-wr', ny(uu[1], nz[ut.getAttribute(nt)]));
        return;
    } const uv = ut.parentElement; if (!uv)
        return; if (!/win\s*%|win\s*rate|winrate/i.test((uv.textContent || '').replace(/\s+/g, '\x20')))
        return; nB(ut, Number(uu[1])); });
}
catch (ut) { } }; let nF = null; const nG = () => { if (nF)
    return; nF = setTimeout(() => { nF = null, nE(); }, 250); }, nH = () => { try {
    if (unsafeWindow.__powWrObs)
        return;
    unsafeWindow.__powWrObs = true, new kn(nG).observe(document.documentElement, { 'childList': true, 'subtree': true }), setInterval(nG, 2000), document.addEventListener("visibilitychange", () => { if (!document.hidden)
        nG(); }, { 'passive': true });
}
catch (ut) { } }, nI = { 'textContent': '', 'width': 0, 'clickable': false, 'opensNewTab': false, 'uid': false, 'maxWidth': "3000em", 'verified': false }, nJ = (ut, uu = nI) => { const uv = uu.clickable || false, uw = uu.opensNewTab || false, ux = uu.uid || false, uy = uu.maxWidth || "3000em", uz = ma[ut.userId] || {}, uA = kQ('div', "flex flex-row items-center space-x-2"), uB = kQ('div', "flex items-center space-x-1"); uA.appendChild(uB); const uC = kQ("div", "whitespace-nowrap overflow-hidden text-ellipsis"); uC.style.cssText = nQ(ut), uC.style.maxWidth = uy; const uD = kQ(uv ? 'a' : "span", '', kP(ut.username)); uw && (uD.target = '_blank'); uD.href = '/user/' + ut.userId, uC.appendChild(uD), uB.appendChild(uC); ux && uB.appendChild(kQ('span', "text-xs text-slate-300", '#' + ut.userId)); uC.addEventListener("mouseenter", function uF() { setTimeout(() => { uD.scrollWidth > uC.clientWidth && ns(uC, ut.username); }, 0); }, { 'once': true }); if (ut.verified) {
    const uG = kQ('i', 'text-[#0f6eef]\x20text-[0.75rem]\x20fas\x20fa-check-circle');
    ns(uG, "Verified: " + ut.verified), uA.appendChild(uG);
} const uE = uz.badgeColors; return uE && mx(uE) && uA.querySelectorAll('.text-\x5c[\x5c#0f6eef\x5c]').forEach(uH => { uH.style.color = uE; }), uA; }; function nK(ut, uu, uv) { if (!ut || !uu)
    return; const uw = !!(uv && uv.spell); let ux = null; uw && (ux = kQ("div", "flex items-start gap-1.5 text-xs text-muted-foreground min-w-0"), ux.style.display = 'none', ut.appendChild(ux)); const uy = () => { try {
    if (ux)
        ux.remove();
}
catch (uz) { } }; try {
    km.leaks.mark(uu).then(uz => { if (!uz || !ut.isConnected) {
        uy();
        return;
    } const uA = (uz.labels || []).map(uD => uD && typeof uD.label === 'string' ? uD.label.trim() : '').filter(Boolean), uB = uA.length ? kB('Leaked\x20as') + ':\x20' + uA.join(',\x20') : kB("Named in a leak channel"); if (uw) {
        const uD = document.createElement('i');
        uD.className = "fas fa-user-secret", uD.style.cssText = 'font-size:.62rem;line-height:1rem;pointer-events:none;flex-shrink:0;', ux.appendChild(uD);
        const uE = kQ("span", '', kP(uB));
        uE.style.cssText = 'pointer-events:none;overflow-wrap:anywhere;line-height:1rem;', ux.appendChild(uE), ux.style.display = '';
        return;
    } const uC = document.createElement('i'); uC.className = 'fas\x20fa-user-secret\x20shrink-0', uC.style.cssText = "font-size:.85rem;color:hsl(var(--muted-foreground));cursor:help;", ns(uC, uB, { 'below': true }), ut.appendChild(uC); }).catch(uy);
}
catch (uz) {
    uy();
} } const nL = (ut, uu) => { if (!ms('userCards'))
    return; let uv, uw = null, ux = 0, uy = 0, uz = false, uA = false, uB = null, uC = null, uD = null, uE = 1; const uF = () => { if (!uv || !uv.parentElement)
    return; const uP = window.innerWidth, uQ = window.innerHeight, uR = 8, uS = 16, uT = uv.offsetWidth || 0, uU = uv.offsetHeight || 0; let uV = ux + uS; if (uV + uT + uR > uP)
    uV = ux - uS - uT; let uW = uy + uS; if (uW + uU + uR > uQ)
    uW = uy - uS - uU; uV = Math.max(uR, Math.min(uV, Math.max(uR, uP - uT - uR))), uW = Math.max(uR, Math.min(uW, Math.max(uR, uQ - uU - uR))), uv.style.transform = 'translate(' + Math.round(uV) + "px," + Math.round(uW) + "px) scale(" + uE + ')'; }, uG = () => { uB = null; if (uA || uD)
    return; uF(); }, uH = () => { if (!uB)
    uB = requestAnimationFrame(uG); }, uI = () => { let uP = uw.stats.filter(vi => vi?.['matchCount'] > 0 && vi.game === lA.CSGO), uQ = uw.stats.filter(vi => vi?.['matchCount'] > 0 && vi.game === lA.CS2), uR = uP.length > 0 || uQ.length > 0; const uS = ly.find(vi => vi.avatarBorderId === uw.user.avatarBorderId); uv = kQ("div", "z-[50] rounded-xl border border-white/10 bg-card/95 backdrop-blur-md text-card-foreground shadow-2xl overflow-hidden px-6 py-4"), uv.id = 'power-stats'; !ml.userCards.subsettings.interactable.value && (uv.style.pointerEvents = "none"); const uT = kQ("div", "flex flex-row space-x-4 items-center"); uv.appendChild(uT); const uU = kQ('div', "relative"); uT.appendChild(uU); const uV = kQ("div", "relative border aspect-square rounded-xs " + (uw.user.isOnline ? 'border-user-online' : 'border-muted')); uU.appendChild(uV); if (!!uS && !!(uw.user != null && uw.user.avatarBorderId) && (uw.user.ownsAvatarBorder || nO(uw.user, lE.CustomUsernameColor) && uS.canBePurchased)) {
    const vi = kQ('div', "absolute top-0 left-0 right-0 bottom-0 z-10");
    uV.appendChild(vi);
    const vj = kQ("img", 'inline-block\x20scale-[1.135]\x20pointer-events-none\x20select-none');
    vj.setAttribute('draggable', 'false'), vj.setAttribute("src", '/assets/borders/avatar/animated/' + uS.borderImage + '.png'), vi.appendChild(vj);
    const vk = kQ('div', "absolute scale-105 blur-[0.25rem] opacity-50 -z-10 top-0 left-0 right-0 bottom-0");
    vi.appendChild(vk);
    const vl = kQ("img", 'inline-block\x20scale-110\x20rounded-sm\x20pointer-events-none\x20select-none');
    vl.setAttribute("draggable", 'false'), vl.setAttribute("src", '/assets/borders/avatar/animated/' + uS.borderImage + ".png"), vk.appendChild(vl);
} const uW = kQ("div", "relative aspect-square rounded-xs scale-1 bg-[#242424]"); uV.appendChild(uW); const uX = kQ('span', 'flex\x20h-10\x20w-10\x20shrink-0\x20overflow-hidden\x20relative\x20rounded-xs'); uW.appendChild(uX); const uY = kQ('img', 'aspect-square\x20h-full\x20w-full'); uY.setAttribute("src", uw.user.avatar ? 'https://' + window.location.host + '/api/' + uw.user.avatar : "https://" + window.location.host + "/api/avatars/user/default.png"), uX.appendChild(uY); const uZ = kQ("div", "flex flex-col min-w-0 flex-1"); uT.appendChild(uZ); const v0 = kQ('div', "flex items-center gap-1.5 min-w-0"); uZ.appendChild(v0); const v1 = nJ(uw.user, { 'clickable': true, 'opensNewTab': true, 'uid': true, 'maxWidth': "10em" }); v0.appendChild(v1); const v2 = kQ("span", "text-xs text-muted-foreground truncate", nN(uw.user).name); uZ.appendChild(v2); const v3 = kS(uw.registerDate); if (v3)
    uZ.appendChild(v3); nK(uZ, uw.user && uw.user.userId, { 'spell': true }); if (uw.bans && uw.bans.length) {
    const vm = kQ("div", 'flex\x20items-center\x20gap-1.5\x20text-xs\x20font-semibold', '<i\x20class=\x22fas\x20fa-ban\x22\x20style=\x22font-size:.62rem;pointer-events:none;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kB(uw.bans[0].permanent ? "Permanently banned" : "Temporarily banned") + "</span>");
    vm.style.color = "#ff6b6b", uZ.appendChild(vm);
} const v4 = tc(uw.user && uw.user.userId, uw.user && uw.user.username); if (v4)
    uZ.appendChild(v4); const v5 = kQ('div', "shrink-0 w-[1px] h-12 bg-border"); uT.appendChild(v5); const v6 = kQ('div', "flex flex-col text-sm shrink-0"); uT.appendChild(v6); const v7 = kQ("div", "flex gap-2"); v6.appendChild(v7); const v8 = kQ('span', 'font-bold', 'K/D:'); v8.style.color = '#ffffff', v7.appendChild(v8); const v9 = kQ("span", '', 'N/A'); v9.style.color = "rgba(200,200,215,0.65)", v7.appendChild(v9); const va = kQ('div', "flex gap-2"); v6.appendChild(va); const vb = kQ("span", "font-bold", 'MMR:'); vb.style.color = "#ffffff", va.appendChild(vb); const vc = kQ("span", '', 'N/A'); vc.style.color = "rgba(200,200,215,0.65)", va.appendChild(vc); const vd = kQ("div", 'flex\x20gap-2\x20items-center'); vd.setAttribute("data-pow-gm-server", "profile"), v6.appendChild(vd); const ve = kQ("div", "pow-gm-server-pill"); ve.innerHTML = l7('', '\x27Server:\x20...\x27'), vd.appendChild(ve); const vf = uw.stats || uw.data || [], vg = l1(uw.user.userId, vf); if (vg.length) {
    const vn = { ...vg[0], 'count': l6(vg[0]) };
    ve.innerHTML = l7(vn.name, vn.count);
} ; ((async () => { try {
    const vo = { 'data': vf };
    let vp = kX(kW(vo));
    if (!vp.length)
        vp = l3(vo, 3);
    l2(uw.user.userId, vf, vp);
    let vq = vp[0];
    if (!vq) {
        vd.remove();
        return;
    }
    vq = { ...vq, 'count': l6(vq) }, ve.innerHTML = l7(vq.name, vq.count);
}
catch {
    vd.remove();
} })()); if (uR) {
    let vo = 0, vp = 0, vq = 0;
    uw.data.forEach(vs => { vo += vs.elo, vp += vs.enemyKills || 0, vq += vs.deaths || 0; }), vo = vo / uw.data.length;
    const vr = vq > 0 ? vp / vq : vp;
    vc.textContent = uR ? '~' + Math.round(vo) : "N/A", v9.textContent = uR ? '~' + vr.toFixed(2) : "N/A", nB(v9, uR ? vr : null, nx);
} function vh(vs, vt) { if (vs.length > 0) {
    const vu = kQ('h3', "text-sm font-semibold text-muted-foreground", vt);
    uv.appendChild(vu);
    const vv = kQ('div', 'mt-2\x20mb-2\x20flex\x20flex-col');
    vv.style.cssText = 'gap:8px;', uv.appendChild(vv), vs.forEach(vw => { const vx = kQ("div", "flex flex-row space-x-4 items-center justify-between bg-secondary/30 border border-white/5 rounded-lg px-4 py-2"); vv.appendChild(vx); const vy = kQ('div', "flex flex-row w-16"); vx.appendChild(vy); const vz = kQ("img", 'size-8'); vz.setAttribute("src", "https://" + window.location.hostname + '/assets/ranks/' + vw.rank + ".png"), vy.appendChild(vz); const vA = kQ('img', "size-8"); vA.setAttribute("src", "https://" + window.location.hostname + '/assets/levels/new/' + vw.level + '.png'), vy.appendChild(vA); const vB = kQ('a', "text-xl font-bold transition-all", vw.gamemodeName); vB.style.cssText = "color:#ffffff;", vB.target = "_blank", vB.href = '/user/' + uw.user.userId + '/stats/' + vw.game + '/' + vw.gamemodeId + '/0', vx.appendChild(vB), vx.appendChild(kQ("div")); const vC = kQ("div", "flex flex-col items-start text-sm"); vx.appendChild(vC); const vD = kQ("div", "font-bold text-muted-foreground", "Matches"); vC.appendChild(vD); const vE = kQ('div', "font-bold text-foreground", vw.matchCount); vC.appendChild(vE); const vF = kQ('div', "flex flex-col items-start text-sm"); vx.appendChild(vF); const vG = kQ('div', "font-bold text-muted-foreground", "Win %"); vF.appendChild(vG); const vH = nB(kQ('div', "font-bold text-accent", vw.winRate + '%'), vw.winRate); vF.appendChild(vH); });
} } if (uR && ml.userCards.subsettings.showStats.value) {
    const vs = kQ("div", "shrink-0 h-[1px] w-full my-4 bg-border");
    uv.appendChild(vs), vh(uP, 'CS:GO'), vh(uQ, 'CS2');
} ; return ((async () => { try {
    const vt = [...uw.stats || []], vu = [...new Set(vt.filter(vE => vE?.["matchCount"] > 0).map(vE => vE.gamemodeId))];
    if (vu.length === 0)
        return;
    const vv = await Promise.all(vu.map(vE => lJ.getGamemodeStatsOverall(vE, uw.user.userId))), vw = vv.map(vE => vE.maps), vx = l4(vv.map(vE => vE.ov), vu.length);
    vx != null && uR && (v9.textContent = '~' + vx.toFixed(2), nB(v9, vx, nx));
    const vy = {};
    vw.forEach(vE => { if (!vE || !vE.topMaps)
        return; vE.topMaps.forEach(vF => { const vG = vF.cleanMapName || vF.mapName || vF.map || vF.name; if (!vG)
        return; const vH = Number(vF.matchesPlayed ?? vF.matchCount ?? vF.matches ?? vF.played ?? 0) || 0, vI = typeof vF.winRate === 'number' ? vF.winRate : typeof vF.winrate === 'number' ? vF.winrate : null; if (!vy[vG])
        vy[vG] = { 'mapName': vG, 'matches': 0, 'winSum': 0, 'winN': 0 }; const vJ = vy[vG]; vJ.matches += vH; if (vI != null) {
        const vK = vH > 0 ? vH : 1;
        vJ.winSum += vI * vK, vJ.winN += vK;
    } }); });
    const vz = Object.values(vy).sort((vE, vF) => vF.matches - vE.matches || vF.winN - vE.winN).slice(0, 3);
    if (vz.length === 0)
        return;
    const vA = kQ("div", 'shrink-0\x20h-[1px]\x20w-full\x20my-4\x20bg-border');
    uv.appendChild(vA);
    const vB = kQ('h3', 'text-sm\x20font-semibold\x20text-muted-foreground\x20mb-3', "Top Maps");
    uv.appendChild(vB);
    const vC = kQ('div', "flex flex-col gap-3"), vD = ["bg-yellow-500/20 text-yellow-400", "bg-gray-400/20 text-gray-300", "bg-amber-700/20 text-amber-600"];
    vz.forEach((vE, vF) => { const vG = vE.mapName, vH = vG.includes('/') ? vG.split('/').pop() : vG, vI = vE.matches || 0, vJ = vE.winN > 0 ? Math.round(vE.winSum / vE.winN) : null, vK = kQ("div", 'flex\x20items-center\x20gap-3\x20p-3\x20rounded-lg\x20transition-all\x20bg-secondary/30\x20border\x20border-white/5\x20hover:bg-secondary/50\x20hover:border-white/10'), vL = kQ("div", "flex-shrink-0 w-8 h-8 rounded-full flex items-center justify-center font-bold text-sm " + (vD[vF] || vD[2]), '#' + (vF + 1)), vM = kQ('div', "flex-shrink-0 w-16 h-10 rounded overflow-hidden"), vN = document.createElement('img'); vN.className = "w-full h-full object-cover", vN.setAttribute('draggable', 'false'), vN.src = "https://" + window.location.hostname + "/assets/maps/" + vH + ".jpg", vN.onerror = function () { !this._tried2 ? (this._tried2 = true, this.src = 'https://' + window.location.hostname + "/assets/maps/" + vH + ".png") : (this.style.display = 'none', vM.style.background = "hsl(var(--secondary))"); }, vM.appendChild(vN); const vO = kQ("div", "flex-1 min-w-0"); vO.appendChild(kQ('div', 'font-semibold\x20text-sm\x20truncate', kP(vH))); const vP = kQ("div", 'flex\x20items-center\x20gap-2\x20text-xs\x20text-muted-foreground'); if (vI > 0)
        vP.appendChild(kQ("span", '', vI + (vI === 1 ? " Match" : '\x20Matches'))); if (vJ != null)
        vP.appendChild(nB(kQ('span', "text-accent font-semibold", vJ + '%'), vJ)); vO.appendChild(vP), vK.appendChild(vL), vK.appendChild(vM), vK.appendChild(vO), vC.appendChild(vK); }), uv.appendChild(vC);
    try {
        uK();
    }
    catch (vE) { }
}
catch (vF) { } })()), uv; }, uJ = () => { uD && (clearTimeout(uD), uD = null, uz = false); !uv && (uv = uI()); if (!uv.parentElement)
    document.body.appendChild(uv); document.querySelectorAll("#power-stats").forEach(uP => { if (uP !== uv)
    uP.remove(); }), uv.relatedNode = ut, uK(), document.body.addEventListener('mousemove', uL); }, uK = () => { if (!uv || !ut)
    return; uv.style.position = "fixed", uv.style.left = '0', uv.style.top = '0', uv.style.zIndex = '2147483645', uv.style.willChange = 'transform,\x20opacity', !uz ? (uz = true, uv.style.transition = 'none', uE = 0.94, uv.style.opacity = '0', uF(), void uv.offsetWidth, uv.style.transition = 'transform\x20.14s\x20cubic-bezier(.22,.61,.36,1),\x20opacity\x20.16s\x20ease', uE = 1, uv.style.opacity = '1', uF()) : uH(); }, uL = uP => { ux = uP.clientX, uy = uP.clientY; const uQ = uT => { if (!uT)
    return false; const uU = uT.getBoundingClientRect(); return uU.width > 0 && ux >= uU.left && ux <= uU.right && uy >= uU.top && uy <= uU.bottom; }, uR = !!(uv && uv.relatedNode) && uQ(uv.relatedNode), uS = uQ(uv); uA = uS && !uR; if (uS || uR) {
    uC && (clearTimeout(uC), uC = null);
    if (uv && !uv.parentElement)
        document.body.appendChild(uv);
    if (!uA)
        uH();
}
else
    !uC && (uC = setTimeout(() => { uC = null, uM(); }, 150)); }, uM = () => { uC && (clearTimeout(uC), uC = null); uB && (cancelAnimationFrame(uB), uB = null); document.body.removeEventListener("mousemove", uL), uA = false; if (uv && uv.parentElement) {
    const uP = uv;
    uP.style.transition = "transform .14s cubic-bezier(.22,.61,.36,1), opacity .16s ease", uP.style.opacity = '0', uE = 0.94;
    try {
        uF();
    }
    catch (uQ) { }
    if (uD)
        clearTimeout(uD);
    uD = setTimeout(() => { uD = null; try {
        if (uP.parentElement)
            document.body.removeChild(uP);
    }
    catch (uR) { } uP.relatedNode = null, uz = false; }, 180);
}
else {
    if (uv)
        uv.relatedNode = null;
    uz = false;
} }, uN = async (uP) => { if (!ms("userCards"))
    return; ut.isHovering = true; uP && (ux = uP.clientX, uy = uP.clientY); if (uv?.["relatedNode"] === ut) {
    uK();
    return;
} const uQ = () => { if (!ut.isHovering)
    return; uJ(uw); }; if (uw)
    uQ(uw);
else {
    const uR = await lJ.getUserById(uu);
    uR.data = await lJ.getUserStatsById(uR.user.userId), uR.mapStats = [], uw = uR, uQ();
} }, uO = () => { ut.isHovering = false; }; ut.addEventListener("mouseover", uN), ut.addEventListener("mouseout", uO); }, nM = ut => lx.some(uu => ut?.['roles']?.["includes"](uu.id) && uu.isPrivileged); function nN(ut) { const uu = { 'id': 0, 'name': "Free", 'description': "Free", 'badge': 'Member.png', 'renderOrder': 0, 'customColor': "#fff", 'customCss': '', 'isPrivileged': false, 'isPaid': false }; let uv = uu; return ut && Array.isArray(ut.roles) && ut.roles.forEach(uw => { const ux = lx ? lx.find(uy => uy.id === uw) : null; ux && ux.renderOrder && ux.renderOrder > uv.renderOrder && (uv = ux); }), uv; } const nO = (ut, uu) => { if (!ut)
    return false; const uv = lx == null ? void 0 : lx.filter(uw => ut.roles.includes(uw.id)).map(uw => uw.permissions).flat() ?? []; return uv.push(...ut.permissions ?? []), uv.includes(uu) || uv.includes(lE.Superadmin); }, nP = ut => { if (typeof ut !== "string")
    return ''; const uu = ut.trim(); if (!mx(uu))
    return ''; return uu.charAt(0) === '#' ? uu : '#' + uu; }; function nQ(ut) { const uu = nO(ut, lE.CustomUsernameColor) && !nM(ut) ? ut == null ? void 0 : ut.customColor ?? nN(ut).customColor ?? "#fff" : nN(ut).customColor ?? "#fff", uv = nP(uu) || '#fff', uw = nN(ut).customCss + ("color: " + uv + ';'); if (ma[ut.userId]) {
    const ux = ma[ut.userId];
    if (ux.usernameCss?.["length"] > 0)
        return ux.usernameCss;
} return uw; } const nR = String.fromCharCode(30); let nS; const nT = { 'matchId': "00000000-0000-0000-0000-000000000000", 'type': 0, 'playerCount': 0, 'au': null, 'textContent': '' }, nU = { 'announceMatchData': {}, 'currentUserData': {}, 'lobbyData': {}, 'matchData': {}, 'preMatchData': {}, 'matchmakingData': nT }; let nV = nU, nW = false; const nX = (ut, uu) => { return ut.setAttribute("style", uu), ut; }, nY = Object.freeze({ 'removeMenu': ut => { void ut, document.querySelectorAll('[data-pw-sub]').forEach(uv => { try {
        if (uv.__powFlush)
            uv.__powFlush();
    }
    catch (uw) { } }); const uu = document.getElementById('power-window'); k8(uu), ka(uu); if (uu) {
        if (uu.__powClosing)
            return;
        uu.__powClosing = true, uu.style.transition = 'opacity\x20.15s\x20cubic-bezier(.4,0,1,1),\x20transform\x20.15s\x20cubic-bezier(.4,0,1,1)', uu.style.opacity = '0', uu.style.transform = "scale(.95)", setTimeout(() => { document.querySelectorAll('[id^=\x22power\x22]').forEach(uv => uv.remove()); }, 160);
        return;
    } document.querySelectorAll("[id^=\"power\"]").forEach(uv => uv.remove()); } }), nZ = ut => { ut.premiumLobby = true, ut.forcePremium = true; ut.users && ut.users.forEach(uu => { uu.isPaid = true, uu.isPrivileged = true, uu.permissions = lG(uu.permissions); }); nV.lobbyData = ut; if (ut.users?.['length'] >= 2)
    nV._partySnapshot = new Set(ut.users.map(uu => String(uu.userId))); }, o0 = ut => { nV.currentUserData = { ...ut }, ut.isPaid = true, ut.isPrivileged = true, ut.permissions = lG(ut.permissions); ut.user && (ut.user.isPaid = true, ut.user.isPrivileged = true, ut.user.permissions = lG(ut.user.permissions)); ut.userWrapper && (ut.userWrapper.isPaid = true, ut.userWrapper.isPrivileged = true, ut.userWrapper.permissions = lG(ut.userWrapper.permissions)); if (ms('profileModifiers')) {
    const { verifiedName: uu, border: uv, role: uw } = ml.profileModifiers.subsettings;
    uu?.['value']?.["length"] > 0 && (ut.verified = uu.value, ut.user && (ut.user.verified = uu.value), ut.userWrapper && (ut.userWrapper.verified = uu.value));
    if (uv?.["value"] !== 'NONE') {
        const ux = lC[uv.value];
        ux && (ut.avatarBorderId = ux, ut.user && (ut.user.avatarBorderId = ux, ut.user.ownsAvatarBorder = true), ut.userWrapper && (ut.userWrapper.avatarBorderId = ux, ut.userWrapper.ownsAvatarBorder = true));
    }
    if (uw?.['value'] !== "NONE") {
        const uy = lB[uw.value];
        uy && (ut.roles = [uy], ut.user && (ut.user.roles = [uy]), ut.userWrapper && (ut.userWrapper.roles = [uy]));
    }
} }, o1 = ut => { ut.isPaid = true, ut.isPrivileged = true, ut.permissions = lG(ut.permissions); ut.user && (ut.user.isPaid = true, ut.user.isPrivileged = true, ut.user.permissions = lG(ut.user.permissions)); ut.userWrapper && (ut.userWrapper.isPaid = true, ut.userWrapper.isPrivileged = true, ut.userWrapper.permissions = lG(ut.userWrapper.permissions)); if (ms("profileModifiers")) {
    const { verifiedName: uu, border: uv, role: uw } = ml.profileModifiers.subsettings;
    uu?.["value"]?.['length'] > 0 && (ut.verified = uu.value, ut.user && (ut.user.verified = uu.value));
    if (uv?.["value"] !== "NONE") {
        const ux = lC[uv.value];
        ux && (ut.avatarBorderId = ux, ut.user && (ut.user.avatarBorderId = ux, ut.user.ownsAvatarBorder = true));
    }
    if (uw?.["value"] !== "NONE") {
        const uy = lB[uw.value];
        uy && (ut.roles = [uy], ut.user && (ut.user.roles = [uy]));
    }
} }, o2 = ut => { ut.invisible = 0, ut.userList?.["forEach"](uu => uu.public = true); }; function o3() { const ut = unsafeWindow.XMLHttpRequest; if (ut._gsPatched)
    return; unsafeWindow.XMLHttpRequest = function () { const uu = new ut(), uv = uu.open, uw = uu.send; return uu.send = function (ux) { uu.addEventListener("load", () => { if (uu.readyState !== 4 || uu.status !== 200 || !uu.responseText)
    return; try {
    const uy = this._url || '', uz = uy.split('?')[0], uA = uC => { const uD = JSON.parse(uu.responseText); uC(uD), Object.defineProperty(uu, "responseText", { 'writable': true, 'configurable': true, 'value': JSON.stringify(uD) }); };
    if (uy.includes('/api/lobby'))
        uA(nZ);
    if (uy.includes('/api/matchmaking/live/'))
        nV.matchmakingData = JSON.parse(uu.responseText);
    if (uy.includes('/api/pre-match/'))
        nV.preMatchData = JSON.parse(uu.responseText);
    const uB = lI();
    if (uB && uz.endsWith('/api/user/' + uB + "/full"))
        uA(o0);
    if (uB && uz.endsWith("/api/user/" + uB))
        uA(o1);
    if (ms('trueStatus') && uz.endsWith('/api/user/list/online/full'))
        uA(o2);
}
catch { } }), uw.apply(uu, arguments); }, uu.open = function (ux, uy) { this._url = uy; const uz = lj(uy); if (uz === "yes" || uz === 'wait') {
    const uA = uu.setRequestHeader;
    uu.setRequestHeader = function (uB, uC) { if (String(uB).toLowerCase() === 'authorization')
        return; return uA.call(uu, uB, uC); };
} return uv.apply(uu, arguments); }, uu; }, unsafeWindow.XMLHttpRequest.prototype = ut.prototype; for (const uu of ["UNSENT", 'OPENED', 'HEADERS_RECEIVED', "LOADING", "DONE"]) {
    try {
        unsafeWindow.XMLHttpRequest[uu] = ut[uu];
    }
    catch (uv) { }
} ut._gsPatched = true; } function o4() { const ut = unsafeWindow.fetch; if (!ut || ut._gsPatched)
    return; const uu = async function (uv, uw) { const ux = typeof uv === "string" ? uv : uv instanceof URL ? uv.toString() : uv && uv.url || '', uy = ux.split('?')[0]; if (window.location.hostname === "localhost" && ux.includes("/api/")) {
    const uB = ux.startsWith('http') ? ux.replace(/https?:\/\/localhost:3000/, 'https://unmatched.gg') : "https://unmatched.gg" + ux;
    return new Promise((uC, uD) => { const uE = {}; uw && uw.headers && (uw.headers instanceof Headers ? uw.headers.forEach((uF, uG) => uE[uG] = uF) : Object.assign(uE, uw.headers)), GM_xmlhttpRequest({ 'method': uw?.["method"] || 'GET', 'url': uB, 'headers': uE, 'data': uw?.["body"], 'onload': async function (uF) { const uG = new Headers(), uH = uF.responseHeaders.split('\x0d\x0a'); uH.forEach(uJ => { const uK = uJ.split(':\x20'); uK.length >= 2 && uG.append(uK[0], uK.slice(1).join(':\x20')); }); const uI = new Response(uF.responseText, { 'status': uF.status, 'statusText': uF.statusText, 'headers': uG }); if (uF.status >= 200 && uF.status < 300)
            try {
                const uJ = lI(), uK = async (uL) => { let uM; try {
                    uM = JSON.parse(uF.responseText);
                }
                catch {
                    return uI;
                } try {
                    uL(uM);
                }
                catch { } return new Response(JSON.stringify(uM), { 'status': uF.status, 'statusText': uF.statusText, 'headers': uG }); };
                if (ux.includes("/api/lobby")) {
                    uC(await uK(nZ));
                    return;
                }
                if (uJ && uy.endsWith("/api/user/" + uJ + "/full")) {
                    uC(await uK(o0));
                    return;
                }
                if (uJ && uy.endsWith("/api/user/" + uJ)) {
                    uC(await uK(o1));
                    return;
                }
            }
            catch (uL) { } uC(uI); }, 'onerror': function (uF) { uD(new Error('GM\x20Network\x20Error')); } }); });
} let uz = lj(ux); uz === 'wait' && (await lh(), uz = lj(ux)); if (uz === "yes")
    try {
        uw = uw || {};
        const uC = new Headers(uw.headers || typeof uv !== 'string' && uv && uv.headers || {});
        uC.delete("authorization"), uw.headers = uC;
    }
    catch { } const uA = await ut.call(this, uv, uw); try {
    if (!uA.ok)
        return uA;
    const uD = lI(), uE = async (uF) => { const uG = await uA.clone().text(); let uH; try {
        uH = JSON.parse(uG);
    }
    catch {
        return uA;
    } try {
        uF(uH);
    }
    catch { } return new Response(JSON.stringify(uH), { 'status': uA.status, 'statusText': uA.statusText, 'headers': uA.headers }); };
    if (ux.includes("/api/lobby"))
        return await uE(nZ);
    else {
        if (ux.includes("/api/matchmaking/live/"))
            uA.clone().json().then(uF => nV.matchmakingData = uF).catch(() => { });
        else
            ux.includes("/api/pre-match/") && uA.clone().json().then(uF => nV.preMatchData = uF).catch(() => { });
    }
    if (uD && uy.endsWith('/api/user/' + uD + '/full'))
        return await uE(o0);
    if (uD && uy.endsWith("/api/user/" + uD))
        return await uE(o1);
    if (ms("trueStatus") && uy.endsWith('/api/user/list/online/full'))
        return await uE(o2);
}
catch { } return uA; }; uu._gsPatched = true, unsafeWindow.fetch = uu; } const o5 = () => { let ut = 0, uu = 0, uv = null, uw = [], ux = null, uy = null, uz = null, uA = null, uB = 0, uC = null, uD = ''; const uE = new Set(), uF = new Set(), uG = "pendingMatches", uH = 15 * 60 * 1000, uI = 40, uJ = () => { try {
    const vq = lR.get(uG, {});
    return vq && typeof vq === "object" ? vq : {};
}
catch (vr) {
    return {};
} }, uK = vq => { try {
    lR.set(uG, vq);
}
catch (vr) { } }, uL = vq => { const vr = Date.now(); for (const vt of Object.keys(vq)) {
    const vu = vq[vt];
    if (!vu || typeof vu.at !== "number" || vr - vu.at > uH)
        delete vq[vt];
} const vs = Object.keys(vq); if (vs.length > uI) {
    vs.sort((vv, vw) => (vq[vv].at || 0) - (vq[vw].at || 0));
    for (const vv of vs.slice(0, vs.length - uI))
        delete vq[vv];
} return vq; }, uM = (vq, vr, vs) => { const vt = uL(uJ()); vt[String(vq)] = { 'players': vr, 'game': vs, 'at': Date.now() }, uK(vt); }, uN = () => { const vq = window.location.pathname.match(/\/(?:pre-match|veto|match)\/([a-f0-9-]{36})/i); if (vq)
    return vq[1]; try {
    const vr = nV.preMatchData && nV.preMatchData.matchId;
    return vr ? String(vr) : '';
}
catch (vs) {
    return '';
} }, uO = () => { const vq = uN(); if (!vq)
    return; const vr = uJ(), vs = vr[vq]; if (!vs)
    return; delete vr[vq], uK(vr); try {
    uR(vq, vs.players, vs.game, "started");
}
catch (vt) { } }, uP = new Map(), uQ = new Map(); async function uR(vq, vr, vs, vt) { if (!vq || !vr)
    return; const vu = String(lI() || ''); if (!vu)
    return; const vv = lJ.getGamemodeByPlayers(vs, vr), vw = vv && vv.name ? String(vv.name).toLowerCase() : ''; if (!vw)
    return; const vx = { 'uid': vu, 'match': String(vq), 'game': vs === 1 ? 'cs2' : 'csgo', 'mode': vw, 'stage': vt || 'announced' }; if (vx.stage !== "announced") {
    km.games.report(vx);
    return;
} try {
    const vy = await Promise.race([uT(vq, vu), new Promise(vz => setTimeout(() => vz([]), uS))]);
    if (vy && vy.length)
        vx.others = vy;
}
catch (vz) { } km.games.report(vx); } const uS = 1200; async function uT(vq, vr) { const vs = (await v8(vq)).filter(vu => String(vu) !== String(vr)).slice(0, 5); if (!vs.length)
    return []; const vt = await Promise.all(vs.map(vu => lJ.getUserById(vu).then(vv => ({ 'uid': String(vu), 'name': String(vv && vv.user && vv.user.username || '') })).catch(() => ({ 'uid': String(vu), 'name': '' })))); return vt; } function uU(vq) { if (typeof vq !== "string")
    return []; const vr = vq.split(nR); return vr.pop(), vr; } function uV(vq) { try {
    if (!vq)
        return false;
    const vr = vq.getBoundingClientRect(), vs = getComputedStyle(vq);
    return vr.width > 20 && vr.height > 20 && vs.display !== "none" && vs.visibility !== 'hidden';
}
catch {
    return false;
} } function uW(vq) { if (!vq)
    return null; const vr = vu => { try {
    const vv = vu.getBoundingClientRect();
    return vv.width >= 180 && vv.width < window.innerWidth * 0.92 && vv.height >= 80 && vv.height < window.innerHeight * 0.9;
}
catch (vw) {
    return false;
} }, vs = Array.from(vq.children || []).find(vu => uV(vu) && vr(vu)); if (vs)
    return vs; const vt = Array.from(vq.querySelectorAll('button,[role=\x22button\x22]')).find(vu => /accept|ready|принять|готов/i.test(vu.textContent || '')); if (vt) {
    let vu = vt;
    for (let vv = 0; vv < 8 && vu && vu !== vq; vv++) {
        if (vr(vu))
            return vu;
        vu = vu.parentElement;
    }
} return null; } function uX() { const vq = document.getElementById("root") || document.body || document.documentElement, vr = document.querySelector("[class*=\"bg-no-repeat\"][class*=\"w-[25em]\"]") || document.querySelector("[class*=\"bg-no-repeat\"][class*=\"rounded-lg\"][class*=\"mx-auto\"]"); if (uV(vr))
    return { 'el': vr, 'kind': 'match-card' }; const vs = Array.from(document.querySelectorAll("[class*=\"fixed\"]")).find(vv => { if (!uV(vv))
    return false; let vw; try {
    vw = vv.getBoundingClientRect();
}
catch (vx) {
    return false;
} if (!(vw.width >= window.innerWidth * 0.9 && vw.height >= window.innerHeight * 0.9))
    return false; return /(match found|accept|ready|принять|матч найден)/i.test(vv.textContent || ''); }); if (vs) {
    const vv = uW(vs);
    if (uV(vv))
        return { 'el': vv, 'kind': "match-card" };
    return { 'el': vs, 'kind': 'overlay' };
} const vt = Array.from(document.querySelectorAll("[role=\"dialog\"], [data-radix-dialog-content]")).find(vw => { return uV(vw) && /(match found|accept|ready|принять|матч найден)/i.test(vw.textContent || ''); }); if (vt) {
    const vw = uW(vt);
    return { 'el': uV(vw) ? vw : vt, 'kind': "dialog" };
} const vu = Array.from(document.querySelectorAll("[class*=\"modal\"], main [class*=\"rounded-lg\"]")).find(vx => { return uV(vx) && /(match found|accept|ready|принять|матч найден)/i.test(vx.textContent || ''); }); if (vu)
    return { 'el': vu, 'kind': "generic" }; return { 'el': vq, 'kind': "fallback" }; } function uY(vq) { let vr = vq; for (let vs = 0; vs < 6 && vr && vr !== document.body; vs++) {
    try {
        if (getComputedStyle(vr).position === "fixed") {
            const vt = vr.getBoundingClientRect();
            if (vt.width >= window.innerWidth * 0.9 && vt.height >= window.innerHeight * 0.9)
                return vr;
        }
    }
    catch (vu) { }
    vr = vr.parentElement;
} return null; } function uZ(vq) { try {
    const vr = uY(vq);
    if (!vr)
        return;
    vr !== uC && (v0(), uC = vr, uD = vr.style.backdropFilter || ''), (vr.style.backdropFilter || '').indexOf("blur") === -1 && (vr.style.backdropFilter = "blur(7px)", vr.style.webkitBackdropFilter = "blur(7px)");
}
catch (vs) { } } function v0() { if (uC)
    try {
        uC.style.backdropFilter = uD || '', uC.style.webkitBackdropFilter = uD || '';
    }
    catch (vq) { } uC = null, uD = ''; } function v1(vq, vr, vs) { const vt = vq.user, vu = Array.isArray(vq.stats) ? vq.stats : [], vv = Array.isArray(vr) ? vr : [], vw = vu.filter(vZ => vZ?.['matchCount'] > 0 && vZ.game === lA.CSGO), vx = vu.filter(vZ => vZ?.['matchCount'] > 0 && vZ.game === lA.CS2), vy = vw.length > 0 || vx.length > 0, vz = ly.find(vZ => vZ.avatarBorderId === vt.avatarBorderId), vA = kQ('div', "rounded-lg bg-secondary/30 border " + (vs ? "border-accent/40" : 'border-white/5') + " overflow-hidden px-3 py-2"); vA.setAttribute("data-pow-accept-user", String(vt.userId)), vA.style.cssText = "width:22em;flex:0 0 auto;"; const vB = kQ("div", 'flex\x20flex-row\x20space-x-3\x20items-center'); vA.appendChild(vB); const vC = kQ("div", 'relative\x20shrink-0'); vB.appendChild(vC); const vD = kQ('div', 'relative\x20border\x20aspect-square\x20rounded-xs\x20' + (vt.isOnline ? 'border-user-online' : 'border-muted')); vC.appendChild(vD); if (vz && vt && vt.avatarBorderId && (vt.ownsAvatarBorder || nO(vt, lE.CustomUsernameColor) && vz.canBePurchased)) {
    const vZ = kQ("div", "absolute top-0 left-0 right-0 bottom-0 z-10");
    vD.appendChild(vZ);
    const w0 = kQ("img", 'inline-block\x20scale-[1.135]\x20pointer-events-none\x20select-none');
    w0.setAttribute("draggable", 'false'), w0.setAttribute("src", "/assets/borders/avatar/animated/" + vz.borderImage + '.png'), vZ.appendChild(w0);
    const w1 = kQ('div', "absolute scale-105 blur-[0.25rem] opacity-50 -z-10 top-0 left-0 right-0 bottom-0");
    vZ.appendChild(w1);
    const w2 = kQ("img", "inline-block scale-110 rounded-sm pointer-events-none select-none");
    w2.setAttribute("draggable", "false"), w2.setAttribute('src', "/assets/borders/avatar/animated/" + vz.borderImage + '.png'), w1.appendChild(w2);
} const vE = kQ('div', 'relative\x20aspect-square\x20rounded-xs\x20scale-1\x20bg-[#242424]'); vD.appendChild(vE); const vF = kQ("span", 'flex\x20h-10\x20w-10\x20shrink-0\x20overflow-hidden\x20relative\x20rounded-xs'); vE.appendChild(vF); const vG = kQ("img", "aspect-square h-full w-full"); vG.setAttribute("src", vt.avatar ? "https://" + window.location.host + '/api/' + vt.avatar : 'https://' + window.location.host + '/api/avatars/user/default.png'), vF.appendChild(vG); const vH = kQ('div', "flex flex-col min-w-0 flex-1"); vB.appendChild(vH); const vI = kQ("div", "flex items-center gap-1.5 min-w-0"); vI.appendChild(nJ(vt, { 'clickable': true, 'opensNewTab': true, 'uid': true, 'maxWidth': "8.5em" })); if (vs) {
    const w3 = kQ("span", "shrink-0 px-1.5 rounded-full text-accent", kB("YOU"));
    w3.style.cssText = "font-size:.55rem;line-height:1.7;border:1px solid hsl(var(--accent) / 0.4);", vI.appendChild(w3);
} nK(vI, vt.userId), vH.appendChild(vI), vH.appendChild(kQ('span', "text-xs text-muted-foreground truncate", nN(vt).name)); const vJ = kS(vq.registerDate); if (vJ)
    vH.appendChild(vJ); if (vq.bans && vq.bans.length) {
    const w4 = kQ("div", 'flex\x20items-center\x20gap-1.5\x20text-xs\x20font-semibold', '<i\x20class=\x22fas\x20fa-ban\x22\x20style=\x22font-size:.6rem;pointer-events:none;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kB(vq.bans[0].permanent ? "Permanently banned" : 'Temporarily\x20banned') + "</span>");
    w4.style.color = "#ff6b6b", vH.appendChild(w4);
} vB.appendChild(kQ("div", 'shrink-0\x20w-[1px]\x20h-10\x20bg-border')); const vK = kQ("div", "flex flex-col text-sm shrink-0"); vB.appendChild(vK); let vL = 0, vM = 0, vN = 0; vv.length && (vv.forEach(w5 => { vL += w5.elo || 0, vM += w5.enemyKills || 0, vN += w5.deaths || 0; }), vL /= vv.length); const vO = vN > 0 ? vM / vN : vM, vP = kQ('div', "flex gap-2"); vK.appendChild(vP); const vQ = kQ('span', 'font-bold', 'K/D:'); vQ.style.color = "#ffffff", vP.appendChild(vQ); const vR = kQ("span", '', vy ? '~' + vO.toFixed(2) : "N/A"); vR.style.color = 'rgba(200,200,215,0.65)', nB(vR, vy ? vO : null, nx), vP.appendChild(vR); const vS = kQ('div', 'flex\x20gap-2'); vK.appendChild(vS); const vT = kQ("span", "font-bold", "MMR:"); vT.style.color = "#ffffff", vS.appendChild(vT); const vU = kQ("span", '', vy ? '~' + Math.round(vL) : 'N/A'); vU.style.color = "rgba(200,200,215,0.65)", vS.appendChild(vU); const vV = kQ("div", "flex gap-2 items-center"); vK.appendChild(vV); const vW = kQ('div', "pow-gm-server-pill"); vW.innerHTML = l7('', '\x27Server:\x20...\x27'), vV.appendChild(vW); const vX = l1(vt.userId, vu); if (vX.length) {
    const w5 = { ...vX[0], 'count': l6(vX[0]) };
    vW.innerHTML = l7(w5.name, w5.count);
} ; ((async () => { try {
    let w6 = kX(kW({ 'data': vu }));
    if (!w6.length)
        w6 = l3({ 'data': vu }, 3);
    l2(vt.userId, vu, w6);
    const w7 = w6[0];
    if (!w7) {
        vV.remove();
        return;
    }
    const w8 = { ...w7, 'count': l6(w7) };
    vW.innerHTML = l7(w8.name, w8.count);
}
catch (w9) {
    vV.remove();
} })()); const vY = (w6, w7) => { if (!w6.length)
    return; vA.appendChild(kQ('h3', "text-xs font-semibold text-muted-foreground mt-1.5", w7)); const w8 = kQ("div", 'mt-1\x20flex\x20flex-col'); w8.style.cssText = 'gap:5px;', vA.appendChild(w8), w6.forEach(w9 => { const wa = kQ("div", "flex flex-row space-x-3 items-center justify-between bg-secondary/30 border border-white/5 rounded-lg px-2.5 py-1"); w8.appendChild(wa); const wb = kQ("div", "flex flex-row w-14"); wa.appendChild(wb); const wc = kQ('img', 'size-7'); wc.setAttribute("src", 'https://' + window.location.hostname + "/assets/ranks/" + w9.rank + ".png"), wb.appendChild(wc); const wd = kQ('img', 'size-7'); wd.setAttribute('src', "https://" + window.location.hostname + "/assets/levels/new/" + w9.level + ".png"), wb.appendChild(wd); const we = kQ('a', 'text-sm\x20font-bold\x20transition-all', w9.gamemodeName); we.style.cssText = "color:#ffffff;", we.target = "_blank", we.href = "/user/" + vt.userId + '/stats/' + w9.game + '/' + w9.gamemodeId + '/0', wa.appendChild(we), wa.appendChild(kQ("div")); const wf = kQ("div", "flex flex-col items-start text-xs"); wa.appendChild(wf), wf.appendChild(kQ("div", "font-bold text-muted-foreground", "Matches")), wf.appendChild(kQ("div", "font-bold text-foreground", w9.matchCount)); const wg = kQ('div', 'flex\x20flex-col\x20items-start\x20text-xs'); wa.appendChild(wg), wg.appendChild(kQ("div", 'font-bold\x20text-muted-foreground', 'Win\x20%')), wg.appendChild(nB(kQ('div', 'font-bold\x20text-accent', w9.winRate + '%'), w9.winRate)); }); }; vy && (vA.appendChild(kQ("div", "shrink-0 h-[1px] w-full my-1.5 bg-border")), vY(vw, 'CS:GO'), vY(vx, "CS2")); ; return ((async () => { try {
    const w6 = [...new Set(vu.filter(wd => wd?.['matchCount'] > 0).map(wd => wd.gamemodeId))];
    if (!w6.length)
        return;
    const w7 = await Promise.all(w6.map(wd => lJ.getGamemodeStatsOverall(wd, vt.userId))), w8 = l4(w7.map(wd => wd.ov), w6.length);
    if (w8 != null && vy)
        vR.textContent = '~' + w8.toFixed(2);
    const w9 = {};
    w7.forEach(wd => { const we = wd.maps; if (!we || !we.topMaps)
        return; we.topMaps.forEach(wf => { const wg = wf.cleanMapName || wf.mapName || wf.map || wf.name; if (!wg)
        return; const wh = Number(wf.matchesPlayed ?? wf.matchCount ?? wf.matches ?? wf.played ?? 0) || 0, wi = typeof wf.winRate === "number" ? wf.winRate : typeof wf.winrate === "number" ? wf.winrate : null; if (!w9[wg])
        w9[wg] = { 'mapName': wg, 'matches': 0, 'winSum': 0, 'winN': 0 }; const wj = w9[wg]; wj.matches += wh; if (wi != null) {
        const wk = wh > 0 ? wh : 1;
        wj.winSum += wi * wk, wj.winN += wk;
    } }); });
    const wa = Object.values(w9).sort((wd, we) => we.matches - wd.matches || we.winN - wd.winN).slice(0, 3);
    if (!wa.length)
        return;
    vA.appendChild(kQ('div', "shrink-0 h-[1px] w-full my-1.5 bg-border")), vA.appendChild(kQ('h3', 'text-xs\x20font-semibold\x20text-muted-foreground\x20mb-1.5', "Top Maps"));
    const wb = kQ("div", 'flex\x20gap-1.5'), wc = ["bg-yellow-500/20 text-yellow-400", 'bg-gray-400/20\x20text-gray-300', "bg-amber-700/20 text-amber-600"];
    wa.forEach((wd, we) => { const wf = wd.mapName.includes('/') ? wd.mapName.split('/').pop() : wd.mapName, wg = wd.winN > 0 ? Math.round(wd.winSum / wd.winN) : null, wh = kQ('div', "min-w-0 rounded-md overflow-hidden bg-secondary/30 border border-white/5"); wh.style.cssText = 'flex:1\x201\x200;min-width:0;max-width:calc((100%\x20-\x200.75rem)\x20/\x203);'; const wi = document.createElement('div'); wi.style.cssText = 'position:relative;width:100%;aspect-ratio:16/10;overflow:hidden;background:hsl(var(--secondary));'; const wj = document.createElement('img'); wj.className = 'w-full\x20h-full\x20object-cover', wj.setAttribute("draggable", "false"), wj.src = 'https://' + window.location.hostname + '/assets/maps/' + wf + '.jpg', wj.onerror = function () { !this._t2 ? (this._t2 = 1, this.src = "https://" + window.location.hostname + "/assets/maps/" + wf + ".png") : this.style.display = 'none'; }, wi.appendChild(wj); const wk = kQ("div", "font-bold " + (wc[we] || wc[2])); wk.textContent = '#' + (we + 1), wk.style.cssText = 'position:absolute;top:3px;left:3px;width:1rem;height:1rem;border-radius:9999px;display:flex;align-items:center;justify-content:center;font-size:.55rem;line-height:1;', wi.appendChild(wk); if (wg != null) {
        const wn = document.createElement('div');
        wn.textContent = wg + '%', wn.style.cssText = "position:absolute;bottom:3px;right:3px;padding:0 4px;border-radius:4px;font-size:.6rem;font-weight:700;color:hsl(var(--accent));background:hsl(var(--background) / 0.82);", nB(wn, wg), wi.appendChild(wn);
    } wh.appendChild(wi); const wl = document.createElement("div"); wl.style.cssText = 'padding:3px\x205px;'; const wm = kQ('div', "truncate font-semibold"); wm.style.cssText = "font-size:.62rem;line-height:1.25;", wm.textContent = wf, wl.appendChild(wm); if (wd.matches > 0) {
        const wo = kQ("div", "truncate text-muted-foreground");
        wo.style.cssText = "font-size:.55rem;line-height:1.2;", wo.textContent = wd.matches + (wd.matches === 1 ? " match" : " matches"), wl.appendChild(wo);
    } wh.appendChild(wl), wb.appendChild(wh); }), vA.appendChild(wb);
}
catch (wd) { } })()), vA; } function v2() { if (uA)
    clearInterval(uA); uB = 0, uA = setInterval(() => { if (!ux)
    return; if (!ms("acceptRevealer")) {
    vb();
    return;
} if (vd()) {
    vb();
    return;
} const vq = uX(); if (!vq || vq.kind === "fallback") {
    uB++;
    if (uB >= 4)
        vb();
    return;
} uB = 0, v4(ux); }, 500); } function v3() { uA && (clearInterval(uA), uA = null), uB = 0; } function v4(vq) { if (!vq)
    return; if (vq.parentElement !== document.body) {
    if (vq.parentElement)
        vq.parentElement.removeChild(vq);
    document.body.appendChild(vq);
} !vq.__powShown && (vq.__powShown = true, requestAnimationFrame(() => { vq.style.opacity = '1'; })); vq.style.position = "fixed", vq.style.left = "50%", vq.style.transform = "translateX(-50%)", vq.style.zIndex = "2147483645", vq.style.width = "fit-content", vq.style.maxWidth = "92vw", vq.style.margin = '0'; const vr = uX(); if (vr && vr.el && vr.kind !== "fallback") {
    uZ(vr.el);
    let vs = null;
    try {
        vs = vr.el.getBoundingClientRect();
    }
    catch (vu) { }
    const vt = !vs || vs.height >= window.innerHeight * 0.9 && vs.width >= window.innerWidth * 0.9;
    if (vt)
        vq.style.top = '50%', vq.style.bottom = 'auto', vq.style.transform = "translate(-50%, -50%)", vq.style.maxHeight = "82vh";
    else {
        const vv = Math.min(Math.max((vs.bottom || 0) + 12, 12), window.innerHeight - 176);
        vq.style.top = vv + 'px', vq.style.bottom = 'auto', vq.style.transform = "translateX(-50%)", vq.style.maxHeight = Math.max(160, window.innerHeight - vv - 16) + 'px';
    }
}
else
    vq.style.top = "50%", vq.style.bottom = "auto", vq.style.transform = 'translate(-50%,\x20-50%)', vq.style.maxHeight = "86vh"; } function v5(vq) { const vr = document.getElementById("pow-accept-block"); if (vr)
    vr.remove(); uw = []; const vs = document.createElement("div"); vs.id = 'pow-accept-block', vs.className = "rounded-xl bg-card/95 backdrop-blur-md border border-white/10 shadow-2xl overflow-hidden text-card-foreground flex flex-col", vs.style.opacity = '0', vs.style.transition = "opacity .18s ease"; const vt = document.createElement('div'); vt.className = "flex-shrink-0 flex items-center gap-2 px-4 py-2 border-b border-white/5 bg-secondary/30", vt.innerHTML = "<i class=\"fas fa-bolt text-accent\" style=\"pointer-events:none;\"></i><span class=\"font-semibold text-sm\" style=\"pointer-events:none;\">" + kB('Match\x20Found') + "</span>"; const vu = document.createElement("span"); vu.className = "ml-auto inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-xs font-semibold text-accent", vu.style.cssText = 'background:hsl(var(--accent)\x20/\x200.15);', vu.innerHTML = "<i class=\"fas fa-users\" style=\"font-size:.65rem;pointer-events:none;\"></i><span style=\"pointer-events:none;\">0</span>", vu.title = kB('Opponents\x20revealed'), vt.appendChild(vu), vs.appendChild(vt); const vv = document.createElement("div"); vv.className = "flex flex-row items-start gap-3 p-2.5", vv.style.cssText = 'overflow:auto;min-height:0;flex:1\x201\x20auto;'; const vw = document.createElement("div"); return vw.setAttribute("data-pow-accept-hint", '1'), vw.className = "flex items-center gap-2 px-2 py-6 text-sm text-muted-foreground", vw.innerHTML = "<i class=\"fas fa-circle-notch fa-spin\" style=\"pointer-events:none;\"></i><span style=\"pointer-events:none;\">" + kB("Waiting for players…") + "</span>", vv.appendChild(vw), vs.appendChild(vv), uv = vv, uz = vu.querySelector("span"), ux = vs, vs; } async function v6(vq, vr = false) { if (!ms("acceptRevealer") || !vq)
    return; vq = String(vq); if (vq === String(lI()))
    return; if (uw.map(String).includes(vq))
    return; uw.push(vq); if (!uv) {
    if (ux)
        v4(ux);
    if (!uv)
        return;
} const vs = uv.querySelector("[data-pow-accept-hint]"); if (vs)
    vs.remove(); const vt = document.createElement("div"); vt.setAttribute("data-pow-accept-user", vq), vt.className = 'rounded-lg\x20bg-secondary/30\x20border\x20border-white/5\x20px-4\x20py-3\x20flex\x20items-center\x20gap-3', vt.innerHTML = "<div class=\"shrink-0 rounded-xs bg-secondary\" style=\"width:2.5rem;height:2.5rem;\"></div><div class=\"flex items-center gap-2 text-sm text-muted-foreground\"><i class=\"fas fa-circle-notch fa-spin\" style=\"pointer-events:none;\"></i><span style=\"pointer-events:none;\">#" + kP(vq) + "</span></div>", uv.appendChild(vt); if (uz)
    uz.textContent = String(uw.length); try {
    const [vu, vv] = await Promise.all([lJ.getUserById(vq).catch(() => null), lJ.getUserStatsById(vq).catch(() => [])]);
    if (!vu || !vu.user) {
        vt.className = "rounded-lg bg-secondary/30 border border-white/5 px-4 py-3 text-sm flex items-center gap-2", vt.innerHTML = '<i\x20class=\x22fas\x20fa-triangle-exclamation\x22\x20style=\x22color:#ff8080;pointer-events:none;\x22></i><span\x20style=\x22color:#ff8080;\x22>Could\x20not\x20load\x20#' + kP(vq) + "</span>";
        return;
    }
    vt.replaceWith(v1(vu, vv, vr));
}
catch (vw) {
    vt.className = 'rounded-lg\x20bg-secondary/30\x20border\x20border-white/5\x20px-4\x20py-3\x20text-sm\x20flex\x20items-center\x20gap-2', vt.innerHTML = "<i class=\"fas fa-triangle-exclamation\" style=\"color:#ff8080;pointer-events:none;\"></i><span style=\"color:#ff8080;\">Reveal error #" + kP(vq) + "</span>";
} } function v7(vq, vr) { if (!vq || typeof vq !== "object")
    return []; const vs = new Set(), vt = vw => { if (Array.isArray(vw))
    vw.forEach(vx => { const vy = vx && (vx.userId != null ? vx.userId : vx.user && vx.user.userId != null ? vx.user.userId : vx.id); if (vy != null && /^\d+$/.test(String(vy)))
        vs.add(String(vy)); }); }, vu = (vw, vx) => { if (!vw || typeof vw !== 'object' || vx > 5)
    return; if (Array.isArray(vw)) {
    vw.forEach(vz => vu(vz, vx + 1));
    return;
} const vy = vw.matchId != null ? vw.matchId : vw.match && vw.match.matchId; if (vr && vy != null && String(vy) !== String(vr))
    return; vt(vw.playersA), vt(vw.playersB), vt(vw.players), vt(vw.teamA && vw.teamA.players), vt(vw.teamB && vw.teamB.players); if (Array.isArray(vw.teams))
    vw.teams.forEach(vz => vt(vz && vz.players)); for (const vz in vw) {
    const vA = vw[vz];
    if (vA && typeof vA === 'object')
        vu(vA, vx + 1);
} }; try {
    vu(vq, 0);
}
catch (vw) { } const vv = String(lI() || ''); return vs.delete(vv), vs.delete('0'), vs.delete(''), Array.from(vs); } async function v8(vq, vr) { const vs = typeof vr === "function" ? vr : () => true; let vt = []; [nV.matchmakingData, nV.preMatchData, nV.lobbyData].forEach(vu => { vt = vt.concat(v7(vu, vq)); }), vt = Array.from(new Set(vt)); if (!vt.length && vq)
    for (const vu of ["/matchmaking/live/" + vq, "/pre-match/" + vq, "/match/" + vq]) {
        if (!vs())
            return vt;
        try {
            const vv = await ll.get(vu).then(vx => vx.json()), vw = v7(vv, vq);
            if (vw.length) {
                vt = vw;
                break;
            }
        }
        catch (vx) { }
    } return vt; } async function v9(vq) { if (!ms("acceptRevealer"))
    return; try {
    const vr = await v8(vq, () => ms("acceptRevealer") && uy === vq);
    if (!ms("acceptRevealer") || uy !== vq)
        return;
    vr.forEach((vs, vt) => setTimeout(() => { if (ms("acceptRevealer") && uy === vq)
        v6(vs, false); }, vt * 130));
}
catch (vs) { } } function va(vq, vr, vs) { nV.announceMatchData = { 'matchId': vq, 'playerCount': vr, 'game': vs, 'gamemodeInfo': lJ.getGamemodeByPlayers(vs, vr) }; if (!ms("acceptRevealer"))
    return; if (vd())
    return; (uy !== vq || !uv || !ux) && (uy = vq, uw = [], v5(vq)), v4(ux), v2(), v9(vq); } function vb() { v3(), v0(), nV.announceMatchData = {}, nV.matchData = {}, nV.preMatchData = {}; const vq = document.getElementById("pow-accept-block"); vq && (vq.style.transition = "opacity .18s ease", vq.style.opacity = '0', setTimeout(() => { try {
    vq.remove();
}
catch (vr) { } }, 190)), uv = null, uw = [], ux = null, uy = null, uz = null; } function vc() { const vq = window.location.pathname; return vq.includes("/veto") || vq.startsWith("/pre-match/"); } function vd() { const vq = window.location.pathname; return vq.includes("/veto") || vq.startsWith('/pre-match/'); } function ve() { const vq = window.location.pathname.match(/\/(?:pre-match|veto)\/([a-f0-9-]{36})/i); return vq ? vq[1] : nV.preMatchData && nV.preMatchData.matchId || ''; } function vf(vq) { return String(vq || '').toLowerCase().replace(/[^a-zа-яё0-9]+/gi, ''); } function vg(vq) { const vr = vf(vq), vs = { 'germany': ['germany', "german", 'de', "deu", "deutschland", "frankfurt", "германия"], 'poland': ['poland', "polish", 'pl', "pol", "warsaw", "польша"], 'russia': ["russia", 'russian', 'ru', "rus", 'moscow', 'москва', "россия"] }; return vs[vr] || [vr]; } function vh(vq) { const vr = vf(vq), vs = String(vq || '').toLowerCase().split(/[^a-zа-яё0-9]+/i).filter(Boolean), vt = ["Germany", 'Poland', 'Russia']; return vt.find(vu => vg(vu).some(vv => { const vw = String(vv).toLowerCase(); return vw.length <= 3 ? vs.indexOf(vw) !== -1 : vr.includes(vf(vw)); })) || ''; } function vi(vq) { if (!vq)
    return false; try {
    if (vq.querySelector && vq.querySelector('img[src*=\x22/assets/maps/\x22]'))
        return true;
    const vr = vq.querySelector && vq.querySelector("img[alt]"), vs = vr ? String(vr.getAttribute("alt") || '').trim() : '';
    if (vs && rP.test(vs))
        return true;
    const vt = String(vq.textContent || '').trim();
    return !!vt && rP.test(vt);
}
catch (vu) {
    return false;
} } function vj(vq) { if (!vq)
    return ''; const vr = String(vq.currentSrc || vq.src || vq.getAttribute('src') || '').toLowerCase(); if (!vr.includes('/assets/countries/') && !vr.includes("/assets/flags/"))
    return ''; const vs = vh(vq.getAttribute && vq.getAttribute('alt') || ''); if (vs)
    return vs; const vt = (vr.split('/').pop() || '').split(/[?#]/)[0].replace(/\.(png|jpg|jpeg|webp|svg)$/i, ''); return vh(vt); } function vk() { if (!vc())
    return []; const vq = document.body && document.body.textContent || ''; if (!/Select a server/i.test(vq) && !/server/i.test(vq))
    return []; const vr = vx => { try {
    const vy = vx.getBoundingClientRect(), vz = getComputedStyle(vx);
    return vy.width > 20 && vy.height > 20 && vz.display !== "none" && vz.visibility !== "hidden" && vz.pointerEvents !== "none";
}
catch {
    return false;
} }, vs = Array.from(document.querySelectorAll("main,section,[role=\"dialog\"],div")), vt = vs.find(vx => vr(vx) && /Select a server/i.test(vx.textContent || '')) || document.body, vu = new Set(), vv = [], vw = (vx, vy) => { if (!vx || !vr(vx))
    return; if (vi(vx))
    return; if (vu.has(vx))
    return; vu.add(vx); const vz = (vx.innerText || vx.textContent || '').replace(/\s+/g, '\x20').trim(), vA = vy || vh(vz); if (!vA && vz.length > 40)
    return; if (!vA && !/server/i.test(vz))
    return; vv.push({ 'el': vx, 'country': vA, 'text': vz }); }; return vt.querySelectorAll("img").forEach(vx => { const vy = vj(vx); if (!vy)
    return; const vz = vx.closest("button,[role=\"button\"],[class*=\"cursor-pointer\"],[class*=\"rounded\"]") || vx.parentElement; vw(vz, vy); }), vt.querySelectorAll('button,[role=\x22button\x22],[class*=\x22cursor-pointer\x22]').forEach(vx => { vw(vx, ''); }), vv; } function vl(vq) { if (!Array.isArray(vq) || !vq.length)
    return null; const vr = ml.autoServerVote?.["subsettings"]?.['preferredServer']?.['value'] || "AUTO"; if (vr !== 'AUTO') {
    const vs = vg(vr).map(vf), vt = vq.find(vu => { const vv = vf((vu.country || '') + '\x20' + (vu.text || '')); return vs.some(vw => vv.includes(vw)); });
    if (vt)
        return vt;
} return vq.find(vu => vu.country) || vq[0]; } async function vm(vq = '', vr = 0) { if (!ms("autoServerVote") || !vc())
    return false; const vs = vq || ve() || window.location.pathname, vt = ml.autoServerVote?.['subsettings']?.["preferredServer"]?.['value'] || "AUTO", vu = String(vs) + '|' + vt, vv = Date.now(); for (const [vy, vz] of uP) {
    if (vv - vz > 90000)
        uP.delete(vy);
} if (uP.has(vu))
    return true; const vw = vk(), vx = vl(vw); if (!vx) {
    if (vr < 24)
        setTimeout(() => vm(vq, vr + 1), 500);
    return false;
} if (vi(vx.el))
    return km.log.warn("auto server vote picked a map tile; refusing to click it"), false; uP.set(vu, vv); try {
    return vx.el.click(), kG("Auto Server Veto: " + kP(vx.country || vt), 2500), true;
}
catch {
    return uP.delete(vu), false;
} } async function vn(vq) { const vr = uU(vq); for (const vs of vr) {
    let vt;
    try {
        vt = JSON.parse(vs);
    }
    catch {
        continue;
    }
    if (vt.type !== 1)
        continue;
    switch (vt.target) {
        case 'VoteServer': {
            if (ux)
                vb();
            const [vu, vv, vw] = vt.arguments || [];
            if (!vu || !vv || !vw)
                break;
            const vx = String(vu) + '|' + String(vv) + '|' + String(vw), vy = Date.now();
            for (const [vA, vB] of uQ) {
                if (vy - vB > 10000)
                    uQ.delete(vA);
            }
            if (uQ.has(vx))
                break;
            uQ.set(vx, vy);
            if (!nV.preMatchData?.["matchId"] || nV.preMatchData.matchId !== vu)
                try {
                    const vC = await lJ.getPreMatchById(vu);
                    if (vC)
                        nV.preMatchData = vC;
                }
                catch { }
            setTimeout(() => vm(vu), 350);
            const vz = nV.preMatchData?.["servers"]?.["find"](vD => vD.serverId === vv);
            vz && lJ.getUserById(vw).then(vD => { if (!vD || !vD.user)
                return; kO(vu, vw, vD.user.username, vz.country); }).catch(() => { });
            break;
        }
        case "AnnounceMatch": {
            const [vD, vE, vF] = vt.arguments || [];
            if (!vD)
                break;
            if (!uF.has(vD)) {
                if (uF.size >= 200)
                    uF.delete(uF.values().next().value);
                uF.add(vD);
                try {
                    uR(vD, vE, vF, "announced");
                }
                catch (vG) { }
                try {
                    uM(vD, vE, vF);
                }
                catch (vH) { }
                nY.removeMenu("match");
                try {
                    rB();
                }
                catch (vI) { }
            }
            va(vD, vE, vF);
            if (ms("autoAccept") && !uE.has(vD)) {
                if (uE.size >= 200)
                    uE.delete(uE.values().next().value);
                uE.add(vD), lo(vD, nS);
            }
            setTimeout(() => vm(vD), 700);
            break;
        }
        case 'AcceptMatch': {
            const [vJ, vK] = vt.arguments || [];
            if (!vK)
                break;
            if (vJ && (!uy || uy !== vJ)) {
                uy = vJ;
                ms("acceptRevealer") && (!uv || !ux) && (v5(vJ), v2());
                if (ux)
                    v4(ux);
            }
            await v6(vK, String(vK) === String(lI()));
            break;
        }
        case 'ClearAnnouncedMatch': {
            vb();
            break;
        }
    }
} } const vo = Object.getOwnPropertyDescriptor(WebSocket.prototype, "onmessage"); vo && vo.set && !WebSocket.prototype._powOnMessagePatched && (Object.defineProperty(WebSocket.prototype, "onmessage", { 'set': function (vq) { nS = this; const vr = async function (vs) { if (!this._powMsgHooked)
        try {
            await vn(vs.data);
        }
        catch { } if (vq)
        vq.call(this, vs); }; vo.set.call(this, vr); }, 'get': function () { return vo.get.call(this); } }), WebSocket.prototype._powOnMessagePatched = true); const vp = WebSocket.prototype.send; !WebSocket.prototype._powSendPatched && (WebSocket.prototype.send = function (vq) { nS = this; !this._powMsgHooked && (this._powMsgHooked = true, this.addEventListener('message', async (vt) => { try {
    await vn(vt.data);
}
catch { } })); if (typeof vq !== "string")
    return vp.apply(this, arguments); let vr = []; const vs = uU(vq); for (const vt of vs) {
    let vu;
    try {
        vu = JSON.parse(vt);
    }
    catch {
        vr.push(vt);
        continue;
    }
    if (vu.invocationId !== void 0) {
        let vv = parseInt(vu.invocationId);
        vv < ut && (uu = 0, ut = 0), vv === -1 ? uu++ : ut = vv, vu.invocationId = (ut + uu).toString();
    }
    vr.push(JSON.stringify(vu));
} return vp.apply(this, [vr.join(nR) + nR]); }, WebSocket.prototype._powSendPatched = true), setInterval(() => { try {
    vm();
}
catch { } try {
    uO();
}
catch { } }, 1000); }, o6 = 5, o7 = 700, o8 = 3, o9 = ut => new Promise(uu => setTimeout(uu, ut)); async function oa(ut, uu) { const uv = Object.keys(ut), uw = []; let ux = false; const uy = async (uz) => { for (let uA = 0; uA < o8; uA++) {
    const uB = await ll.get("/user/" + uz, { 'Authorization': '' }).catch(() => null);
    if (!uB)
        return null;
    if (uB.status !== 429)
        return uB.ok ? await uB.json().catch(() => null) : null;
    ux = true, await o9(o7 * (uA + 1));
} return null; }; for (let uz = 0; uz < uv.length; uz += o6) {
    if (ux && uz)
        await o9(o7);
    const uA = uv.slice(uz, uz + o6), uB = await Promise.all(uA.map(uD => Promise.all([uy(uD), lJ.getUserStatsById(uD).catch(() => null)]))), uC = uB.map((uD, uE) => ob(uD, uA[uE]));
    uw.push(...uC);
    try {
        if (uu)
            uu(uC);
    }
    catch (uD) {
        try {
            km.log.debug('account\x20row\x20failed', uD);
        }
        catch (uE) { }
    }
} return uw; } const ob = ([ut, uu], uv) => { if (!ut || !ut.user)
    return { 'uid': uv, 'username': '#' + uv, 'usernameStyle': "color:#fff", 'note': 'Could\x20not\x20load', 'noteStyle': "color:#eb4034", 'res': { 'user': { 'userId': uv, 'username': '#' + uv, 'avatar': null } }, 'level': 0, 'winStreak': 0 }; const uw = ms("streamerMode") ? "Hidden Player" : kP(ut.user?.["username"]) || "UNKNOWN"; let ux = '', uy = ''; if (ut.bans?.['length'] > 0)
    ux = ut.bans[0].permanent ? "Permanently banned" : 'Temporarily\x20banned', uy = "color:#eb4034";
else {
    if (ut.user.username === "Deleted User #" + ut.user.userId)
        ux = 'Deleted\x20account', uy = 'color:#eb4034';
    else
        !ut.steamId && (ux = "Steam not linked", uy = 'color:#34d8eb');
} let uz = 0, uA = 0, uB = -1, uC = 0; const uD = (uE, uF = 0) => { if (!uE || typeof uE !== 'object' || uF > 4)
    return; if (Array.isArray(uE)) {
    uE.forEach(uJ => uD(uJ, uF + 1));
    return;
} const uG = Number(uE.level ?? uE.lvl ?? uE.accountLevel ?? 0) || 0; if (uG > uC)
    uC = uG; const uH = Number(uE.matchCount ?? uE.matches ?? uE.matchesPlayed ?? -1); uG > 0 && uH >= 0 && uH > uB && (uB = uH, uz = uG); const uI = Number(uE.winStreak ?? uE.currentWinStreak ?? uE.streak ?? uE.winningStreak ?? uE.currentStreak ?? 0) || 0; if (uI > uA)
    uA = uI; for (const uJ in uE) {
    const uK = uE[uJ];
    if (uK && typeof uK === 'object')
        uD(uK, uF + 1);
} }; uD(uu), uD(ut); if (uB < 0)
    uz = uC; return { 'uid': uv, 'username': uw, 'usernameStyle': nQ(ut.user), 'note': ux, 'noteStyle': uy, 'res': ut, 'level': uz, 'winStreak': uA }; }, oc = ut => { const uu = new kn((uw, ux) => { ut(ux, uw); }), uv = { 'childList': true, 'subtree': true }; uu.observe(document.body, uv); }, od = { 'avatarBorderId': null, 'ALPHA': "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", 'ALPHANUMERIC': "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", 'ALPHANUMERIC_EXTENDED': "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789" }, oe = od, of = (ut = 10, uu = oe.ALPHANUMERIC_EXTENDED) => { const uv = { 'length': ut }; return Array.from(uv, () => uu.charAt(Math.floor(Math.random() * uu.length))).join(''); }, og = () => { const ut = uz => { let uA = 0; for (let uB = 0; uB < uz.length; uB++) {
    const uC = uz.charCodeAt(uB);
    uA = (uA << 5) - uA + uC, uA = uA & uA;
} return uA; }, uu = ut(btoa(of(25))), uv = { 'length': 4372 }, uw = Array.from(uv, () => Math.random() < 0.5 ? '0' : '1').join(''), ux = ["ANGLE (NVIDIA, NVIDIA GeForce RTX 3060 Direct3D11 vs_5_0 ps_5_0, D3D11)", 'ANGLE\x20(NVIDIA,\x20NVIDIA\x20GeForce\x20RTX\x203070\x20Ti\x20Direct3D11\x20vs_5_0\x20ps_5_0,\x20D3D11)', "ANGLE (NVIDIA, NVIDIA GeForce RTX 4060 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (NVIDIA, NVIDIA GeForce RTX 4070 Direct3D11 vs_5_0 ps_5_0, D3D11)", 'ANGLE\x20(NVIDIA,\x20NVIDIA\x20GeForce\x20GTX\x201660\x20SUPER\x20Direct3D11\x20vs_5_0\x20ps_5_0,\x20D3D11)', "ANGLE (NVIDIA, NVIDIA GeForce GTX 1080 Direct3D11 vs_5_0 ps_5_0, D3D11)", 'ANGLE\x20(AMD,\x20AMD\x20Radeon\x20RX\x206700\x20XT\x20Direct3D11\x20vs_5_0\x20ps_5_0,\x20D3D11)', "ANGLE (AMD, AMD Radeon RX 6800 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (AMD, AMD Radeon RX 7900 XT Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (Intel, Intel(R) UHD Graphics 770 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (Intel, Intel(R) Iris(R) Xe Graphics Direct3D11 vs_5_0 ps_5_0, D3D11)", 'ANGLE\x20(Intel,\x20Intel(R)\x20Arc(TM)\x20A770\x20Graphics\x20Direct3D11\x20vs_5_0\x20ps_5_0,\x20D3D11)'], uy = ux[Math.floor(Math.random() * ux.length)]; return btoa(uu + "###" + uw + "###" + new window[("Intl")][("DateTimeFormat")]().resolvedOptions().timeZone + "###" + uy); }; let oh = new Map(), oi = 0, oj = false; const ok = 15000, ol = (ut, uu, uv) => { if (!ut || uv > 6)
    return; if (Array.isArray(ut)) {
    ut.forEach(uy => ol(uy, uu, uv + 1));
    return;
} if (typeof ut !== 'object')
    return; const uw = ut.id ?? ut.userId ?? ut.user_id, ux = ut.username ?? ut.name ?? ut.displayName; typeof ux === 'string' && ux && /^\d+$/.test(String(uw)) && uu.set(ux.trim().toLowerCase(), String(uw)), Object.keys(ut).forEach(uy => ol(ut[uy], uu, uv + 1)); }, om = () => { if (oj || Date.now() - oi < ok)
    return; oj = true, ll.get("/lobby").then(ut => ut.json()).then(ut => { const uu = new Map(); ol(ut, uu, 0); if (uu.size)
    oh = uu; oo(); }).catch(() => { }).finally(() => { oj = false, oi = Date.now(); }); }, oo = () => { try {
    if (!ms('userCards'))
        return;
    const ut = document.querySelectorAll('[aria-haspopup=\x22menu\x22]');
    if (!ut.length)
        return;
    let uu = false;
    ut.forEach(uv => { if (uv.__powSlotCard)
        return; const uw = uv.querySelector('img[src*=\x22/api/avatars/user/\x22]'); if (!uw)
        return; const ux = (uv.textContent || '').trim(); if (!ux)
        return; const uy = oh.get(ux.toLowerCase()); if (!uy) {
        uu = true;
        return;
    } uv.__powSlotCard = true; try {
        nL(uv, uy);
    }
    catch (uz) { } });
    if (uu)
        om();
}
catch (uv) { } }, op = { 'childList': true, 'subtree': true }; new kn(ut => { function uu(uv) { const uw = uv.querySelectorAll("a[href^=\"/user/\"]"); uw.forEach(ux => { if (ux.dm)
    return; const uy = ux.querySelector('span\x20>\x20div'); if (!uy) {
    ux.dm = true;
    return;
} if (!ms("userCards"))
    return; const uz = window.location.pathname, uA = uz === '/' || uz === '/home', uB = uz.startsWith('/pre-match/') || uz.startsWith('/match/') || uz.startsWith('/veto/') || uz.includes("/veto"); if (uA && !ml.userCards.subsettings.inMainMenu.value)
    return; if (!uA && uB && !ml.userCards.subsettings.inMatchMenu.value)
    return; ux.dm = true, nL(ux, ux.getAttribute("href").substring(6)); }); } ut.forEach(uv => { uv.addedNodes.forEach(uw => { uw.nodeType === Node.ELEMENT_NODE && uu(uw); }); }), oo(); }).observe(document.body, op), setInterval(oo, 2000), ((() => { const ut = ["/match/", '/pre-match/', "/veto/"], uu = () => ut.some(uR => window.location.pathname.startsWith(uR)), uv = () => { const uR = getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim(); return /^#[0-9a-f]{6}$/i.test(uR) ? uR : "#a259ff"; }, uw = (uR, uS) => { try {
    const uT = parseInt(uR.slice(1, 3), 16), uU = parseInt(uR.slice(3, 5), 16), uV = parseInt(uR.slice(5, 7), 16);
    return "rgba(" + uT + ',' + uU + ',' + uV + ',' + uS + ')';
}
catch (uW) {
    return "rgba(162,89,255," + uS + ')';
} }; let ux = new Map(), uy = [], uz = null, uA = false, uB = false, uC = new Set(); const uD = () => { const uR = window.location.pathname.match(/[/](match|pre-match|veto)[/]([a-f0-9-]{36})/); return uR ? uR[2] : null; }, uE = async () => { const uR = uD(); if (!uR || uR === uz || uA)
    return; uA = true, uz = uR, ux = new Map(), uy = [], uH = null, uC = new Set(); try {
    const uS = window.location.pathname.startsWith("/pre-match/") || window.location.pathname.startsWith("/veto/") || window.location.pathname.includes("/veto"), uT = await (uS ? ll.get("/pre-match/" + uR) : ll.get('/match/' + uR)).then(v0 => v0.json()), uU = [...uT.playersA || [], ...uT.playersB || [], ...uT.players || [], ...uT.teamA?.['players'] || [], ...uT.teamB?.['players'] || [], ...uT.teams?.[0]?.["players"] || [], ...uT.teams?.[1]?.["players"] || [], ...uT.match?.["playersA"] || [], ...uT.match?.["playersB"] || [], ...uT.match?.['teamA']?.['players'] || [], ...uT.match?.["teamB"]?.["players"] || []], uV = uU.map(v0 => v0?.["user"] ? { ...v0.user, ...v0 } : v0).filter(Boolean);
    uV.forEach(v0 => { const v1 = String(v0.userId || v0.user?.['userId'] || v0.id || ''), v2 = v0.username || v0.user?.['username'] || ''; if (v1 && /^Deleted User/i.test(v2))
        uC.add(v1); });
    const uW = v0 => new Set((v0 || []).map(v1 => String(v1?.["userId"] || v1?.["user"]?.["userId"] || v1?.['id'] || '')).filter(Boolean)), uX = uW(uT.playersA || uT.teamA?.["players"] || uT.teams?.[0]?.['players'] || uT.match?.["playersA"] || uT.match?.['teamA']?.['players'] || []), uY = uW(uT.playersB || uT.teamB?.['players'] || uT.teams?.[1]?.['players'] || uT.match?.["playersB"] || uT.match?.["teamB"]?.['players'] || []);
    uy = [uX, uY].filter(v0 => v0.size > 0);
    const uZ = new Map();
    uV.forEach(v0 => { const v1 = String(v0.userId || v0.user?.["userId"] || v0.id || ''); if (!v1 || v1 === 'undefined' || v1 === '0')
        return; const v2 = v0.username || v0.user?.['username'] || ''; if (/^Deleted User/i.test(v2))
        return; const v3 = v0.lobbyId; if (!v3 || v3 === '00000000-0000-0000-0000-000000000000')
        return; if (!uZ.has(v3))
        uZ.set(v3, new Set()); uZ.get(v3).add(v1); }), uZ.forEach(v0 => { if (v0.size >= 2)
        v0.forEach(v1 => ux.set(v1, v0)); });
}
catch (v0) { } uA = false, uB = true, setTimeout(uM, 100); }, uF = () => { const uR = "display:inline-flex;align-items:center;gap:6px;padding:5px 14px;border-radius:8px;font-size:11px;font-weight:700;letter-spacing:0.03em;cursor:default;white-space:nowrap;pointer-events:auto;border:1.5px solid;width:fit-content;margin:6px 0px 6px 4px;"; return { 'partyBase': uR }; }, uG = () => { const uR = document.getElementById('gs-party-css'); if (uR)
    uR.remove(); const uS = document.createElement("style"); uS.id = "gs-party-css"; const { partyBase: uT } = uF(); uS.textContent = "\n                    @keyframes gs-fadein { from { opacity:0; transform:scale(0.95); } to { opacity:1; transform:scale(1); } }\n                    .gs-full-party { " + uT + '\x20animation:gs-fadein\x200.2s\x20ease\x20forwards;\x20}\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20', document.head.appendChild(uS); }; let uH = null, uI = 0; const uJ = () => { if (uH && Date.now() - uI < 600)
    return uH; const uR = Array.from(document.querySelectorAll("a[href^=\"/user/\"]")).filter(uW => uW.querySelector("img")), uS = new Map(); uR.forEach(uW => { const uX = uW.getAttribute('href').replace("/user/", '').trim(); if (!uX || isNaN(uX))
    return; if (uC.has(uX))
    return; const uY = (uW.textContent || uW.innerText || '').trim(); if (/^Deleted User/i.test(uY)) {
    uC.add(uX);
    return;
} const uZ = (uW.closest('[class]')?.["textContent"] || '').trim(); if (/^Deleted User/i.test(uZ)) {
    uC.add(uX);
    return;
} let v0 = uW.parentElement; while (v0 && v0 !== document.body) {
    const v1 = v0.querySelectorAll("a[href^=\"/user/\"]").length;
    if (v1 >= 2) {
        const v2 = v0.parentElement?.["querySelectorAll"]('a[href^=\x22/user/\x22]').length || 0;
        if (v2 > v1 || !v0.parentElement)
            break;
    }
    v0 = v0.parentElement;
} if (!v0 || v0 === document.body)
    return; if (!uS.has(v0))
    uS.set(v0, new Set()); uS.get(v0).add(uX); }); const uT = window.location.pathname.startsWith('/pre-match/') || window.location.pathname.startsWith("/match/") || window.location.pathname.startsWith("/veto/"), uU = new Map(); uS.forEach((uW, uX) => { const uY = uX.getBoundingClientRect(); if (uY.width > 0 && uY.width < 150)
    return; if (uT) {
    if (uW.size < 1)
        return;
    const uZ = window.innerWidth;
    if (uZ > 0 && uY.right < uY.left)
        return;
    if (uZ > 0 && uY.left > uZ * 0.82)
        return;
    uU.set(uX, uW);
}
else {
    if (uW.size < 1)
        return;
    const v0 = window.innerWidth;
    if (v0 > 0 && uY.left > v0 * 0.82)
        return;
    uU.set(uX, uW);
} }); if ((uT || !uT) && uy.length > 0) {
    const uW = new Map(), uX = new Set();
    uy.forEach(uY => { let uZ = null, v0 = -1; uU.forEach((v1, v2) => { if (uX.has(v2))
        return; let v3 = 0, v4 = 0; v1.forEach(v6 => { if (uY.has(v6))
        v3++;
    else
        v4++; }); if (v3 === 0)
        return; const v5 = v3 * 10 - v4; v5 > v0 && (v0 = v5, uZ = v2); }); if (uZ) {
        const v1 = new Set();
        uU.get(uZ).forEach(v2 => { if (uY.has(v2))
            v1.add(v2); }), v1.size > 0 && (uW.set(uZ, v1), uX.add(uZ));
    } });
    if (uW.size > 0)
        return uH = uW, uI = Date.now(), uW;
} const uV = uU.size > 0 ? uU : uS; return uH = uV, uI = Date.now(), uV; }, uK = ['#2ecc71', "#3498db", "#2ecc71", "#f39c12", '#9b59b6', "#1abc9c", "#e67e22", "#00bcd4", '#2ecc71', "#a29bfe"]; let uL = ''; const uM = () => { if (!uu())
    return; if (document.hidden)
    return; uG(); const uR = ux.size, uS = uz + '|' + uR + '|' + [...ux.keys()].sort().join(','); if (uS === uL && document.querySelector("[data-gs-party-block],[data-gs-rand]"))
    return; uL = uS, document.querySelectorAll('[data-gs-party-block],[data-gs-rand]').forEach(uV => uV.remove()); const uT = uJ(); let uU = 0; uT.forEach((uV, uW) => { const uX = uv(), uY = new Map(), uZ = new Map(), v0 = '#2ecc71', v1 = ux; uV.forEach(v4 => { if (uC.has(v4))
    return; const v5 = v1.get(v4); if (v5 && v5.size >= 2) {
    const v6 = [...v5].sort()[0];
    !uY.has(v6) && (uY.set(v6, v0), uU++), uZ.set(v4, uY.get(v6));
} }), uV.forEach(v4 => { if (uC.has(v4))
    return; !uZ.has(v4) && (uZ.set(v4, uK[uU % uK.length]), uU++); }); const v2 = new Map(); uV.forEach(v4 => { const v5 = v1.get(v4); if (v5 && v5.size >= 2) {
    const v6 = [...v5].sort()[0];
    if (!v2.has(v6))
        v2.set(v6, []);
    if (!v2.get(v6).includes(v4))
        v2.get(v6).push(v4);
} }); const v3 = [...uV].length; v2.forEach((v4, v5) => { if (v4.length < 2)
    v2.delete(v5); }); if (v2.size > 0) {
    const v4 = document.createElement('div');
    v4.setAttribute('data-gs-party-block', '1'), v4.style.cssText = 'display:flex;flex-direction:column;gap:4px;padding:4px\x200px\x206px\x200px;width:fit-content;max-width:100%;', v2.forEach((v7, v8) => { const v9 = uZ.get(v7[0]) || uX, va = document.createElement('div'); va.className = "gs-full-party", va.style.background = uw(v9, 0.22), va.style.borderColor = uw(v9, 0.8), va.style.color = v9, va.style.boxShadow = "0 0 4px " + uw(v9, 0.15), va.style.pointerEvents = 'auto', va.style.cursor = "pointer", va.innerHTML = '<i\x20class=\x22fas\x20fa-users\x22\x20style=\x22font-size:11px;color:inherit;\x22></i><span>FULL\x20PARTY\x20(' + v7.length + ")</span>", v4.appendChild(va); let vb = null; const vc = vd => { if (!vd)
        return; vd.style.transition = "opacity .15s ease, transform .15s cubic-bezier(.4,0,1,1)", vd.style.opacity = '0', vd.style.transform = "scale(.97)", setTimeout(() => { try {
        vd.remove();
    }
    catch (ve) { } }, 160); }; va.addEventListener("click", async (vd) => { vd.stopPropagation(), vd.preventDefault(); if (vb) {
        vc(vb), vb = null;
        return;
    } const ve = await Promise.all(v7.map(async (vj) => { try {
        const vk = await lJ.getUserById(vj), vl = vk?.['user'] || vk, vm = vl?.['avatar'] || null;
        return { 'uid': vj, 'name': vl?.["username"] || vj, 'avatar': vm };
    }
    catch (vn) {
        return { 'uid': vj, 'name': vj, 'avatar': null };
    } })); if (vb) {
        vc(vb), vb = null;
        return;
    } vb = document.createElement("div"), vb.style.cssText = "position:fixed;z-index:99999;border-radius:12px;padding:10px 12px 10px 14px;font-size:12px;color:hsl(var(--card-foreground));min-width:190px;background:hsl(var(--card) / 0.92);backdrop-filter:blur(16px);-webkit-backdrop-filter:blur(16px);border:1px solid hsl(var(--border));border-left:1px solid " + v9 + ";box-shadow:0 12px 32px rgba(0,0,0,.5);"; const vf = '<div\x20style=\x22font-weight:800;font-size:11px;letter-spacing:0.08em;color:hsl(var(--muted-foreground));margin-bottom:8px;text-transform:uppercase;\x22>👥\x20Party\x20(' + v7.length + ")</div>", vg = ve.map(vj => { const vk = vj.avatar ? vj.avatar.startsWith("http") ? vj.avatar : 'https://' + window.location.hostname + '/api/' + vj.avatar : null, vl = vk ? "<img src=\"" + kP(vk) + "\" style=\"width:26px;height:26px;border-radius:5px;flex-shrink:0;object-fit:cover;\">" : "<div style=\"width:26px;height:26px;border-radius:5px;flex-shrink:0;background:rgba(255,255,255,0.1);\"></div>"; return "<a href=\"/user/" + kP(encodeURIComponent(vj.uid)) + '\x22\x20style=\x22display:flex;align-items:center;gap:8px;margin-bottom:5px;text-decoration:none;color:#fff;padding:4px\x206px;border-radius:6px;\x22\x20onmouseover=\x22this.style.background=\x27rgba(255,255,255,0.1)\x27\x22\x20onmouseout=\x22this.style.background=\x27transparent\x27\x22>' + vl + "<span style=\"font-weight:700;font-size:12px;\">" + kP(vj.name || vj.uid) + '</span></a>'; }).join(''); vb.innerHTML = vf + vg, document.body.appendChild(vb); const vh = va.getBoundingClientRect(); vb.style.left = vh.left + vh.width / 2 - vb.offsetWidth / 2 + 'px', vb.style.top = vh.top - vb.offsetHeight - 8 + 'px', vb.style.transition = "opacity .16s ease, transform .16s cubic-bezier(.22,.61,.36,1)", vb.style.opacity = '0', vb.style.transform = "scale(.97)", void vb.offsetWidth, vb.style.opacity = '1', vb.style.transform = 'none'; const vi = vj => { vb && !vb.contains(vj.target) && vj.target !== va && (vc(vb), vb = null, document.removeEventListener("click", vi, true)); }; setTimeout(() => document.addEventListener('click', vi, true), 0); }); });
    let v5 = uW;
    const v6 = Array.from(uW.querySelectorAll('a[href^=\x22/user/\x22]'));
    if (v6.length > 0) {
        let v7 = v6[0];
        while (v7 && v7 !== uW) {
            if (v6.every(v8 => v7.contains(v8))) {
                v5 = v7;
                break;
            }
            v7 = v7.parentElement;
        }
    }
    v5.appendChild(v4);
} if (v2.size === 0 && v3 >= 2) {
    const v8 = '#e74c3c', v9 = document.createElement("div");
    v9.setAttribute('data-gs-party-block', '1'), v9.style.cssText = 'display:inline-flex;flex-direction:column;gap:4px;padding:4px\x200px\x206px\x200px;width:fit-content;';
    const va = document.createElement('div');
    va.className = "gs-full-party", va.style.background = uw(v8, 0.22), va.style.borderColor = uw(v8, 0.8), va.style.color = v8, va.style.boxShadow = '0\x200\x204px\x20' + uw(v8, 0.15), va.style.margin = '6px\x200px\x206px\x204px', va.innerHTML = '<i\x20class=\x22fas\x20fa-dice\x22\x20style=\x22font-size:11px;color:inherit;\x22></i><span>ALL\x20RANDOMS</span>', v9.appendChild(va);
    const vb = Array.from(uW.querySelectorAll("a[href^=\"/user/\"]"));
    let vc = uW;
    if (vb.length > 0) {
        let vd = vb[0];
        while (vd && vd !== uW) {
            if (vb.every(ve => vd.contains(ve))) {
                vc = vd;
                break;
            }
            vd = vd.parentElement;
        }
    }
    vc.appendChild(v9);
} }); }; let uN = location.pathname, uO = false; const uP = () => { if (uO)
    return; uO = true, requestAnimationFrame(() => { uO = false, uM(); }); }; setInterval(() => { location.pathname !== uN && (uN = location.pathname, uz = null, uB = false, ux = new Map(), uC = new Set(), uH = null, uL = '', document.querySelectorAll("[data-gs-party-block],[data-gs-rand]").forEach(uS => uS.remove())); if (!uu())
    return; const uR = uD(); if (uR && uR !== uz)
    uE(); }, 500); let uQ = null; new kn(uR => { if (!uu() || !uB)
    return; const uS = uR.some(uT => [...uT.addedNodes].some(uU => uU.nodeType === 1 && uU.querySelector?.("a[href^=\"/user/\"]"))); if (!uS)
    return; clearTimeout(uQ), uQ = setTimeout(uP, 150); }).observe(document.body, { 'childList': true, 'subtree': true }), setTimeout(() => { if (uu())
    uE(); }, 50); })()); const oq = 'Managed\x20by\x20' + jG, or = () => { if (document.getElementById("pow-managed-css"))
    return; const ut = document.createElement('style'); ut.id = 'pow-managed-css', ut.textContent = 'p[data-pow-managed]{font-size:0!important;line-height:0!important;color:transparent!important}p[data-pow-managed]::after{content:\x22' + oq + "\";display:block;font-size:.75rem;line-height:1.1rem;white-space:nowrap;color:hsl(var(--accent))}[data-pow-locked]{position:relative!important;pointer-events:none!important;user-select:none!important}[data-pow-locked] > *{filter:saturate(.2)!important;opacity:.45!important}[data-pow-locked]::after{content:\"" + oq + "\";position:absolute;inset:-2px;display:flex;align-items:center;justify-content:center;text-align:center;font-size:13px;font-weight:600;color:hsl(var(--accent));background:hsl(var(--background) / .5);border-radius:.5rem;pointer-events:auto;cursor:not-allowed}", (document.head || document.documentElement).appendChild(ut); }, os = ["Base theme", 'Accent\x20color'], ot = ["Custom username color", "Avatar Border"], ou = () => { const ut = document.querySelector(".fa-palette")?.["closest"]('div.rounded-xl'); if (!ut)
    return; if (!ms('websiteModifiers')) {
    ut.querySelectorAll('[data-pow-locked]').forEach(ux => ux.removeAttribute('data-pow-locked'));
    return;
} const uu = Array.from(ut.querySelectorAll('*')).filter(ux => !ux.children.length), uv = ux => (ux.textContent || '').trim(), uw = uu.filter(ux => ot.indexOf(uv(ux)) >= 0); for (const ux of os) {
    const uy = uu.find(uA => uv(uA) === ux);
    if (!uy)
        continue;
    let uz = null;
    for (let uA = uy.parentElement; uA && uA !== ut; uA = uA.parentElement) {
        if (uw.some(uB => uA.contains(uB)))
            break;
        uz = uA;
    }
    if (!uz)
        continue;
    or();
    if (uz.getAttribute("data-pow-locked") !== '1')
        uz.setAttribute('data-pow-locked', '1');
} }, ov = () => { if (mq())
    return {}; const ut = { 'autoAccept': !!ms("autoAccept") }; return ms('privateMode') && (ut.allowBuddyRequests = false, ut.allowGuestbook = false, ut.hideFromUserList = true, ut.hideNameHistory = true, ut.hideOverallStats = true), ut; }, ow = ut => Object.prototype.hasOwnProperty.call(ov(), ut), ox = ['autoAccept', 'allowBuddyRequests', 'allowGuestbook', "hideFromUserList", "hideNameHistory", "hideOverallStats"], oy = 6, oz = (ut, uu) => { const uv = document.getElementById(ut); if (!uv || uv.getAttribute("role") !== 'checkbox')
    return 'missing'; const uw = uu ? 'checked' : 'unchecked'; if (uv.getAttribute("data-state") !== uw) {
    if ((uv.__powTries || 0) >= oy)
        return 'refused';
    if (!uv.__powClicking) {
        uv.__powClicking = true, uv.__powTries = (uv.__powTries || 0) + 1, oC = true;
        try {
            uv.click();
        }
        catch (uy) { }
        setTimeout(() => { try {
            uv.__powClicking = false;
        }
        catch (uz) { } }, 1200);
    }
    return "pending";
} uv.__powTries = 0, uv.style.opacity = '0.55', uv.style.cursor = 'not-allowed', uv.setAttribute("aria-disabled", "true"), uv.tabIndex = -1; if (!uv.__powLocked) {
    uv.__powLocked = true;
    try {
        new kn(() => oP()).observe(uv, { 'attributes': true, 'attributeFilter': ["data-state", 'aria-checked'] });
    }
    catch (uA) { }
    const uz = uB => { if (!ow(ut) || uv.__powClicking)
        return; uB.preventDefault(), uB.stopImmediatePropagation(); };
    uv.addEventListener("pointerdown", uz, true), uv.addEventListener("click", uz, true), uv.addEventListener("keydown", uz, true);
} const ux = oA(ut); return ux && (or(), ux.setAttribute("data-pow-managed", '1')), "held"; }, oA = ut => { const uu = document.querySelector('label[for=\x22' + ut + '\x22]'), uv = uu && uu.parentElement; return uv && (uv.querySelector(':scope\x20>\x20p') || uv.querySelector('p')) || null; }, oB = ut => { const uu = document.getElementById(ut); if (!uu || !uu.__powLocked)
    return; uu.style.opacity = '', uu.style.cursor = '', uu.removeAttribute('aria-disabled'), uu.tabIndex = 0; const uv = oA(ut); if (uv)
    uv.removeAttribute("data-pow-managed"); }; let oC = false, oD = 0, oE = false; const oF = ut => { try {
    if (!ut.isTrusted)
        return;
    if (ut.target && ut.target.closest && ut.target.closest("[id^=\"power\"], #pow-toast-host"))
        return;
    oE = true;
}
catch (uu) { } }; document.addEventListener("input", oF, true), document.addEventListener('change', oF, true); const oG = () => { if (!oC)
    return; if (oK) {
    oC = false;
    return;
} if (!/settings/i.test(window.location.pathname))
    return; if (Date.now() - oD < 5000)
    return; const ut = Array.from(document.querySelectorAll("button")).find(uu => { try {
    return (uu.textContent || '').trim() === "Save" && !uu.disabled && uu.offsetParent !== null;
}
catch (uv) {
    return false;
} }); if (!ut)
    return; if (oE) {
    oC = false, kG(kB("Press Save to store the settings " + jG + " manages"), 7000);
    return;
} oD = Date.now(), oC = false; try {
    ut.click();
}
catch (uu) { } kG(kB("Saved the settings " + jG + " manages"), 4000); }, oH = Object.freeze({ 'allowBuddyRequest': false, 'allowGuestbook': false, 'showInUserList': false, 'showNameHistory': false, 'showOverallStats': false }), oI = () => { if (mq())
    return {}; const ut = { 'autoAccept': !!ms('autoAccept') }; if (ms('privateMode'))
    Object.assign(ut, oH); return ut; }; let oJ = false, oK = false; const oL = { 'state': 'idle', 'at': null, 'changed': [], 'verified': null, 'error': null }, oM = async () => { const ut = oI(); if (!Object.keys(ut).length || oJ)
    return; const uu = lI(); if (!uu) {
    oL.state = "no_session";
    return;
} oJ = true, oL.at = new Date().toISOString(), oL.error = null; try {
    const uv = await ll.get("/user/" + uu + '/full').then(uA => uA.json());
    if (!uv || typeof uv !== "object" || String(uv.userId) !== String(uu)) {
        oL.state = 'not_my_record';
        return;
    }
    const uw = Object.keys(ut).filter(uA => !Object.prototype.hasOwnProperty.call(uv, uA));
    if (uw.length) {
        oL.state = "shape_changed", oL.missing = uw;
        return;
    }
    const ux = Object.keys(ut).filter(uA => uv[uA] !== ut[uA]);
    oL.changed = ux;
    if (!ux.length) {
        oK = true, oL.state = "already_correct", oL.verified = true;
        return;
    }
    for (const uA of ux)
        uv[uA] = ut[uA];
    const uy = await ll.post('/user/' + uu + "/false", uv);
    if (!uy.ok)
        throw new Error('HTTP\x20' + uy.status);
    oK = true, oC = false, oL.state = 'written';
    const uz = await ll.get('/user/' + uu + '/full').then(uB => uB.json()).catch(() => null);
    oL.verified = uz ? Object.keys(ut).every(uB => uz[uB] === ut[uB]) : null, kG(oL.verified === false ? kB('unmatched.gg\x20did\x20not\x20keep\x20those\x20settings') : kB('Applied\x20to\x20your\x20unmatched.gg\x20settings') + ':\x20' + ux.join(',\x20'), 5000);
}
catch (uB) {
    oK = false, oL.state = 'failed', oL.error = String(uB && uB.message || uB);
    try {
        km.log.debug("site settings write failed", uB);
    }
    catch (uC) { }
}
finally {
    oJ = false;
} }, oN = () => { try {
    const ut = ov(), uu = Object.entries(ut).map(([uv, uw]) => [uv, oz(uv, uw)]);
    if (!uu.some(uv => uv[1] === 'pending'))
        oG();
    for (const uv of ox) {
        const uw = uu.find(ux => ux[0] === uv);
        if (!uw || uw[1] === 'refused')
            oB(uv);
    }
    ou();
}
catch (ux) { } }; let oO = null; const oP = () => { if (oO)
    return; oO = setTimeout(() => { oO = null, oN(); }, 150); }; new kn(() => { if (!document.getElementById('autoAccept') && !document.getElementById("hideFromUserList") && !document.querySelector(".fa-palette"))
    return; oP(); }).observe(document.body, { 'childList': true, 'subtree': true }), oN(), setTimeout(() => { try {
    oM();
}
catch (ut) { } }, 4000); let oQ = null, oR = false; const oS = async () => { try {
    const ut = window.location.pathname;
    if (ut === oQ && oR)
        return;
    oQ = ut, oR = false, oE = false;
    try {
        qH();
    }
    catch (uv) { }
    try {
        const uw = document.getElementById("pow-discord-card");
        if (uw)
            uw.remove();
        oV = null;
    }
    catch (ux) { }
    const uu = window.location.pathname.match(/\/(pre-match|veto)\/([a-f0-9-]{36})/);
    if (uu && (!nV.preMatchData?.["matchId"] || nV.preMatchData.matchId !== uu[2]))
        try {
            const uy = await lJ.getPreMatchById(uu[2]);
            if (uy)
                nV.preMatchData = uy;
        }
        catch { }
    localStorage.getItem('um_token') ? document.body.classList.add("pow-loggedin") : document.body.classList.remove('pow-loggedin');
    try {
        const uz = window.location.pathname;
        document.body.classList.toggle("pow-home", uz === '/' || uz === '/home');
    }
    catch (uA) { }
    pc();
    try {
        tE();
    }
    catch (uB) { }
    if (ms("websiteModifiers")) {
        const uC = ml.websiteModifiers.subsettings.accentHexColorCode.value, uD = ml.websiteModifiers.subsettings.borderHexColorCode.value;
        if (mx(uC)) {
            const uE = lM(uC, true), uF = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(uE);
            let uG = uE;
            if (uF) {
                const uP = uF[1], uQ = uF[2], uR = Math.max(0, parseFloat(uF[3]) - 14);
                uG = uP + '\x20' + uQ + '%\x20' + uR + '%';
            }
            const uH = uC.replace('#', ''), uI = parseInt(uH.slice(0, 2), 16), uJ = parseInt(uH.slice(2, 4), 16), uK = parseInt(uH.slice(4, 6), 16), uL = 0.2126 * uI + 0.7152 * uJ + 0.0722 * uK, uM = uL < 140 ? "0 0% 100%" : "0 0% 8%", uN = document.documentElement;
            uN.style.setProperty('--accent', uE, "important"), uN.style.setProperty("--accent-dark", uG, "important"), uN.style.setProperty('--accent-foreground', uM, "important"), uN.style.setProperty("--pow-accent", '#' + uH, "important");
            let uO = document.getElementById("pow-accent-override");
            !uO && (uO = document.createElement('style'), uO.id = 'pow-accent-override', document.head.appendChild(uO)), uO.textContent = "\n                        :root, html, body, [data-theme] {\n                            --accent: " + uE + " !important;\n                            --accent-dark: " + uG + " !important;\n                            --accent-foreground: " + uM + " !important;\n                            --pow-accent: #" + uH + '\x20!important;\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20}\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20' + my;
        }
        mx(uD) && document.documentElement.style.setProperty("--border", lM(uD, true), "important");
    }
    mC(), nm(), nk(), nr();
    window.location.pathname === "/register" && oc(uS => { if (window.location.pathname !== "/register") {
        uS.disconnect();
        return;
    } const uT = document.querySelector('form'); if (!uT || uT._powDone)
        return; uT._powDone = true, uS.disconnect(); const uU = () => getComputedStyle(document.documentElement).getPropertyValue('--pow-accent').trim() || '#e8a8d8', uV = vx => { const vy = (vx || '').replace('#', '').match(/.{1,2}/g); if (!vy || vy.length < 3)
        return "232,168,216"; return vy.slice(0, 3).map(vz => parseInt(vz, 16)).join(','); }, uW = uV(uU()), uX = document.createElement("style"); uX.id = 'pow-reg-style', uX.textContent = "\n                        /* Opacity only. This was a 12px rise over 0.45s, sixty\n                           lines under a comment citing the rule against it. */\n                        @keyframes powRegFade { from { opacity:0; } to { opacity:1; } }\n                        @keyframes powRegHalo { 0% { transform: scale(.78); opacity:.45;} 100% { transform: scale(1.55); opacity:0;} }\n                        @keyframes powRegSpin { to { transform: rotate(360deg);} }\n                        /* What the shuffle icon means, performed: the two arrows change\n                           places. Once under the pointer, on a loop while a name is on\n                           its way. */\n\n                        /* strip site form chrome — keep only captcha + submit + \"already\" link */\n                        body.pow-reg-page form, body.pow-reg-page form > div { background: transparent !important; border: none !important; box-shadow: none !important; padding: 0 !important; margin: 0 !important; max-width: none !important; width: 100% !important; }\n                        body.pow-reg-page form > div:has(iframe) { display:flex !important; justify-content:center !important; padding: 2px 0 0 !important; }\n                        body.pow-reg-page form iframe { border-radius: 6px !important; }\n\n                        /* submit (register) button — ghost / outline (matches the site's \"Already have an account?\" button) */\n                        body.pow-reg-page form button[type=submit] {\n                            width:100% !important; height:2.5rem !important; margin-top: 14px !important; padding: 0 .875rem !important;\n                            background: transparent !important; color: hsl(var(--foreground)) !important;\n                            border: 1px solid hsl(var(--border)) !important; border-radius: .625rem !important;\n                            font: 600 14px/1 'Inter','Segoe UI', sans-serif !important; letter-spacing: .2px !important;\n                            cursor: pointer !important; transition: background .2s ease, color .2s ease, border-color .2s ease, transform .12s ease !important;\n                        }\n                        body.pow-reg-page form button[type=submit]:hover:not(:disabled) { background: hsl(var(--secondary) / 0.5) !important; color: hsl(var(--secondary-foreground)) !important; border-color: hsl(var(--secondary)) !important; }\n                        body.pow-reg-page form button[type=submit]:active:not(:disabled) { transform: scale(.98) !important; }\n                        body.pow-reg-page form button[type=submit]:disabled { opacity: .5 !important; cursor: not-allowed !important; }\n\n                        body.pow-reg-page form a { color: hsl(var(--accent)) !important; text-decoration: none !important; font-weight: 600 !important; }\n                        body.pow-reg-page form a:hover { text-decoration: underline !important; }\n                        body.pow-reg-page form > div:has(a) { font-size: 12px !important; color: hsl(var(--muted-foreground)) !important; text-align: center !important; padding: 12px 0 0 !important; }\n\n                        /* === Card === */\n                        .pow-reg-scene { font-family: 'Inter','Segoe UI', sans-serif; max-width: 380px; margin: 48px auto; padding: 0 16px; animation: powRegFade .45s ease both; }\n                        .pow-reg-card { position: relative; padding: 42px 24px 24px; background: hsl(var(--card)); border: 1px solid hsl(var(--border)); border-radius: 16px; box-shadow: 0 24px 60px rgba(0,0,0,.55); overflow: hidden; }\n                        .pow-reg-card::before { content:''; position:absolute; top:0; left:0; right:0; height:2px; background: linear-gradient(90deg, transparent, hsl(var(--accent)), transparent); }\n\n                        /* hero — avatar + face choices */\n                        .pow-reg-hero { text-align: center; }\n                        .pow-reg-ava-wrap { position: relative; width: 88px; height: 88px; margin: 6px auto 18px; }\n                        .pow-reg-halo { position:absolute; inset:0; border-radius:50%; border: 1px solid rgba(" + uW + ",.4); animation: powRegHalo 2.6s ease-out infinite; pointer-events:none; }\n                        .pow-reg-halo:nth-of-type(2) { animation-delay: .9s; }\n                        .pow-reg-halo:nth-of-type(3) { animation-delay: 1.8s; }\n                        .pow-reg-ava { width: 88px; height: 88px; border-radius: 50%; object-fit: cover; background: hsl(var(--secondary)); box-shadow: 0 0 0 1px hsl(var(--border)), 0 0 22px rgba(" + uW + ',.22);\x20transition:\x20transform\x20.35s\x20cubic-bezier(.2,.7,.2,1),\x20box-shadow\x20.25s\x20ease,\x20filter\x20.25s\x20ease;\x20cursor:\x20pointer;\x20position:\x20relative;\x20z-index:\x202;\x20display:\x20block;\x20}\x0a\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20\x20.pow-reg-ava-wrap:hover\x20.pow-reg-ava\x20{\x20transform:\x20scale(1.05);\x20box-shadow:\x200\x200\x200\x201px\x20hsl(var(--accent)),\x200\x200\x2034px\x20rgba(' + uW + ",.45); }\n                        .pow-reg-ava.loading { filter: grayscale(.5) brightness(.7); }\n                        .pow-reg-ava-refresh { position: absolute; bottom: -2px; right: -2px; width: 28px; height: 28px; border-radius: 50%; background: hsl(var(--secondary)); border: 1px solid hsl(var(--border)); color: hsl(var(--accent)); display: flex; align-items: center; justify-content: center; cursor: pointer; font-size: 11px; padding: 0; transition: transform .35s cubic-bezier(.2,.7,.2,1), background .2s ease, color .2s ease; z-index: 4; }\n                        .pow-reg-ava-refresh:hover { transform: rotate(180deg); background: hsl(var(--accent)); color: hsl(var(--accent-foreground)); }\n                        .pow-reg-ava-refresh.spinning i { animation: powRegSpin .7s linear infinite; }\n\n                        /* avatar choices — flex so a partial last row stays centred (no lopsided grid) */\n                        .pow-reg-ava-grid { display:flex; flex-wrap:wrap; justify-content:center; gap:8px; margin: 0 0 16px; min-height:34px; }\n                        .pow-reg-ava-choice { width:34px; height:34px; border-radius:50%; border:1px solid hsl(var(--border)); background:hsl(var(--secondary)); padding:0; overflow:hidden; cursor:pointer; opacity:.7; transition: transform .18s ease, opacity .18s ease, border-color .18s ease, box-shadow .18s ease; }\n                        .pow-reg-ava-choice img { width:100%; height:100%; object-fit:cover; display:block; }\n                        .pow-reg-ava-choice:hover { opacity:1; transform:scale(1.1); border-color:hsl(var(--accent)); }\n                        .pow-reg-ava-choice.active { opacity:1; border-color:hsl(var(--accent)); box-shadow:0 0 0 2px hsl(var(--accent)), 0 0 14px rgba(" + uW + ",.4); }\n\n                        /* editable nickname + dice (reroll among scraped names) */\n                        .pow-reg-namerow { display:flex; align-items:center; gap:8px; }\n                        .pow-reg-name-input { flex:1; min-width:0; height:44px; padding:0 14px; border-radius:10px; border:1px solid hsl(var(--border)); background:hsl(var(--secondary)); color:hsl(var(--foreground)); font:700 16px/1 'Inter','Segoe UI', sans-serif; text-align:center; outline:none; transition:border-color .2s ease, box-shadow .2s ease; }\n                        .pow-reg-name-input::placeholder { color:hsl(var(--muted-foreground)); font-weight:500; }\n                        .pow-reg-name-input:focus { border-color:hsl(var(--accent)); box-shadow:0 0 0 3px hsl(var(--accent) / 0.15); }\n                        .pow-reg-dice { flex:0 0 auto; width:44px; height:44px; border-radius:10px; border:1px solid hsl(var(--border)); background:hsl(var(--secondary)); color:hsl(var(--accent)); display:flex; align-items:center; justify-content:center; cursor:pointer; font-size:16px; transition:background .18s ease, color .18s ease, border-color .18s ease; }\n                        .pow-reg-dice:hover { background:hsl(var(--accent)); color:hsl(var(--accent-foreground)); border-color:hsl(var(--accent)); }\n                        /* The icon answers the pointer the way the one beside the avatar\n                           does -- that one turns, this one swaps sides. Both say what\n                           pressing them will do, which is the whole job of a hover on a\n                           control whose only label is an icon.\n\n                           The button itself no longer lifts a pixel, and the :active rule\n                           that existed purely to undo the lift went with it. See the\n                           animation rule in CLAUDE.md. */\n                        .pow-reg-dice i { transition: transform .35s cubic-bezier(.2,.7,.2,1); }\n                        .pow-reg-dice:hover i { transform: scaleX(-1); }\n\n                        /* The optional link. Quieter than the nickname on\n                           purpose: it is the one field somebody may skip. */\n                        .pow-reg-link-input { width:100%; margin-top:10px; height:38px; padding:0 12px; border-radius:10px; border:1px solid hsl(var(--border)); background:hsl(var(--secondary) / .6); color:hsl(var(--foreground)); font:500 13px/1 'Inter','Segoe UI', sans-serif; text-align:center; outline:none; transition:border-color .2s ease, box-shadow .2s ease; }\n                        .pow-reg-link-input::placeholder { color:hsl(var(--muted-foreground)); font-size:12px; }\n                        .pow-reg-link-input:focus { border-color:hsl(var(--accent)); box-shadow:0 0 0 3px hsl(var(--accent) / 0.15); }\n\n                        .pow-reg-verify { margin-top: 16px; }\n                    ", document.head.appendChild(uX), document.body.classList.add("pow-reg-page"); const uY = () => { let vx = uT; for (let vy = 0; vy < 9; vy++) {
        vx = vx?.['parentElement'];
        if (!vx || vx === document.body)
            break;
        const vz = typeof vx.className === "string" ? vx.className : '';
        if (vz.indexOf("pow-reg") !== -1)
            continue;
        vx.style.setProperty('background', "transparent", "important"), vx.style.setProperty('border', "none", 'important'), vx.style.setProperty("box-shadow", 'none', 'important'), vx.style.setProperty('padding', '0', "important");
    } }; uY(), setTimeout(uY, 500), document.querySelectorAll('h1,h2,h3,p').forEach(vx => { if (!vx.closest("form"))
        vx.style.display = "none"; }); const uZ = () => { Array.from(uT.children).forEach(vx => { const vy = vx.querySelector('iframe[src*=\x22hcaptcha\x22]') || vx.querySelector('[class*=\x22captcha\x22]') || vx.querySelector("[data-sitekey]") || vx.querySelector(".h-captcha") || vx.className?.["includes"]?.("captcha"), vz = vx.tagName === "BUTTON" && vx.type === "submit" || vx.querySelector('button[type=\x22submit\x22]'), vA = vx.textContent?.['includes']('Already'); !vy && !vz && !vA ? vx.style.setProperty("display", 'none', 'important') : vx.style.removeProperty("display"); }); }, v0 = new kn(uZ); v0.observe(uT, { 'childList': true, 'subtree': true }), uZ(); const v1 = document.createElement("div"); v1.className = "pow-reg-scene"; const v2 = document.createElement('div'); v2.className = "pow-reg-card"; const v3 = document.createElement('div'); v3.className = "pow-reg-hero"; const v4 = document.createElement("div"); v4.className = 'pow-reg-ava-wrap'; for (let vx = 0; vx < 3; vx++) {
        const vy = document.createElement("div");
        vy.className = 'pow-reg-halo', v4.appendChild(vy);
    } const v5 = document.createElement("img"); v5.className = "pow-reg-ava", v5.src = 'https://unmatched.gg/api/avatars/user/default.png'; const v6 = document.createElement("button"); v6.type = "button", v6.className = "pow-reg-ava-refresh", v6.title = 'New\x20faces', v6.innerHTML = '<i\x20class=\x22fas\x20fa-sync\x22\x20style=\x22pointer-events:none;\x22></i>', v4.appendChild(v5), v4.appendChild(v6), v3.appendChild(v4); const v7 = document.createElement('div'); v7.className = "pow-reg-ava-grid", v3.appendChild(v7), v2.appendChild(v3); const v8 = document.createElement("div"); v8.className = 'pow-reg-namerow'; const v9 = document.createElement("input"); v9.type = "text", v9.maxLength = 32, v9.spellcheck = false, v9.autocomplete = "off", v9.className = "pow-reg-name-input", v9.placeholder = "nickname", l5(v9); const va = document.createElement("button"); va.type = "button", va.className = 'pow-reg-dice', va.title = 'Random\x20nickname', va.innerHTML = '<i\x20class=\x22fas\x20fa-shuffle\x22\x20style=\x22pointer-events:none;\x22></i>', v8.appendChild(v9), v8.appendChild(va), v2.appendChild(v8); const vb = document.createElement('input'); vb.type = "text", vb.id = "pow-reg-link", vb.spellcheck = false, vb.autocomplete = 'off', vb.className = 'pow-reg-link-input', l5(vb), vb.placeholder = 'link\x20(optional)\x20—\x20e.g.\x20the\x20Steam\x20profile', v2.appendChild(vb); const vc = document.createElement("div"); vc.className = "pow-reg-verify", v2.appendChild(vc), v1.appendChild(v2), uT.parentElement.insertBefore(v1, uT), vc.appendChild(uT); let vd = null, ve = false, vf = []; const vg = 'avatars/user/default.png', vh = vz => "https://unmatched.gg/api/" + String(vz || '').replace(/^\/+/, ''); let vi = new Set(), vj = new Set(), vk = false, vl = 0; const vm = new Map(), vn = vz => { if (!vz)
        return false; const vA = String(vz).toLowerCase().split('?')[0].split('#')[0]; if (vA.includes("default"))
        return false; if (vA.endsWith('.png'))
        return false; return true; }, vo = vz => { if (!vn(vz))
        return Promise.resolve(false); const vA = String(vz).toLowerCase(); if (vm.has(vA))
        return Promise.resolve(vm.get(vA)); return new Promise(vB => { let vC = false, vD = null; const vE = new Image(), vF = vG => { if (vC)
        return; vC = true; if (vD)
        clearTimeout(vD); vE.onload = null, vE.onerror = null, vm.set(vA, vG), vB(vG); }; vD = setTimeout(() => { try {
        vE.src = '';
    }
    catch { } vF(false); }, 3000), vE.onload = () => { vF(!(vE.naturalWidth === 200 && vE.naturalHeight === 200)); }, vE.onerror = () => vF(false), vE.src = vh(vz); }); }, vp = vz => { if (!vz)
        return false; const vA = String(vz).toLowerCase(); if (vj.has(vA))
        return false; return vj.add(vA), true; }, vq = vz => { if (!vz || vf.length - 1 >= 10)
        return false; return vf.push(vz), vr(), true; }, vr = () => { v7.innerHTML = '', vf.forEach(vz => { const vA = document.createElement("button"); vA.type = "button", vA.className = 'pow-reg-ava-choice' + (vz === vd ? '\x20active' : ''); const vB = document.createElement("img"); vB.src = vh(vz), vA.appendChild(vB), vA.addEventListener("click", () => { vd = vz, v5.src = vh(vd), vr(); }), v7.appendChild(vA); }); }, vs = () => { const vz = km.nick.pick(v9.value); return v9.value = vz, vz; }, vt = async () => { if (vk)
        return; vk = true; const vz = vl, vA = 10, vB = 20, vC = 1400; let vD = 0; try {
        await new Promise(vE => { let vF = 0, vG = false; const vH = () => { if (vG)
            return; vG = true, vE(); }, vI = () => { while (vD < vC) {
            const vK = Math.floor(Math.random() * 270000);
            vD++;
            if (vi.has(vK))
                continue;
            return vi.add(vK), vK;
        } return null; }, vJ = () => { if (vG)
            return; if (vz !== vl) {
            vH();
            return;
        } if (vf.length - 1 >= vA) {
            vH();
            return;
        } while (vF < vB && vf.length - 1 < vA && vD < vC) {
            const vK = vI();
            if (vK === null)
                break;
            vF++, ((async () => { try {
                const vL = await lJ.getUserById(vK), vM = vL?.["user"]?.["avatar"];
                if (vz === vl && vM && vn(vM) && vp(vM)) {
                    const vN = await vo(vM);
                    if (vz === vl && vN && vf.length - 1 < vA) {
                        vq(vM);
                        if (vf.length - 1 >= vA)
                            vH();
                    }
                }
            }
            catch { } vF--; if (vG)
                return; if (vf.length - 1 >= vA)
                vH();
            else {
                if (vD >= vC && vF === 0)
                    vH();
                else
                    vJ();
            } })());
        } if (!vG && vD >= vC && vF === 0)
            vH(); }; vJ(); });
    }
    finally {
        vk = false;
    } }, vu = async () => { if (ve)
        return; ve = true, vl++, vf = [], vd = null, vi = new Set(), vj = new Set([vg.toLowerCase()]), v5.classList.add("loading"), v6.classList.add('spinning'), vf.push(vg), vd = vg, v5.src = vh(vg), vr(); try {
        await vt(), v5.src = vh(vd);
    }
    finally {
        v5.classList.remove("loading"), v6.classList.remove('spinning'), ve = false;
    } }, vv = () => { const vz = document.querySelector("form select"); if (!vz)
        return []; return Array.from(vz.children).map(vA => vA.value).filter(Boolean); }; vs(), vu(), va.addEventListener("click", vs), v6.addEventListener("click", vu); const vw = uT.querySelector('button[type=\x22submit\x22]'); if (vw) {
        const vz = vF => new Promise((vG, vH) => { GM_xmlhttpRequest({ 'method': "GET", 'url': vF, 'headers': { 'Accept': "application/json" }, 'timeout': 10000, 'onload': vI => { if (vI.status < 200 || vI.status >= 300) {
                vH(new Error('HTTP\x20' + vI.status));
                return;
            } try {
                vG(JSON.parse(vI.responseText));
            }
            catch (vJ) {
                vH(new Error("unreadable answer"));
            } }, 'onerror': () => vH(new Error("network")), 'ontimeout': () => vH(new Error('timed\x20out')), 'onabort': () => vH(new Error('aborted')) }); }), vA = () => { const vF = of(12, oe.ALPHA).toLowerCase() + '@catchmail.io'; return { 'address': vF, 'mine': false, 'read': async () => { const vG = await vz('https://api.catchmail.io/api/v1/mailbox?address=' + encodeURIComponent(vF)), vH = vG.messages || [], vI = []; for (const vJ of vH.slice(0, 5)) {
                const vK = await vz("https://api.catchmail.io/api/v1/message/" + vJ.id + "?mailbox=" + encodeURIComponent(vF));
                vI.push({ 'from': vK.from || '', 'subject': vK.subject || '', 'text': vK.body?.["text"] || '', 'html': vK.body?.['html'] || '' });
            } return vI; } }; }, vB = async () => { try {
            const vF = await km.mailbox.take();
            if (vF)
                return { 'address': vF.address, 'mine': true, 'read': () => km.mailbox.inbox(vF.address) };
        }
        catch (vG) {
            try {
                km.log.warn("own mailbox failed, falling back", vG);
            }
            catch (vH) { }
        } return kG(kB("Our mailbox is unavailable — this account is being made on a public inbox. Do not rely on it for a password reset."), 12000), vA(); }, vC = vF => { const vG = []; for (const vH of vF || []) {
            const vI = (vH.text || '') + '\x0a' + (vH.html || ''), vJ = vI.match(/https?:\/\/[^\s"'<>\\\]]+/g) || [];
            for (const vK of vJ)
                vG.push(vK.replace(/[.,;:)]+$/, ''));
        } return vG.find(vL => /confirm|verify|activate/i.test(vL)) || vG[0] || ''; }, vD = vF => { const vG = String(vF).split('#')[0].split('?')[0].replace(/\/+$/, ''); return vG.substring(vG.lastIndexOf('/') + 1); }, vE = vF => new Promise(vG => setTimeout(vG, vF));
        vw.addEventListener('click', async (vF) => { vF.preventDefault(), vF.stopImmediatePropagation(); const vG = (vO, vP) => { if (vO)
            kG(vO, vP || 6000); vw.disabled = false, vw.textContent = "Register", va.disabled = false, v9.readOnly = false; }, vH = document.querySelector('[name=\x22h-captcha-response\x22]')?.["value"]; if (!vH) {
            kG('Please\x20complete\x20the\x20captcha.');
            return;
        } const vI = vv(), vJ = vI[Math.floor(Math.random() * vI.length)] || 'US', vK = v9.value.trim() || vs(), vL = of(22, oe.ALPHANUMERIC_EXTENDED); v9.value = vK, vw.disabled = true, vw.textContent = 'Registering...', va.disabled = true, v9.readOnly = true, kG('Creating\x20account...', 3000); const vM = await vB(), vN = vM.address; try {
            let vO;
            try {
                vO = await ll.post("/user/register", { 'username': vK, 'password': vL, 'email': vN, 'country': vJ, 'captchaToken': vH + '\x20' + og(), 'allowGuestbook': false, 'allowBuddyRequest': false }).then(vX => vX.json());
            }
            catch (vX) {
                kG("Registration result is unknown. Keep this page open and record the generated credentials.", 9000), lY(v2, vK, vN, vL, false, 'unknown');
                return;
            }
            if (vO?.['message'] || vO?.["title"]) {
                vG(vO.message || vO.title, 5000);
                return;
            }
            const vP = vO?.["userId"], vQ = Number(vP);
            if (typeof vP !== "number" && typeof vP !== 'string' || !Number.isSafeInteger(vQ) || vQ <= 0) {
                kG("Account may have been created, but the site returned no usable account ID. Keep this page open.", 9000), lY(v2, vK, vN, vL, false);
                return;
            }
            while (!await lW(vQ, vN, vL)) {
                kG("Account created, but saving failed. Keep this page open and retry.", 9000), await lY(v2, vK, vN, vL);
            }
            kG('Account\x20created.\x20Verifying\x20the\x20e-mail…', 5000);
            const vR = Date.now() + 5 * 60 * 1000;
            let vS = '', vT = 0;
            while (Date.now() < vR) {
                if (!vw.isConnected)
                    return;
                let vY;
                try {
                    vY = await vM.read(), vT = 0;
                }
                catch (vZ) {
                    if (++vT >= 8) {
                        vG("Could not read the mailbox (" + vZ.message + "). The password is saved; verification is still pending.", 9000);
                        return;
                    }
                    await vE(2500);
                    continue;
                }
                vS = vC(vY);
                if (vS)
                    break;
                await vE(2500);
            }
            if (!vS) {
                vG('No\x20verification\x20link\x20arrived\x20in\x20five\x20minutes.\x20The\x20password\x20is\x20saved;\x20verification\x20is\x20still\x20pending.', 9000);
                return;
            }
            let vU;
            try {
                vU = await ll.post('/auth/confirm/' + vD(vS), { 'value': og() }).then(w0 => w0.json());
            }
            catch (w0) {
                vG('Confirm\x20failed:\x20' + w0.message + ". Opening the link instead.", 8000), window.open(vS);
                return;
            }
            if (typeof vU?.['token'] !== 'string' || !vU.token || typeof vU?.['refreshToken'] !== "string" || !vU.refreshToken.split('\x20')[0] || String(lH(vU.token)?.["uid"]) !== String(vQ)) {
                vG("Activation returned no usable session. The generated password is saved; opening the link instead.", 8000), window.open(vS);
                return;
            }
            const vV = vU.refreshToken.split('\x20')[0];
            while (!await lX(vQ, vU.token, vV)) {
                kG("Account verified, but saving its session failed. Keep this page open and retry.", 9000), await lY(v2, vK, vN, vL);
            }
            try {
                const w1 = document.getElementById("pow-reg-link"), w2 = w1 ? w1.value.trim() : '';
                if (w2 && ti(w2))
                    th(vQ, w2);
            }
            catch (w3) { }
            localStorage.setItem("um_token", vU.token), localStorage.setItem('um_refresh_token', vV), km.registration.report({ 'username': vK, 'userId': vQ, 'mailbox': vM.mine ? "own" : "fallback" });
            if (vd && !vd.includes('default')) {
                await new Promise(w7 => setTimeout(w7, 500));
                const w4 = w7 => /png/i.test(w7) ? 'png' : /webp/i.test(w7) ? 'webp' : /gif/i.test(w7) ? "gif" : 'jpg';
                let w5 = false, w6 = '';
                for (let w7 = 0; w7 < 3 && !w5; w7++) {
                    try {
                        if (w7 > 0)
                            await new Promise(we => setTimeout(we, 700 * w7));
                        const w8 = await fetch('https://unmatched.gg/api/' + vd, { 'mode': "cors" });
                        if (!w8.ok) {
                            w6 = 'src\x20' + w8.status;
                            continue;
                        }
                        const w9 = await w8.arrayBuffer();
                        if (!w9.byteLength) {
                            w6 = "empty src";
                            continue;
                        }
                        const wa = w8.headers.get('content-type') || "image/jpeg", wb = new File([w9], "avatar." + w4(wa), { 'type': wa }), wc = new FormData();
                        wc.append("file", wb);
                        const wd = await fetch('https://unmatched.gg/api/user/' + vQ + "/avatar", { 'method': 'POST', 'headers': { 'Authorization': 'Bearer\x20' + vU.token }, 'body': wc });
                        if (wd.ok) {
                            w5 = true;
                            break;
                        }
                        w6 = "upload " + wd.status;
                    }
                    catch (we) {
                        w6 = we && we.message || "net";
                    }
                }
                if (!w5)
                    try {
                        kG('⚠\x20Avatar\x20upload\x20failed\x20(' + w6 + ") — set it manually from profile", 6000);
                    }
                    catch (wf) { }
            }
            let vW = false;
            try {
                vW = await km.steamLink.begin({ 'ggUserId': vQ, 'whoami': wg => lJ.getUserById(wg) });
            }
            catch (wg) {
                try {
                    km.log.debug('steam\x20step\x20skipped', wg);
                }
                catch (wh) { }
            }
            vG('');
            if (!vW)
                await lZ(() => { window.location = '/'; });
        }
        catch (wi) {
            vG('Registration\x20error:\x20' + wi.message, 5000);
        } }, true);
    } });
    if (window.location.pathname.startsWith('/user/')) {
        const uS = window.location.pathname.match(/\d+/);
        if (uS) {
            const uT = new kn((uU, uV) => { const uW = document.querySelector('#userInfo\x20.fab.fa-discord') || Array.prototype.find.call(document.querySelectorAll(".fab.fa-discord"), v0 => !v0.closest('#pow-discord-card')); if (!uW)
                return; uV.disconnect(); try {
                const v0 = document.getElementById('userBannerContainer');
                if (v0 && v0.parentElement) {
                    const v1 = v0.parentElement.lastChild;
                    if (v1 && v1.querySelectorAll) {
                        v1.querySelectorAll(".bg-white\\/30").forEach(v2 => { v2.style.backgroundColor = ''; }), v1.querySelectorAll('.border-white\x5c/30').forEach(v2 => { v2.style.borderColor = ''; });
                        if (v1.style)
                            v1.style.removeProperty("--accent");
                    }
                    v0.style.removeProperty("--accent");
                }
            }
            catch (v2) { } const uX = uW.closest('a') || uW.parentElement, uY = uX && uX.getAttribute('href') || ''; try {
                if (ms('discordProfile')) {
                    const v3 = oW(uY);
                    if (v3)
                        pb(v3);
                }
            }
            catch (v4) { } const uZ = p0() || uS[0]; try {
                p6(uZ, uX);
            }
            catch (v5) { } try {
                p3(uZ);
            }
            catch (v6) { } });
            uT.observe(document.body, { 'childList': true, 'subtree': true });
        }
    }
    try {
        sU(), t4(), t9(), t2();
    }
    catch (uU) { }
    try {
        nC(), nH(), nG();
    }
    catch (uV) { }
    oR = true;
}
catch (uW) {
    console.error("[power] aJ error:", uW);
} }, oT = () => { if (!ms("adBlocker"))
    return; document.querySelectorAll('a[href*=\x22/api/campaign/\x22]').forEach(ut => { const uu = ut.closest('div'); uu ? uu.remove() : ut.remove(); }), document.querySelectorAll('img[src*=\x22/assets/campaign/\x22]').forEach(ut => { const uu = ut.closest("div"); uu ? uu.remove() : ut.remove(); }); }, oU = new Map(); let oV = null; const oW = ut => { if (!ut)
    return ''; const uu = ut.match(/id\.rappytv\.com\/(\d{15,25})/i) || ut.match(/discord(?:app)?\.com\/users\/(\d{15,25})/i) || ut.match(/(\d{15,25})/); return uu ? uu[1] : ''; }, oX = ut => { try {
    return new Date(Number((BigInt(ut) >> 0x16n) + 0x14aa2cab000n)).toUTCString();
}
catch (uu) {
    return '';
} }, oY = ut => new Promise((uu, uv) => { const uw = 'https://id.rappytv.com/' + encodeURIComponent(ut); if (typeof GM_xmlhttpRequest !== "function") {
    fetch(uw).then(ux => ux.text()).then(uu).catch(uv);
    return;
} try {
    GM_xmlhttpRequest({ 'method': "GET", 'url': uw, 'headers': { 'Accept': "text/html" }, 'timeout': 9000, 'onload': ux => uu(ux.responseText || ''), 'onerror': () => uv(new Error("net")), 'ontimeout': () => uv(new Error('timeout')) });
}
catch (ux) {
    uv(ux);
} }), oZ = (ut, uu) => { try {
    const uv = new DOMParser().parseFromString(ut || '', 'text/html'), uw = uE => { const uF = Array.from(uv.querySelectorAll("p strong")).find(uH => (uH.textContent || '').trim().toLowerCase() === uE); if (!uF || !uF.parentElement)
        return ''; const uG = uF.parentElement.querySelector(".resulth"); return uG ? (uG.textContent || '').trim() : ''; }, ux = uv.querySelector("img.avyimg");
    let uy = ux ? ux.getAttribute("src") || '' : '';
    if (uy)
        uy = uy.replace(/([?&])size=\d+/i, "$1size=128");
    const uz = uw('global\x20name') || uw("username"), uA = uw("display name"), uB = Array.from(uv.querySelectorAll('p\x20strong')).find(uE => (uE.textContent || '').trim().toLowerCase() === "badges"), uC = uB && uB.parentElement ? Array.from(uB.parentElement.querySelectorAll("img.badgepng")).map(uE => { let uF = uE.getAttribute('src') || ''; if (uF && !/^https?:/i.test(uF))
        uF = "https://id.rappytv.com/" + uF.replace(/^\.?\//, ''); return uF; }).filter(Boolean) : [], uD = uw("created") || oX(uu);
    if (!uz && !uA && !uy)
        return null;
    return { 'id': String(uu), 'avatar': uy, 'globalName': uz, 'displayName': uA, 'badges': uC, 'created': uD };
}
catch (uE) {
    return null;
} }, p0 = () => { const ut = /\/user\/(\d{1,20})(?:[/?#]|$)/.exec(window.location.pathname || ''); if (ut)
    return ut[1]; try {
    const uu = document.querySelector("#userInfo h1"), uv = /#(\d{1,20})\b/.exec(uu && uu.textContent || '');
    if (uv)
        return uv[1];
}
catch (uw) { } return ''; }; let p1 = "mine"; const p2 = ut => { try {
    const uu = new Date(ut);
    if (isNaN(uu))
        return '';
    const uv = Math.floor((Date.now() - uu.getTime()) / 86400000);
    if (uv <= 0)
        return kB("today");
    if (uv === 1)
        return kB("yesterday");
    if (uv < 30)
        return uv + kB('d\x20ago');
    return uu.toLocaleDateString();
}
catch (uw) {
    return '';
} }, p3 = ut => { if (!ut)
    return; const uu = document.getElementById('userInfo'); if (!uu || !uu.parentElement)
    return; const uv = document.getElementById('pow-note-card'); if (uv && uv.getAttribute('data-pow-uid') === String(ut))
    return; if (uv)
    uv.remove(); if (String(ut) === String(lI() || ''))
    return; const uw = kQ("div", 'rounded-xl\x20bg-card/80\x20backdrop-blur-sm\x20border\x20border-white/10\x20shadow-modern\x20text-card-foreground\x20transition-all\x20duration-200\x20p-4'); uw.id = "pow-note-card", uw.setAttribute("data-pow-uid", String(ut)); const ux = kQ('div', "flex items-center justify-between gap-2"), uy = kQ("div", "flex items-center gap-1"), uz = kQ('div', "text-muted-foreground", ''); uz.style.cssText = 'font-size:.65rem;', ux.appendChild(uy), ux.appendChild(uz), uw.appendChild(ux); const uA = kQ("div", ''); uw.appendChild(uA); const uB = uS => { uz.textContent = uS ? kB(uS) : ''; if (!uS)
    return; clearTimeout(uz._powSaid), uz._powSaid = setTimeout(() => { if (uz.isConnected)
    uz.textContent = ''; }, 2000); }, uC = (uS, uT) => { const uU = kQ("button", 'uppercase\x20font-semibold\x20transition-colors', kP(kB(uT))); return uU.type = "button", uU.setAttribute('data-pow-tab', uS), uU.style.cssText = "font-size:.65rem;letter-spacing:.1em;padding:.15rem .4rem;border-radius:.35rem;background:transparent;border:0;cursor:pointer;", uU.addEventListener("click", () => { p1 = uS, uR(); }), uy.appendChild(uU), uU; }, uD = uC("mine", "Yours"), uE = uC('shared', 'Shared'), uF = kQ("span", '', ''); uF.style.cssText = 'margin-left:.3rem;opacity:.75;', uE.appendChild(uF); const uG = () => { for (const uS of [uD, uE]) {
    const uT = uS.getAttribute("data-pow-tab") === p1;
    uS.style.color = uT ? 'hsl(var(--foreground))' : "hsl(var(--muted-foreground))", uS.style.background = uT ? "hsl(var(--secondary) / 0.6)" : 'transparent';
} }, uH = uS => { const uT = document.createElement('textarea'); return uT.className = 'w-full\x20rounded-md\x20bg-secondary/30\x20border\x20border-white/5\x20text-sm\x20text-foreground', uT.rows = 3, uT.spellcheck = false, uT.maxLength = 500, uT.placeholder = kB(uS), uT.style.cssText = "margin-top:.55rem;padding:.5rem .6rem;resize:vertical;outline:none;font:inherit;", uT; }; let uI = km.notes.noteFor(ut); const uJ = uH('Only\x20you\x20can\x20read\x20this.'); uJ.value = uI; const uK = () => { const uS = uJ.value.trim(); if (uS === uI)
    return; uB("Saving…"), km.notes.set(ut, uS).then(uT => { uI = uT; if (uJ.isConnected && uJ.value.trim() !== uT)
    uJ.value = uT; uB(uT ? "Saved" : "Cleared"); }).catch(() => uB("Could not save")); }; uJ.addEventListener("blur", uK), uJ.addEventListener('keydown', uS => { (uS.ctrlKey || uS.metaKey) && uS.key === "Enter" && (uS.preventDefault(), uJ.blur()); }); let uL = km.notes.sharedCached(ut) || [], uM = (uL.find(uS => uS.mine) || {}).note || ''; const uN = uH("Everyone with the app can read this."); uN.value = uM; const uO = () => { const uS = uN.value.trim(); if (uS === uM)
    return; uB('Saving…'), km.notes.setShared(ut, uS).then(uT => { uL = uT, uM = (uT.find(uU => uU.mine) || {}).note || '', uN.isConnected && uN.value.trim() !== uM && (uN.value = uM), uB(uM ? 'Saved' : "Cleared"), uR(); }).catch(() => uB("Could not save")); }; uN.addEventListener('blur', uO), uN.addEventListener('keydown', uS => { (uS.ctrlKey || uS.metaKey) && uS.key === "Enter" && (uS.preventDefault(), uN.blur()); }); const uP = kQ("div", 'flex\x20flex-col\x20gap-1.5'); uP.style.cssText = "margin-top:.55rem;"; const uQ = () => { uP.replaceChildren(); const uS = uL.filter(uT => !uT.mine); uF.textContent = uS.length ? String(uS.length) : ''; if (!uS.length) {
    const uT = kQ("div", "text-muted-foreground");
    uT.style.cssText = 'font-size:.7rem;', uT.textContent = kB("Nobody else has written about this player."), uP.appendChild(uT);
    return;
} for (const uU of uS) {
    const uV = kQ("div", "rounded-md bg-secondary/20 border border-white/5");
    uV.style.cssText = "padding:.4rem .55rem;";
    const uW = kQ("div", "text-sm text-foreground");
    uW.style.cssText = "white-space:pre-wrap;overflow-wrap:anywhere;", uW.textContent = uU.note, uV.appendChild(uW);
    const uX = p2(uU.updated_at);
    if (uX) {
        const uY = kQ('div', 'text-muted-foreground');
        uY.style.cssText = "font-size:.6rem;margin-top:.15rem;", uY.textContent = uX, uV.appendChild(uY);
    }
    uP.appendChild(uV);
} }, uR = () => { uG(), uQ(), uA.replaceChildren(), p1 === 'shared' ? (uA.appendChild(uN), uA.appendChild(uP)) : uA.appendChild(uJ); }; uR(), uu.parentElement.insertBefore(uw, uu.nextSibling), km.notes.refresh().then(() => { if (!uJ.isConnected && !uw.isConnected)
    return; const uS = km.notes.noteFor(ut); uS !== uI && uJ.value.trim() === uI && (uI = uS, uJ.value = uS); }).catch(() => { }), km.notes.shared(ut).then(uS => { if (!uw.isConnected)
    return; uL = uS; const uT = (uS.find(uU => uU.mine) || {}).note || ''; uT !== uM && uN.value.trim() === uM && (uM = uT, uN.value = uT), uR(); }).catch(() => { }); }, p4 = ut => { const uu = kQ("div", 'rounded-xl\x20bg-card/80\x20backdrop-blur-sm\x20border\x20border-white/10\x20shadow-modern\x20text-card-foreground\x20transition-all\x20duration-200\x20p-4'); uu.id = 'pow-discord-card', uu.setAttribute("data-pow-did", ut.id); const uv = kQ("div", "flex items-center gap-2 mb-3", '<i\x20class=\x22fab\x20fa-discord\x20text-muted-foreground\x20text-sm\x22\x20style=\x22pointer-events:none;\x22></i><span\x20class=\x22font-semibold\x20text-sm\x22\x20style=\x22pointer-events:none;\x22>Discord</span>'), uw = kQ('a', "ml-auto text-xs text-muted-foreground hover:text-accent transition-colors", '<i\x20class=\x22fas\x20fa-arrow-up-right-from-square\x22\x20style=\x22pointer-events:none;\x22></i>'); uw.href = "https://id.rappytv.com/" + ut.id, uw.target = "_blank", uw.title = "id.rappytv.com", uv.appendChild(uw), uu.appendChild(uv); const ux = kQ('div', 'flex\x20items-center\x20gap-3'), uy = document.createElement('img'); uy.className = 'shrink-0\x20rounded-full\x20bg-secondary', uy.style.cssText = "width:3rem;height:3rem;object-fit:cover;", uy.src = ut.avatar || "https://cdn.discordapp.com/embed/avatars/0.png", uy.onerror = () => { uy.src = 'https://cdn.discordapp.com/embed/avatars/0.png'; }, ux.appendChild(uy); const uz = kQ('div', 'flex-1\x20min-w-0'), uA = ut.displayName || ut.globalName || '#' + ut.id; uz.appendChild(kQ("div", 'text-sm\x20font-semibold\x20text-foreground\x20truncate', kP(uA))); if (ut.displayName && ut.globalName)
    uz.appendChild(kQ('div', 'text-xs\x20text-muted-foreground\x20truncate', '@' + kP(ut.globalName))); ux.appendChild(uz), uu.appendChild(ux); if (ut.badges && ut.badges.length) {
    const uB = kQ("div", 'flex\x20items-center\x20gap-1.5\x20mt-3\x20flex-wrap');
    ut.badges.forEach(uC => { const uD = document.createElement("img"); uD.src = uC, uD.style.cssText = "width:18px;height:18px;object-fit:contain;", uD.onerror = () => { uD.style.display = "none"; }, uB.appendChild(uD); }), uu.appendChild(uB);
} return ut.created && uu.appendChild(kQ("div", 'flex\x20items-center\x20gap-1.5\x20text-xs\x20text-muted-foreground\x20mt-3', '<i\x20class=\x22fas\x20fa-asterisk\x22\x20style=\x22font-size:.6rem;pointer-events:none;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kP(ut.created) + '</span>')), uu; }, p5 = ut => { const uu = kQ("div", 'rounded-xl\x20bg-card/80\x20backdrop-blur-sm\x20border\x20border-white/10\x20shadow-modern\x20text-card-foreground\x20transition-all\x20duration-200\x20p-4', "<div class=\"flex items-center gap-2 mb-3\"><i class=\"fab fa-discord text-muted-foreground text-sm\"></i><span class=\"font-semibold text-sm\">Discord</span></div><div class=\"flex items-center gap-3\"><div class=\"shrink-0 rounded-full bg-secondary\" style=\"width:3rem;height:3rem;\"></div><div class=\"flex-1 min-w-0 flex flex-col gap-1.5\"><div class=\"rounded bg-secondary\" style=\"height:.8rem;width:60%;\"></div><div class=\"rounded bg-secondary/60\" style=\"height:.7rem;width:40%;\"></div></div></div>"); return uu.id = 'pow-discord-card', uu.setAttribute("data-pow-did", String(ut)), uu; }, p6 = (ut, uu) => { if (!ut || !uu || !uu.parentElement)
    return; const uv = document.getElementById("pow-leak-badge"); if (uv && uv.getAttribute('data-pow-uid') === String(ut))
    return; if (uv)
    uv.remove(); km.leaks.asked(ut).then(({ answered: uw, mark: ux }) => { if (!uw || !uu.isConnected)
    return; const uy = (ux ? ux.labels || [] : []).map(uB => uB && typeof uB.label === "string" ? uB.label.trim() : '').filter(Boolean), uz = pa(uu.parentElement, uu, !!ux); uz.id = 'pow-leak-badge', uz.setAttribute("data-pow-uid", String(ut)), uz.classList.remove('cursor-not-allowed'), uz.style.cursor = "pointer", uz.addEventListener('click', uB => { uB.preventDefault(), uB.stopPropagation(); try {
    km.leakCard.open({ 'uid': String(ut), 'mark': ux, 'onChanged': () => p7(String(ut)) });
}
catch (uC) {
    km.log.debug("the leak card would not open", uC);
} }); const uA = document.createElement('i'); uA.className = 'fas\x20fa-user-secret\x20text-xl', uA.style.pointerEvents = 'none', uz.appendChild(uA), ns(uz, ux ? uy.length ? kB('Known\x20as') + ':\x20' + uy.join(',\x20') : kB("Named by somebody") : kB('Nobody\x20has\x20named\x20this\x20account'), { 'below': true }), uu.parentElement.insertBefore(uz, uu.nextSibling); }); }, p7 = ut => { const uu = document.getElementById("pow-leak-badge"), uv = uu && uu.previousElementSibling; if (!uu || !uv)
    return; uu.remove(); try {
    p6(ut, uv);
}
catch (uw) { } }, p8 = ['bg-secondary/50', "hover:bg-accent/20", 'hover:text-accent', "cursor-pointer", "text-foreground"], p9 = ["bg-secondary/30", "text-muted-foreground/40", 'cursor-not-allowed'], pa = (ut, uu, uv) => { const uw = uv ? 'A' : "DIV", ux = Array.prototype.find.call(ut.children, uz => uz.tagName === uw && uz.id !== "pow-leak-badge"), uy = document.createElement(uv ? ux ? 'a' : uu.tagName : "div"); return uy.className = (ux || uu).className, !ux && (uy.classList.remove(...uv ? p9 : p8), uy.classList.add(...uv ? p8 : p9)), uy.removeAttribute('href'), uy.removeAttribute("target"), uy.removeAttribute('rel'), uy.removeAttribute("aria-label"), uy; }, pb = ut => { try {
    if (!ut)
        return;
    const uu = document.getElementById("userInfo");
    if (!uu || !uu.parentElement)
        return;
    const uv = String(ut), uw = document.getElementById('pow-discord-card');
    if (uw && uw.getAttribute('data-pow-did') === uv)
        return;
    if (uw)
        uw.remove();
    oV = uv;
    const ux = uB => { if (!uB)
        return; uB.style.transition = "opacity .2s ease, transform .2s cubic-bezier(.22,.61,.36,1)", uB.style.opacity = '0', void uB.offsetWidth, requestAnimationFrame(() => { uB.style.opacity = '1'; }); }, uy = uB => { if (!uB)
        return; uB.style.transition = 'opacity\x20.16s\x20ease', uB.style.opacity = '0', setTimeout(() => { try {
        uB.remove();
    }
    catch (uC) { } }, 170); }, uz = uB => { const uC = document.getElementById("userInfo"); uC && uC.parentElement && (uC.parentElement.insertBefore(uB, uC.nextSibling), ux(uB)); }, uA = oU.get(uv);
    if (uA && Date.now() - uA.t < 300000) {
        if (uA.data)
            uz(p4(uA.data));
        return;
    }
    uz(p5(uv)), oY(uv).then(uB => { if (oV !== uv)
        return; const uC = oZ(uB, uv); oU.set(uv, { 't': Date.now(), 'data': uC }); const uD = document.getElementById("pow-discord-card"); if (!uD || uD.getAttribute('data-pow-did') !== uv)
        return; if (!uC) {
        uy(uD);
        return;
    } const uE = p4(uC); uD.replaceWith(uE), ux(uE); }).catch(() => { const uB = document.getElementById("pow-discord-card"); if (uB && uB.getAttribute("data-pow-did") === uv)
        uy(uB); });
}
catch (uB) { } }, pc = () => { try {
    const ut = !!ms('compactUi');
    let uu = document.getElementById("pow-compact-css");
    if (!ut) {
        if (uu)
            uu.remove();
        return;
    }
    !uu && (uu = document.createElement("style"), uu.id = "pow-compact-css", uu.textContent = 'body.pow-home\x20[class*=\x22grid-cols-12\x22]{align-items:start!important}body.pow-home\x20[class*=\x22gap-6\x22]{gap:1rem!important}body.pow-home\x20div:not(.pow-fav-btn):has(>\x20div\x20>\x20i.fa-discord){display:none!important}', (document.head || document.documentElement).appendChild(uu));
}
catch (uv) { } }; let pd = null, pe = 0, pf = false, pg = false, ph = 'ok', pi = false; const pj = () => { if (pf)
    return; pf = true, pe = Date.now(); const ut = () => { pf = false, pd = null, pg = false, ph = "error", pq(); }; km.feed.queues().then(uu => { pf = false; const uv = uu && uu.boards; ph = uu && uu.reason || "error", pi = Boolean(uu && uu.stale), ph === 'ok' && uv && uv.queues && typeof uv.queues === "object" ? (pd = uv, pg = true, pe = Date.now()) : (pd = null, pg = false, pq()); }).catch(ut); }, pk = () => { try {
    const ut = document.getElementById('game-select');
    if (!ut)
        return '';
    let uu = Array.from(ut.children).find(ux => /(?:^|\s)(?:bg-accent|border-accent)(?:\s|$)/.test(typeof ux.className === "string" ? ux.className : ''));
    if (!uu)
        uu = ut.children[0];
    if (!uu)
        return '';
    const uv = uu.querySelector("img"), uw = (uv && uv.getAttribute("alt") || uu.textContent || '').toLowerCase();
    return /go/.test(uw) ? "csgo" : 'cs2';
}
catch (ux) {
    return '';
} }, pl = ut => { return ut = Math.max(0, Math.round(Number(ut) || 0)), ut < 60 ? ut + 's' : Math.round(ut / 60) + 'm'; }; let pm = null; const pn = () => ml.snipebot?.["subsettings"]?.['snipeBoard']?.['value'] !== false, po = () => { const ut = document.getElementById('pow-snipe-board'); if (!ut)
    return; if (pm)
    return; ut.style.transition = 'opacity\x20.16s\x20ease,\x20transform\x20.16s\x20cubic-bezier(.4,0,1,1)', ut.style.opacity = '0', pm = setTimeout(() => { pm = null; try {
    ut.remove();
}
catch (uu) { } }, 170); }, pp = { 'signed_out': { 'icon': "fa-circle-info", 'text': 'Queue feed requires Observer API authorization' }, 'tier_required': { 'icon': 'fa-circle-info', 'text': 'Queue feed is unavailable for this API account' }, 'warming_up': { 'icon': "fa-hourglass-half", 'text': 'The\x20queue\x20feed\x20is\x20starting\x20up' }, 'upstream_down': { 'icon': 'fa-plug-circle-xmark', 'text': 'The\x20queue\x20feed\x20is\x20unavailable' }, 'not_configured': { 'icon': "fa-plug", 'text': "The queue feed is not available" }, 'error': { 'icon': 'fa-triangle-exclamation', 'text': 'Could\x20not\x20load\x20the\x20queue' } }, pq = () => { if (!pn()) {
    po();
    return;
} const ut = pp[ph]; if (!ut) {
    po();
    return;
} const uu = document.getElementById("lobby"); if (!uu) {
    po();
    return;
} const uv = pu(uu); if (!uv)
    return; pt = "notice:" + ph, uv.__built = true, uv.innerHTML = ''; const uw = kQ("div", "flex items-center gap-2.5 px-3 py-2.5 text-sm text-muted-foreground", '<i\x20class=\x22fas\x20' + ut.icon + "\" style=\"pointer-events:none;font-size:.8rem;\"></i><span style=\"pointer-events:none;\">" + kP(kB(ut.text)) + "</span>"); ut.action === "license" && (uw.style.cursor = "pointer", uw.addEventListener("click", () => { try {
    tA("license");
}
catch (ux) { } }), uw.appendChild(kQ("span", 'ml-auto\x20text-xs', "<i class=\"fas fa-chevron-right\" style=\"pointer-events:none;font-size:.62rem;\"></i>"))), uv.appendChild(uw); }, pr = ut => { const uu = String(ut && ut.id || ''), uv = kQ("div", 'flex\x20items-center\x20gap-1.5\x20rounded\x20px-1.5\x20py-1\x20hover:bg-white/5\x20transition-colors'), uw = kQ('a', 'text-xs\x20text-foreground\x20truncate\x20min-w-0\x20flex-1', kP(ut && ut.name || '#' + uu)); uw.href = '/user/' + uu, uw.target = '_blank', uv.appendChild(uw); if (uu)
    try {
        nL(uv, uu);
    }
    catch (ux) { } return uv; }, ps = ["1v1", "2v2", '3v3', "5v5", "premier"]; let pt = ''; const pu = ut => { const uu = ut && ut.parentElement; if (!uu)
    return null; let uv = document.getElementById("pow-snipe-board"); uv && pm && (clearTimeout(pm), pm = null, uv.style.opacity = '1', uv.style.transform = 'none'); let uw = false; !uv && (uv = document.createElement("div"), uv.id = 'pow-snipe-board', uv.className = "rounded-xl bg-card/80 backdrop-blur-sm border border-white/10 shadow-modern text-card-foreground transition-all duration-200 overflow-hidden", uv.style.transition = 'opacity\x20.2s\x20ease', uv.style.opacity = '0', uw = true); if (uv.parentElement !== uu || uv.previousElementSibling !== ut)
    try {
        uu.insertBefore(uv, ut.nextSibling);
    }
    catch (ux) {
        try {
            uu.appendChild(uv);
        }
        catch (uy) { }
    } return uw && (void uv.offsetWidth, requestAnimationFrame(() => { uv.style.opacity = '1', uv.style.transform = "none"; })), uv; }, pv = (ut, uu, uv) => { ut.innerHTML = ''; const uw = Object.keys(pd.queues).filter(uC => uC.indexOf(uu + ':') === 0); let ux = ps.filter(uC => uw.indexOf(uu + ':' + uC) !== -1).concat(uw.map(uC => uC.split(':')[1]).filter(uC => ps.indexOf(uC) === -1)); if (uv)
    ux = ux.filter(uC => uC === uv); let uy = 0, uz = null; ux.forEach(uC => { const uD = pd.queues[uu + ':' + uC], uE = uD && Array.isArray(uD.lobbies) ? uD.lobbies : []; if (uD && uD.age != null)
    uz = uz == null ? uD.age : Math.min(uz, uD.age); uE.forEach(uF => (uF.players || []).forEach(() => { uy++; })); }); const uA = kQ('div', "flex items-center gap-2 px-4 py-3 border-b border-white/5 bg-secondary/20"); uA.innerHTML = "<i class=\"fa-solid fa-crosshairs text-accent\" style=\"pointer-events:none;\"></i><span class=\"font-semibold\" style=\"pointer-events:none;\">Snipe · " + kP(uu.toUpperCase()) + (uv ? '\x20·\x20' + kP(String(uv).toUpperCase()) : '') + "</span><span class=\"ml-auto text-xs text-muted-foreground\" style=\"pointer-events:none;\">" + uy + " in queue</span>", ut.appendChild(uA); if (uv && uy === 0) {
    const uC = kQ("div", 'flex\x20flex-col\x20items-center\x20justify-center\x20gap-1\x20text-center');
    return uC.style.cssText = 'padding:1.5rem\x201.25rem;min-width:11em;', uC.innerHTML = "<i class=\"fa-solid fa-crosshairs text-muted-foreground\" style=\"font-size:1.5rem;opacity:.35;pointer-events:none;\"></i><div class=\"text-sm font-semibold text-muted-foreground\" style=\"pointer-events:none;\">Empty</div><div class=\"text-xs text-muted-foreground\" style=\"opacity:.6;pointer-events:none;\">No one in queue</div>", ut.appendChild(uC), uy;
} const uB = kQ("div", "flex flex-wrap items-start gap-3 p-3"); return ux.forEach(uD => { const uE = pd.queues[uu + ':' + uD], uF = uE && Array.isArray(uE.lobbies) ? uE.lobbies : [], uG = uF.reduce((uK, uL) => uK + (uL && uL.players && uL.players.length || 0), 0), uH = kQ("div", "rounded-lg bg-secondary/30 border border-white/5 overflow-hidden flex flex-col"); uH.style.cssText = 'flex:1\x201\x200;min-width:9em;'; const uI = kQ("div", "flex items-center gap-2 px-2.5 py-1.5" + (uG ? " border-b border-white/5" : '')); uI.appendChild(kQ('span', "text-sm font-bold text-foreground", kP(uD))), uI.appendChild(kQ("span", 'ml-auto\x20text-xs\x20' + (uG ? 'text-accent\x20font-semibold' : "text-muted-foreground"), String(uG))), uH.appendChild(uI); const uJ = kQ("div", 'flex\x20flex-col\x20gap-1\x20p-1.5'); if (!uG) { }
else
    uF.forEach(uK => { const uL = uK && Array.isArray(uK.players) ? uK.players : []; if (!uL.length)
        return; const uM = uL.length > 1; if (uM) {
        const uN = kQ('div', 'rounded-md\x20bg-white/5\x20border-l\x20border-accent/40\x20pl-1\x20pr-1\x20py-1');
        uN.appendChild(kQ("div", "flex items-center gap-1 px-1 pb-0.5 text-muted-foreground", "<i class=\"fas fa-users\" style=\"font-size:.55rem;pointer-events:none;\"></i><span style=\"font-size:.6rem;pointer-events:none;\">Party</span>"));
        const uO = kQ("div", 'flex\x20flex-col\x20gap-0.5');
        uL.forEach(uP => uO.appendChild(pr(uP))), uN.appendChild(uO), uJ.appendChild(uN);
    }
    else
        uL.forEach(uP => uJ.appendChild(pr(uP))); }); uH.appendChild(uJ), uB.appendChild(uH); }), ut.appendChild(uB), uy; }, pw = (ut, uu) => { if (!pd || !pd.queues)
    return 0; let uv = 0; return Object.keys(pd.queues).forEach(uw => { if (uw.indexOf(ut + ':') !== 0)
    return; if (uu && uw !== ut + ':' + uu)
    return; const ux = pd.queues[uw], uy = ux && Array.isArray(ux.lobbies) ? ux.lobbies : []; uy.forEach(uz => { uv += uz && uz.players && uz.players.length || 0; }); }), uv; }, px = ut => { const uu = pk(); if (uu)
    return uu; try {
    const uv = ut && ut.querySelectorAll ? ut : document, uw = uv.querySelectorAll("[role=\"combobox\"]");
    for (const ux of uw) {
        const uy = (ux.textContent || '').toLowerCase();
        if (/cs\s*2/.test(uy))
            return 'cs2';
        if (/cs\s*:?\s*go|csgo/.test(uy))
            return 'csgo';
    }
}
catch (uz) { } return ''; }, py = (ut, uu) => { if (!pd || !pd.queues)
    return ''; const uv = Object.keys(pd.queues).filter(uy => uy.indexOf(ut + ':') === 0), uw = ps.filter(uy => uv.indexOf(ut + ':' + uy) !== -1).concat(uv.map(uy => uy.split(':')[1]).filter(uy => ps.indexOf(uy) === -1)); let ux = ut + (uu ? '/' + uu : ''); return uw.forEach(uy => { if (uu && uy !== uu)
    return; const uz = pd.queues[ut + ':' + uy], uA = uz && Array.isArray(uz.lobbies) ? uz.lobbies : []; uA.forEach(uB => (uB.players || []).forEach(uC => { ux += '|' + uy + ':' + (uC && uC.id); })); }), ux; }, pz = ut => { const uu = pk(); if (!uu) {
    po();
    return;
} if (!pd || !pd.queues) {
    pq();
    return;
} const uv = py(uu, null), uw = pu(ut); if (!uw)
    return; if (uv === pt && uw.__built)
    return; pt = uv, uw.__built = true, pv(uw, uu); }; let pA = null, pB = null, pC = null, pD = '', pE = 0, pF = 0, pG = false, pH = false, pI = null, pJ = null, pK = null, pL = 1; const pM = () => { if (!pA || !pA.parentElement)
    return; const ut = window.innerWidth, uu = window.innerHeight, uv = 8, uw = 16, ux = pA.offsetWidth || 0, uy = pA.offsetHeight || 0; let uz = pE + uw; if (uz + ux + uv > ut)
    uz = pE - uw - ux; let uA = pF + uw; if (uA + uy + uv > uu)
    uA = pF - uw - uy; uz = Math.max(uv, Math.min(uz, Math.max(uv, ut - ux - uv))), uA = Math.max(uv, Math.min(uA, Math.max(uv, uu - uy - uv))), pA.style.transform = 'translate(' + Math.round(uz) + "px," + Math.round(uA) + "px) scale(" + pL + ')'; }, pN = () => { pI = null; if (pH || pK)
    return; pM(); }, pO = () => { if (!pI)
    pI = requestAnimationFrame(pN); }, pP = ut => { if (!ut)
    return false; let uu; try {
    uu = ut.getBoundingClientRect();
}
catch (uv) {
    return false;
} return uu.width > 0 && pE >= uu.left && pE <= uu.right && pF >= uu.top && pF <= uu.bottom; }, pQ = () => { pJ && (clearTimeout(pJ), pJ = null); pI && (cancelAnimationFrame(pI), pI = null); document.removeEventListener("mousemove", pR), pH = false; if (pA && pA.parentElement) {
    const ut = pA;
    ut.style.transition = 'transform\x20.14s\x20cubic-bezier(.22,.61,.36,1),\x20opacity\x20.16s\x20ease', ut.style.opacity = '0', pL = 0.94;
    try {
        pM();
    }
    catch (uu) { }
    if (pK)
        clearTimeout(pK);
    pK = setTimeout(() => { pK = null; try {
        if (ut.parentElement)
            ut.remove();
    }
    catch (uv) { } pG = false; }, 180);
}
else
    pG = false; pB = null, pC = null; }, pR = ut => { pE = ut.clientX, pF = ut.clientY; const uu = pP(pA); let uv = pB; if (pC == null) {
    const ux = document.getElementById("lobby");
    ux && (uv = ux, pB = ux);
} const uw = pP(uv); pH = uu && !uw; if (uu || uw) {
    pJ && (clearTimeout(pJ), pJ = null);
    if (pA && !pA.parentElement)
        document.body.appendChild(pA);
    if (!pH)
        pO();
}
else
    !pJ && (pJ = setTimeout(pQ, 200)); }, pS = () => { if (!pA)
    return; pA.style.position = "fixed", pA.style.left = '0', pA.style.top = '0', pA.style.zIndex = "2147483644", pA.style.willChange = "transform, opacity", !pG ? (pG = true, pA.style.transition = 'none', pL = 0.94, pA.style.opacity = '0', pM(), void pA.offsetWidth, pA.style.transition = 'transform\x20.14s\x20cubic-bezier(.22,.61,.36,1),\x20opacity\x20.16s\x20ease', pL = 1, pA.style.opacity = '1', pM()) : pO(); }, pT = () => { return !pA && (pA = document.createElement("div"), pA.id = 'pow-snipe-pop', pA.className = 'rounded-xl\x20bg-card/95\x20backdrop-blur-md\x20border\x20border-white/10\x20shadow-2xl\x20overflow-hidden\x20text-card-foreground', pA.style.maxWidth = "92vw", pA.style.maxHeight = "80vh", pA.style.overflowY = "auto"), pA; }, pU = (ut, uu) => { const uv = pp[ph]; if (!uv)
    return; uu = uu || null; const uw = "notice:" + ph; if (pA && pA.parentElement && pB === ut && pC === uu && pD === uw && !pK)
    return; pJ && (clearTimeout(pJ), pJ = null); pK && (clearTimeout(pK), pK = null, pG = false); pT(), pA.innerHTML = '', pA.appendChild(kQ('div', "flex items-center gap-2.5 px-3 py-2.5 text-sm text-muted-foreground", '<i\x20class=\x22fas\x20' + uv.icon + '\x22\x20style=\x22pointer-events:none;font-size:.8rem;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kP(kB(uv.text)) + '</span>')), pD = uw; if (!pA.parentElement)
    document.body.appendChild(pA); document.querySelectorAll('#pow-snipe-pop').forEach(ux => { if (ux !== pA)
    ux.remove(); }), pB = ut, pC = uu, pS(), document.addEventListener("mousemove", pR); }, pV = (ut, uu) => { if (!ms("snipebot"))
    return; if (!pg || !pd || !pd.queues) {
    if (!pn())
        pU(ut, uu);
    return;
} uu = uu || null; const uv = uu ? pk() : px(ut); if (!uv)
    return; if (pA && pA.parentElement && pB === ut && pC === uu && !pK)
    return; if (!uu && pw(uv) <= 0)
    return; pJ && (clearTimeout(pJ), pJ = null); pK && (clearTimeout(pK), pK = null, pG = false); pT(), pv(pA, uv, uu), pD = py(uv, uu); if (!pA.parentElement)
    document.body.appendChild(pA); document.querySelectorAll('#pow-snipe-pop').forEach(uw => { if (uw !== pA)
    uw.remove(); }), pB = ut, pC = uu, pS(), document.addEventListener("mousemove", pR); }, pW = () => { if (!pA || !pA.parentElement || pK || pH)
    return; if (!pg || !pd || !pd.queues)
    return; const ut = pC ? pk() : px(pB); if (!ut)
    return; const uu = py(ut, pC); if (uu === pD)
    return; pD = uu, pv(pA, ut, pC), pO(); }, pX = () => { if (!ms("snipebot"))
    return; if (document.getElementById("game-select"))
    return; const ut = document.getElementById("lobby"); if (!ut || ut.__powSnipePop)
    return; ut.__powSnipePop = true; let uu = null; ut.addEventListener("mouseenter", uv => { if (!ms('snipebot'))
    return; pE = uv.clientX, pF = uv.clientY; if (uu)
    clearTimeout(uu); uu = setTimeout(() => { uu = null, pV(ut); }, 140); }), ut.addEventListener("mousemove", uv => { pE = uv.clientX, pF = uv.clientY; }), ut.addEventListener('mouseleave', () => { uu && (clearTimeout(uu), uu = null); }); }, pY = ["premier", '1v1', '2v2', "3v3", '5v5'], pZ = ut => { try {
    const uu = (ut.textContent || '').toLowerCase(), uv = pY.filter(uw => new RegExp("(?:^|[^a-z0-9])" + uw + "(?:[^a-z0-9]|$)").test(uu));
    if (uv.length === 1)
        return uv[0];
    if (uv.length === 2 && uv.indexOf("premier") !== -1 && uv.indexOf('5v5') !== -1)
        return 'premier';
    return '';
}
catch (uw) {
    return '';
} }, q0 = (ut, uu) => { let uv = ut; for (let uw = 0; uw < 6; uw++) {
    const ux = uv.parentElement;
    if (!ux || ux === document.body)
        break;
    if (ux.closest && ux.closest('#pow-snipe-board,\x20#pow-snipe-pop,\x20#game-select,\x20#power-window,\x20[id^=\x22power\x22]'))
        break;
    if (pZ(ux) !== uu)
        break;
    uv = ux;
} return uv; }, q1 = () => { try {
    if (!ms("snipebot"))
        return;
    if (!document.getElementById("game-select"))
        return;
    const ut = Array.from(document.querySelectorAll('button,\x20[role=\x22button\x22],\x20a[href],\x20[class*=\x22cursor-pointer\x22]')), uu = new Set();
    ut.forEach(uv => { if (uv.closest && uv.closest('#pow-snipe-board,\x20#pow-snipe-pop,\x20#game-select,\x20#power-window,\x20[id^=\x22power\x22]'))
        return; const uw = pZ(uv); if (!uw)
        return; const ux = q0(uv, uw); if (ux.__powSnipeMode || uu.has(ux))
        return; uu.add(ux), ux.__powSnipeMode = uw; let uy = null; ux.addEventListener("mouseenter", uz => { if (!ms('snipebot'))
        return; pE = uz.clientX, pF = uz.clientY; if (uy)
        clearTimeout(uy); uy = setTimeout(() => { uy = null, pV(ux, uw); }, 140); }), ux.addEventListener("mousemove", uz => { pE = uz.clientX, pF = uz.clientY; }), ux.addEventListener("mouseleave", () => { uy && (clearTimeout(uy), uy = null); }); });
}
catch (uv) { } }, q2 = 1000, q3 = 15000, q4 = 3000, q5 = () => { try {
    if (document.hidden)
        return false;
    if (pA && pA.parentElement)
        return true;
    return !!document.getElementById('pow-snipe-board');
}
catch (ut) {
    return false;
} }, q6 = () => { try {
    return ms('stalkbot') && km.stalk.list().length > 0;
}
catch (ut) {
    return false;
} }, q7 = () => { if (pf)
    return; const ut = q5() ? q2 : q6() ? q4 : q3; if (Date.now() - pe < ut)
    return; pj(); }; try {
    document.addEventListener('visibilitychange', () => { if (!document.hidden)
        try {
            q7();
        }
        catch (ut) { } });
}
catch (ut) { } setInterval(() => { try {
    if (!mr("snipebot")) {
        po(), pQ();
        if (q6())
            q7();
        return;
    }
    if (mq()) {
        ph = mp(), pq(), pQ();
        return;
    }
    q7(), pW();
    const uu = document.getElementById("lobby");
    if (!uu) {
        po(), q1();
        return;
    }
    if (pg && pn())
        pz(uu);
    else
        po();
    pX(), q1();
}
catch (uv) { } }, 1000); const q8 = {}; let q9 = {}; const qa = () => { const uu = Number(ml.stalkbot?.['subsettings']?.['stalkQuietMinutes']?.["value"]); return (Number.isFinite(uu) && uu > 0 ? uu : 10) * 60000; }, qb = () => { const uu = {}, uv = pd; if (!uv || !uv.queues)
    return uu; return Object.keys(uv.queues).forEach(uw => { const ux = uv.queues[uw], uy = ux && Array.isArray(ux.lobbies) ? ux.lobbies : [], uz = uw.indexOf(':'), uA = uz < 0 ? uw : uw.slice(0, uz), uB = uz < 0 ? '' : uw.slice(uz + 1); uy.forEach(uC => (uC && uC.players || []).forEach(uD => { if (uD && uD.id)
    uu[String(uD.id)] = { 'uid': String(uD.id), 'name': uD.name || '', 'game': uA, 'mode': uB }; })); }), uu; }, qc = () => { try {
    const uu = Array.from(document.querySelectorAll('[class*=\x22cursor-pointer\x22]'));
    for (const uv of uu) {
        if (uv.closest && uv.closest('#pow-snipe-board,\x20#pow-snipe-pop,\x20#game-select,\x20#power-window,\x20[id^=\x22power\x22]'))
            continue;
        const uw = typeof uv.className === 'string' ? uv.className : '';
        if (!/(?:^|\s)border-accent(?:\s|$)/.test(uw))
            continue;
        const ux = pZ(uv);
        if (ux)
            return ux;
    }
}
catch (uy) { } return ''; }, qd = () => { try {
    const uu = document.getElementById("lobby");
    if (!uu)
        return null;
    const uv = typeof uu.className === "string" ? uu.className : '';
    if (!/(?:^|\s)idle(?:\s|$)/.test(uv))
        return null;
    const uw = uu.querySelector('button') ? uu : document;
    return Array.from(uw.querySelectorAll('button')).find(ux => (ux.textContent || '').trim().toUpperCase() === "PLAY" && !ux.disabled) || null;
}
catch (ux) {
    return null;
} }, qe = 5000; let qf = null; const qg = (uu, uv) => { if (qf)
    return; if (!qd())
    return; let uw = false; const ux = () => { if (uw)
    return; uw = true; qf && (clearTimeout(qf), qf = null); try {
    uy.close();
}
catch (uz) { } kG('Search\x20cancelled'); }, uy = kF({ 'text': kB("Starting the") + '\x20' + String(uv || uu.mode) + '\x20' + kB("search in 5 seconds") + " — " + kB("click to cancel"), 'duration': qe + 1000, 'onClick': ux, 'onDismiss': ux }); qf = setTimeout(() => { qf = null; const uz = qd(); if (!uz) {
    kG("The search could not be started");
    return;
} try {
    uz.click();
}
catch (uA) { } }, qe); }, qh = () => { if (!ms("stalkbot"))
    return; let uu = []; try {
    uu = km.stalk.list();
}
catch (uD) {
    return;
} if (!uu.length) {
    q9 = {};
    return;
} const uv = qb(); if (!Object.keys(uv).length) {
    q9 = {};
    return;
} const uw = Date.now(), ux = qa(), uy = {}, uz = ml.stalkbot?.["subsettings"]?.['stalkAlert']?.["value"] !== false, uA = ml.stalkbot?.["subsettings"]?.["stalkAutoSearch"]?.["value"] === true, uB = qc(), uC = px(document.getElementById("lobby")); uu.forEach(uE => { const uF = String(uE && uE.uid || ''), uG = uv[uF]; if (!uG)
    return; uy[uF] = true; if (q9[uF])
    return; if (q8[uF] && uw - q8[uF] < ux)
    return; q8[uF] = uw; const uH = uG.name || uE.name || '#' + uF, uI = String(uG.game).toUpperCase().replace("CSGO", "CS:GO") + '\x20' + String(uG.mode); uz && kF({ 'text': uH + " — " + uI, 'duration': 12000, 'onClick': () => { try {
        window.open("/user/" + encodeURIComponent(uF), "_blank", "noopener");
    }
    catch (uJ) { } } }), uA && uB && uC && uB === uG.mode && uC === uG.game && qg(uG, uI); }), q9 = uy; }; setInterval(() => { try {
    qh();
}
catch (uu) { } try {
    te();
}
catch (uv) { } }, 1000); const qi = new Map(); let qj = null, qk = 0, ql = null, qm = false, qn = 0, qo = 0, qp = false, qq = false, qr = 1, qs = null, qt = null, qu = null; const qv = uu => { const uv = Number(uu) || 0; return uv > 0 && uv < 1 ? Math.round(uv * 100) : Math.round(uv); }, qw = uu => qv(uu) + '%', qx = (uu, uv) => { return uu = Number(uu) || 0, uv = Number(uv) || 0, (uv > 0 ? uu / uv : uu).toFixed(2); }, qy = () => { try {
    const uu = (location.pathname || '').match(/\/user\/(\d+)/);
    if (uu)
        return uu[1];
}
catch (uv) { } return String(lI() || ''); }, qz = uu => { try {
    const uv = uu.getAttribute("href") || '', uw = uv.match(/\/match\/([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})/);
    return uw ? uw[1] : '';
}
catch (ux) {
    return '';
} }, qA = (uu, uv) => { const uw = uu && uu.user || {}, ux = !!uv && String(uw.userId || '') === String(uv), uy = kQ('div', "flex items-center gap-2 px-2 py-1 rounded-md" + (ux ? " border border-accent/40" : '')); if (ux)
    uy.style.background = "hsl(var(--accent) / 0.12)"; const uz = kQ("span", 'shrink-0\x20overflow-hidden\x20rounded-xs\x20bg-secondary'); uz.style.cssText = "width:1.4rem;height:1.4rem;"; const uA = document.createElement('img'); uA.className = "w-full h-full object-cover", uA.setAttribute("draggable", "false"), uA.src = uw.avatar ? 'https://' + window.location.host + "/api/" + uw.avatar : 'https://' + window.location.host + '/api/avatars/user/default.png', uA.onerror = function () { this.style.display = 'none'; }, uz.appendChild(uA), uy.appendChild(uz); const uB = nJ(uw, { 'clickable': true, 'opensNewTab': true, 'maxWidth': "8em" }); uB.classList.add('flex-1', "min-w-0"), uy.appendChild(uB); const uC = kQ("div", 'shrink-0\x20flex\x20items-center\x20gap-3\x20text-xs'), uD = qx(uu.kills, uu.deaths), uE = nB(kQ('div', "font-bold text-accent", uD), uD, nx); uE.style.cssText = 'min-width:2.4em;text-align:right;', uE.title = "K/D"; const uF = kQ('div', 'text-foreground', (Number(uu.kills) || 0) + '/' + (Number(uu.deaths) || 0)); uF.style.cssText = "min-width:3em;text-align:right;", uF.title = "Kills / Deaths"; const uG = qv(uu.headshotPercentage), uH = nB(kQ("div", "text-muted-foreground", qw(uu.headshotPercentage)), uG, nw); return uH.style.cssText = "min-width:2.6em;text-align:right;", uH.title = "Headshot %", uC.appendChild(uE), uC.appendChild(uF), uC.appendChild(uH), uy.appendChild(uC), uy; }, qB = (uu, uv) => { const uw = kQ("div", "flex flex-col"), ux = Array.isArray(uu.playersA) ? uu.playersA : [], uy = Array.isArray(uu.playersB) ? uu.playersB : [], uz = Array.isArray(uu.maps) ? uu.maps : [], uA = uz.map(uR => String(uR && (uR.cleanMapName || uR.mapName) || '').split('/').pop()).filter(Boolean), uB = uA[0] || String(uu.map || '').split('/').pop(), uC = uA.length ? uA.join(" · ") : uB || "Match", uD = lJ.getGamemodeById(uu.gamemode), uE = uD && uD.name ? uD.name : ux.length + 'v' + uy.length, uF = uu.game === lA.CS2 ? 'CS2' : "CS:GO", uG = Number(uu.scoreA) || 0, uH = Number(uu.scoreB) || 0, uI = !!uu.finished, uJ = kQ("div", "flex items-center gap-2 px-3 py-2 border-b border-white/5 bg-secondary/20"), uK = document.createElement("div"); uK.style.cssText = "position:relative;width:3.4rem;height:2.1rem;border-radius:.35rem;overflow:hidden;flex:0 0 auto;background:hsl(var(--secondary));"; if (uB) {
    const uR = document.createElement('img');
    uR.className = "w-full h-full object-cover", uR.setAttribute("draggable", 'false'), uR.src = 'https://' + window.location.hostname + "/assets/maps/" + uB + ".jpg", uR.onerror = function () { !this._t2 ? (this._t2 = 1, this.src = "https://" + window.location.hostname + "/assets/maps/" + uB + ".png") : this.style.display = "none"; }, uK.appendChild(uR);
} uJ.appendChild(uK); const uL = kQ("div", 'flex\x20flex-col\x20min-w-0\x20flex-1'); uL.appendChild(kQ('div', 'text-sm\x20font-semibold\x20text-foreground\x20truncate', kP(uC))), uL.appendChild(kQ("div", "text-xs text-muted-foreground truncate", kP(uE + " · " + uF + (uu.location ? " · " + kU(uu.location) : '')))), uJ.appendChild(uL); const uM = kQ('div', 'shrink-0\x20flex\x20items-center\x20gap-1.5\x20font-bold'), uN = kQ("span", '', String(uG)), uO = kQ('span', '', String(uH)); uN.style.fontSize = '1.05rem', uO.style.fontSize = "1.05rem"; if (uI && uG !== uH) {
    const uS = uG > uH ? uN : uO, uT = uG > uH ? uO : uN;
    uS.style.color = "hsl(var(--accent))", uT.style.color = "hsl(var(--muted-foreground))";
} uM.appendChild(uN), uM.appendChild(kQ("span", 'text-muted-foreground', ':')), uM.appendChild(uO), uJ.appendChild(uM), uw.appendChild(uJ); const uP = kQ('div', "flex flex-col p-2"), uQ = (uU, uV) => { if (!uU.length)
    return; uP.appendChild(kQ('div', "px-2 py-1 text-xs font-bold uppercase tracking-wide text-muted-foreground", uV)), uU.forEach(uW => uP.appendChild(qA(uW, uv))); }; uQ(ux, "Team A"); if (ux.length && uy.length)
    uP.appendChild(kQ("div", "h-[1px] w-full my-1 bg-border")); return uQ(uy, "Team B"), uw.appendChild(uP), uw; }, qC = () => { if (qj)
    return qj; return qj = document.createElement('div'), qj.id = 'pow-lr-card', qj.className = "rounded-xl bg-card/95 backdrop-blur-md border border-white/10 shadow-2xl overflow-hidden text-card-foreground", qj.style.cssText = "width:23em;max-width:92vw;max-height:80vh;overflow-y:auto;", qj; }, qD = () => { if (!qj || !qj.parentElement)
    return; const uu = window.innerWidth, uv = window.innerHeight, uw = 8, ux = 16, uy = qj.offsetWidth || 0, uz = qj.offsetHeight || 0; let uA = qn + ux; if (uA + uy + uw > uu)
    uA = qn - ux - uy; let uB = qo + ux; if (uB + uz + uw > uv)
    uB = qo - ux - uz; uA = Math.max(uw, Math.min(uA, Math.max(uw, uu - uy - uw))), uB = Math.max(uw, Math.min(uB, Math.max(uw, uv - uz - uw))), qj.style.transform = "translate(" + Math.round(uA) + "px," + Math.round(uB) + 'px)\x20scale(' + qr + ')'; }, qE = () => { qs = null; if (qq || qu)
    return; qD(); }, qF = () => { if (!qs)
    qs = requestAnimationFrame(qE); }, qG = uu => { if (!uu)
    return false; let uv; try {
    uv = uu.getBoundingClientRect();
}
catch (uw) {
    return false;
} return uv.width > 0 && qn >= uv.left && qn <= uv.right && qo >= uv.top && qo <= uv.bottom; }, qH = () => { ql && (clearTimeout(ql), ql = null); qt && (clearTimeout(qt), qt = null); qs && (cancelAnimationFrame(qs), qs = null); qm && (document.removeEventListener("mousemove", qI), qm = false); qq = false; if (qj && qj.parentElement) {
    const uu = qj;
    uu.style.transition = "transform .14s cubic-bezier(.22,.61,.36,1), opacity .16s ease", uu.style.opacity = '0', qr = 0.94;
    try {
        qD();
    }
    catch (uv) { }
    if (qu)
        clearTimeout(qu);
    qu = setTimeout(() => { qu = null; try {
        if (uu.parentElement)
            uu.remove();
    }
    catch (uw) { } uu.relatedNode = null, qp = false; }, 180);
}
else
    qp = false; }, qI = uu => { qn = uu.clientX, qo = uu.clientY; const uv = !!(qj && qj.relatedNode) && qG(qj.relatedNode), uw = qG(qj); qq = uw && !uv; if (uw || uv) {
    qt && (clearTimeout(qt), qt = null);
    if (qj && !qj.parentElement)
        document.body.appendChild(qj);
    if (!qq)
        qF();
}
else
    !qt && (qt = setTimeout(qH, 150)); }, qJ = () => { if (!qj)
    return; qj.style.position = "fixed", qj.style.left = '0', qj.style.top = '0', qj.style.zIndex = '2147483645', qj.style.willChange = 'transform,\x20opacity', !qp ? (qp = true, qj.style.transition = "none", qr = 0.94, qj.style.opacity = '0', qD(), void qj.offsetWidth, qj.style.transition = "transform .14s cubic-bezier(.22,.61,.36,1), opacity .16s ease", qr = 1, qj.style.opacity = '1', qD()) : qF(); }, qK = uu => { const uv = qC(); uv.relatedNode = uu; if (!uv.parentElement)
    document.body.appendChild(uv); document.querySelectorAll("#pow-lr-card").forEach(uw => { if (uw !== uv)
    uw.remove(); }), qJ(), !qm && (document.addEventListener("mousemove", qI), qm = true); }, qL = () => { const uu = qC(); uu.innerHTML = '', uu.appendChild(kQ('div', "flex items-center gap-2 px-3 py-3 text-sm text-muted-foreground", '<i\x20class=\x22fas\x20fa-circle-notch\x20fa-spin\x22\x20style=\x22pointer-events:none;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kB('Loading\x20match…') + '</span>')); }, qM = () => { const uu = qC(); uu.innerHTML = '', uu.appendChild(kQ("div", "flex items-center gap-2 px-3 py-3 text-sm", "<i class=\"fas fa-triangle-exclamation\" style=\"color:#ff8080;pointer-events:none;\"></i><span style=\"color:#ff8080;\">" + kB("Could not load match") + "</span>")); }, qN = (uu, uv) => { const uw = qC(); uw.innerHTML = '', uw.appendChild(qB(uu, uv)); try {
    qF();
}
catch (ux) { } }, qO = (uu, uv, uw) => { if (!ms('lobbyReveal') || !uv)
    return; uw && (qn = uw.clientX, qo = uw.clientY); qu && (clearTimeout(qu), qu = null, qp = false); const ux = qy(), uy = ++qk, uz = qi.get(uv); if (uz && uz.data && Date.now() - uz.t < 60000)
    try {
        qN(uz.data, ux);
    }
    catch (uA) {
        qM();
    }
else
    qL(), lJ.getMatchById(uv).then(uB => { if (!uB || typeof uB !== 'object')
        throw new Error('bad'); qi.set(uv, { 't': Date.now(), 'data': uB }); if (qk === uy && qj && qj.relatedNode === uu)
        qN(uB, ux); }).catch(() => { if (qk === uy && qj && qj.relatedNode === uu)
        qM(); }); qK(uu); }, qP = uu => { if (!ms("lobbyReveal") || !uu || !uu.querySelectorAll)
    return; const uv = []; if (uu.matches && uu.matches("a[href*=\"/match/\"]"))
    uv.push(uu); uu.querySelectorAll('a[href*=\x22/match/\x22]').forEach(uw => uv.push(uw)), uv.forEach(uw => { if (uw.__powLR)
    return; const ux = qz(uw); if (!ux)
    return; uw.__powLR = true, uw.addEventListener("mouseover", uy => { if (!ms('lobbyReveal'))
    return; if (uy.target && uy.target.closest && uy.target.closest("a[href*=\"/user/\"]"))
    return; qn = uy.clientX, qo = uy.clientY; if (ql)
    clearTimeout(ql); ql = setTimeout(() => { ql = null, qO(uw, ux); }, 130); }), uw.addEventListener("mousemove", uy => { qn = uy.clientX, qo = uy.clientY; }), uw.addEventListener("mouseleave", () => { ql && (clearTimeout(ql), ql = null); }); }); }; try {
    if (document.body)
        qP(document.body);
}
catch (uu) { } new kn(uv => { if (!ms("lobbyReveal"))
    return; for (const uw of uv) {
    if (!uw.addedNodes)
        continue;
    uw.addedNodes.forEach(ux => { if (ux.nodeType === 1)
        try {
            qP(ux);
        }
        catch (uy) { } });
} }).observe(document.body, { 'childList': true, 'subtree': true }); let qQ = "interface"; const qR = ke.filter(entry => entry.key !== "license"), qS = kf, qT = uv => qS[uv] && qS[uv].label || lK(uv), qU = kg, qV = { 'websiteModifiers': [{ 'title': "Colours", 'keys': ['lightMode', 'accentHexColorCode', "borderHexColorCode", "themeColorHexCode"] }, { 'title': "Match search", 'keys': ['searchAnimation'] }, { 'title': "Background", 'keys': ['backgroundType', 'backgroundColorHexCode', "backgroundAnimation", 'cursorEffect', 'cursorIntensity', 'backgroundParallax', "backgroundTintHexColorCode", "backgroundTintStrength", "backgroundBlur"] }, { 'title': 'My\x20backgrounds', 'panel': "library", 'keys': [] }], 'profileModifiers': [{ 'title': '', 'keys': ["verifiedName", "role", "border"] }], 'matchSound': [{ 'title': '', 'keys': ["soundVolume"] }, { 'title': 'Sound', 'panel': 'soundlib', 'keys': [] }], 'dynamicMapsVeto': [{ 'title': "Ban order", 'panel': 'mapban', 'keys': [] }, { 'title': 'Timing', 'panel': 'vetodelay', 'keys': [] }] }, qW = (uv, uw) => { const ux = document.createElement("span"); ux.style.cssText = "display:inline-block;position:relative;width:34px;height:19px;border-radius:999px;flex-shrink:0;cursor:pointer;transition:background .18s ease;"; const uy = document.createElement("span"); uy.style.cssText = "position:absolute;top:2px;width:15px;height:15px;border-radius:50%;background:#fff;transition:left .18s ease;box-shadow:0 1px 3px rgba(0,0,0,.4);", ux.appendChild(uy); const uz = () => { const uA = !!uv(); ux.style.background = uA ? "hsl(var(--accent))" : 'hsl(var(--muted))', uy.style.left = uA ? "17px" : '2px'; }; return uz(), ux.addEventListener("click", uA => { uA.stopPropagation(), uw(), uz(); }), ux; }, qX = { 'enhancedUsers': ['enhanced', 'enhanced\x20users', 'community'], 'snipebot': ["snipe bot", 'queue\x20board'], 'stalkbot': ["stalk bot", "watch list", 'watchlist'], 'websiteModifiers': ['theme', "colour", "color", 'appearance', 'light', "dark", 'background'], 'dynamicMapsVeto': ["map ban", "mapban", "veto"], 'compactUi': ["compact"], 'adBlocker': ["ads", 'advert'], 'winrateColors': ["wn8", "wotlabs"], 'matchSound': ["volume", 'audio'] }, qY = { 'banLimit': '__mapban', 'banOrder1v1Csgo': '__mapban', 'banOrder2v2Csgo': "__mapban", 'vetoDelayMin': '__vetodelay', 'vetoDelayMax': "__vetodelay" }, qZ = new Set(['soundId', "backgroundId"]), r0 = uv => { for (const uw of qR)
    if (uw.keys && uw.keys.indexOf(uv) >= 0)
        return uw; return null; }, r1 = () => { const uv = [], uw = uy => { if (uy.title)
    uv.push(uy); }; for (const uy of Object.keys(ml || {})) {
    const uz = r0(uy);
    if (!uz)
        continue;
    const uA = qS[uy] || {};
    uw({ 'kind': "setting", 'key': uy, 'cat': uz.key, 'catLabel': uz.label, 'icon': uA.icon || "fa-circle", 'pre': uA.pre || 'fas', 'title': kB(qT(uy)), 'sub': kB(uA.desc || ''), 'words': qX[uy] || [] });
    const uB = ml[uy] && ml[uy].subsettings || {};
    for (const uC of Object.keys(uB)) {
        if (qZ.has(uC))
            continue;
        const uD = qU[uC] || {}, uE = Array.isArray(uB[uC] && uB[uC].options) ? uB[uC].options : [];
        uw({ 'kind': 'sub', 'key': uy, 'subKey': uC, 'panel': qY[uC] || '', 'cat': uz.key, 'catLabel': uz.label, 'icon': uA.icon || "fa-circle", 'pre': uA.pre || "fas", 'title': kB(uD.label || lK(uC)), 'sub': kB(qT(uy)), 'words': uE.map(uF => String(uF && uF.value || uF || '')).filter(Boolean) });
    }
} const ux = [{ 'cat': 'accounts', 'title': "Saved accounts", 'words': ['account', "login", 'switch', 'steam'] }, { 'cat': 'license', 'title': "License", 'words': ['licence', "key", "subscription", 'expiry', "hwid"] }, { 'cat': "config", 'title': "Export settings", 'words': ['backup', "share", "import", 'defaults', "reset"] }, { 'cat': "whatsnew", 'title': "What is new", 'words': ["changelog", "updates", 'release', "news"] }]; for (const uF of ux) {
    const uG = qR.find(uH => uH.key === uF.cat);
    if (!uG)
        continue;
    uw({ 'kind': "section", 'cat': uG.key, 'catLabel': uG.label, 'icon': uG.icon, 'pre': "fas", 'title': kB(uF.title), 'sub': kB(uG.label), 'words': uF.words });
} return uv; }, r2 = (uv, uw) => { const ux = String(uv.title || '').toLowerCase(), uy = String(uv.sub || '').toLowerCase(), uz = String(uv.subKey || uv.key || '').toLowerCase(), uA = (uv.words || []).map(uB => String(uB).toLowerCase()); if (ux === uw)
    return 100; if (ux.indexOf(uw) === 0)
    return 80; if (uA.some(uB => uB === uw))
    return 75; if (ux.split(/\s+/).some(uB => uB.indexOf(uw) === 0))
    return 65; if (uA.some(uB => uB.indexOf(uw) >= 0))
    return 55; if (ux.indexOf(uw) >= 0)
    return 45; if (uz.indexOf(uw) >= 0)
    return 40; if (uy.indexOf(uw) >= 0)
    return 25; return 0; }, r3 = uv => { const uw = String(uv || '').trim().toLowerCase(); if (uw.length < 2)
    return []; return r1().map(ux => ({ 'row': ux, 'score': r2(ux, uw) })).filter(ux => ux.score > 0).sort((ux, uy) => uy.score - ux.score || String(ux.row.title).localeCompare(String(uy.row.title))).slice(0, 8).map(ux => ux.row); }, r4 = uv => { if (!uv)
    return; try {
    uv.scrollIntoView({ 'block': "center", 'behavior': "smooth" });
    const uw = uv.style.boxShadow;
    uv.style.transition = "box-shadow .25s ease", uv.style.boxShadow = "0 0 0 2px hsl(var(--accent))", setTimeout(() => { uv.style.boxShadow = uw || ''; }, 1400);
}
catch (ux) { } }, r5 = uv => { if (!uv)
    return; tA(uv.cat), setTimeout(() => { try {
    if (uv.kind !== "sub") {
        r4(document.querySelector("[data-pw-row=\"" + uv.key + '\x22]'));
        return;
    }
    sD(uv.key), setTimeout(() => { const uw = uv.panel || uv.subKey; r4(document.querySelector('[data-pw-key=\x22' + uw + '\x22]')); }, 90);
}
catch (uw) { } }, 40); }, r6 = (uv, uw, ux, uy, uz) => { const uA = qU[uv] || {}, uB = kB(uA.label || lK(uv)), uC = kQ("div", 'flex\x20flex-col\x20gap-1.5'); uC.setAttribute("data-pw-key", uv); const uD = () => { try {
    uy && uy();
}
catch (uN) { } }; if (uw.type === "bool") {
    const uN = kQ("div", "flex items-center justify-between gap-3 cursor-pointer"), uO = kQ("div", "flex flex-col min-w-0");
    uO.appendChild(kQ("span", "text-sm text-foreground", kP(uB)));
    if (uA.desc)
        uO.appendChild(kQ('span', "text-xs text-muted-foreground", kP(kB(uA.desc))));
    uN.appendChild(uO);
    const uP = qW(() => ux[uv].value, () => { ux[uv].value = !ux[uv].value, uD(); });
    return uN.appendChild(uP), uN.addEventListener('click', () => uP.click()), uC.appendChild(uN), uC;
} uC.appendChild(kQ("div", "text-xs uppercase tracking-wide text-muted-foreground", kP(uB))); if (uA.desc)
    uC.appendChild(kQ("div", "text-xs text-muted-foreground", kP(kB(uA.desc)))); if (uw.type === 'array' && uv === "preferredServer") {
    const uQ = kQ("div", 'flex\x20flex-wrap\x20gap-2.5'), uR = [], uS = () => uR.forEach(uT => { const uU = uT.dataset.val === String(ux[uv].value); uT.style.outline = uU ? "2px solid hsl(var(--accent))" : "2px solid transparent", uT.style.outlineOffset = '-2px', uT.style.boxShadow = uU ? "0 0 14px 0 hsl(var(--accent) / 0.7)" : "none", uT.style.opacity = uU ? '1' : "0.6", uT.style.filter = uU ? "none" : "grayscale(0.35)"; if (uT._check)
        uT._check.style.display = uU ? 'flex' : 'none'; });
    return uw.options.forEach(uT => { const uU = kQ('div', 'relative\x20rounded-lg\x20overflow-hidden\x20cursor-pointer'); uU.dataset.val = String(uT), uU.style.cssText = 'width:6.6em;flex:0\x200\x20auto;transition:outline-color\x20.15s\x20ease,box-shadow\x20.15s\x20ease,opacity\x20.15s\x20ease,filter\x20.15s\x20ease;'; const uV = kT(uT), uW = document.createElement("img"); uW.alt = String(uT), uW.style.cssText = "width:100%;aspect-ratio:16/9;object-fit:cover;display:block;", uW.src = '/assets/countries/' + uV + ".jpg", uW.onerror = function () { if (!this._f1) {
        this._f1 = 1, this.src = '/assets/flags/' + uV + '.png';
        return;
    } this.style.display = "none"; const uZ = kQ('div', "flex items-center justify-center", "<i class=\"fas fa-flag text-muted-foreground\" style=\"font-size:1rem;pointer-events:none;\"></i>"); uZ.style.cssText = 'width:100%;aspect-ratio:16/9;background:hsl(var(--secondary));', uU.appendChild(uZ); }, uU.appendChild(uW); const uX = kQ("div", 'absolute\x20bottom-0\x20left-0\x20right-0\x20text-center\x20text-xs\x20py-0.5', kP(String(uT))); uX.style.cssText = "background:hsl(var(--background) / 0.78);color:#fff;", uU.appendChild(uX); const uY = kQ("div", "absolute top-1 right-1 items-center justify-center rounded-full", "<i class=\"fas fa-check\" style=\"font-size:.6rem;pointer-events:none;\"></i>"); uY.style.cssText = 'display:none;width:1.15rem;height:1.15rem;background:hsl(var(--accent));color:hsl(var(--accent-foreground));', uU.appendChild(uY), uU._check = uY, uU.addEventListener('click', () => { ux[uv].value = uT, uS(), uD(); }), uR.push(uU), uQ.appendChild(uU); }), uS(), uC.appendChild(uQ), uC;
} if (uw.type === "array") {
    const uT = kQ("div", 'flex\x20flex-wrap\x20gap-1.5'), uU = () => uT.querySelectorAll('button').forEach(uV => { const uW = uV.dataset.val === String(ux[uv].value); uV.className = 'px-2.5\x20py-1\x20rounded-md\x20text-xs\x20border\x20transition-colors\x20border-white/10', uV.style.cssText = uW ? 'background:hsl(var(--accent));color:hsl(var(--accent-foreground));border-color:hsl(var(--accent));' : "background:hsl(var(--secondary));color:hsl(var(--muted-foreground));"; });
    return uw.options.forEach(uV => { const uW = kQ('button', '', kP(String(uV))); uW.dataset.val = String(uV), uW.addEventListener('click', () => { ux[uv].value = uV, uU(), uD(); }), uT.appendChild(uW); }), uU(), uC.appendChild(uT), uC;
} if (uw.type === "number") {
    const uV = kQ("div", "flex items-center gap-3"), uW = document.createElement('input');
    uW.type = 'range', uW.min = uw.min, uW.max = uw.max, uW.step = uw.step, uW.value = ux[uv].value, uW.style.cssText = "flex:1;accent-color:hsl(var(--accent));cursor:pointer;";
    const uX = kQ("div", 'text-xs\x20text-accent\x20font-semibold', String(ux[uv].value));
    return uX.style.minWidth = "2rem", uX.style.textAlign = "right", uW.addEventListener("input", () => { ux[uv].value = parseFloat(uW.value), uX.textContent = uW.value, uD(); }), uV.appendChild(uW), uV.appendChild(uX), uC.appendChild(uV), uC;
} const uE = uz === "customRoleColors" || /color|hex|accent|border/i.test(uv); if (!uE) {
    const uY = document.createElement('input');
    return uY.type = "text", uY.value = ux[uv].value, uY.className = 'text-sm\x20text-foreground\x20outline-none', uY.style.cssText = "width:100%;padding:6px 10px;border-radius:6px;background:hsl(var(--secondary));border:1px solid rgba(255,255,255,.1);box-sizing:border-box;", uY.addEventListener("input", () => { ux[uv].value = uY.value, uD(); }), uC.appendChild(uY), uC;
} const uF = uZ => { const v0 = String(uZ || '').replace('#', '').match(/^([0-9a-f]{6})$/i); return v0 ? v0[1].toLowerCase() : null; }, uG = (ux[uv].value || '').replace('#', ''), uH = /^[0-9a-f]{6}$/i.test(uG), uI = kQ("div", "flex items-center gap-2"), uJ = kQ('div', "relative shrink-0"); uJ.style.cssText = 'width:2.25rem;height:2.25rem;'; const uK = kQ('div', "rounded-md border border-white/10"); uK.style.cssText = 'width:100%;height:100%;cursor:pointer;background:' + (uH ? '#' + uG : 'hsl(var(--muted))') + ';'; const uL = document.createElement("input"); uL.type = 'color', uL.value = '#' + (uH ? uG : 'e8a8d8'), uL.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;opacity:0;cursor:pointer;', uJ.appendChild(uK), uJ.appendChild(uL); const uM = document.createElement('input'); return uM.type = "text", uM.value = uH ? '#' + uG : '', uM.placeholder = '#1b8cb8', uM.maxLength = 7, uM.className = "text-sm text-foreground outline-none", uM.style.cssText = "flex:1;min-width:0;padding:6px 10px;border-radius:6px;background:hsl(var(--secondary));border:1px solid rgba(255,255,255,.1);box-sizing:border-box;font-family:Consolas,ui-monospace,monospace;letter-spacing:.3px;", uM.addEventListener("input", () => { const uZ = uF(uM.value); if (uZ)
    ux[uv].value = uZ, uK.style.background = '#' + uZ, uL.value = '#' + uZ, uD();
else
    (uM.value.trim() === '' || uM.value.trim() === '#') && (ux[uv].value = '', uK.style.background = "hsl(var(--muted))", uD()); }), uM.addEventListener('blur', () => { const uZ = (ux[uv].value || '').replace('#', ''); uM.value = /^[0-9a-f]{6}$/i.test(uZ) ? '#' + uZ : ''; }), uL.addEventListener('input', () => { const uZ = uL.value.replace('#', ''); ux[uv].value = uZ, uK.style.background = '#' + uZ, uM.value = '#' + uZ, uD(); }), uI.appendChild(uJ), uI.appendChild(uM), uC.appendChild(uI), uC; }, r7 = 40, r8 = () => { const uv = ms('websiteModifiers') ? ml.websiteModifiers.subsettings || {} : {}, uw = String(uv.backgroundTintHexColorCode && uv.backgroundTintHexColorCode.value || '').replace('#', ''), ux = Math.max(0, Math.min(100, Number(uv.backgroundTintStrength && uv.backgroundTintStrength.value) || 0)), uy = Math.max(0, Math.min(100, Number(uv.backgroundBlur && uv.backgroundBlur.value) || 0)), uz = uy / 100 * r7; return { 'tint': /^[0-9a-f]{6}$/i.test(uw) ? uw : "000000", 'alpha': ux / 100, 'blur': uz, 'zoom': 1 + uz / 140 }; }, r9 = (uv, uw) => { try {
    ;
    ["pow-bg-video", "pow-bg-layer", "pow-bg-tint"].forEach(uB => { const uC = document.getElementById(uB); if (uC)
        uC.remove(); });
    if (!uv) {
        document.body.style.background = '';
        return;
    }
    const ux = r8(), uy = "position:fixed;top:0;left:0;width:100vw;height:100vh;pointer-events:none;", uz = 'transform:var(--pow-par,translate(0px,0px))\x20scale(' + ux.zoom.toFixed(3) + ');', uA = 'object-fit:cover;z-index:-2;' + uz + (ux.blur ? "filter:blur(" + ux.blur.toFixed(1) + "px);" : '');
    document.body.style.background = "#000";
    if (uw) {
        const uB = document.createElement('video');
        uB.id = 'pow-bg-video', uB.src = uv, uB.autoplay = true, uB.loop = true, uB.muted = true, uB.playsInline = true, uB.style.cssText = uy + uA, document.body.prepend(uB), !document.documentElement.hasAttribute("data-pow-idle") && uB.play().catch(() => { });
    }
    else {
        const uC = document.createElement('div');
        uC.id = "pow-bg-layer", uC.style.cssText = uy + 'z-index:-2;' + uz + "background:url(\"" + uv + "\") center center/cover no-repeat;" + (ux.blur ? "filter:blur(" + ux.blur.toFixed(1) + 'px);' : ''), document.body.prepend(uC);
    }
    if (ux.alpha > 0) {
        const uD = document.createElement('div');
        uD.id = "pow-bg-tint", uD.style.cssText = uy + "z-index:-1;background:#" + ux.tint + ";opacity:" + ux.alpha.toFixed(3) + ';', document.body.prepend(uD);
    }
}
catch (uE) { } }, ra = uv => { const uw = Number(uv) || 0; if (uw >= 1024 * 1024)
    return (uw / (1024 * 1024)).toFixed(uw >= 10 * 1024 * 1024 ? 0 : 1) + '\x20MB'; return (uw === 0 ? 0 : Math.max(1, Math.round(uw / 1024))) + '\x20KB'; }, rb = { 'too_large': "That file is too large.", 'unsupported': "That is not an image or a video this can use.", 'quota': "No space left — remove one first.", 'throttled': 'Too\x20many\x20uploads\x20—\x20wait\x20a\x20moment.', 'unavailable': 'Uploads\x20are\x20not\x20available\x20right\x20now.', 'signed_out': "Sign in to upload a background.", 'network': 'Could\x20not\x20reach\x20the\x20server.', 'empty': 'That\x20file\x20is\x20empty.', 'mangled': "Could not upload the file. Try again or contact support.", 'expired': "Your licence has expired — uploads need an active one.", 'server': 'The\x20upload\x20service\x20is\x20unavailable.\x20Try\x20again\x20or\x20contact\x20support.' }, rc = (uv, uw, ux, uy) => { const uz = kQ('div', 'relative\x20rounded-lg\x20overflow-hidden\x20border\x20transition-colors'); uz.style.cssText = 'aspect-ratio:16/10;cursor:pointer;background:hsl(var(--secondary));border-color:' + (uw ? 'hsl(var(--accent))' : 'hsl(var(--border))') + ';'; if (uw)
    uz.style.boxShadow = "0 0 0 1px hsl(var(--accent))"; if (uv.video) {
    const uE = document.createElement("video");
    uE.src = uv.url, uE.muted = true, uE.playsInline = true, uE.preload = "metadata", uE.style.cssText = "width:100%;height:100%;object-fit:cover;pointer-events:none;", uz.appendChild(uE);
}
else {
    const uF = document.createElement("div");
    uF.style.cssText = "width:100%;height:100%;background:url(\"" + uv.url + "\") center/cover no-repeat;", uz.appendChild(uF);
} const uA = kQ('div', 'absolute\x20left-0\x20right-0\x20bottom-0\x20flex\x20items-center\x20gap-1\x20px-1.5\x20py-1'); uA.style.cssText += "background:linear-gradient(to top, rgba(0,0,0,.78), transparent);pointer-events:none;"; const uB = kQ("span", 'truncate\x20text-white', kP(uv.name || kB("Untitled"))); uB.style.cssText = 'font-size:.62rem;flex:1;min-width:0;', uA.appendChild(uB); const uC = kQ('span', 'shrink-0\x20text-white/70', kP(ra(uv.bytes))); uC.style.fontSize = '.58rem', uA.appendChild(uC), uz.appendChild(uA); const uD = kQ('button', 'absolute\x20rounded-md\x20flex\x20items-center\x20justify-center\x20transition-colors', '<i\x20class=\x22fas\x20fa-trash\x22\x20style=\x22pointer-events:none;font-size:.6rem;\x22></i>'); return uD.style.cssText = "top:.28rem;right:.28rem;width:1.35rem;height:1.35rem;background:rgba(0,0,0,.6);color:#fff;border:none;cursor:pointer;", uD.addEventListener("click", uG => { uG.preventDefault(), uG.stopPropagation(), uy(uv); }), uz.appendChild(uD), uz.addEventListener("click", () => ux(uv)), uz; }; let rd = { 'game': "CS:GO", 'mode': '2v2' }, re = null; const rf = (uv, uw) => { const ux = String(uv[uw.key] && uv[uw.key].value || ''), uy = new Set(uw.maps), uz = []; for (const uA of ux.split(',')) {
    const uB = uA.trim();
    if (uy.has(uB) && uz.indexOf(uB) === -1)
        uz.push(uB);
} for (const uC of uw.maps)
    if (uz.indexOf(uC) === -1)
        uz.push(uC); return uz; }, rg = (uv, uw) => { const ux = kQ('div', "rounded-lg bg-secondary/30 border border-white/5"); ux.style.cssText = "padding:.85rem;display:flex;flex-direction:column;gap:.85rem;", ux.setAttribute('data-pw-key', '__mapban'); const uy = kQ("div", "uppercase font-semibold text-muted-foreground", kP(kB("Ban order"))); uy.style.cssText = "font-size:.65rem;letter-spacing:.1em;", ux.appendChild(uy); const uz = kQ("div", 'text-xs\x20text-muted-foreground'); uz.style.cssText = "display:flex;flex-direction:column;gap:.3rem;padding:.5rem .6rem;border-radius:.4rem;background:hsl(var(--secondary) / .45);", ["The number is the order: 1 is banned first.", "Read in threes. Inside a three, whichever map your opponent wins most on is taken first.", "It never reaches past its own three: a map at 7 is never banned before one at 2. Below Tier 3 the number decides on its own."].forEach(uE => { const uF = kQ("div", '', kP(kB(uE))); uF.style.cssText = 'line-height:1.35;', uz.appendChild(uF); }), ux.appendChild(uz); const uA = (uE, uF, uG, uH) => { const uI = kQ('div', "flex flex-wrap gap-1.5"), uJ = () => uI.querySelectorAll("button").forEach(uK => { const uL = uK.dataset.val === String(uF()); uK.className = "flex items-center gap-1.5 px-2.5 py-1 rounded-md text-xs border transition-colors border-white/10", uK.style.cssText = uL ? "background:hsl(var(--accent));color:hsl(var(--accent-foreground));border-color:hsl(var(--accent));" : "background:hsl(var(--secondary));color:hsl(var(--muted-foreground));"; }); return uE.forEach(uK => { const uL = kQ("button", '', ''); uL.type = 'button', uL.dataset.val = String(uK); if (uH) {
    const uM = document.createElement('img');
    uM.alt = String(uK), uM.src = '/assets/' + (uK === 'CS2' ? 'cs2_hvh' : 'csgo_hvh') + ".png", uM.style.cssText = "width:1rem;height:1rem;object-fit:contain;flex:0 0 auto;", uM.onerror = function () { this.remove(); }, uL.appendChild(uM);
} uL.appendChild(kQ("span", '', kP(String(uK)))), uL.addEventListener("click", () => { uG(uK), uJ(), uD(); }), uI.appendChild(uL); }), uJ(), uI; }; ux.appendChild(uA(mj, () => rd.game, uE => { rd.game = uE; }, true)), ux.appendChild(uA(mk, () => rd.mode, uE => { rd.mode = uE; }, false)); const uB = kQ('div', ''); uB.style.cssText = "display:flex;flex-direction:column;gap:.5rem;", ux.appendChild(uB); const uC = uE => { const uF = kQ("div", "text-xs text-muted-foreground", kP(kB(uE))); return uF.style.cssText = "display:flex;align-items:center;gap:.4rem;", uF; }; function uD() { uB.innerHTML = ''; const uE = mi[rd.game + '|' + rd.mode]; if (!uE || !uv[uE.key]) {
    const uQ = kQ("div", "text-xs text-muted-foreground", kP(kB("The map pool for") + '\x20' + rd.game + '\x20' + rd.mode + '\x20' + kB('has\x20not\x20been\x20added\x20yet.')));
    uQ.style.cssText = 'padding:.75rem;border-radius:.5rem;background:hsl(var(--secondary)\x20/\x20.5);', uB.appendChild(uQ);
    return;
} const uF = kQ("div", 'flex\x20items-center\x20gap-1.5'); uF.style.cssText = 'margin-bottom:.15rem;'; const uG = (uR, uS) => { const uT = kQ("button", "flex items-center gap-1.5 px-2 py-1 rounded-md text-xs border border-white/10 transition-colors", "<i class=\"fas " + uS + '\x22\x20style=\x22pointer-events:none;font-size:.6rem;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kP(kB(uR)) + "</span>"); return uT.type = "button", uT.style.cssText = 'background:hsl(var(--secondary));color:hsl(var(--muted-foreground));cursor:pointer;', uT; }, uH = uG("Copy order", 'fa-copy'), uI = uG("Paste order", "fa-paste"), uJ = () => { const uR = re && re.maps.length; uI.disabled = !uR || re.key === uE.key, uI.style.opacity = uI.disabled ? '.4' : '', uI.style.cursor = uI.disabled ? "default" : "pointer", uI.title = uR ? kB('Paste\x20the\x20order\x20copied\x20from') + '\x20' + re.from : kB("Copy an order from another mode first"); }; uH.addEventListener("click", uR => { uR.preventDefault(), re = { 'key': uE.key, 'from': rd.game + '\x20' + rd.mode, 'maps': Array.prototype.map.call(uK.querySelectorAll("[data-map]"), uS => uS.dataset.map) }, uJ(), kG(kB('Ban\x20order\x20copied\x20from') + '\x20' + kP(re.from), 2000); }), uI.addEventListener("click", uR => { uR.preventDefault(); if (uI.disabled || !re)
    return; uv[uE.key].value = re.maps.join(','), uD(); try {
    uw && uw();
}
catch (uS) { } kG(kB('Ban\x20order\x20pasted\x20from') + '\x20' + kP(re.from), 2000); }), uF.appendChild(uH), uF.appendChild(uI), uB.appendChild(uF), uJ(), uB.appendChild(uC("Banned first")); const uK = kQ("div", ''); uK.style.cssText = 'display:flex;flex-direction:column;gap:.3rem;', uB.appendChild(uK), uB.appendChild(uC('Kept\x20longest')); const uL = () => { const uR = Array.prototype.map.call(uK.querySelectorAll("[data-map]"), uS => uS.dataset.map); uv[uE.key].value = uR.join(','), uP(); try {
    uw && uw();
}
catch (uS) { } }, uM = () => { try {
    return Math.max(0, Math.floor(Number(uv.banLimit && uv.banLimit.value) || 0));
}
catch (uR) {
    return 0;
} }, uN = uR => { if (!uv.banLimit)
    return; uv.banLimit.value = uM() === uR ? 0 : uR, uP(); try {
    uw && uw();
}
catch (uS) { } }, uO = uR => { const uS = kQ('div', "uppercase font-semibold", kP(uR ? kB("Tier") + '\x20' + uR : kB('Rest\x20of\x20the\x20pool'))); return uS.dataset.tier = String(uR), uS.style.cssText = "font-size:.58rem;letter-spacing:.12em;padding:.35rem .1rem .1rem;color:" + (uR ? "hsl(var(--accent))" : 'hsl(var(--muted-foreground))') + ';', uS; }, uP = () => { Array.prototype.forEach.call(uK.querySelectorAll("[data-tier]"), uU => uU.remove()); const uR = uK.querySelectorAll('[data-map]'), uS = uM(); Array.prototype.forEach.call(uR, (uU, uV) => { uU._num.textContent = String(uV + 1), uU._up.style.opacity = uV === 0 ? '.2' : '', uU._down.style.opacity = uV === uR.length - 1 ? '.2' : ''; const uW = uS > 0 && uV >= uS; uU.style.opacity = uW ? '.4' : '', uU._cut.style.color = uS > 0 && uV === uS - 1 ? 'hsl(var(--accent))' : "hsl(var(--muted-foreground))", uU._cut.title = kB(uS === uV + 1 ? 'Ban\x20all\x20of\x20them' : "Stop after this one"); }); for (let uU = 0; uU < rE; uU++) {
    const uV = uR[uU * rD];
    if (uV)
        uK.insertBefore(uO(uU + 1), uV);
} const uT = uR[rE * rD]; if (uT)
    uK.insertBefore(uO(0), uT); }; rf(uv, uE).forEach(uR => { const uS = kQ('div', 'rounded-md\x20border\x20border-white/5'); uS.dataset.map = uR, uS.draggable = true, uS.style.cssText = "display:flex;align-items:center;gap:.55rem;padding:.3rem .5rem;background:hsl(var(--secondary) / .6);cursor:grab;"; const uT = kQ('span', "text-xs text-muted-foreground", ''); uT.style.cssText = "width:1.3rem;text-align:right;flex:0 0 auto;font-variant-numeric:tabular-nums;", uS._num = uT, uS.appendChild(uT); const uU = document.createElement('img'); uU.alt = '', uU.src = '/assets/maps/' + uR + ".jpg", uU.style.cssText = "width:2.6rem;height:1.6rem;object-fit:cover;border-radius:.25rem;flex:0 0 auto;background:hsl(var(--muted));", uU.onerror = function () { this.style.visibility = 'hidden'; }, uS.appendChild(uU); const uV = kQ("span", "text-sm text-foreground", kP(uR)); uV.style.cssText = 'flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;', uS.appendChild(uV); const uW = uY => { let uZ = uY < 0 ? uS.previousElementSibling : uS.nextElementSibling; while (uZ && !uZ.dataset.map) {
    uZ = uY < 0 ? uZ.previousElementSibling : uZ.nextElementSibling;
} if (!uZ)
    return; if (uY < 0)
    uK.insertBefore(uS, uZ);
else
    uK.insertBefore(uZ, uS); uL(); }, uX = kQ("button", '', "<i class=\"fas fa-scissors\" style=\"pointer-events:none;\"></i>"); uX.type = "button", uX.style.cssText = 'width:1.4rem;height:1.4rem;border:0;border-radius:.25rem;cursor:pointer;flex:0\x200\x20auto;background:transparent;color:hsl(var(--muted-foreground));font-size:.6rem;', uX.addEventListener('click', uY => { uY.preventDefault(), uY.stopPropagation(); const uZ = Array.prototype.slice.call(uK.querySelectorAll("[data-map]")); uN(uZ.indexOf(uS) + 1); }), uS._cut = uX, uS.appendChild(uX); for (const [uY, uZ] of [[-1, 'fa-chevron-up'], [1, "fa-chevron-down"]]) {
    const v0 = kQ('button', '', "<i class=\"fas " + uZ + "\" style=\"pointer-events:none;\"></i>");
    v0.type = "button", v0.style.cssText = 'width:1.4rem;height:1.4rem;border:0;border-radius:.25rem;cursor:pointer;flex:0\x200\x20auto;background:transparent;color:hsl(var(--muted-foreground));font-size:.6rem;', v0.addEventListener("mouseenter", () => { v0.style.color = "hsl(var(--foreground))"; }), v0.addEventListener('mouseleave', () => { v0.style.color = 'hsl(var(--muted-foreground))'; }), v0.addEventListener("click", v1 => { v1.preventDefault(), uW(uY); });
    if (uY < 0)
        uS._up = v0;
    else
        uS._down = v0;
    uS.appendChild(v0);
} uS.addEventListener("dragstart", () => { uS.dataset.dragging = '1', uS.style.opacity = '.45'; }), uS.addEventListener("dragend", () => { delete uS.dataset.dragging, uS.style.opacity = '', uL(); }), uK.appendChild(uS); }), uK.addEventListener("dragover", uR => { uR.preventDefault(); const uS = uK.querySelector('[data-dragging=\x221\x22]'); if (!uS)
    return; let uT = null; for (const uU of uK.querySelectorAll("[data-map]")) {
    if (uU === uS)
        continue;
    const uV = uU.getBoundingClientRect();
    if (uR.clientY < uV.top + uV.height / 2) {
        uT = uU;
        break;
    }
} if (uT) {
    if (uT !== uS.nextElementSibling)
        uK.insertBefore(uS, uT);
}
else {
    if (uK.lastElementChild !== uS)
        uK.appendChild(uS);
} }), uP(); } return uD(), ux; }, rh = (uv, uw) => { const ux = 0, uy = 8, uz = 0.1, uA = 8, uB = kQ('div', 'rounded-lg\x20bg-secondary/30\x20border\x20border-white/5'); uB.style.cssText = 'padding:.85rem;display:flex;flex-direction:column;gap:.7rem;', uB.setAttribute("data-pw-key", "__vetodelay"); const uC = kQ("div", "flex items-center justify-between gap-2"), uD = kQ('div', 'uppercase\x20font-semibold\x20text-muted-foreground', kP(kB('Wait\x20before\x20a\x20ban'))); uD.style.cssText = "font-size:.65rem;letter-spacing:.1em;"; const uE = kQ("div", 'font-semibold', ''); uE.style.cssText = 'font-size:.72rem;color:hsl(var(--accent));font-variant-numeric:tabular-nums;', uC.appendChild(uD), uC.appendChild(uE), uB.appendChild(uC); const uF = kQ('div', 'text-xs\x20text-muted-foreground', kP(kB('Delays\x20increase\x20as\x20maps\x20are\x20removed.\x20Set\x20both\x20ends\x20to\x200\x20for\x20instant\x20bans.'))); uB.appendChild(uF); const uG = uZ => Math.round(Math.max(ux, Math.min(uy, uZ)) / uz) * uz, uH = uZ => (Math.round(uZ * 10) / 10).toFixed(1), uI = (uZ, v0) => { const v1 = uv[uZ], v2 = v1 ? Number(v1.value) : v0; return isFinite(v2) ? uG(v2) : v0; }; let uJ = uI("vetoDelayMin", 0.2), uK = uI("vetoDelayMax", 1); if (uJ > uK) {
    const uZ = uJ;
    uJ = uK, uK = uZ;
} const uL = kQ('div', ''); uL.style.cssText = "position:relative;height:26px;cursor:pointer;user-select:none;touch-action:none;"; const uM = kQ('div', ''); uM.style.cssText = 'position:absolute;left:' + uA + "px;right:" + uA + "px;top:50%;height:4px;transform:translateY(-50%);border-radius:999px;background:hsl(var(--muted));"; const uN = kQ("div", ''); uN.style.cssText = 'position:absolute;top:50%;height:4px;transform:translateY(-50%);border-radius:999px;background:hsl(var(--accent));', uL.appendChild(uM), uL.appendChild(uN); const uO = () => { const v0 = kQ("div", ''); return v0.style.cssText = "position:absolute;top:50%;width:16px;height:16px;border-radius:50%;transform:translate(-50%,-50%);background:#fff;border:2px solid hsl(var(--accent));box-shadow:0 1px 4px rgba(0,0,0,.45);cursor:grab;touch-action:none;", v0; }, uP = uO(), uQ = uO(); uL.appendChild(uP), uL.appendChild(uQ), uB.appendChild(uL); const uR = v0 => (v0 - ux) / (uy - ux), uS = () => { const v0 = uL.clientWidth || uL.getBoundingClientRect().width || 0, v1 = Math.max(0, v0 - uA * 2), v2 = uA + uR(uJ) * v1, v3 = uA + uR(uK) * v1; uP.style.left = v2 + 'px', uQ.style.left = v3 + 'px', uN.style.left = v2 + 'px', uN.style.width = Math.max(0, v3 - v2) + 'px', uE.textContent = uH(uJ) + '\x20→\x20' + uH(uK) + '\x20s'; }, uT = () => { if (uv.vetoDelayMin)
    uv.vetoDelayMin.value = Math.round(uJ * 10) / 10; if (uv.vetoDelayMax)
    uv.vetoDelayMax.value = Math.round(uK * 10) / 10; try {
    uw && uw();
}
catch (v0) { } }, uU = v0 => { const v1 = uL.getBoundingClientRect(), v2 = Math.max(1, v1.width - uA * 2), v3 = Math.max(0, Math.min(1, (v0 - v1.left - uA) / v2)); return uG(ux + v3 * (uy - ux)); }; let uV = null; const uW = v0 => { const v1 = uU(v0); if (uV === 'lo')
    uJ = Math.min(v1, uK);
else {
    if (uV === 'hi')
        uK = Math.max(v1, uJ);
    else
        return;
} uS(), uT(); }, uX = (v0, v1) => { v1.preventDefault(), uV = v0; const v2 = v0 === 'lo' ? uP : uQ; v2.style.cursor = "grabbing"; try {
    v2.setPointerCapture(v1.pointerId);
}
catch (v3) { } uW(v1.clientX); }, uY = v0 => { uV === v0 && ((v0 === 'lo' ? uP : uQ).style.cursor = "grab", uV = null); }; uP.addEventListener('pointerdown', v0 => uX('lo', v0)), uQ.addEventListener("pointerdown", v0 => uX('hi', v0)), uP.addEventListener('pointermove', v0 => { uV === 'lo' && (v0.preventDefault(), uW(v0.clientX)); }), uQ.addEventListener("pointermove", v0 => { uV === 'hi' && (v0.preventDefault(), uW(v0.clientX)); }), uP.addEventListener("pointerup", () => uY('lo')), uP.addEventListener('pointercancel', () => uY('lo')), uQ.addEventListener("pointerup", () => uY('hi')), uQ.addEventListener("pointercancel", () => uY('hi')), uL.addEventListener("pointerdown", v0 => { if (v0.target === uP || v0.target === uQ)
    return; const v1 = uU(v0.clientX); uX(Math.abs(v1 - uJ) <= Math.abs(v1 - uK) ? 'lo' : 'hi', v0); }), requestAnimationFrame(uS); if (typeof ResizeObserver !== 'undefined')
    try {
        const v0 = new ResizeObserver(() => uS());
        v0.observe(uL), sx(uB, () => v0.disconnect());
    }
    catch (v1) { } return uB; }, ri = "pow-search-timer"; let rj = 0, rk = 0, rl = 0, rm = 0, rn = 0, ro = false; const rp = 'ue.searchTimer.run', rq = 60 * 1000, rr = 5000; let rs = 0; const rt = uv => { if (!rj)
    return; const uw = Date.now(); if (!uv && uw - rs < rr)
    return; rs = uw; try {
    GM_setValue(rp, JSON.stringify({ 'started': rj, 'seen': uw }));
}
catch (ux) { } }, ru = () => { rs = 0; try {
    GM_deleteValue(rp);
}
catch (uv) { } }, rv = () => { let uv = null; try {
    uv = JSON.parse(GM_getValue(rp, '') || "null");
}
catch (ux) {
    return 0;
} if (!uv || !uv.started || !uv.seen)
    return 0; const uw = Date.now(); if (uw - uv.seen > rq || uv.started > uw)
    return ru(), 0; return uv.started; }, rw = uv => { const uw = Math.max(0, Math.round(uv / 1000)), ux = uw % 60, uy = Math.floor(uw / 60) % 60, uz = Math.floor(uw / 3600), uA = uB => uB < 10 ? '0' + uB : String(uB); return uz ? uz + ':' + uA(uy) + ':' + uA(ux) : uy + ':' + uA(ux); }, rx = () => { const uv = document.getElementById('lobby'); if (!uv)
    return null; let uw = document.getElementById(ri), ux = null; for (const uz of uv.querySelectorAll('button')) {
    const uA = (uz.textContent || '').trim().toUpperCase();
    if (uA === "PLAY" || uA === "STOP" || uA === "CANCEL") {
        ux = uz;
        break;
    }
} if (!ux)
    return null; const uy = ux.parentElement || uv; !uw && (uw = kQ("div", "text-xs text-muted-foreground"), uw.id = ri, uw.style.cssText = "margin-top:.45rem;text-align:center;font-variant-numeric:tabular-nums;letter-spacing:.02em;pointer-events:none;"); if (uw.previousElementSibling !== ux || uw.parentElement !== uy)
    try {
        uy.insertBefore(uw, ux.nextSibling);
    }
    catch (uB) {
        return null;
    } return uw; }, ry = () => { rk && (clearInterval(rk), rk = 0); rm && (clearTimeout(rm), rm = 0); const uv = document.getElementById(ri); if (uv)
    uv.remove(); }, rz = () => { rj = 0, rl = 0, rn = 0, ro = true, ry(); }; try {
    document.addEventListener('click', uv => { if (!rj || rl)
        return; const uw = uv.target && uv.target.closest ? uv.target.closest('button') : null; if (!uw)
        return; const ux = document.getElementById('lobby'); if (!ux || !ux.contains(uw))
        return; const uy = (uw.textContent || '').trim().toUpperCase(); if (uy === "STOP" || uy === "CANCEL")
        rz(); }, true);
}
catch (uv) { } const rA = () => { if (!rj)
    return; const uw = rx(); if (!uw)
    return; const ux = rl > 0, uy = ux ? rl : rn || Date.now(); uw.textContent = (ux ? kB("Found in") + '\x20' : kB("Searching") + '\x20') + rw(uy - rj), uw.style.color = ux ? "hsl(var(--accent))" : ''; }, rB = () => { if (!rj || rl)
    return; rl = Date.now(), ru(), rA(), setTimeout(() => { rj = 0, rl = 0, ry(); }, 8000); }, rC = () => { const uw = document.getElementById("lobby"); if (!uw || !ms('searchTimer')) {
    rj && (rj = 0, rl = 0, ru());
    ry();
    return;
} const ux = uw.classList.contains('in-queue'); if (ux) {
    if (ro)
        return;
    rm && (clearTimeout(rm), rm = 0);
    rn = 0;
    if (!rj) {
        rj = rv() || Date.now(), rl = 0;
        if (!rk)
            rk = setInterval(rA, 500);
        rt(true), rA();
    }
    rt(false);
    return;
} ro = false, rj && !rl && !rm && (rn = Date.now(), rA(), rm = setTimeout(() => { rm = 0; if (rl)
    return; rj = 0, rn = 0, ru(), ry(); }, 1500)); }; try {
    new kn(rC).observe(document.documentElement, { 'subtree': true, 'attributes': true, 'attributeFilter': ["class"] });
}
catch (uw) { } setInterval(rC, 2000); const rD = 3, rE = 3, rF = (ux, uy) => { let uz = 0; try {
    uz = Math.max(0, Math.floor(Number(uy && uy.banLimit && uy.banLimit.value) || 0));
}
catch (uA) { } return uz > 0 ? ux.slice(0, uz) : ux; }, rG = ux => { try {
    const uy = String(lI() || '');
    if (!uy)
        return [];
    const uz = uB => Array.isArray(uB) ? uB.map(uC => String(uC && (uC.userId != null ? uC.userId : uC.user && uC.user.userId != null ? uC.user.userId : uC.id) || '')).filter(uC => /^\d+$/.test(uC)) : [], uA = [nV.preMatchData, nV.matchmakingData, nV.lobbyData];
    for (const uB of uA) {
        if (!uB || typeof uB !== "object")
            continue;
        for (const uC of [uB, uB.match].filter(uD => uD && typeof uD === "object")) {
            const uD = uC.matchId != null ? uC.matchId : uC.match && uC.match.matchId;
            if (ux && uD != null && String(uD) !== String(ux))
                continue;
            const uE = uz(uC.playersA || uC.teamA && uC.teamA.players || uC.teams && uC.teams[0] && uC.teams[0].players), uF = uz(uC.playersB || uC.teamB && uC.teamB.players || uC.teams && uC.teams[1] && uC.teams[1].players);
            if (!uE.length || !uF.length)
                continue;
            if (uE.indexOf(uy) !== -1)
                return uF;
            if (uF.indexOf(uy) !== -1)
                return uE;
        }
    }
}
catch (uG) { } return []; }, rH = ux => { try {
    const uy = Number(String(ux.mode).split('v')[0]) * 2;
    if (!uy)
        return null;
    const uz = lJ.getGamemodeByPlayers(ux.game === 'CS2' ? lz.CS2 : lz.CSGO, uy);
    return uz && uz.id != null ? uz.id : null;
}
catch (uA) {
    return null;
} }; let rI = { 'matchId': '', 'state': "idle", 'rows': null, 'at': 0 }; const rJ = ux => { if (rI.matchId === ux.matchId && rI.state !== "idle")
    return; rI = { 'matchId': ux.matchId, 'state': "loading", 'rows': null, 'at': Date.now() }; const uy = rH(ux), uz = rG(ux.matchId); if (uy == null || !uz.length) {
    rI.state = 'empty';
    return;
} Promise.all(uz.map(uA => lJ.getGamemodeStatsOverall(uy, uA).catch(() => null))).then(uA => { if (rI.matchId !== ux.matchId)
    return; const uB = []; uA.forEach(uC => { const uD = uC && uC.maps && uC.maps.topMaps; if (!Array.isArray(uD))
    return; uD.forEach(uE => { const uF = uE.cleanMapName || uE.mapName || uE.map || uE.name; if (!uF)
    return; const uG = String(uF).includes('/') ? String(uF).split('/').pop() : String(uF), uH = Number(uE.matchesPlayed ?? uE.matchCount ?? uE.matches ?? uE.played ?? 0) || 0, uI = typeof uE.winRate === "number" ? uE.winRate : typeof uE.winrate === "number" ? uE.winrate : null; if (uI == null)
    return; uB.push({ 'm': uG, 'w': uI, 'n': uH }); }); }), rI.rows = uB, rI.at = Date.now(), rI.state = uB.length ? "ready" : 'empty'; }).catch(() => { if (rI.matchId === ux.matchId)
    rI.state = 'empty'; }); }, rK = 200, rL = 1000, rM = 8, rN = (ux, uy) => { let uz = rK, uA = rL; try {
    const uF = ml.dynamicMapsVeto && ml.dynamicMapsVeto.subsettings, uG = uF && uF.vetoDelayMin ? Number(uF.vetoDelayMin.value) : NaN, uH = uF && uF.vetoDelayMax ? Number(uF.vetoDelayMax.value) : NaN;
    if (isFinite(uG) && isFinite(uH)) {
        const uI = Math.max(0, Math.min(rM, uG)), uJ = Math.max(0, Math.min(rM, uH));
        uz = Math.round(Math.min(uI, uJ) * 1000), uA = Math.round(Math.max(uI, uJ) * 1000);
    }
}
catch (uK) { } if (uA < uz)
    uA = uz; const uB = Math.max(3, Number(uy) || 0), uC = Math.max(2, Math.min(uB, Number(ux) || uB)), uD = (uB - uC) / (uB - 2), uE = Math.max(0, Math.min(1, uD * uD * (3 - 2 * uD))); return Math.round(uz + (uA - uz) * uE); }, rO = 400, rP = /^(?:de|cs|aim|awp|fy|am)_[a-z0-9_]+$/i; let rQ = 0, rR = '', rS = '', rT = '', rU = 0; const rV = new Map(), rW = "pow-veto-anim-css", rX = () => { if (document.getElementById(rW))
    return; const ux = document.createElement('style'); ux.id = rW, ux.textContent = "@keyframes powVetoIn{from{opacity:0;transform:translate(-50%,-50%) scale(.82)}to{opacity:1;transform:translate(-50%,-50%) scale(1)}}@keyframes powVetoFlash{0%{opacity:0}22%{opacity:1}100%{opacity:0}}", (document.head || document.documentElement).appendChild(ux); }, rY = () => { try {
    const ux = getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim();
    if (/^#?[0-9a-f]{6}$/i.test(ux))
        return ux.charAt(0) === '#' ? ux : '#' + ux;
}
catch (uy) { } return "#e8a8d8"; }, rZ = (ux, uy) => { const uz = ux ? ux.getBoundingClientRect() : null, uA = uy ? uy.getBoundingClientRect() : null; if (!uz && !uA)
    return null; if (!uz || !(uz.width > 0 && uz.height > 0))
    return uA; if (!uA || !(uA.width > 0 && uA.height > 0))
    return uz; const uB = Math.max(uz.top, uA.top), uC = Math.max(uz.left, uA.left), uD = Math.min(uz.right, uA.right), uE = Math.min(uz.bottom, uA.bottom); if (!(uD > uC && uE > uB))
    return uz; return { 'top': uB, 'left': uC, 'right': uD, 'bottom': uE, 'width': uD - uC, 'height': uE - uB }; }; let s0 = null, s1 = null, s2 = null, s3 = 0, s4 = null; const s5 = () => { s3 = 0; if (!s0 || !s1)
    return; const ux = rZ(s1, s2); if (ux && ux.width > 0 && ux.height > 0) {
    const uy = Math.round(ux.left), uz = Math.round(ux.top), uA = Math.round(ux.width), uB = Math.round(ux.height), uC = s4;
    (!uC || uC.x !== uy || uC.y !== uz) && (s0.style.transform = "translate3d(" + uy + "px," + uz + 'px,0)'), (!uC || uC.w !== uA || uC.h !== uB) && (s0.style.width = uA + 'px', s0.style.height = uB + 'px'), s4 = { 'x': uy, 'y': uz, 'w': uA, 'h': uB };
} s3 = requestAnimationFrame(s5); }, s6 = () => { s4 = null; if (s3) {
    try {
        cancelAnimationFrame(s3);
    }
    catch (ux) { }
    s3 = 0;
} if (s0) {
    try {
        s0.remove();
    }
    catch (uy) { }
    s0 = null;
} s1 = null, s2 = null; }, s7 = (ux, uy, uz) => { s6(); if (!ux)
    return; try {
    rX();
    const uA = rZ(ux, uy);
    if (!uA || !(uA.width > 0 && uA.height > 0))
        return;
    const uB = rY(), uC = document.createElement("div");
    uC.style.cssText = 'position:fixed;pointer-events:none;z-index:2147483000;top:0;left:0;width:' + Math.round(uA.width) + 'px;height:' + Math.round(uA.height) + 'px;transform:translate3d(' + Math.round(uA.left) + 'px,' + Math.round(uA.top) + 'px,0);will-change:transform;border-radius:10px;overflow:hidden;';
    const uD = document.createElement("div");
    uD.style.cssText = "position:absolute;inset:0;border-radius:10px;background:rgba(0,0,0,.42);box-shadow:inset 0 0 0 2px hsl(var(--accent) / .8);transition:opacity .16s ease;", uC.appendChild(uD);
    const uE = Math.max(26, Math.min(52, Math.round(Math.min(uA.width, uA.height) * 0.42))), uF = 2 * Math.PI * 16, uG = document.createElement('div');
    uG.style.cssText = "position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);width:" + uE + 'px;height:' + uE + "px;animation:powVetoIn .18s ease both;", uG.innerHTML = "<svg viewBox=\"0 0 36 36\" style=\"width:100%;height:100%;transform:rotate(-90deg)\"><circle cx=\"18\" cy=\"18\" r=\"16\" fill=\"none\" stroke=\"rgba(0,0,0,.5)\" stroke-width=\"3.2\"/><circle class=\"pow-vd-arc\" cx=\"18\" cy=\"18\" r=\"16\" fill=\"none\" stroke=\"hsl(var(--accent))\" stroke-width=\"3.2\" stroke-linecap=\"round\" stroke-dasharray=\"" + uF.toFixed(2) + "\" stroke-dashoffset=\"" + uF.toFixed(2) + "\"/></svg>", uC.appendChild(uG), (document.body || document.documentElement).appendChild(uC), s0 = uC, s1 = ux, s2 = uy, s4 = { 'x': Math.round(uA.left), 'y': Math.round(uA.top), 'w': Math.round(uA.width), 'h': Math.round(uA.height) };
    const uH = uG.querySelector('.pow-vd-arc');
    if (uH) {
        void uH.getBoundingClientRect();
        const uI = Math.max(120, uz | 0);
        uH.style.transition = 'stroke-dashoffset\x20' + uI + "ms linear", requestAnimationFrame(() => { try {
            uH.style.strokeDashoffset = '0';
        }
        catch (uJ) { } });
    }
    s3 = requestAnimationFrame(s5);
}
catch (uJ) {
    s6();
} }, s8 = (ux, uy) => { if (!ux)
    return; try {
    rX();
    const uz = rZ(ux, uy);
    if (!uz || !(uz.width > 0 && uz.height > 0))
        return;
    const uA = document.createElement('div');
    uA.style.cssText = 'position:fixed;pointer-events:none;z-index:2147483001;top:' + uz.top + "px;left:" + uz.left + "px;width:" + uz.width + "px;height:" + uz.height + "px;border-radius:10px;overflow:hidden;";
    const uB = document.createElement("div");
    uB.style.cssText = "position:absolute;inset:0;border-radius:10px;background:#eb403455;box-shadow:inset 0 0 0 2px #eb4034;animation:powVetoFlash .38s ease both;", uA.appendChild(uB), (document.body || document.documentElement).appendChild(uA), setTimeout(() => { try {
        uA.remove();
    }
    catch (uC) { } }, 460);
}
catch (uC) { } }, s9 = 1; let sa = { 'key': '', 'picks': null, 'state': "idle" }, sb = 0; const sc = (ux, uy, uz) => { if (sa.key === ux)
    return sa.picks; return sa = { 'key': ux, 'picks': null, 'state': "asking" }, km.veto.queue({ 'order': uy, 'free': Array.from(uz), 'stats': rI.state === "ready" ? rI.rows || [] : [], 'count': s9 }).then(uA => { if (sa.key !== ux)
    return; sa.picks = uA, sa.state = "ready"; }).catch(() => { if (sa.key !== ux)
    return; sa.state = "failed"; const uA = Date.now(); uA - sb > 60000 && (sb = uA, kG('Could\x20not\x20reach\x20the\x20server\x20for\x20the\x20map\x20ban', 6000)); }), null; }; let sd = [], se = '', sf = 0; const sg = () => { sf = 0; if (!sd.length)
    return; for (const ux of sd) {
    if (ux.el.parentElement !== ux.host)
        try {
            ux.host.appendChild(ux.el);
        }
        catch (uy) { }
} sf = requestAnimationFrame(sg); }, sh = () => { if (sf) {
    try {
        cancelAnimationFrame(sf);
    }
    catch (ux) { }
    sf = 0;
} for (const uy of sd) {
    try {
        uy.el.remove();
    }
    catch (uz) { }
} sd = [], se = ''; }, si = (ux, uy) => { const uz = uy.join(','); if (uz === se)
    return; sh(); if (!uy.length)
    return; try {
    rX(), se = uz;
    const uA = ux.find(uE => uE.name === uy[0]), uB = uA && (uA.art && uA.art.parentElement || uA.el);
    if (!uB)
        return;
    try {
        if (getComputedStyle(uB).position === 'static')
            uB.style.position = 'relative';
    }
    catch (uE) { }
    let uC = "10px";
    try {
        uC = getComputedStyle(uB).borderRadius || uC;
    }
    catch (uF) { }
    const uD = document.createElement("div");
    uD.setAttribute("data-pow-veto-next", '1'), uD.style.cssText = "position:absolute;inset:0;pointer-events:none;z-index:30;border-radius:" + uC + ';box-shadow:inset\x200\x200\x200\x202px\x20hsl(var(--accent)),\x200\x200\x2012px\x20hsl(var(--accent)\x20/\x20.35);', uB.appendChild(uD), sd.push({ 'el': uD, 'host': uB });
    if (sd.length)
        sf = requestAnimationFrame(sg);
}
catch (uG) {
    sh();
} }, sj = () => { if (rQ)
    clearTimeout(rQ); rQ = 0, rR = '', s6(); }, sk = () => { if (rT)
    return rT; const ux = Date.now(); if (ux - rU < 15000)
    return ''; rU = ux; try {
    Promise.resolve(t6(lI())).then(uy => { if (uy)
        rT = String(uy).trim(); }).catch(() => { });
}
catch (uy) { } return ''; }, sl = () => { if (!/\/veto(?:$|[/?#])/.test(window.location.pathname))
    return null; let ux = ''; try {
    const uD = document.querySelector('meta[property=\x22og:title\x22]');
    ux = uD && uD.getAttribute("content") || '';
}
catch (uE) { } if (!ux)
    ux = document.title || ''; const uy = /(\d+v\d+)\s+(CS:GO|CS2)\b/i.exec(ux); if (!uy)
    return null; const uz = uy[1].toLowerCase(), uA = uy[2].toUpperCase() === "CS2" ? "CS2" : 'CS:GO', uB = mi[uA + '|' + uz]; if (!uB || !ml.dynamicMapsVeto || !ml.dynamicMapsVeto.subsettings[uB.key])
    return null; const uC = window.location.pathname.match(/\/match\/([a-f0-9-]{36})/i); return { 'mode': uz, 'game': uA, 'pool': uB, 'matchId': uC ? uC[1] : window.location.pathname }; }, sm = () => { const ux = [], uy = new Set(); for (const uz of document.querySelectorAll('div[class*=\x22w-28\x22]')) {
    const uA = uz.querySelector("img[alt]");
    if (!uA)
        continue;
    const uB = String(uA.getAttribute("alt") || '').trim();
    if (!rP.test(uB) || uy.has(uB))
        continue;
    uy.add(uB);
    const uC = typeof uz.className === "string" ? uz.className : '', uD = typeof uA.className === 'string' ? uA.className : '';
    ux.push({ 'name': uB, 'el': uz, 'art': uA, 'banned': /\bopacity-60\b/.test(uC) || /\bgrayscale\b/.test(uD), 'clickable': /\bcursor-pointer\b/.test(uC) });
} return ux; }, sn = () => { for (const ux of document.querySelectorAll('span')) {
    if ((ux.textContent || '').trim() !== 'is\x20banning')
        continue;
    const uy = ux.previousElementSibling;
    if (uy)
        return (uy.textContent || '').trim();
} return ''; }, so = () => { let ux = null; try {
    ux = sl();
}
catch (uN) {
    return;
} if (!ux || !ms("dynamicMapsVeto")) {
    sj(), sh();
    return;
} const uy = sm(); if (uy.length < 2) {
    sj(), sh();
    return;
} const uz = uy.map(uO => uO.name).sort().join(','), uA = ux.pool.maps.slice().sort().join(','); if (uz !== uA) {
    rS !== ux.matchId && (rS = ux.matchId, kG(kB("Dynamic Maps Veto stayed out of this veto: the map pool is not the one it knows"), 7000));
    sj(), sh();
    return;
} rJ(ux); const uB = new Set(); for (const uO of uy)
    if (!uO.banned && uO.clickable)
        uB.add(uO.name); const uC = ml.dynamicMapsVeto.subsettings, uD = rF(rf(uC, ux.pool), uC), uE = ux.matchId + '#' + Array.from(uB).sort().join(',') + '#' + rI.state + ':' + rI.at, uF = sc(uE, uD, uB); si(uy, uF || []); const uG = sk(); if (!uG || sn() !== uG) {
    sj();
    return;
} const uH = uy.filter(uP => uP.banned).map(uP => uP.name).sort().join(','), uI = ux.matchId + '#' + uH, uJ = Date.now(); for (const [uP, uQ] of rV)
    if (uJ - uQ > 300000)
        rV.delete(uP); if (rV.has(uI) || rR === uI)
    return; const uK = uF && uF[0]; if (!uK)
    return; const uL = uy.find(uR => uR.name === uK), uM = rN(uB.size, ux.pool.maps.length); if (rQ)
    clearTimeout(rQ); rR = uI; if (uL)
    s7(uL.el, uL.art, uM); rQ = setTimeout(() => { rQ = 0, rR = ''; try {
    const uR = sl();
    if (!uR || uR.matchId !== ux.matchId || !ms("dynamicMapsVeto")) {
        s6();
        return;
    }
    if (sn() !== uG) {
        s6();
        return;
    }
    const uS = sm(), uT = uS.filter(uV => uV.banned).map(uV => uV.name).sort().join(',');
    if (uT !== uH) {
        s6();
        return;
    }
    const uU = uS.find(uV => uV.name === uK && !uV.banned && uV.clickable);
    if (!uU) {
        s6();
        return;
    }
    rV.set(uI, Date.now()), s6(), s8(uU.el, uU.art), uU.el.click(), kG("Dynamic Maps Veto: " + kP(uK), 2500);
}
catch (uV) {
    s6();
} }, uM); }; setInterval(so, rO); const sp = "/assets/sounds/match_found.wav", sq = /\/assets\/sounds\/match_found\.wav(?:$|[?#])/i, sr = 10, ss = ux => { try {
    const uy = ux && ux.soundVolume ? Number(ux.soundVolume.value) : NaN;
    if (isFinite(uy))
        return Math.max(0, Math.min(1, uy / 100)) / sr;
}
catch (uz) { } return 1 / sr; }, st = (ux, uy) => { try {
    const uz = Object.getOwnPropertyDescriptor(unsafeWindow.HTMLMediaElement.prototype, 'volume');
    if (!uz || !uz.set || !uz.get) {
        ux.volume = uy;
        return;
    }
    uz.set.call(ux, uy), Object.defineProperty(ux, "volume", { 'configurable': true, 'get'() { return uz.get.call(ux); }, 'set'() { } });
}
catch (uA) {
    try {
        ux.volume = uy;
    }
    catch (uB) { }
} }; let su = null; const sv = () => { if (unsafeWindow.__powAudioHooked)
    return; const ux = unsafeWindow.Audio; if (typeof ux !== "function")
    return; unsafeWindow.__powAudioHooked = true, su = ux; const uy = function (uz) { if (typeof uz !== 'string' || !sq.test(uz) || !ms('matchSound'))
    return new ux(uz); let uA = {}; try {
    uA = ml.matchSound && ml.matchSound.subsettings || {};
}
catch (uD) { } let uB = ''; try {
    uB = km.sounds.urlFor(uA.soundId && uA.soundId.value || '');
}
catch (uE) { } const uC = new ux(uB || uz); return st(uC, ss(uA)), uC; }; uy.prototype = ux.prototype; try {
    Object.setPrototypeOf(uy, ux);
}
catch (uz) { } unsafeWindow.Audio = uy; }; try {
    sv();
}
catch (ux) { } const sw = (uy, uz) => { const uA = kQ('div', "rounded-lg bg-secondary/30 border border-white/5"); uA.style.cssText = 'padding:.85rem;display:flex;flex-direction:column;gap:.85rem;', uA.setAttribute("data-pw-key", '__library'); const uB = kQ("div", 'flex\x20items-center\x20gap-2'), uC = kQ('div', "uppercase font-semibold text-muted-foreground", kP(kB("My backgrounds"))); uC.style.cssText = "font-size:.65rem;letter-spacing:.1em;flex:1;", uB.appendChild(uC); const uD = kQ('span', "text-muted-foreground", ''); uD.style.fontSize = ".62rem", uB.appendChild(uD), uA.appendChild(uB); const uE = kQ("div", ''); uE.style.cssText = "display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:.5rem;", uA.appendChild(uE); const uF = kQ('div', 'text-muted-foreground'); uF.style.cssText = "font-size:.62rem;", uA.appendChild(uF); const uG = document.createElement("input"); uG.type = "file", uG.accept = km.backgrounds.ACCEPT, uG.style.display = "none", uA.appendChild(uG); const uH = kQ("button", "flex items-center justify-center gap-2 px-3 py-2 rounded-lg border border-dashed text-sm text-muted-foreground hover:text-foreground transition-colors", "<i class=\"fas fa-upload text-accent\" style=\"pointer-events:none;\"></i><span style=\"pointer-events:none;\">" + kB("Upload a background") + "</span>"); uH.style.cssText = "border-color:hsl(var(--border));background:transparent;", uH.addEventListener("click", () => uG.click()), uA.appendChild(uH); const uI = uM => { if (!uy.backgroundId)
    return; uy.backgroundId.value = uM.id; if (uy.backgroundType)
    uy.backgroundType.value = "LIBRARY"; uK(), uz(); }, uJ = async (uM) => { const uN = await km.backgrounds.remove(uM.id); if (!uN) {
    kF(kB('Could\x20not\x20remove\x20that\x20background.'));
    return;
} if (uy.backgroundId && uy.backgroundId.value === uM.id) {
    uy.backgroundId.value = '';
    if (uy.backgroundType && uy.backgroundType.value === 'LIBRARY')
        uy.backgroundType.value = "DEFAULT";
} await uL(), uz(); }, uK = () => { const uM = km.backgrounds.known(); uE.innerHTML = ''; const uN = uy.backgroundId && uy.backgroundId.value || ''; uM.items.forEach(uO => uE.appendChild(rc(uO, uO.id === uN, uI, uJ))); if (!uM.items.length) {
    const uO = kQ("div", "text-muted-foreground/60 text-center");
    uO.style.cssText = "grid-column:1/-1;padding:1rem 0;font-size:.68rem;", uO.textContent = kB('Nothing\x20here\x20yet.'), uE.appendChild(uO);
} uD.textContent = uM.quota ? ra(uM.used) + " / " + ra(uM.quota) : '', uF.textContent = kB('PNG,\x20JPG,\x20WebP,\x20GIF,\x20SVG\x20up\x20to\x208\x20MB\x20·\x20MP4,\x20WebM\x20up\x20to\x2040\x20MB'); }, uL = async () => { await km.backgrounds.list({ 'fresh': true }), uK(); }; return uG.addEventListener('change', async () => { const uM = uG.files && uG.files[0]; uG.value = ''; if (!uM)
    return; uH.disabled = true; const uN = uH.innerHTML; uH.innerHTML = '<span\x20style=\x22pointer-events:none;\x22>' + kB("Uploading…") + "</span>"; const uO = await km.backgrounds.upload(uM); uH.innerHTML = uN, uH.disabled = false; if (!uO.ok) {
    kF(kB(rb[uO.reason] || 'Could\x20not\x20upload\x20that\x20file.'));
    return;
} await uL(); if (uO.background)
    uI(uO.background); }), uK(), uL(), uA; }, sx = (uy, uz) => { const uA = setInterval(() => { if (uy && uy.isConnected)
    return; clearInterval(uA); try {
    uz();
}
catch (uB) { } }, 250); return () => clearInterval(uA); }, sy = { 'too_large': "That file is too large.", 'unsupported': "That is not a sound this can use.", 'quota': 'No\x20space\x20left\x20—\x20remove\x20one\x20first.', 'throttled': "Too many uploads — wait a moment.", 'unavailable': 'Uploads\x20are\x20not\x20available\x20right\x20now.', 'signed_out': "Sign in to upload a sound.", 'network': "Could not reach the server.", 'empty': 'That\x20file\x20is\x20empty.', 'mangled': "Something went wrong sending that file. Try again, and tell support if it keeps happening." }, sz = (uy, uz) => { const uA = kQ('div', 'rounded-lg\x20bg-secondary/30\x20border\x20border-white/5'); uA.style.cssText = "padding:.85rem;display:flex;flex-direction:column;gap:.85rem;", uA.setAttribute("data-pw-key", '__soundlib'); const uB = kQ("div", 'flex\x20items-center\x20gap-2'), uC = kQ("div", "uppercase font-semibold text-muted-foreground", kP(kB('Match\x20sound'))); uC.style.cssText = "font-size:.65rem;letter-spacing:.1em;flex:1;", uB.appendChild(uC); const uD = kQ("span", "text-muted-foreground", ''); uD.style.fontSize = '.62rem', uB.appendChild(uD), uA.appendChild(uB); const uE = kQ('div', ''); uE.style.cssText = 'display:flex;flex-direction:column;gap:.35rem;', uA.appendChild(uE); const uF = kQ("div", "text-muted-foreground"); uF.style.cssText = "font-size:.62rem;", uA.appendChild(uF); const uG = document.createElement("input"); uG.type = 'file', uG.accept = km.sounds.ACCEPT, uG.style.display = "none", uA.appendChild(uG); const uH = kQ("button", 'flex\x20items-center\x20justify-center\x20gap-2\x20px-3\x20py-2\x20rounded-lg\x20border\x20border-dashed\x20text-sm\x20text-muted-foreground\x20hover:text-foreground\x20transition-colors', '<i\x20class=\x22fas\x20fa-upload\x20text-accent\x22\x20style=\x22pointer-events:none;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kB('Upload\x20a\x20sound') + "</span>"); uH.style.cssText = 'border-color:hsl(var(--border));background:transparent;', uH.addEventListener("click", () => uG.click()), uA.appendChild(uH); let uI = null, uJ = '', uK = null; const uL = () => { uK && (uK(), uK = null); if (uI)
    try {
        uI.pause();
    }
    catch (uS) { } uI = null, uJ = ''; }, uM = (uS, uT) => { const uU = uJ === uS; uL(); if (uU || !uT) {
    uQ();
    return;
} try {
    const uV = su || unsafeWindow.Audio, uW = new uV(uT);
    uW.volume = ss(uy), uW.addEventListener("ended", () => { uL(), uQ(); }), uW.play().catch(() => { uL(), uQ(); }), uI = uW, uJ = uS, uK = sx(uA, uL);
}
catch (uX) {
    uL();
} uQ(); }, uN = uS => { if (!uy.soundId)
    return; uy.soundId.value = uS, uQ(), uz(); }, uO = async (uS) => { const uT = await km.sounds.remove(uS.id); if (!uT) {
    kF(kB('Could\x20not\x20remove\x20that\x20sound.'));
    return;
} if (uy.soundId && uy.soundId.value === uS.id)
    uy.soundId.value = ''; if (uJ === uS.id)
    uL(); await uR(), uz(); }, uP = (uS, uT, uU, uV, uW) => { const uX = (uy.soundId && uy.soundId.value || '') === uS, uY = kQ("div", "flex items-center gap-2 rounded-lg border transition-colors"); uY.style.cssText = "padding:.4rem .5rem;cursor:pointer;background:hsl(var(--secondary) / .5);border-color:" + (uX ? "hsl(var(--accent))" : "hsl(var(--border))") + ';'; if (uX)
    uY.style.boxShadow = "0 0 0 1px hsl(var(--accent))"; const uZ = kQ("button", "flex items-center justify-center rounded-md shrink-0", "<i class=\"fas " + (uJ === uS ? "fa-stop" : "fa-play") + "\" style=\"pointer-events:none;font-size:.62rem;\"></i>"); uZ.style.cssText = "width:1.6rem;height:1.6rem;border:none;cursor:pointer;background:hsl(var(--accent));color:hsl(var(--accent-foreground));", uZ.title = kB('Play'), uZ.addEventListener('click', v2 => { v2.stopPropagation(), uM(uS, uV); }), uY.appendChild(uZ); const v0 = kQ('div', "flex flex-col min-w-0"); v0.style.flex = '1'; const v1 = kQ("span", 'text-sm\x20text-foreground\x20truncate', kP(uT)); v0.appendChild(v1); if (uU) {
    const v2 = kQ("span", "text-muted-foreground truncate", kP(uU));
    v2.style.fontSize = '.62rem', v0.appendChild(v2);
} uY.appendChild(v0); if (uX) {
    const v3 = kQ('i', "fas fa-check text-accent shrink-0", '');
    v3.style.fontSize = ".7rem", uY.appendChild(v3);
} if (uW) {
    const v4 = kQ("button", 'flex\x20items-center\x20justify-center\x20rounded-md\x20shrink-0\x20transition-colors', "<i class=\"fas fa-trash\" style=\"pointer-events:none;font-size:.6rem;\"></i>");
    v4.style.cssText = "width:1.6rem;height:1.6rem;border:none;cursor:pointer;background:transparent;color:hsl(var(--muted-foreground));", v4.title = kB("Remove"), v4.addEventListener("click", v5 => { v5.preventDefault(), v5.stopPropagation(), uW(); }), uY.appendChild(v4);
} return uY.addEventListener("click", () => uN(uS)), uY; }, uQ = () => { const uS = km.sounds.known(); uE.innerHTML = '', uE.appendChild(uP('', kB('unmatched\x20default'), kB("The site's own sound"), sp, null)), km.sounds.PRESETS.forEach(uT => { uE.appendChild(uP(uT.id, uT.name, kB('Included'), km.sounds.presetURL(uT.id), null)); }), uS.items.forEach(uT => { uE.appendChild(uP(uT.id, uT.name || kB("Untitled"), ra(uT.bytes), uT.url, () => uO(uT))); }), uD.textContent = uS.quota ? ra(uS.used) + " / " + ra(uS.quota) : '', uF.textContent = kB("MP3, OGG or WAV up to 4 MB"); }, uR = async () => { await km.sounds.list({ 'fresh': true }), uQ(); }; return uG.addEventListener("change", async () => { const uS = uG.files && uG.files[0]; uG.value = ''; if (!uS)
    return; uH.disabled = true; const uT = uH.innerHTML; uH.innerHTML = '<span\x20style=\x22pointer-events:none;\x22>' + kB('Uploading…') + "</span>"; const uU = await km.sounds.upload(uS); uH.innerHTML = uT, uH.disabled = false; if (!uU.ok) {
    kF(kB(sy[uU.reason] || 'Could\x20not\x20upload\x20that\x20file.'));
    return;
} await uR(); if (uU.sound)
    uN(uU.sound.id); }), uQ(), uR(), uA; }, sA = [{ 'name': "Reset", 'accent': '9aa0a6', 'theme': '000000', 'bg': "9aa0a6", 'sw': ["#9aa0a6", "#000000"] }, { 'name': 'Observer', 'accent': 'da4d3f', 'theme': "000000", 'bg': '9aa0a6', 'sw': ["#da4d3f", "#000000"] }, { 'name': 'Gold', 'accent': 'fbc02d', 'theme': "453b21", 'bg': "fbc02d", 'sw': ['#fbc02d', "#453b21"] }, { 'name': 'Blue', 'accent': '3c83f6', 'theme': "213045", 'bg': "3c83f6", 'sw': ["#3c83f6", "#213045"] }, { 'name': "Purple", 'accent': '9952e0', 'theme': '332145', 'bg': "9952e0", 'sw': ["#9952e0", '#332145'] }, { 'name': "Green", 'accent': "22c35d", 'theme': "214539", 'bg': '22c35d', 'sw': ["#22c35d", "#214539"] }, { 'name': "Red", 'accent': "e23636", 'theme': '452121', 'bg': "e23636", 'sw': ['#e23636', '#452121'] }, { 'name': "Cyan", 'accent': '1ad5e6', 'theme': "214245", 'bg': '1ad5e6', 'sw': ["#1ad5e6", "#214245"] }, { 'name': 'Pink', 'accent': "eb4799", 'theme': "452133", 'bg': 'eb4799', 'sw': ["#eb4799", "#452133"] }, { 'name': "Orange", 'accent': "f97a1f", 'theme': "453021", 'bg': "f97a1f", 'sw': ['#f97a1f', '#453021'] }], sB = ["accentHexColorCode", "borderHexColorCode", "themeColorHexCode", "searchAnimation", 'backgroundColorHexCode', 'backgroundAnimation', 'cursorEffect', 'cursorIntensity', "backgroundParallax", "backgroundTintHexColorCode", 'backgroundTintStrength', "backgroundBlur"], sC = ["profileModifiers", "customRoleColors"], sD = uy => { const uz = document.getElementById('power-window'); if (!uz)
    return; const uA = ml[uy]; if (!uA)
    return; const uB = qS[uy] || { 'icon': 'fa-circle', 'desc': '' }, uC = uB.pre || "fas", uD = uy === "websiteModifiers"; let uE = JSON.parse(JSON.stringify(uA.subsettings)); const uF = JSON.parse(JSON.stringify(uA.subsettings)), uG = kQ('div', 'absolute\x20inset-0\x20z-10\x20flex\x20flex-col\x20bg-background'); uG.setAttribute('data-pw-sub', '1'), uG.style.cssText = "opacity:0;transform:translateX(14px);transition:opacity .15s ease, transform .15s cubic-bezier(0,0,.2,1);background:hsl(var(--background) / 0.92);backdrop-filter:blur(12px);-webkit-backdrop-filter:blur(12px);"; const uH = kQ('div', "flex-shrink-0 flex items-center gap-3 px-4 py-3 bg-secondary/30 border-b border-white/5"), uI = kQ("button", "shrink-0 flex items-center justify-center rounded-lg text-muted-foreground hover:text-foreground hover:bg-white/5 transition-colors", "<i class=\"fas fa-arrow-left\" style=\"pointer-events:none;\"></i>"); uI.style.cssText = "width:2rem;height:2rem;"; const uJ = kQ('span', "shrink-0 flex items-center justify-center rounded-lg bg-secondary text-accent", '<i\x20class=\x22' + uC + '\x20' + uB.icon + '\x22\x20style=\x22pointer-events:none;\x22></i>'); uJ.style.cssText = 'width:2rem;height:2rem;'; const uK = kQ("div", "flex-1 min-w-0"); uK.appendChild(kQ("div", 'text-sm\x20font-semibold\x20text-foreground\x20truncate', kB(qT(uy)))), uK.appendChild(kQ('div', "text-xs text-muted-foreground truncate", kB(uB.desc))), uH.appendChild(uI), uH.appendChild(uJ), uH.appendChild(uK); const uL = kQ('div', 'flex-1\x20min-h-0\x20flex\x20flex-col\x20gap-4\x20bg-background/50'); uL.style.cssText = 'overflow-y:auto;padding:1rem;'; let uM = null; const uN = () => { if (!uD)
    return; const v2 = ml[uy].subsettings; ml[uy].subsettings = JSON.parse(JSON.stringify(uF)); try {
    np();
}
finally {
    ml[uy].subsettings = v2;
} }, uO = () => { try {
    if (uD && uF.backgroundType && uF.backgroundType.value === "LIBRARY") {
        const v2 = uF.backgroundId && uF.backgroundId.value || '';
        (!v2 || !km.backgrounds.find(v2)) && (uF.backgroundType.value = "DEFAULT");
    }
}
catch (v3) { } ml[uy].subsettings = JSON.parse(JSON.stringify(uF)), lR.set("settings", ml), uE = JSON.parse(JSON.stringify(uF)); if (uD)
    np(); }; uG.__powFlush = () => { try {
    if (JSON.stringify(uF) !== JSON.stringify(uE))
        uO();
}
catch (v2) { } try {
    clearTimeout(uM);
}
catch (v3) { } }; function uP() { const v2 = kQ("div", 'flex\x20flex-col\x20gap-2.5'); v2.appendChild(kQ('div', 'text-xs\x20uppercase\x20tracking-wide\x20text-muted-foreground', kB('Palette\x20presets'))); const v3 = kQ("div", "flex flex-wrap gap-2"); sA.filter(v5 => v5.name !== "Reset").forEach(v5 => { const v6 = kQ('button', 'flex\x20items-center\x20gap-2\x20pl-1.5\x20pr-3\x20py-1.5\x20rounded-lg\x20border\x20border-white/10\x20hover:bg-white/5\x20transition-colors'); v6.style.background = 'hsl(var(--secondary))'; const v7 = kQ("span", "shrink-0 rounded-md border border-white/10"); v7.style.cssText = "width:1.5rem;height:1.5rem;background:linear-gradient(135deg," + v5.sw[0] + '\x200\x2050%,' + v5.sw[1] + '\x2050%\x20100%);'; const v8 = kQ('span', "text-xs font-medium text-foreground", v5.name); v6.appendChild(v7), v6.appendChild(v8), v6.addEventListener("click", () => uT(v5)), v3.appendChild(v6); }), v2.appendChild(v3); const v4 = sA.find(v5 => v5.name === "Reset"); if (v4) {
    const v5 = kQ("button", 'flex\x20items-center\x20justify-center\x20gap-2\x20px-3\x20py-2\x20rounded-lg\x20border\x20border-dashed\x20text-sm\x20text-muted-foreground\x20hover:text-foreground\x20transition-colors', '<i\x20class=\x22fas\x20fa-rotate-left\x20text-accent\x22\x20style=\x22pointer-events:none;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kB("Reset to default") + "</span>");
    v5.style.cssText = 'border-color:hsl(var(--border));background:transparent;', v5.addEventListener('mouseenter', () => { v5.style.background = 'hsl(var(--secondary)\x20/\x200.5)', v5.style.borderColor = "hsl(var(--accent) / 0.45)"; }), v5.addEventListener("mouseleave", () => { v5.style.background = "transparent", v5.style.borderColor = "hsl(var(--border))"; }), v5.addEventListener('click', () => uT(v4)), v2.appendChild(v5);
} return v2; } const uQ = () => { if (!uD)
    return; const v2 = uF.backgroundType && uF.backgroundType.value || "DEFAULT", v3 = (v4, v5) => { const v6 = uL.querySelector("[data-pw-key=\"" + v4 + '\x22]'); if (v6)
    v6.style.display = v5 ? '' : 'none'; }; v3('backgroundColorHexCode', v2 === 'ANIMATED'), v3("backgroundAnimation", v2 === "ANIMATED"), v3('cursorEffect', true), v3('cursorIntensity', true), v3("backgroundParallax", true), v3("backgroundTintHexColorCode", v2 === "LIBRARY"), v3("backgroundTintStrength", v2 === "LIBRARY"), v3("backgroundBlur", v2 === "LIBRARY"), v3('__library', v2 === "LIBRARY"); }, uR = () => { uQ(), uD && (clearTimeout(uM), uM = setTimeout(uN, 70)); }, uS = () => { uL.innerHTML = ''; if (uD)
    uL.appendChild(uP()); const v2 = qV[uy] || [{ 'title': '', 'keys': Object.keys(uA.subsettings) }]; v2.forEach(v3 => { if (v3.panel === "library") {
    if (uD)
        uL.appendChild(sw(uF, uR));
    return;
} if (v3.panel === "mapban") {
    uL.appendChild(rg(uF, uR));
    return;
} if (v3.panel === "vetodelay") {
    uL.appendChild(rh(uF, uR));
    return;
} if (v3.panel === "soundlib") {
    uL.appendChild(sz(uF, uR));
    return;
} const v4 = v3.keys.filter(v6 => uA.subsettings[v6]); if (!v4.length)
    return; const v5 = kQ("div", 'rounded-lg\x20bg-secondary/30\x20border\x20border-white/5'); v5.style.cssText = "padding:.85rem;display:flex;flex-direction:column;gap:.85rem;"; if (v3.title) {
    const v6 = kQ("div", "uppercase font-semibold text-muted-foreground", kP(kB(v3.title)));
    v6.style.cssText = "font-size:.65rem;letter-spacing:.1em;", v5.appendChild(v6);
} v4.forEach(v7 => v5.appendChild(r6(v7, uA.subsettings[v7], uF, uR, uy))), uL.appendChild(v5); }), uQ(); }, uT = v2 => { if (uF.accentHexColorCode)
    uF.accentHexColorCode.value = v2.accent; if (uF.themeColorHexCode)
    uF.themeColorHexCode.value = v2.theme; if (uF.backgroundColorHexCode)
    uF.backgroundColorHexCode.value = v2.bg || ''; if (uF.borderHexColorCode && v2.name === 'Reset')
    uF.borderHexColorCode.value = '515156'; uS(), uO(), kG('Theme\x20applied', 1500); }; uS(); if (uD)
    uL.addEventListener("input", () => { clearTimeout(uM), uM = setTimeout(uO, 300); }); const uU = kQ('div', 'flex-shrink-0\x20flex\x20items-center\x20justify-end\x20gap-2\x20px-4\x20py-3\x20border-t\x20border-white/5\x20bg-secondary/20'), uV = kQ("button", "rounded-lg text-sm font-semibold transition-opacity hover:opacity-90", kB(uD ? "Done" : "Save & apply")); uV.style.cssText = "padding:8px 16px;background:hsl(var(--accent));color:hsl(var(--accent-foreground));"; const uW = () => { if (uG.__powClosing)
    return; uG.__powClosing = true, uG.style.transition = 'opacity\x20.15s\x20ease,\x20transform\x20.15s\x20cubic-bezier(.4,0,1,1)', uG.style.opacity = '0', uG.style.transform = "translateX(14px)", setTimeout(() => uG.remove(), 150); }, uX = () => JSON.stringify(uF) !== JSON.stringify(uE), uY = () => { if (uD) {
    clearTimeout(uM), uG.__powFlush(), uW();
    return;
} const v2 = uX(); ml[uy].subsettings = JSON.parse(JSON.stringify(uF)), lR.set("settings", ml); if (!v2) {
    uW();
    return;
} if (sC.includes(uy)) {
    kH("Saved"), uW();
    return;
} kG('Saved', 1500), uW(); }; let uZ = false; const v0 = () => { if (uZ)
    return; uZ = true, uU.innerHTML = '', uU.style.justifyContent = "space-between"; const v2 = kQ("span", 'text-xs\x20text-muted-foreground', kP(kB('Unsaved\x20changes'))), v3 = kQ("div", "flex items-center gap-2"), v4 = kQ("button", 'rounded-lg\x20text-sm\x20font-medium\x20transition-colors\x20hover:bg-white/5', kB('Discard')); v4.style.cssText = 'padding:8px\x2014px;background:transparent;color:#ff8080;border:1px\x20solid\x20rgba(255,128,128,.35);', v4.addEventListener('click', uW); const v5 = kQ('button', 'rounded-lg\x20text-sm\x20font-semibold\x20transition-opacity\x20hover:opacity-90', kB("Save & apply")); v5.style.cssText = "padding:8px 16px;background:hsl(var(--accent));color:hsl(var(--accent-foreground));", v5.addEventListener('click', uY), v3.appendChild(v4), v3.appendChild(v5), uU.appendChild(v2), uU.appendChild(v3); }, v1 = () => { if (uD) {
    clearTimeout(uM), uG.__powFlush(), uW();
    return;
} if (!uX()) {
    uW();
    return;
} v0(); }; uI.addEventListener("click", v1), uV.addEventListener("click", uY), uU.appendChild(uV), uG.appendChild(uH), uG.appendChild(uL), uG.appendChild(uU), uz.appendChild(uG), requestAnimationFrame(() => { uG.style.opacity = '1', uG.style.transform = "none"; }); }, sE = 3, sF = () => { try {
    const uy = ml.favourites && ml.favourites.subsettings.keys.value || '';
    return String(uy).split(',').map(uz => uz.trim()).filter(uz => uz && ml[uz]).slice(0, sE);
}
catch (uz) {
    return [];
} }, sG = uy => sF().includes(uy), sH = uy => { const uz = sF(), uA = uz.indexOf(uy); if (uA >= 0)
    uz.splice(uA, 1);
else {
    if (uz.length >= sE)
        return false;
    else
        uz.push(uy);
} try {
    ml.favourites.subsettings.keys.value = uz.join(','), lR.set("settings", ml);
}
catch (uB) { } return tF(), true; }, sI = uy => { const uz = ml[uy]; if (!uz)
    return null; const uA = qS[uy] || { 'icon': 'fa-circle', 'desc': '' }, uB = uA.pre || "fas", uC = Object.keys(uz.subsettings).length > 0, uD = kQ('div', 'rounded-lg\x20bg-secondary/30\x20border\x20border-white/5\x20overflow-hidden'); uD.setAttribute("data-pw-row", uy); const uE = kQ("div", "flex items-center gap-3 px-3 py-2.5" + (uC ? '\x20cursor-pointer\x20hover:bg-white/5\x20transition-colors' : '')), uF = kQ("span", 'shrink-0\x20flex\x20items-center\x20justify-center\x20rounded-lg\x20bg-secondary/30\x20' + (uz.enabled ? "text-accent" : "text-muted-foreground")); uF.style.cssText = 'width:2rem;height:2rem;', uF.innerHTML = '<i\x20class=\x22' + uB + '\x20' + uA.icon + '\x22\x20style=\x22pointer-events:none;\x22></i>'; const uG = kQ("div", "flex-1 min-w-0 pointer-events-none"); uG.appendChild(kQ("div", "text-sm font-medium text-foreground", kB(qT(uy)))), uG.appendChild(kQ('div', "text-xs text-muted-foreground truncate", kB(uA.desc))), uE.appendChild(uF), uE.appendChild(uG); const uH = kQ("span", "shrink-0 cursor-pointer flex items-center justify-center"); uH.style.cssText = "width:1.75rem;height:1.75rem;font-size:.82rem;transition:color .14s ease;"; const uI = () => { const uK = sG(uy); uH.innerHTML = "<i class=\"" + (uK ? "fas" : "far") + " fa-star\" style=\"pointer-events:none;\"></i>", uH.style.color = uK ? 'hsl(var(--accent))' : "hsl(var(--muted-foreground))", uH.title = kB(uK ? 'Pinned\x20beside\x20settings' : 'Pin\x20beside\x20settings'); }; uI(), uH.addEventListener("click", uK => { uK.stopPropagation(); if (!sH(uy)) {
    kG(kB("Three is the most that fit. Unpin one first."));
    return;
} uI(); }), uE.appendChild(uH); const uJ = kQ("span", 'shrink-0\x20flex\x20items-center\x20justify-center\x20text-muted-foreground'); return uJ.style.cssText = "width:1rem;height:1.75rem;", uC && (uJ.innerHTML = "<i class=\"fas fa-chevron-right\" style=\"pointer-events:none;font-size:.7rem;\"></i>", uE.addEventListener("click", () => sD(uy))), uE.appendChild(uJ), uE.appendChild(qW(() => ml[uy].enabled, () => { ml[uy].enabled = !ml[uy].enabled, lR.set('settings', ml), tF(), uF.className = 'shrink-0\x20flex\x20items-center\x20justify-center\x20rounded-lg\x20bg-secondary/30\x20' + (ml[uy].enabled ? 'text-accent' : "text-muted-foreground"); if (uy === 'compactUi')
    try {
        pc();
    }
    catch (uK) { } if (uy === "autoAccept" || uy === "privateMode") {
    try {
        oN();
    }
    catch (uL) { }
    try {
        oM();
    }
    catch (uM) { }
} if (uy === 'snipebot' && !ms("snipebot"))
    try {
        po(), pQ();
    }
    catch (uN) { } if (uy === 'lobbyReveal')
    try {
        if (ms('lobbyReveal'))
            qP(document.body);
        else
            qH();
    }
    catch (uO) { } if (uy === 'winrateColors')
    try {
        nC(), nH(), nG();
    }
    catch (uP) { } if (uy === 'enhancedUsers')
    try {
        sU(), t4(), t2();
    }
    catch (uQ) { } if (uy === "discordProfile")
    try {
        if (ms('discordProfile')) {
            if (location.pathname.startsWith('/user/')) {
                const uR = document.querySelector("#userInfo .fab.fa-discord") || Array.prototype.find.call(document.querySelectorAll('.fab.fa-discord'), uU => !uU.closest('#pow-discord-card')), uS = uR && (uR.closest('a') || uR.parentElement), uT = oW(uS && uS.getAttribute("href") || '');
                if (uT)
                    pb(uT);
            }
        }
        else {
            const uU = document.getElementById("pow-discord-card");
            if (uU)
                uU.remove();
            oV = null;
        }
    }
    catch (uV) { } })), uD.appendChild(uE), uD; }, sJ = ['insider', 'premium', 'supporter'], sK = new Set(), sL = uy => { try {
    if (!uy || !Array.isArray(uy.roles) || !Array.isArray(lx))
        return null;
    let uz = null;
    return uy.roles.forEach(uA => { const uB = lx.find(uD => uD.id === uA); if (!uB)
        return; const uC = uB.isPaid === true || sJ.indexOf(String(uB.name || '').toLowerCase()) !== -1; if (uC && (!uz || (uB.renderOrder || 0) > (uz.renderOrder || 0)))
        uz = uB; }), uz;
}
catch (uA) {
    return null;
} }, sM = async (uy) => { let uz; try {
    uz = await km.handoff.offer(uy);
}
catch (uE) {
    const uF = uE && uE.body && uE.body.error;
    if (uF === 'already_offered')
        kG('That\x20account\x20is\x20already\x20on\x20offer', 6000);
    else {
        if (uF === 'version_conflict')
            kG('Your\x20accounts\x20were\x20syncing.\x20Try\x20that\x20again.', 6000);
        else {
            if (uE && uE.status === 403)
                kG("Handing an account over needs an active licence", 6000);
            else
                kG("Could not hand that account over", 6000);
        }
    }
    return;
} if (uz.native && !uz.offered)
    return; sK.add(String(uy)), km.credentials?.['invalidateStatus']?.(uy); const uA = sN(uy, true).catch(() => false); let uB = false, uC = false; if (uz.native)
    kG('Account\x20offered.\x20Copy\x20the\x20link\x20from\x20the\x20app\x20window.', 12000);
else
    try {
        await navigator.clipboard.writeText(uz.url), uB = true, kG('Link\x20copied.\x20Whoever\x20opens\x20it\x20gets\x20the\x20account\x20—\x20it\x20has\x20left\x20your\x20list.', 12000);
    }
    catch (uG) {
        kF({ 'title': kB("The account is on offer"), 'text': uz.url, 'duration': 60000, 'onClick': () => { navigator.clipboard.writeText(uz.url).then(() => { if (uC)
                try {
                    window.location.reload();
                }
                catch (uH) { } }).catch(() => { }); } });
    } uC = await uA; if (!uC)
    kG("The account moved, but local removal could not be verified. Keep the app open.", 9000); const uD = String(lH(localStorage.getItem('um_token'))?.["uid"]) === String(uy); if (uD && !mu(uy))
    kG('The\x20account\x20moved,\x20but\x20sign-out\x20failed.\x20Close\x20the\x20app\x20before\x20using\x20it\x20again.', 9000);
else {
    if (uD && (uB || uz.native) && uC)
        try {
            window.location.reload();
        }
        catch (uH) { }
} tA('accounts'); }, sN = async (uy, uz = false) => { sK.add(String(uy)), km.credentials?.['invalidateStatus']?.(uy); const uA = { ...lR.get("accounts", {}) }; delete uA[uy]; const uB = [lV(() => lR.set("accounts", uA))]; try {
    const uE = { ...lR.get('gone', {}) };
    uE[uy] = Date.now(), uB.push(lV(() => lR.set("gone", uE)));
}
catch (uF) {
    uB.push(Promise.resolve(false));
} try {
    const uG = { ...lR.get('insert', {}) };
    uG[uy] && (delete uG[uy], uB.push(lV(() => lR.set("insert", uG))));
}
catch (uH) {
    uB.push(Promise.resolve(false));
} try {
    const uI = { ...lR.get("links", {}) };
    uI[uy] && (delete uI[uy], uB.push(lV(() => lR.set("links", uI))));
}
catch (uJ) {
    uB.push(Promise.resolve(false));
} const uC = (await Promise.all(uB)).every(Boolean); try {
    km.community.forget(uy);
}
catch (uK) { } const uD = uC; if (!uD && !uz)
    sK.delete(String(uy)); return uD; }, sO = "data-pow-ue", sP = 'url(\x22data:image/svg+xml,%3Csvg\x20xmlns=\x27http://www.w3.org/2000/svg\x27\x20viewBox=\x270\x200\x2024\x2024\x27%3E%3Cpath\x20d=\x27M14.8\x201.6\x203.8\x2014.2h5.8L8.2\x2022.4\x2020.2\x209.4H14z\x27/%3E%3C/svg%3E\x22)', sQ = jG + " user", sR = 0.85, sS = 0.3, sT = uy => { try {
    const uz = uy.getBoundingClientRect();
    if (!uz.width)
        return null;
    const uA = getComputedStyle(uy), uB = parseFloat(uA.fontSize) || 14, uC = uB * sR, uD = 3, uE = uz.right - (parseFloat(uA.paddingRight) || 0), uF = uz.top + uz.height / 2;
    return { 'left': uE - uC - uD, 'right': uE + uD, 'top': uF - uC / 2 - uD, 'bottom': uF + uC / 2 + uD, 'width': uC, 'height': uC };
}
catch (uG) {
    return null;
} }, sU = () => { try {
    let uy = document.getElementById("pow-ue-css");
    !uy && (uy = document.createElement("style"), uy.id = "pow-ue-css", (document.head || document.documentElement).appendChild(uy));
    if (!ms('enhancedUsers')) {
        uy.textContent = '';
        return;
    }
    const uz = "-webkit-mask:" + sP + " center/contain no-repeat;mask:" + sP + " center/contain no-repeat;";
    uy.textContent = '[' + sO + "]::after{content:\"\";display:inline-block;width:" + sR + 'em;height:' + sR + "em;margin-left:" + sS + "em;vertical-align:-.08em;align-self:center;flex:none;pointer-events:none;background-color:hsl(var(--accent));" + uz + '}';
}
catch (uA) { } }, sV = uy => { try {
    const uz = /\/user\/(\d{1,20})(?:[/?#]|$)/.exec(uy.getAttribute('href') || '');
    return uz ? uz[1] : '';
}
catch (uA) {
    return '';
} }, sW = uy => { try {
    const uz = document.querySelectorAll('h1');
    for (const uA of uz) {
        if ((uA.textContent || '').indexOf('#' + uy) !== -1)
            return uA;
    }
    return uz.length === 1 ? uz[0] : null;
}
catch (uB) {
    return null;
} }, sX = () => { const uy = new Map(), uz = (uA, uB) => { if (!uA || !uB)
    return; if (!uy.has(uA))
    uy.set(uA, []); uy.get(uA).push(uB); }; try {
    document.querySelectorAll("a[href*=\"/user/\"]").forEach(uB => uz(sV(uB), uB));
    const uA = /\/user\/(\d{1,20})/.exec(location.pathname || '');
    if (uA)
        uz(uA[1], sW(uA[1]));
}
catch (uB) { } return uy; }, sY = (uy, uz) => { try {
    const uA = String(uz || '').trim();
    if (!uy || !uA)
        return null;
    let uB = null;
    for (const uE of uy.querySelectorAll('*')) {
        if (uE.children.length)
            continue;
        if ((uE.textContent || '').trim() === uA) {
            uB = uE;
            break;
        }
    }
    if (!uB && (uy.textContent || '').trim() === uA)
        uB = uy;
    if (!uB)
        return null;
    const uC = getComputedStyle(uB);
    if (uC.overflow === "visible")
        return uB;
    const uD = parseFloat(uC.flexGrow) > 0;
    return uD ? uB : uB.parentElement || uB;
}
catch (uF) {
    return null;
} }, sZ = uy => { if (!uy || !uy.hasAttribute(sO))
    return; uy.removeAttribute(sO), uy.__powUeTip = ''; }; let t0 = null; const t1 = async () => { try {
    if (!ms("enhancedUsers"))
        return;
    if (document.hidden)
        return;
    const uy = sX();
    if (!uy.size)
        return;
    const uz = await km.community.lookup([...uy.keys()]);
    uy.forEach((uA, uB) => { const uC = uz.get(uB), uD = uC ? kB(sQ) : ''; uA.forEach(uE => { const uF = uC ? sY(uE, uC.name) : null; uE.querySelectorAll('[' + sO + ']').forEach(uG => { if (uG !== uF)
        sZ(uG); }); if (uE !== uF)
        sZ(uE); if (!uF)
        return; if (uF.getAttribute(sO) !== '1')
        uF.setAttribute(sO, '1'); uF.__powUeTip = uD, !uF.__powUeBound && (uF.__powUeBound = true, ns(uF, () => uF.__powUeTip, { 'below': true, 'spot': sT })); }); });
}
catch (uA) { } }, t2 = () => { if (t0)
    return; t0 = setTimeout(() => { t0 = null, t1(); }, 250); }, t3 = 2000, t4 = () => { try {
    if (unsafeWindow.__powUeObs)
        return;
    unsafeWindow.__powUeObs = true, new kn(t2).observe(document.documentElement, { 'childList': true, 'subtree': true });
}
catch (uy) { } }; let t5 = ''; const t6 = async (uy) => { if (t5)
    return t5; try {
    const uz = await lJ.getUserById(uy);
    t5 = String(uz && uz.user && uz.user.username || '');
}
catch (uA) { } return t5; }, t7 = 60000, t8 = async () => { try {
    if (!ms("enhancedUsers")) {
        const uA = String(lI() || '');
        uA && km.community.identityUid() === uA && await km.community.forget(uA);
        return;
    }
    if (document.hidden)
        return;
    const uy = String(lI() || '');
    if (!uy)
        return;
    const uz = await t6(uy);
    if (!uz)
        return;
    km.community.setIdentity(uy, uz), km.community.setListed(true), await km.community.beat();
}
catch (uB) { } }, t9 = () => { try {
    if (unsafeWindow.__powUeBeat)
        return;
    unsafeWindow.__powUeBeat = true, t8(), setInterval(t8, t7), setInterval(t2, t3), document.addEventListener('visibilitychange', () => { if (document.hidden)
        return; t8(), t2(); }, { 'passive': true });
}
catch (uy) { } }, ta = uy => { try {
    return km.stalk.watching(uy);
}
catch (uz) {
    return false;
} }, tb = (uy, uz) => { const uA = String(uy || ''), uB = kQ('button', ''); let uC = false; const uD = () => { const uE = ta(uA); uB.className = "flex items-center gap-1.5 px-2 py-1 rounded-md text-xs border border-white/10 transition-colors " + (uE ? "text-accent" : 'text-muted-foreground\x20hover:bg-white/5'), uB.style.background = uE ? "hsl(var(--accent) / 0.15)" : "hsl(var(--secondary))", uB.innerHTML = '<i\x20class=\x22fas\x20fa-binoculars\x22\x20style=\x22pointer-events:none;font-size:.66rem;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kP(kB(uE ? "Stalking" : "Stalk")) + "</span>", uB.title = kB(uE ? "Stop stalking this player" : "Tell me when this player queues"); }; return uD(), uB.addEventListener("click", async (uE) => { try {
    uE.preventDefault(), uE.stopPropagation();
}
catch (uG) { } if (uC)
    return; uC = true; const uF = ta(uA); try {
    uF ? (await km.stalk.remove(uA), kG("No longer stalking")) : (await km.stalk.add(uA, uz || ''), kG("Stalking")), uD();
}
catch (uH) {
    if (uH && uH.status === 409)
        kG('The\x20stalk\x20list\x20is\x20full');
    else {
        if (uH && uH.status === 403)
            kG("Stalking needs an active licence");
        else
            kG('Could\x20not\x20update\x20the\x20watch\x20list');
    }
}
finally {
    uC = false;
} }), uB; }, tc = (uy, uz) => { try {
    if (!ms('stalkbot'))
        return null;
    if (!ml.userCards?.["subsettings"]?.['interactable']?.["value"])
        return null;
    const uA = String(uy || '');
    if (!uA || uA === String(lI() || ''))
        return null;
    const uB = kQ('div', 'flex\x20items-center\x20gap-2\x20pt-1');
    return uB.appendChild(tb(uA, String(uz || '').trim().slice(0, 64))), uB;
}
catch (uC) {
    return null;
} }, td = () => { const uy = document.getElementById('pow-stalk-bar'); if (uy)
    try {
        uy.remove();
    }
    catch (uz) { } }, te = () => { try {
    if (!ms("stalkbot") || !location.pathname.startsWith("/user/")) {
        td();
        return;
    }
    const uy = document.getElementById("userInfo");
    if (!uy || !uy.parentElement)
        return;
    const uz = decodeURIComponent((location.pathname.split('/')[2] || '').trim());
    if (!uz || uz === String(lI() || '')) {
        td();
        return;
    }
    let uA = document.getElementById('pow-stalk-bar');
    uA && uA.getAttribute('data-pow-uid') !== uz && (uA.remove(), uA = null);
    if (!uA) {
        uA = kQ('div', 'rounded-xl\x20bg-card/80\x20backdrop-blur-sm\x20border\x20border-white/10\x20shadow-modern\x20text-card-foreground\x20transition-all\x20duration-200\x20flex\x20items-center\x20gap-3\x20px-4\x20py-3'), uA.id = 'pow-stalk-bar', uA.setAttribute("data-pow-uid", uz), uA.innerHTML = '<i\x20class=\x22fas\x20fa-binoculars\x20text-accent\x22\x20style=\x22pointer-events:none;\x22></i><div\x20class=\x22flex-1\x20min-w-0\x20text-sm\x22\x20style=\x22pointer-events:none;\x22>' + kP(kB("Stalk this player")) + '</div>';
        const uB = document.querySelector("#userInfo h1, #userInfo h2, #userInfo h3");
        let uC = String(uB && uB.textContent || '').trim();
        if (uz && uC.endsWith('#' + uz))
            uC = uC.slice(0, -(uz.length + 1)).trim();
        uA.appendChild(tb(uz, uC.slice(0, 64)));
    }
    (uA.parentElement !== uy.parentElement || uA.previousElementSibling !== uy) && uy.parentElement.insertBefore(uA, uy.nextSibling);
}
catch (uD) { } }, tf = () => { try {
    return lR.get("links", {});
}
catch (uy) {
    return {};
} }, tg = uy => { const uz = tf()[uy]; return uz && typeof uz.url === "string" ? uz.url : ''; }, th = (uy, uz) => { const uA = tf(); uA[uy] = { 'url': String(uz || '').trim(), 'at': Date.now() }, lR.set("links", uA); }, ti = uy => { const uz = String(uy || '').trim(); if (!uz)
    return ''; try {
    const uA = new URL(/^[a-z][a-z0-9+.-]*:/i.test(uz) ? uz : 'https://' + uz);
    return uA.protocol === 'http:' || uA.protocol === 'https:' ? uA.href : '';
}
catch (uB) {
    return '';
} }, tj = 'The\x20Steam\x20account\x20this\x20one\x20belongs\x20to.\x20Opens\x20in\x20a\x20new\x20tab.', tk = new Set(), tl = uy => { const uz = kQ("div", "flex items-center gap-1.5 min-w-0"); uz.style.cssText = "font-size:.68rem;line-height:1.5;"; const uA = kQ('a', 'truncate\x20hover:underline'); uA.style.cssText = "color:hsl(var(--accent));cursor:pointer;", uA.target = "_blank", uA.rel = "noopener noreferrer"; const uB = kQ("button", "truncate text-left text-muted-foreground hover:text-foreground transition-colors", kP(kB('Add\x20a\x20link'))); uB.type = "button", uB.style.cssText = "background:none;border:0;padding:0;font:inherit;cursor:pointer;opacity:.7;"; const uC = kQ('button', "shrink-0 flex items-center justify-center rounded text-muted-foreground hover:text-foreground transition-colors", "<i class=\"fas fa-pen\" style=\"pointer-events:none;font-size:.6rem;\"></i>"); uC.style.cssText = 'width:1.1rem;height:1.1rem;', uC.title = kB("Edit link"); const uD = kQ("input", "flex-1 min-w-0 rounded px-1.5"), uE = 'height:1.4rem;font-size:.68rem;background:hsl(var(--background));color:hsl(var(--foreground));outline:none;'; uD.style.cssText = "display:none;border:1px solid hsl(var(--border));" + uE, uD.placeholder = kB('https://…'); let uF = false; const uG = () => { const uJ = tg(uy), uK = ti(uJ); uK && (uA.href = uK, uA.textContent = uJ); uA.style.display = !uF && uK ? '' : "none"; const uL = !uF && !uK && !tk.has(String(uy)); uB.style.display = uL ? '' : "none", uD.style.display = uF ? '' : "none", uC.style.display = !uF && uK ? '' : 'none'; }; uz.repaint = uG; const uH = () => { uD.value = tg(uy), uD.style.borderColor = 'hsl(var(--border))', uF = true, uG(), uD.focus(), uD.select(); }, uI = uJ => { if (!uF)
    return; if (uJ) {
    const uK = uD.value.trim();
    if (uK && !ti(uK)) {
        uD.style.borderColor = '#ff8080', kG(kB("That is not a link that can be opened"), 4000);
        return;
    }
    th(uy, uK);
} uF = false, uG(); }; [uA, uB, uC, uD].forEach(uJ => { uJ.addEventListener("click", uK => uK.stopPropagation()); }), uB.addEventListener("click", uH), uC.addEventListener("click", uH), uD.addEventListener('keydown', uJ => { uJ.stopPropagation(), uJ.key === 'Enter' && (uJ.preventDefault(), uI(true)), uJ.key === "Escape" && (uJ.preventDefault(), uI(false)); }), uD.addEventListener('input', () => { uD.style.borderColor = "hsl(var(--border))"; }), uD.addEventListener('blur', () => uI(true)), uz.appendChild(uA), uz.appendChild(uB), uz.appendChild(uD), uz.appendChild(uC), uG(); try {
    ns(uz, () => kB(tj));
}
catch (uJ) { } return uz; }, tm = () => { try {
    const uy = lR.get('accounts', {}), uz = lR.get("insert", {});
    return Object.keys(uz).filter(uA => !Object.prototype.hasOwnProperty.call(uy, uA));
}
catch (uA) {
    return [];
} }, tn = async (uy) => { const uz = () => km.vault?.['blockedAccounts']?.(m0()).includes(String(uy)); if (uz())
    return kG("This account was transferred and cannot be used from this licence. Your current account is unchanged.", 6000), false; const uA = lR.get("accounts", {})[uy], uB = typeof uA === 'string' ? uA : '', uC = Date.now(), uD = uB.indexOf("=sep="), uE = uD >= 0 ? uB.slice(0, uD) : '', uF = uD >= 0 ? uB.slice(uD + 5).split('\x20')[0] : ''; if (!uE || !uF || String(lH(uE)?.["uid"]) !== String(uy))
    return kG('Saved\x20session\x20is\x20unavailable.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000), false; let uG; try {
    uG = await ll.post("/auth/refresh-token", { 'token': uE, 'refreshToken': uF }, { 'Authorization': "Bearer " + uE });
}
catch (uV) {
    return kG('Network\x20error\x20while\x20checking\x20the\x20saved\x20account.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000), false;
} if (!uG?.['ok']) {
    const uW = Number(uG?.["status"]), uX = uW === 401 || uW === 403 ? "Saved account login was rejected (HTTP " + uW + ').' : 'Saved\x20account\x20login\x20failed\x20(HTTP\x20' + (Number.isInteger(uW) ? uW : "unknown") + ').';
    let uY = '';
    if (uW === 401 && km.credentials?.['available']?.() && !sK.has(String(uy)) && !km.vault?.["blockedAccounts"]?.(m0()).includes(String(uy))) {
        const uZ = await km.credentials.status(uy);
        !sK.has(String(uy)) && !uz() && (uY = uZ === true ? " Open Saved accounts and choose Recover sign-in." : " Sign-in details could not be confirmed. Open Saved accounts and choose Check again.");
    }
    return kG(uX + " Your current account is unchanged." + uY, 9000), false;
} let uH; try {
    uH = await uG.json();
}
catch (v0) {
    return kG("The site returned an unreadable sign-in response. Your current account is unchanged.", 6000), false;
} const uI = typeof uH?.["token"] === "string" ? uH.token : '', uJ = typeof uH?.["refreshToken"] === "string" ? uH.refreshToken.split('\x20')[0] : '', uK = lH(uI); if (!uI || !uJ || !uK)
    return kG("Saved session could not be verified. Your current account is unchanged.", 6000), false; if (String(uK.uid) !== String(uy))
    return kG('The\x20site\x20returned\x20a\x20different\x20account.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000), false; if (!(Number(uK.exp) > Date.now() / 1000 + 30))
    return kG("The renewed session is expired. Your current account is unchanged.", 6000), false; if (uz())
    return kG("This account was transferred while checking it. Your current account is unchanged.", 6000), false; const uL = lR.get("accounts", {}), uM = Number(lR.get('gone', {})[uy]) || 0; if (!Object.prototype.hasOwnProperty.call(uL, uy) || uL[uy] !== uB || uM >= uC)
    return kG("Saved account changed while checking it. Your current account is unchanged.", 6000), false; const uN = { ...uL }, uO = localStorage.getItem('um_token'), uP = lH(uO); uP?.["uid"] != null && uO && !km.vault?.["blockedAccounts"]?.(m0()).includes(String(uP.uid)) && (uN[uP.uid] = uO + "=sep=" + (localStorage.getItem("um_refresh_token") || '')); uN[uy] = uI + "=sep=" + uJ; const uQ = await lV(() => lR.set('accounts', uN)); if (!uQ)
    return kG('Saved\x20session\x20could\x20not\x20be\x20stored\x20yet.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000), false; if (uz() || lR.get("accounts", {})[uy] !== uN[uy])
    return kG('Saved\x20account\x20changed\x20while\x20storing\x20it.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000), false; const uR = localStorage.getItem("um_token"), uS = localStorage.getItem("um_refresh_token"), uT = localStorage.getItem('um_cache_token'), uU = (v1, v2) => { if (v2 == null)
    localStorage.removeItem(v1);
else
    localStorage.setItem(v1, v2); }; try {
    return localStorage.setItem("um_refresh_token", uJ), localStorage.setItem("um_token", uI), localStorage.removeItem('um_cache_token'), window.location.reload(), true;
}
catch (v1) {
    try {
        uU("um_refresh_token", uS), uU('um_token', uR), uU("um_cache_token", uT);
    }
    catch (v2) { }
    return kG('Could\x20not\x20switch\x20accounts.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000), false;
} }, to = (uy, uz, uA) => { const uB = kQ('div', "flex items-center gap-2.5 p-2 rounded-lg bg-secondary/30 border border-white/5 hover:bg-white/5 cursor-pointer transition-colors"), uC = kQ("div", "shrink-0 rounded-md overflow-hidden bg-secondary"); uC.style.cssText = 'width:2.25rem;height:2.25rem;'; const uD = ms("streamerMode"), uE = document.createElement('img'); uE.className = "w-full h-full object-cover", uE.src = uD ? 'https://' + document.location.host + "/api/avatars/user/default.png" : 'https://' + document.location.host + "/api/" + (uy.res.user.avatar ?? "avatars/user/default.png"), uC.appendChild(uE); const uF = kQ("div", 'flex-1\x20min-w-0'), uG = kQ('div', 'flex\x20items-center\x20gap-1.5\x20min-w-0'), uH = kQ("div", "text-sm font-medium text-foreground truncate", kP(uy.username || uy.res.user?.['username'] || 'Unknown')); uG.appendChild(uH); if (uy.level > 0) {
    const uZ = kQ("span", "shrink-0 inline-flex items-center gap-1 px-1.5 rounded text-accent");
    uZ.style.cssText = 'font-size:0.6rem;line-height:1.4;background:hsl(var(--accent)\x20/\x200.15);', uZ.innerHTML = "<img src=\"https://" + document.location.host + '/assets/levels/new/' + uy.level + ".png\" style=\"width:12px;height:12px;object-fit:contain\" onerror=\"this.style.display=&quot;none&quot;\">" + uy.level, uG.appendChild(uZ);
} if (uy.winStreak >= 2) {
    const v0 = kQ("span", 'shrink-0\x20px-1.5\x20rounded', "WS " + uy.winStreak);
    v0.style.cssText = 'font-size:0.6rem;line-height:1.6;background:rgba(255,140,60,0.18);color:#ffb080;', uG.appendChild(v0);
} if (uy.res && uy.res.user && Array.isArray(uy.res.user.roles) && Array.isArray(lx) && lx.length) {
    const v1 = sL(uy.res.user), v2 = !!v1, v3 = v2 && mx(v1.customColor) ? '#' + String(v1.customColor).replace('#', '') : v2 ? "hsl(var(--accent))" : 'hsl(var(--muted-foreground))', v4 = kQ("span", "shrink-0 inline-flex items-center gap-1 px-1.5 rounded");
    v4.style.cssText = 'font-size:0.6rem;line-height:1.5;color:' + v3 + ';background:' + (v2 ? "hsl(var(--accent) / 0.15)" : "hsl(var(--muted) / 0.4)") + ';', v4.innerHTML = (v2 ? "<i class=\"fas fa-crown\" style=\"font-size:.55rem;pointer-events:none;\"></i>" : '') + "<span style=\"pointer-events:none;\">" + kP(v2 ? v1.name : 'Free') + "</span>", uG.appendChild(v4);
} const uI = kQ('div', 'text-xs\x20truncate', uy.note ? uy.note : kB("● Saved account")); uI.style.color = uy.note ? '#ff8080' : "#5fb389", uF.appendChild(uG), uF.appendChild(uI); km.credentials?.["available"]?.() && !sK.has(String(uz)) && !km.vault?.['blockedAccounts']?.(m0()).includes(String(uz)) && k9(uF, { 'credentials': km.credentials, 'uid': uz, 'E': kQ, 't': kB, 'notify': kG, 'connected': () => uB.isConnected, 'allowed': () => !sK.has(String(uz)) && !km.vault?.["blockedAccounts"]?.(m0()).includes(String(uz)) && Object.prototype.hasOwnProperty.call(lR.get("accounts", {}), uz) }); const uJ = uy.res && uy.res.registerDate ? kS(uy.res.registerDate) : null; if (uJ)
    uF.appendChild(uJ); const uK = tl(uz); uF.appendChild(uK); const uL = kQ('div', "flex items-center gap-1 shrink-0"), uM = kQ('button', "flex items-center justify-center rounded-md text-muted-foreground hover:bg-white/5 transition-colors", '<i\x20class=\x22fas\x20fa-arrow-right-arrow-left\x22\x20style=\x22pointer-events:none;font-size:.7rem;\x22></i>'); uM.style.cssText = "width:1.75rem;height:1.75rem;", uM.title = kB('Hand\x20this\x20account\x20to\x20another\x20licence'); let uN = 0; uM.addEventListener("click", v5 => { v5.stopPropagation(), uN++; if (uN === 1) {
    uM.innerHTML = "<i class=\"fas fa-triangle-exclamation\" style=\"pointer-events:none;color:#ffc860;\"></i>";
    const v6 = String(lH(localStorage.getItem('um_token'))?.["uid"]) === String(uz);
    uM.title = kB(v6 ? "Click again to hand this account over — it leaves your list and signs you out" : 'Click\x20again\x20to\x20hand\x20this\x20account\x20over\x20—\x20it\x20leaves\x20your\x20list'), setTimeout(() => { uN = 0, uM.innerHTML = "<i class=\"fas fa-arrow-right-arrow-left\" style=\"pointer-events:none;font-size:.7rem;\"></i>", uM.title = kB("Hand this account to another licence"); }, 3000);
    return;
} uN = 0, sM(uz); }); const uO = kQ("button", "flex items-center justify-center rounded-md text-muted-foreground hover:bg-white/5 transition-colors", "<i class=\"fas fa-trash\" style=\"pointer-events:none;\"></i>"); uO.style.cssText = "width:1.75rem;height:1.75rem;"; let uP = 0, uQ = false; uO.addEventListener("click", async (v5) => { v5.stopPropagation(); if (uQ)
    return; uP++; if (uP === 1) {
    uO.innerHTML = "<i class=\"fas fa-triangle-exclamation\" style=\"pointer-events:none;color:#ff8080;\"></i>";
    const v6 = String(lH(localStorage.getItem("um_token"))?.["uid"]) === String(uz);
    uO.title = kB(v6 ? "Click again to delete this account and its saved password — signs you out" : "Click again to delete this account and its saved password"), setTimeout(() => { uP = 0, uO.innerHTML = "<i class=\"fas fa-trash\" style=\"pointer-events:none;\"></i>", uO.title = kB("Remove this account"); }, 3000);
}
else {
    uP = 0, uQ = true;
    const v7 = String(lH(localStorage.getItem('um_token'))?.["uid"]) === String(uz);
    try {
        if (!await sN(uz)) {
            kG('Could\x20not\x20verify\x20account\x20removal.\x20Keep\x20this\x20page\x20open\x20and\x20try\x20again.', 9000);
            return;
        }
        if (v7 && !mu(uz)) {
            kG("Account removed, but sign-out failed. Close the app before using it again.", 9000);
            return;
        }
        kG(v7 ? "Account and saved password removed. You are signed out." : 'Account\x20removed,\x20with\x20its\x20saved\x20password', 6000), tA("accounts");
        if (v7)
            setTimeout(() => { try {
                window.location.reload();
            }
            catch (v8) { } }, 1200);
    }
    catch (v8) {
        kG("Could not verify account removal. Keep this page open and try again.", 9000);
    }
    finally {
        uQ = false;
    }
} }); const uR = kQ("button", 'flex\x20items-center\x20justify-center\x20rounded-md\x20text-muted-foreground\x20hover:text-foreground\x20hover:bg-white/5\x20transition-colors', "<i class=\"fab fa-steam\" style=\"pointer-events:none;\"></i>"); uR.style.cssText = 'width:1.75rem;height:1.75rem;display:none;', uR.title = kB('Show\x20the\x20Steam\x20account'), km.steam.mine().then(v5 => { const v6 = v5.byUser[String(uz)]; if (!v6)
    return; if (v6.linked !== false)
    tk.add(String(uz)); try {
    if (uK.repaint)
        uK.repaint();
}
catch (v7) { } if (!uR.isConnected)
    return; uR.style.display = '', uR.addEventListener("click", v8 => { v8.stopPropagation(); try {
    km.steamCard.reveal(v6);
}
catch (v9) {
    try {
        km.log.debug('steam\x20card\x20failed', v9);
    }
    catch (va) { }
} }); }), uL.appendChild(uR), uL.appendChild(uM), uL.appendChild(uO), uB.appendChild(uC), uB.appendChild(uF), uB.appendChild(uL), uB.setAttribute('data-pw-acct', '1'), uB._nameEl = uH, uB._sub = uI, uB._img = uE, uB._ms = uJ, uB._link = uK; if (nW) {
    uH.style.filter = 'blur(6px)', uI.style.filter = 'blur(6px)', uE.style.filter = "blur(8px)";
    if (uJ)
        uJ.style.filter = 'blur(6px)';
    uK.style.filter = 'blur(6px)';
} const uS = ((() => { try {
    return (lH(localStorage.getItem('um_token')) || {}).uid;
}
catch (v5) {
    return void 0;
} })()), uT = uS != null && String(uS) === String(uz); if (uT)
    return uB.classList.remove('cursor-pointer', 'hover:bg-white/5'), uB.style.borderColor = 'hsl(var(--accent)\x20/\x20.35)', !uy.note && (uI.textContent = kB('●\x20Signed\x20in\x20here'), uI.style.color = "hsl(var(--accent))"), uB; let uU = 0; const uV = uI.textContent, uW = uI.style.color, uX = () => { if (!uU)
    return; clearTimeout(uU), uU = 0, uB.style.outline = '', uI.textContent = uV, uI.style.color = uW; }; uB.addEventListener("mouseleave", uX); let uY = false; return uB.addEventListener("click", async (v5) => { if (v5.target.closest("button"))
    return; if (uY)
    return; if (!uU) {
    uI.textContent = kB("Click again to sign in as this account"), uI.style.color = 'hsl(var(--accent))', uB.style.outline = "1px solid hsl(var(--accent) / .6)", uB.style.outlineOffset = "-1px", uU = setTimeout(uX, 4000);
    return;
} uX(), uY = true, uI.textContent = kB('Checking\x20saved\x20session...'), uI.style.color = "hsl(var(--accent))"; try {
    await tn(uz);
}
finally {
    uY = false, uI.textContent = uV, uI.style.color = uW;
} }), uB; }, tp = uy => { const uz = kQ('button', 'flex\x20items-center\x20gap-2.5\x20p-2\x20rounded-lg\x20w-full\x20text-left\x20transition-colors'); uz.type = "button"; const uA = "hsl(var(--border))"; uz.style.cssText = "background:transparent;border:1px dashed " + uA + ';cursor:pointer;', uz.addEventListener('mouseenter', () => { uz.style.background = 'hsl(var(--accent)\x20/\x20.08)', uz.style.borderColor = "hsl(var(--accent) / .55)", uB.style.borderColor = 'hsl(var(--accent)\x20/\x20.55)', uB.style.color = 'hsl(var(--accent))'; }), uz.addEventListener("mouseleave", () => { uz.style.background = 'transparent', uz.style.borderColor = uA, uB.style.borderColor = uA, uB.style.color = ''; }); const uB = kQ("div", "shrink-0 rounded-md text-muted-foreground transition-colors"); uB.style.cssText = 'width:2.25rem;height:2.25rem;border:1px\x20dashed\x20' + uA + ';display:flex;align-items:center;justify-content:center;', uB.innerHTML = '<i\x20class=\x22fas\x20fa-plus\x22\x20style=\x22pointer-events:none;font-size:.8rem;\x22></i>', uz.appendChild(uB); const uC = kQ("div", "flex-1 min-w-0", "<div class=\"text-sm font-medium text-foreground truncate\" style=\"pointer-events:none;\">" + kP(kB('New\x20account')) + "</div><div class=\"text-xs text-muted-foreground truncate\" style=\"pointer-events:none;\">" + kP(kB("Saves this one, signs out, opens the register page")) + "</div>"); uz.appendChild(uC); const uD = kQ("div", "shrink-0 text-muted-foreground", '<i\x20class=\x22fas\x20fa-arrow-up-right-from-square\x22\x20style=\x22pointer-events:none;font-size:.7rem;\x22></i>'); return uz.appendChild(uD), uz.addEventListener("click", async () => { if (uz._opening)
    return; uz._opening = true; try {
    const uE = lH(localStorage.getItem("um_token"));
    if (uE && uE.uid) {
        const uJ = { ...lR.get('accounts', {}) };
        uJ[uE.uid] = localStorage.getItem("um_token") + "=sep=" + (localStorage.getItem("um_refresh_token") || '');
        if (!await lV(() => lR.set('accounts', uJ))) {
            kG("Could not save your current account. It is still signed in; try again.", 6000);
            return;
        }
    }
    const uF = localStorage.getItem("um_token"), uG = localStorage.getItem("um_refresh_token"), uH = localStorage.getItem("um_cache_token"), uI = (uK, uL) => { if (uL == null)
        localStorage.removeItem(uK);
    else
        localStorage.setItem(uK, uL); };
    try {
        localStorage.removeItem("um_token"), localStorage.removeItem("um_refresh_token"), localStorage.removeItem("um_cache_token");
    }
    catch (uK) {
        try {
            uI("um_token", uF), uI("um_refresh_token", uG), uI('um_cache_token', uH);
        }
        catch (uL) { }
        kG("Could not sign out. Your current account is unchanged.", 6000);
        return;
    }
    try {
        window.location.assign(window.location.origin + '/register');
    }
    catch (uM) {
        try {
            uI('um_token', uF), uI('um_refresh_token', uG), uI("um_cache_token", uH);
        }
        catch (uN) { }
        kG('Could\x20not\x20open\x20registration.\x20Your\x20current\x20account\x20is\x20unchanged.', 6000);
        return;
    }
    try {
        nY.removeMenu('user');
    }
    catch (uO) { }
}
catch (uP) {
    kG("Could not open registration. Your current account is unchanged.", 6000);
}
finally {
    uz._opening = false;
} }), uz; }, tq = uy => { k7(uy, { 'vault': km.vault, 'session': km.session, 'scope': m0(), 'E': kQ, 't': kB, 'openLicence': () => tA("license"), 'retry': () => mw() }); }, tr = uy => { const uz = tm(); if (!uz.length)
    return; const uA = kQ("div", "flex flex-col gap-2 p-2.5 rounded-lg mt-3"); uA.style.cssText = 'background:hsl(var(--secondary)\x20/\x20.3);border:1px\x20solid\x20hsl(var(--accent)\x20/\x20.3);', uA.appendChild(kQ('div', "text-sm", kP(kB("Leftover credentials")) + ':\x20' + uz.length)), uA.appendChild(kQ('div', 'text-xs\x20text-muted-foreground', kP(kB("Sign-in details for accounts you removed from this list. Copy anything you still need, then clear them.")))); const uB = lR.get("insert", {}), uC = kQ("div", 'flex\x20flex-col\x20gap-1\x20mt-1'); uz.forEach(uH => { const uI = uB[uH] || {}, uJ = kQ("div", "flex items-center gap-2 px-2 py-1 rounded-md"); uJ.style.background = 'hsl(var(--secondary)\x20/\x20.5)'; const uK = kQ('div', "flex-1 min-w-0 text-xs truncate", kP(uI.identifier || kB('User\x20ID') + '\x20' + uH)); uK.setAttribute("data-pw-blur", '1'); if (nW)
    uK.style.filter = "blur(6px)"; uJ.appendChild(uK); const uL = kQ("button", 'shrink-0\x20flex\x20items-center\x20justify-center\x20rounded-md\x20text-muted-foreground\x20hover:text-foreground\x20hover:bg-white/5\x20transition-colors', '<i\x20class=\x22fas\x20fa-copy\x22\x20style=\x22pointer-events:none;font-size:.7rem;\x22></i>'); uL.style.cssText = "width:1.5rem;height:1.5rem;", uL.title = kB('Copy\x20the\x20account\x20id\x20and\x20mailbox'), uL.addEventListener('click', () => { const uO = lR.get('insert', {})[uH] || {}; navigator.clipboard.writeText("User ID: " + uH + '\x0aEmail:\x20' + (uO.identifier || '')).then(() => kG('Copied')).catch(() => kG("Failed to copy")); }); let uM = 0; const uN = kQ('button', "shrink-0 flex items-center justify-center rounded-md hover:bg-white/5 transition-colors", '<i\x20class=\x22fas\x20fa-trash\x22\x20style=\x22pointer-events:none;font-size:.7rem;\x22></i>'); uN.style.cssText = 'width:1.5rem;height:1.5rem;color:#ff8080;', uN.title = kB('Forget\x20these\x20credentials'), uN.addEventListener('click', () => { uM++; if (uM === 1) {
    uN.innerHTML = "<i class=\"fas fa-triangle-exclamation\" style=\"pointer-events:none;font-size:.7rem;\"></i>", uN.title = kB('Click\x20again\x20to\x20forget\x20them'), setTimeout(() => { uM = 0; try {
        uN.innerHTML = "<i class=\"fas fa-trash\" style=\"pointer-events:none;font-size:.7rem;\"></i>", uN.title = kB("Forget these credentials");
    }
    catch (uP) { } }, 3000);
    return;
} const uO = lR.get("insert", {}); delete uO[uH], lR.set("insert", uO), tA('accounts'); }), uJ.appendChild(uL), uJ.appendChild(uN), uC.appendChild(uJ); }), uA.appendChild(uC); const uD = kQ("div", 'flex\x20items-center\x20gap-2'), uE = kQ("button", "flex items-center gap-1.5 px-2.5 py-1 rounded-md text-xs border border-white/10 text-muted-foreground hover:bg-white/5 transition-colors", "<i class=\"fas fa-copy\" style=\"pointer-events:none;\"></i><span style=\"pointer-events:none;\">" + kP(kB('Copy\x20all')) + '</span>'); uE.style.background = 'hsl(var(--secondary))', uE.addEventListener('click', () => { const uH = lR.get("insert", {}), uI = uz.map(uJ => { const uK = uH[uJ] || {}; return 'User\x20ID:\x20' + uJ + "\nEmail: " + (uK.identifier || ''); }).join('\x0a\x0a'); navigator.clipboard.writeText(uI).then(() => kG("Copied")).catch(() => kG("Failed to copy")); }); let uF = 0; const uG = kQ('button', 'flex\x20items-center\x20gap-1.5\x20px-2.5\x20py-1\x20rounded-md\x20text-xs\x20border\x20border-white/10\x20transition-colors', '<i\x20class=\x22fas\x20fa-trash\x22\x20style=\x22pointer-events:none;\x22></i><span\x20style=\x22pointer-events:none;\x22>' + kP(kB("Clear them")) + "</span>"); uG.style.cssText = 'background:hsl(var(--secondary));color:#ff8080;', uG.addEventListener("click", () => { uF++; if (uF === 1) {
    uG.querySelector('span').textContent = kB("Click again to confirm"), setTimeout(() => { uF = 0; try {
        uG.querySelector("span").textContent = kB('Clear\x20them');
    }
    catch (uI) { } }, 3000);
    return;
} const uH = lR.get("insert", {}); uz.forEach(uI => { delete uH[uI]; }), lR.set("insert", uH), tA("accounts"); }), uz.length > 1 ? (uD.appendChild(uE), uD.appendChild(uG), uA.appendChild(uD)) : (uD.appendChild(uG), uA.appendChild(uD)), uy.appendChild(uA); }, ts = uy => { const uz = lR.get("accounts", {}), uA = kQ("div", "flex items-center justify-between mb-3"); uA.appendChild(kQ('span', "text-xs uppercase tracking-wide text-muted-foreground", kB("Saved Accounts"))); const uB = kQ("div", "flex items-stretch gap-2"); if (km.credentials?.['available']?.()) {
    const uF = kQ("button", "flex items-center gap-1.5 px-2.5 py-1 rounded-md text-xs border border-white/10 text-muted-foreground hover:bg-white/5 transition-colors", "<i class=\"fas fa-key\" style=\"pointer-events:none;\"></i><span style=\"pointer-events:none;\">" + kP(kB("Old sign-ins")) + "</span>");
    uF.style.background = 'hsl(var(--secondary))', uF.style.display = "none", uF.title = kB('Review\x20older\x20saved\x20sign-in\x20details\x20on\x20this\x20device'), uF.addEventListener("click", async () => { !await km.credentials.openLegacyRecovery() && kG('Could\x20not\x20open\x20older\x20sign-in\x20details.', 6000); }), uB.appendChild(uF), km.credentials.legacyStatus().then(uG => { if (uG === true && uF.isConnected)
        uF.style.display = 'flex'; }).catch(() => { });
} const uC = kQ("button", "flex items-center gap-1.5 px-2.5 py-1 rounded-md text-xs border border-white/10 transition-colors " + (nW ? 'text-accent' : 'text-muted-foreground\x20hover:bg-white/5')); uC.style.background = nW ? 'hsl(var(--accent)\x20/\x200.15)' : "hsl(var(--secondary))", uC.innerHTML = '<i\x20class=\x22fas\x20fa-' + (nW ? 'eye-slash' : "eye") + "\" style=\"pointer-events:none;\"></i>", uC.title = kB("Privacy Mode"), uC.addEventListener("click", () => { nW = !nW, uC.className = 'flex\x20items-center\x20gap-1.5\x20px-2.5\x20py-1\x20rounded-md\x20text-xs\x20border\x20border-white/10\x20transition-colors\x20' + (nW ? "text-accent" : "text-muted-foreground hover:bg-white/5"), uC.style.background = nW ? 'hsl(var(--accent)\x20/\x200.15)' : 'hsl(var(--secondary))', uC.innerHTML = '<i\x20class=\x22fas\x20fa-' + (nW ? "eye-slash" : "eye") + "\" style=\"pointer-events:none;\"></i>", uD.querySelectorAll('[data-pw-acct]').forEach(uG => { if (uG._nameEl)
    uG._nameEl.style.filter = nW ? "blur(6px)" : ''; if (uG._sub)
    uG._sub.style.filter = nW ? "blur(6px)" : ''; if (uG._img)
    uG._img.style.filter = nW ? "blur(8px)" : ''; if (uG._ms)
    uG._ms.style.filter = nW ? "blur(6px)" : ''; if (uG._link)
    uG._link.style.filter = nW ? "blur(6px)" : ''; }), uy.querySelectorAll('[data-pw-blur]').forEach(uG => { uG.style.filter = nW ? 'blur(6px)' : ''; }); }), uB.appendChild(uC), uA.appendChild(uB), uy.appendChild(uA); const uD = kQ('div', 'flex\x20flex-col\x20gap-1.5'); uy.appendChild(uD), km.session.signedIn() && tq(uy), tr(uy); if (Object.keys(uz).length === 0) {
    uD.appendChild(kQ("div", 'text-sm\x20text-muted-foreground\x20py-3', kB("No saved accounts"))), uD.appendChild(tp(uz));
    return;
} const uE = kQ('div', "flex items-center gap-2 text-muted-foreground text-sm py-3", "<i class=\"fas fa-circle-notch fa-spin\"></i> " + kB("Loading accounts...")); uD.appendChild(uE), oa(uz, uG => { if (!uD.isConnected)
    return; uG.forEach(uH => uD.insertBefore(to(uH, uH.uid, uz), uE)); }).then(() => { uE.remove(), uD.appendChild(tp(uz)); }).catch(() => { uE.remove(); const uG = kQ("div", "text-sm py-3", kB('Failed\x20to\x20load\x20accounts')); uG.style.color = "#ff8080", uD.appendChild(uG), uD.appendChild(tp(uz)); }); }, tt = uy => { const uz = uI => { try {
    return btoa(unescape(encodeURIComponent(uI)));
}
catch (uJ) {
    return btoa(uI);
} }, uA = uI => { try {
    return decodeURIComponent(escape(atob(uI)));
}
catch (uJ) {
    return atob(uI);
} }, uB = kQ('div', "flex flex-col gap-3"); uB.appendChild(kQ("div", 'text-xs\x20uppercase\x20tracking-wide\x20text-muted-foreground', kB("Config"))), uB.appendChild(kQ('div', "text-xs text-muted-foreground", kB('Export\x20or\x20import\x20settings.\x20Saved\x20accounts\x20are\x20not\x20included.'))); const uC = (uI, uJ, uK) => { const uL = kQ("button", 'flex\x20items-center\x20gap-2.5\x20px-3\x20py-2.5\x20rounded-lg\x20border\x20border-white/10\x20text-sm\x20font-medium\x20transition-colors\x20' + (uK ? '' : "text-foreground hover:bg-white/5"), "<i class=\"" + uI + "\" style=\"pointer-events:none;width:1.1rem;text-align:center;\"></i><span style=\"pointer-events:none;\">" + kP(uJ) + "</span>"); uL.style.background = uK ? 'hsl(var(--accent))' : "hsl(var(--secondary))"; if (uK)
    uL.style.color = "hsl(var(--accent-foreground))"; return uL; }, uD = uC('fas\x20fa-clipboard', kB("Export to clipboard"), true); uD.addEventListener('click', () => { try {
    const uI = uz(JSON.stringify({ 'v': 1, 'settings': ml }));
    navigator.clipboard.writeText(uI).then(() => kG("Config copied")).catch(() => kG('Failed\x20to\x20copy'));
}
catch (uJ) {
    kG("Failed to copy");
} }); const uE = uC('fas\x20fa-paste', kB("Import from clipboard"), false); uE.addEventListener('click', async () => { let uI = ''; try {
    uI = (await navigator.clipboard.readText() || '').trim();
}
catch (uM) {
    kG('Clipboard\x20blocked');
    return;
} if (!uI) {
    kG('Invalid\x20config');
    return;
} let uJ = null; try {
    uJ = JSON.parse(uA(uI));
}
catch (uN) {
    try {
        uJ = JSON.parse(uI);
    }
    catch (uO) { }
} const uK = uJ && (uJ.settings || (uJ.autoAccept !== void 0 ? uJ : null)); if (!uK || typeof uK !== "object") {
    kG("Invalid config");
    return;
} let uL; try {
    uL = lO(mn, uK);
}
catch (uP) {
    kG('Invalid\x20config');
    return;
} lR.set("settings", uL), kG('Config\x20imported'), setTimeout(() => { try {
    location.reload();
}
catch (uQ) { } }, 700); }); const uF = uC("fas fa-rotate-left", kB('Load\x20defaults'), false); let uG = 0; uF.addEventListener("click", () => { uG++; const uI = uF.querySelector("span"); if (uG === 1) {
    if (uI)
        uI.textContent = kB("Click again to confirm");
    setTimeout(() => { uG = 0; const uJ = uF.querySelector("span"); if (uJ)
        uJ.textContent = kB('Load\x20defaults'); }, 3000);
    return;
} lR.set("settings", JSON.parse(JSON.stringify(mn))), kG("Defaults loaded"), setTimeout(() => { try {
    location.reload();
}
catch (uJ) { } }, 700); }); const uH = kQ('div', 'flex\x20flex-col\x20gap-2'); uH.appendChild(uD), uH.appendChild(uE), uH.appendChild(uF), uB.appendChild(uH), uy.appendChild(uB); }, tu = (uy, uz) => { const uA = kQ('div', "flex flex-col gap-2"); (uz.keys || []).filter(uC => ml[uC]).forEach(uC => { const uD = sI(uC); if (uD)
    uA.appendChild(uD); }), uy.appendChild(uA); const uB = kQ('div', "flex flex-col gap-2 pt-4"); uy.appendChild(uB); try {
    km.stalkUi.useHost({ 'E': kQ, 't': kB, 'escape': kP, 'toast': kG }), km.stalkUi.renderInto(uB);
}
catch (uC) { } }, tv = (uy, uz) => { if (uz.key === 'accounts') {
    ts(uy);
    return;
} if (uz.key === 'config') {
    tt(uy);
    return;
} if (uz.key === "snipe") {
    if (!km.session.signedIn()) {
        const hint = kQ('div', 'text-xs text-muted-foreground px-3 py-2 rounded-lg mb-3');
        hint.style.cssText = 'border:1px solid hsl(var(--border));background:hsl(var(--secondary) / .28);';
        hint.textContent = 'Local Snipe settings are editable. Live feeds depend on API availability.';
        uy.appendChild(hint);
    }
    tu(uy, uz);
    return;
} const uA = kQ("div", 'flex\x20flex-col\x20gap-2'); (uz.keys || []).filter(uB => ml[uB]).forEach(uB => { const uC = sI(uB); if (uC)
    uA.appendChild(uC); }), uy.appendChild(uA); }, /* removed obsolete Observer sign-in lock component */ ty = uy => { k8(uy), ka(uy), uy.innerHTML = ''; const uz = qR.find(uA => uA.key === qQ) || qR[0]; if (uz.key === 'license') {
    km.account.useHost({ 'E': kQ, 't': kB, 'escape': kP, 'toast': kG, 'onSessionChange': (uA, uB) => { if (uA === 'in') {
            try {
                mw();
            }
            catch (uC) { }
            try {
                mt();
            }
            catch (uD) { }
            try {
                km.device.report();
            }
            catch (uE) { }
        } if (uA === "out")
            try {
                km.live.stop();
            }
            catch (uF) { } kJ(uB); } }), km.account.renderInto(uy);
    return;
} if (uz.key === 'whatsnew') {
    km.changelog.useHost({ 'E': kQ, 't': kB, 'escape': kP, 'version': '69.69.69', 'open': uA => { try {
            tA(uA);
        }
        catch (uB) { } } }), km.changelog.renderInto(uy);
    try {
        document.querySelectorAll("#power-window [data-pw-news]").forEach(uA => uA.remove());
    }
    catch (uA) { }
    return;
} /* unmatched.skidserver local settings: render editable controls even when the Observer account is offline. */
tv(uy, uz); }, tz = () => {
    const uy = kQ('span', 'text-xs text-muted-foreground');
    uy.textContent = 'v.69.69.69 · Pompieru edition';
    uy.title = 'unmatched.skidserver v.69.69.69 • boofed by Pompieru • source: Observer v4.72.28';
    return uy;
}, tA = uy => { if (uy === "license") uy = "interface"; try {
    document.querySelectorAll("[data-pw-sub]").forEach(uS => { if (typeof uS.__powFlush === "function")
        uS.__powFlush(); });
}
catch (uS) { } k8(document.getElementById('power-window')), ka(document.getElementById('power-window')), document.querySelectorAll("[id^=\"power\"]").forEach(uT => uT.remove()); if (uy)
    qQ = uy;
else {
    if (!qR.some(entry => entry.key === qQ)) qQ = 'interface';
} if (!document.getElementById('pow-scrollbar-css')) {
    const uT = document.createElement('style');
    uT.id = "pow-scrollbar-css", uT.textContent = "#power-window,#power-window *{scrollbar-width:thin;scrollbar-color:hsl(var(--muted)) transparent}#power-window ::-webkit-scrollbar,#power-window::-webkit-scrollbar{width:9px;height:9px}#power-window ::-webkit-scrollbar-track,#power-window::-webkit-scrollbar-track{background:transparent}#power-window ::-webkit-scrollbar-thumb,#power-window::-webkit-scrollbar-thumb{background:hsl(var(--muted));border-radius:9px;border:2px solid transparent;background-clip:padding-box}#power-window ::-webkit-scrollbar-thumb:hover,#power-window::-webkit-scrollbar-thumb:hover{background:hsl(var(--muted-foreground))}", (document.head || document.documentElement).appendChild(uT);
} const uz = kQ("div", "z-50 fixed overflow-hidden rounded-xl bg-background border border-white/10 shadow-2xl"); uz.id = 'power-window', uz.style.cssText = "right:1rem;bottom:1rem;width:min(44em, calc(100vw - 2rem));height:min(34em, calc(100vh - 2rem));opacity:0;transform:scale(.95);transform-origin:bottom right;transition:opacity .15s cubic-bezier(0,0,.2,1), transform .15s cubic-bezier(0,0,.2,1);background:hsl(var(--background) / 0.9);backdrop-filter:blur(12px);-webkit-backdrop-filter:blur(12px);"; const uA = kQ("div", "absolute inset-0 flex flex-col overflow-hidden"); uz.appendChild(uA); const uB = kQ('div', "flex-shrink-0 flex items-center justify-between px-4 py-3 bg-secondary/30 border-b border-white/5"), uC = kQ("div", 'flex\x20items-center\x20gap-3', '<span\x20aria-hidden=\x22true\x22\x20style=\x22display:block;width:1.25rem;height:1.25rem;flex-shrink:0;\x22>' + jJ + '</span><span\x20class=\x22font-semibold\x22>' + kP(jG) + "</span>"); uC.appendChild(tz());
    const skidCredit = kQ('span', 'text-xs', 'boofed by Pompieru');
    skidCredit.style.cssText = 'padding:3px 7px;border:1px solid hsl(var(--accent) / .45);border-radius:6px;color:hsl(var(--accent));white-space:nowrap;font-weight:600;font-size:10px;';
    uC.appendChild(skidCredit);
    const uD = kQ("button", 'hover:bg-white/5\x20rounded-lg\x20transition-colors', '<i\x20class=\x22fas\x20fa-xmark\x20text-muted-foreground\x20hover:text-foreground\x22\x20style=\x22pointer-events:none;\x22></i>'); uD.style.cssText = "display:flex;align-items:center;justify-content:center;width:2rem;height:2rem;flex-shrink:0;", uD.setAttribute("aria-label", kB("Close")), uD.addEventListener("click", () => nY.removeMenu("user")); const uE = kQ('div', 'relative\x20min-w-0\x20ml-auto\x20mr-2'); uE.style.cssText = "width:min(14rem, 40%);"; const uF = kQ("input"); uF.type = 'search', uF.placeholder = kB("Search settings"), uF.setAttribute("aria-label", kB("Search settings")), uF.className = 'w-full\x20text-sm\x20rounded-lg\x20bg-secondary/60\x20border\x20border-white/10\x20px-3\x20py-1.5\x20text-foreground\x20placeholder:text-muted-foreground\x20focus:outline-none\x20focus:border-accent\x20transition-colors'; const uG = kQ("div", "absolute left-0 right-0 rounded-lg border border-white/10 bg-background shadow-2xl overflow-hidden"); uG.style.cssText = "top:calc(100% + .35rem);z-index:60;display:none;opacity:0;transition:opacity .12s ease;background:hsl(var(--background) / 0.97);backdrop-filter:blur(12px);-webkit-backdrop-filter:blur(12px);max-height:20rem;overflow-y:auto;", uE.appendChild(uF), uE.appendChild(uG); let uH = [], uI = -1; const uJ = () => { Array.from(uG.children).forEach((uU, uV) => { uU.className = 'flex\x20items-center\x20gap-3\x20px-3\x20py-2\x20cursor-pointer\x20text-sm\x20transition-colors\x20' + (uV === uI ? 'bg-white/10' : 'hover:bg-white/5'); }); }, uK = () => { uG.style.opacity = '0', uG.style.display = 'none', uH = [], uI = -1; }, uL = () => { uG.innerHTML = ''; if (!uH.length) {
    uK();
    return;
} uH.forEach((uU, uV) => { const uW = kQ('div', ''); uW.innerHTML = "<i class=\"" + uU.pre + '\x20' + uU.icon + '\x22\x20style=\x22pointer-events:none;width:1rem;text-align:center;opacity:.7;\x22></i><span\x20style=\x22pointer-events:none;flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;\x22>' + kP(uU.title) + '</span><span\x20style=\x22pointer-events:none;font-size:.7rem;opacity:.55;flex-shrink:0;\x22>' + kP(uU.catLabel || '') + '</span>', uW.addEventListener("mouseenter", () => { uI = uV, uJ(); }), uW.addEventListener("click", () => { const uX = uH[uV]; uK(), uF.value = '', r5(uX); }), uG.appendChild(uW); }), uI = 0, uJ(), uG.style.display = "block", requestAnimationFrame(() => { uG.style.opacity = '1'; }); }; uF.addEventListener('input', () => { uH = r3(uF.value), uL(); }), uF.addEventListener("focus", () => { uF.value && (uH = r3(uF.value), uL()); }), uF.addEventListener("keydown", uU => { if (uU.key === "Escape") {
    uU.stopPropagation();
    uH.length ? uK() : uF.value = '';
    ;
    return;
} if (!uH.length)
    return; if (uU.key === "ArrowDown")
    uU.preventDefault(), uI = (uI + 1) % uH.length, uJ();
else {
    if (uU.key === "ArrowUp")
        uU.preventDefault(), uI = (uI - 1 + uH.length) % uH.length, uJ();
    else {
        if (uU.key === "Enter") {
            uU.preventDefault();
            const uV = uH[uI] || uH[0];
            uK(), uF.value = '', r5(uV);
        }
    }
} }), document.addEventListener("pointerdown", uU => { if (!uE.contains(uU.target))
    uK(); }, true), uB.appendChild(uC), uB.appendChild(uE), uB.appendChild(uD), uA.appendChild(uB); const uM = kQ("div", "flex flex-1 min-h-0 overflow-hidden"), uN = kQ("div", 'border-r\x20border-white/5\x20bg-secondary/10\x20flex\x20flex-col\x20min-h-0'); uN.style.cssText = "width:11rem;flex-shrink:0;overflow-y:auto;padding-top:.5rem;padding-bottom:.5rem;"; const uO = kQ("div", "flex-1 min-h-0 min-w-0 bg-background/50"); uO.style.cssText = 'overflow-y:auto;padding:1rem;'; const uP = [], uQ = false; let uR = { 'total': 0, 'byCat': {} }; try {
    uR = { 'total': km.changelog.unreadCount(), 'byCat': km.changelog.unreadByCategory() };
}
catch (uU) { } qR.forEach(uV => { const uW = kQ('div', 'flex\x20items-center\x20gap-3\x20px-4\x20py-2.5\x20cursor-pointer\x20text-sm\x20transition-colors'), uX = uQ && uV.key !== "license" && uV.key !== 'whatsnew' ? "<i class=\"fas fa-lock ml-auto\" style=\"pointer-events:none;font-size:.6rem;opacity:.5;\"></i>" : '', uY = uQ ? 0 : uV.key === "whatsnew" ? uR.total : uR.byCat[uV.key] || 0, uZ = !uY ? '' : uV.key === "whatsnew" ? '<span\x20class=\x22ml-auto\x20text-xs\x22\x20data-pw-news\x20style=\x22pointer-events:none;color:hsl(var(--accent));\x22>' + uY + '</span>' : "<span class=\"ml-auto\" data-pw-news style=\"pointer-events:none;display:block;width:.35rem;height:.35rem;border-radius:9999px;background:hsl(var(--accent));\"></span>"; uW.innerHTML = "<i class=\"fas " + uV.icon + "\" style=\"pointer-events:none;width:1rem;text-align:center;\"></i><span style=\"pointer-events:none;\">" + kB(uV.label) + '</span>' + (uX || uZ); const v0 = () => { const v1 = uV.key === qQ; uW.className = 'flex\x20items-center\x20gap-3\x20px-4\x20py-2.5\x20cursor-pointer\x20text-sm\x20transition-colors\x20' + (v1 ? 'text-foreground\x20bg-secondary/30' : "text-muted-foreground hover:bg-white/5"), uW.style.borderLeft = v1 ? '2px\x20solid\x20hsl(var(--accent))' : "2px solid transparent"; }; v0(), uP.push(v0), uW.addEventListener('click', () => { qQ = uV.key, uP.forEach(v1 => v1()), ty(uO); }), uN.appendChild(uW); }), uN.appendChild(tB()), uM.appendChild(uN), uM.appendChild(uO), uA.appendChild(uM), document.body.appendChild(uz), ty(uO), requestAnimationFrame(() => { uz.style.opacity = '1', uz.style.transform = 'none'; }); }, tB = () => {
    const uy = kQ('div', 'mt-auto px-3 py-3 border-t border-white/10');
    uy.style.cssText = 'background:hsl(var(--secondary) / .22);';
    const credit = kQ('div', 'text-xs font-semibold', 'boofed by Pompieru');
    credit.style.cssText = 'color:hsl(var(--accent));letter-spacing:.02em;';
    const sub = kQ('div', 'text-xs text-muted-foreground', 'unmatched.skidserver · browser edition');
    sub.style.cssText = 'font-size:10px;margin-top:3px;opacity:.86;';
    uy.append(credit, sub);
    return uy;
}, tC = uy => { switch (uy) {
    case 'premium': return kB('Licensed');
    case "lifetime": return kB("Licensed");
    default: return kB('Free');
} }, tD = () => localStorage.getItem("um_token") ? '5.25rem' : '1rem', tE = () => { let uy = document.getElementById("pow-launcher"); if (!uy) {
    if (!document.body)
        return null;
    uy = document.createElement("div"), uy.id = 'pow-launcher', uy.style.cssText = 'position:fixed;bottom:1rem;z-index:50;display:flex;flex-direction:row-reverse;align-items:center;gap:.75rem;', document.body.appendChild(uy);
} return uy.style.right = tD(), uy; }, tF = () => { try {
    const uy = tE();
    if (!uy)
        return;
    uy.querySelectorAll(".pow-fav-btn").forEach(uz => uz.remove());
    if (window.innerWidth < 640)
        return;
    for (const uz of sF()) {
        const uA = qS[uz] || { 'icon': "fa-circle", 'desc': '' }, uB = ml[uz], uC = document.createElement("div");
        uC.className = "pow-fav-btn transition-all duration-200 overflow-hidden w-14 h-14 rounded-xl shadow-lg cursor-pointer", uC.setAttribute("data-pw-fav", uz);
        const uD = uB && uB.enabled;
        uC.innerHTML = '<div\x20class=\x22size-full\x20rounded-xl\x20bg-secondary\x20hover:bg-secondary/80\x20border\x20border-white/10\x20flex\x20items-center\x20justify-center\x20transition-colors\x22><i\x20class=\x22' + (uA.pre || "fas") + '\x20' + uA.icon + " text-xl\" style=\"pointer-events:none;color:" + (uD ? "hsl(var(--accent))" : "hsl(var(--muted-foreground))") + ";\"></i></div>", ns(uC, kB(qT(uz)), { 'below': false }), uC.addEventListener('click', () => { const uE = uB && Object.keys(uB.subsettings).length > 0; if (document.getElementById('power-window'))
            nY.removeMenu('user'); const uF = r0(uz); r5({ 'kind': uE ? 'sub' : 'row', 'key': uz, 'cat': uF ? uF.key : null }); }), uy.appendChild(uC);
    }
}
catch (uE) { } }, tG = () => { if (document.querySelector('#lightning-btn'))
    return; const uy = tE(); if (!uy)
    return; const uz = document.createElement("div"); uz.id = "lightning-btn", uz.className = "transition-all duration-200 overflow-hidden w-14 h-14 rounded-xl shadow-lg cursor-pointer", uz.innerHTML = '<div\x20class=\x22size-full\x20rounded-xl\x20bg-secondary\x20hover:bg-secondary/80\x20border\x20border-white/10\x20flex\x20items-center\x20justify-center\x20transition-colors\x22><i\x20class=\x22fas\x20fa-cog\x20text-accent\x20text-xl\x22\x20style=\x22pointer-events:none;\x22></i></div>', uz.setAttribute("role", "button"), uz.setAttribute('tabindex', '0'), uz.setAttribute('aria-label', kB("Open settings")); const uA = () => { document.getElementById("power-window") ? nY.removeMenu('user') : tA(); }; uz.addEventListener("click", uA), uz.addEventListener('keydown', uB => { (uB.key === 'Enter' || uB.key === '\x20') && (uB.preventDefault(), uA()); }), uy.insertBefore(uz, uy.firstChild), tF(); }, tH = () => { if (history.pushState && history.pushState.__powPatched)
    return; const uy = history.pushState; history.pushState = function (...uA) { uy.apply(this, uA), oS(); }, history.pushState.__powPatched = true; const uz = history.replaceState; history.replaceState = function (...uA) { uz.apply(this, uA), oS(); }, history.replaceState.__powPatched = true, kw.addEventListener("popstate", oS), document.addEventListener("DOMContentLoaded", oS); }; oS().catch(() => { }); if (ms("adBlocker")) {
    let uy = null;
    new kn(() => { if (uy)
        return; uy = setTimeout(() => { uy = null, oT(); }, 200); }).observe(document.documentElement, { 'childList': true, 'subtree': true });
} if (document.body)
    tG();
else
    document.addEventListener("DOMContentLoaded", tG); kp = true; let tI = null; window.addEventListener('resize', () => { if (tI)
    return; tI = setTimeout(() => { tI = null, tF(); }, 200); }); const tJ = new kn(() => { if (!document.querySelector('#lightning-btn') && document.body)
    tG(); }); tJ.observe(document.documentElement, { 'childList': true, 'subtree': false }); let tK = !!localStorage.getItem("um_token"); setInterval(() => { const uz = !!localStorage.getItem("um_token"); if (uz !== tK) {
    tK = uz;
    try {
        document.body.classList.toggle('pow-loggedin', uz);
    }
    catch (uA) { }
} tE(); }, 600), pc(), ((() => { const uz = uA => { try {
    const uB = uA && uA.closest && uA.closest("[aria-haspopup=\"menu\"]");
    if (!uB || !uB.querySelector('img[src*=\x22/api/avatars/user/\x22]'))
        return null;
    return uB;
}
catch (uC) {
    return null;
} }; document.addEventListener("mousedown", uA => { if (uA.button !== 1)
    return; if (uz(uA.target))
    uA.preventDefault(); }, true), document.addEventListener('auxclick', uA => { if (uA.button !== 1 || !uz(uA.target))
    return; const uB = lI(); if (!uB)
    return; uA.preventDefault(), uA.stopPropagation(); try {
    window.open("/user/" + uB, "_blank");
}
catch (uC) {
    try {
        window.location.href = "/user/" + uB;
    }
    catch (uD) { }
} }, true); })()), ((() => { let uz = null; try {
    const uD = unsafeWindow.navigator && unsafeWindow.navigator.clipboard;
    if (uD && typeof uD.writeText === 'function' && !uD.__powWtHooked) {
        const uE = uD.writeText.bind(uD);
        uD.writeText = function (uF) { if (uz) {
            const uG = uz;
            uz = null;
            try {
                uG(String(uF));
            }
            catch (uH) { }
        } return uE(uF); }, uD.__powWtHooked = true;
    }
}
catch (uF) { } const uA = () => { try {
    return Array.from(document.querySelectorAll("button")).find(uG => /copy\s*ip/i.test(uG.textContent || '') && uG.offsetParent !== null) || null;
}
catch (uG) {
    return null;
} }, uB = () => { try {
    if (!ms("autoCopyConnect"))
        return;
    if (!/^\/match\//.test(location.pathname))
        return;
    const uG = uA();
    if (!uG || uG.__powAutoCopied)
        return;
    uG.__powAutoCopied = true, uz = uH => { const uI = (uH || '').trim(); if (!uI)
        return; try {
        if (typeof GM_setClipboard === "function")
            GM_setClipboard(uI, 'text');
    }
    catch (uJ) { } };
    try {
        uG.click();
    }
    catch (uH) {
        uz = null;
        return;
    }
    kG("Connect copied"), setTimeout(() => { uz = null; }, 800);
}
catch (uI) { } }; let uC = null; new kn(() => { if (uC)
    return; uC = setTimeout(() => { uC = null, uB(); }, 250); }).observe(document.body, { 'childList': true, 'subtree': true }), uB(); })()); const tL = (uz, uA) => { if (km.vault?.['blockedAccounts']?.(m0()).includes(String(uz)))
    return false; const uB = Number(lR.get("gone", {})[uz]) || 0; if (!uB)
    return true; return Number(lH(uA)?.['iat']) * 1000 > uB; }, tM = (uz, uA, uB, uC) => { if (km.vault?.["blockedAccounts"]?.(m0()).includes(String(uz)))
    return false; if (typeof uC?.["token"] !== "string" || !uC.token || typeof uC?.["refreshToken"] !== 'string')
    return false; const uD = lR.get("accounts", {}), uE = Number(lR.get("gone", {})[uz]) || 0; if (!Object.prototype.hasOwnProperty.call(uD, uz) || uD[uz] !== uA || uE >= uB)
    return false; const uF = uC.refreshToken.split('\x20')[0]; if (!uF || String(lH(uC.token)?.["uid"]) !== String(uz))
    return false; return lR.set("accounts", { ...uD, [uz]: uC.token + '=sep=' + uF }), true; }, tN = async () => { o5(), o3(), o4(), tH(); try {
    const uA = localStorage.getItem("um_token"), uB = localStorage.getItem("um_refresh_token");
    if (uA && uB) {
        const uC = JSON.parse(atob(uA.split('.')[1].replace(/-/g, '+').replace(/_/g, '/')))['unmatched.UserId'];
        if (uC && tL(uC, uA)) {
            const uD = lR.get("accounts", {});
            uD[uC] = uA + "=sep=" + uB.split('\x20')[0], Object.keys(uD).forEach(uE => { if (!uE || uE === '0' || uE === 'undefined')
                delete uD[uE]; }), lR.set('accounts', uD);
        }
    }
}
catch (uE) { } let uz = lR.get("accounts", {}); for (let [uF, uG] of Object.entries(uz)) {
    let [uH, uI] = uG.split("=sep=");
    if (lI() === uF)
        continue;
    const uJ = lH(uH);
    if (!uJ)
        continue;
    if (!m1(uF))
        continue;
    const uK = new Date().getTime() - uJ.iat * 1000;
    if (uK > 43200000 && uK < 1210000000) {
        const uL = Date.now(), uM = { 'token': uH, 'refreshToken': uI };
        ll.post("/auth/refresh-token", uM, { 'Authorization': 'Bearer\x20' + uH }).then(uN => uN.json()).then(uN => { tM(uF, uG, uL, uN); }).catch(() => { });
    }
} lR.set('accounts', uz), setTimeout(() => { let uN = lI(); uN && lJ.getUserById(uN).then(uO => { nO(uO.user, lE.MonthlyGift) && nO(uO.user, lE.SubscriptionKeys) && ll.post("/keys/gift/info").then(uP => uP.json()).then(uP => { const uQ = Number(lR.get("giftHintAt", 0)) || 0; uP.canGift && Date.now() - uQ > 86400000 && (lR.set('giftHintAt', Date.now()), kG('Your\x20monthly\x20gift\x20key\x20is\x20waiting\x20on\x20unmatched.gg', 6000)); }); }).catch(uO => { }); }, 2500); }; tN(); } ; (async function () { if (unsafeWindow.__POWER_INNER__)
    return; unsafeWindow.__POWER_INNER__ = true; const kv = "__e:", kw = kM => { let kN = ''; for (let kO = 0; kO < kM.length; kO++)
    kN += String.fromCharCode(kM[kO]); return btoa(kN); }, kx = kM => { const kN = atob(kM), kO = new Uint8Array(kN.length); for (let kP = 0; kP < kN.length; kP++)
    kO[kP] = kN.charCodeAt(kP); return kO; }, ky = !!(window.crypto && window.crypto.subtle && window.TextEncoder); let kz = null; const kA = {}, kB = kM => typeof kM === "string" && kM.startsWith("__j:") ? JSON.parse(kM.slice(4)) : kM, kC = kM => typeof kM === "object" && kM !== null ? "__j:" + JSON.stringify(kM) : String(kM); async function kD() { try {
    let kM = localStorage.getItem("__pow_k");
    return !kM && (kM = kw(crypto.getRandomValues(new Uint8Array(32))), localStorage.setItem("__pow_k", kM)), await crypto.subtle.importKey("raw", kx(kM), 'AES-GCM', false, ['encrypt', "decrypt"]);
}
catch (kN) {
    return null;
} } async function kE(kM) { const kN = crypto.getRandomValues(new Uint8Array(12)), kO = new Uint8Array(await crypto.subtle.encrypt({ 'name': "AES-GCM", 'iv': kN }, kz, new TextEncoder().encode(kM))), kP = new Uint8Array(kN.length + kO.length); return kP.set(kN, 0), kP.set(kO, kN.length), kv + kw(kP); } async function kF(kM) { const kN = kx(kM.slice(kv.length)), kO = await crypto.subtle.decrypt({ 'name': 'AES-GCM', 'iv': kN.slice(0, 12) }, kz, kN.slice(12)); return new TextDecoder().decode(kO); } const kG = new Set(), kH = new Map(), kI = new Map(); function kJ(kM, kN) { const kO = kC(kN); if (kI.get(kM) === kO)
    return kH.get(kM) || Promise.resolve(true); kI.set(kM, kO); const kP = kH.get(kM) || Promise.resolve(true); let kQ; return kQ = kP.then(async () => { const kR = kz ? await kE(kO) : kO; return await GM_setValue(kM, kR), true; }).catch(() => { if (kI.get(kM) === kO)
    kI.delete(kM); return false; }).finally(() => { if (kH.get(kM) === kQ)
    kH.delete(kM); kG.delete(kQ); }), kH.set(kM, kQ), kG.add(kQ), kQ; } var kK = { 'set': function (kM, kN) { return kA[kM] = kN, kJ(kM, kN); }, 'same': function (kM, kN) { return kI.get(kM) === kC(kN); }, 'get': function (kM, kN) { return kM in kA ? kA[kM] : kN; }, 'flush': function () { return Promise.all([...kG]).then(kM => kM.every(Boolean)); } }; async function kL() { if (ky)
    kz = await kD(); let kM = []; try {
    kM = typeof GM_listValues === 'function' ? GM_listValues() : [];
}
catch (kN) {
    kM = [];
} if (!kM || !kM.length)
    kM = ["settings", "accounts", "insert"]; for (const kO of kM) {
    if (kO === '__pow_k')
        continue;
    let kP;
    try {
        kP = GM_getValue(kO);
    }
    catch (kQ) {
        continue;
    }
    if (kP === void 0 || kP === null)
        continue;
    if (kO.indexOf('ue.') === 0) {
        if (typeof kP === 'string' && kP.startsWith(kv)) {
            if (kz)
                try {
                    GM_setValue(kO, await kF(kP));
                }
                catch (kR) { }
            else
                try {
                    GM_deleteValue(kO);
                }
                catch (kS) { }
        }
        continue;
    }
    if (typeof kP === "string" && kP.startsWith(kv)) {
        if (kz)
            try {
                kA[kO] = kB(await kF(kP)), kI.set(kO, kC(kA[kO]));
            }
            catch (kT) { }
    }
    else {
        kA[kO] = kB(kP);
        if (!kz)
            kI.set(kO, kC(kA[kO]));
        kJ(kO, kA[kO]);
    }
} } await kL(); if (document.title === "Just a moment...")
    return; if (window.location.href.includes('unmatched.gg/api/'))
    return; if (window.location.href.includes('unmatched.gg/assets/'))
    return; !unsafeWindow.__POWER_MAIN__ ? (unsafeWindow.__POWER_MAIN__ = true, ku([kK, GM_addStyle, GM.notification, GM.getValue, GM.setValue, GM.listValues], unsafeWindow, () => { }).finally(() => { kp = true; })) : kp = true; }()); } var ki = 'data-ue-instance'; function kj() { const km = document.documentElement, kn = km.getAttribute(ki), ko = "4.72.28" + ':' + Math.random().toString(36).slice(2); if (kn) {
    const [kp] = kn.split(':');
    f.error("another copy of the script is already running (v" + kp + "). Close or disable one of them — two copies fight over the same fetch and WebSocket patches and neither works properly.");
    try {
        document.dispatchEvent(new CustomEvent("ue:duplicate", { 'detail': { 'nonce': ko } }));
    }
    catch { }
    return false;
} return km.setAttribute(ki, ko), true; } async function kk() { if (!kj())
    return; try {
    const kn = await l();
    (kn.repaired || kn.dropped) && f.warn("repaired storage written by an older build", kn);
}
catch (ko) {
    f.warn("storage repair failed", ko);
} f.info('starting\x20v' + "4.72.28", false ? '(dev\x20build)' : ''); try {
    await bU();
}
catch (kp) {
    f.warn("config init failed, continuing on defaults", kp);
} bS("localization") && c7().catch(kq => f.warn('i18n\x20init\x20failed', kq)); av() && (aF().catch(kq => f.debug("background refresh failed", kq)), cl().catch(kq => f.debug('device\x20report\x20failed', kq)), gt().catch(kq => f.debug("watch list load failed", kq))); const km = { 'config': z, 'i18n': c0, 'session': a6, 'feed': cn, 'leaks': cy, 'notes': cS, 'settings': dh, 'notices': dH, 'stalk': g9, 'mailbox': gA, 'registration': gI, 'steam': hl, 'steamCard': hE, 'steamLink': i6, 'live': gK, 'veto': hf, 'handoff': hh, 'credentials': dW, 'account': iw, 'changelog': j2, 'stalkUi': jn, 'noticesUi': jv, 'leakCard': hZ, 'vault': dV, 'device': c9, 'community': f3, 'games': fy, 'backgrounds': fD, 'sounds': fS, 'nick': p, 'log': f, 'version': "4.72.28" }; if (g()) {
    f.info("a Cloudflare check is on screen; standing down until the site is back");
    return;
} try {
    jV();
}
catch (kq) {
    f.warn('branding\x20init\x20failed', kq);
} try {
    kh(km);
}
catch (kr) {
    f.error("legacy init failed", kr);
} } kk().catch(km => f.error("boot failed", km)); })());
;
void "/*ue-tag-sla9QUbzeVL54uSS*/";

// END PATCHED RECOVERED OBSERVER PAYLOAD
        } catch (error) {
            console.error('[unmatched.skidserver] Initialization error:', error);
        }

        // Credits appear on unmatched.gg as well as in the settings UI.
        // Only a benign DOM badge is added; existing website event handlers stay intact.
        function placePompieruCredit() {
            try {
                const header = document.querySelector('header');
                if (!header || document.getElementById('skidserver-site-credit')) return;
                const nav = header.querySelector('#nav-section');
                if (!nav) return;
                const badge = document.createElement('span');
                badge.id = 'skidserver-site-credit';
                badge.textContent = 'boofed by Pompieru';
                badge.title = 'unmatched.skidserver · browser port';
                badge.style.cssText = 'display:inline-flex;align-items:center;white-space:nowrap;margin-left:7px;padding:3px 7px;border:1px solid rgba(245,183,52,.36);border-radius:6px;font:600 10px/1.3 system-ui,sans-serif;color:#f5b734;background:rgba(245,183,52,.055);pointer-events:none;';
                nav.appendChild(badge);
            } catch (error) {
                console.debug('[unmatched.skidserver] Credit badge unavailable', error);
            }
        }
        placePompieruCredit();
        const brandingTimer = setInterval(() => {
            if (document.visibilityState === 'visible') placePompieruCredit();
        }, 2500);
        window.addEventListener('pagehide', () => clearInterval(brandingTimer), {once:true});
    }
    if (document.documentElement) launch();
    else {
        const rootObserver = new MutationObserver(() => {
            if (!document.documentElement) return;
            rootObserver.disconnect();
            launch();
        });
        rootObserver.observe(document, {childList:true});
    }
})();