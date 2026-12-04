// ==UserScript==
// @name         uwulose_pompieruSUPREMACY
// @namespace    https://tampermonkey.net/pompieru-supremacy
// @version      1.2.0-menu-fix
// @description  uwulose boof
// @author       Boofed by Pompieru
// @match        https://unmatched.gg/*
// @grant        GM_setValue
// @grant        GM_getValue
// @grant        GM_deleteValue
// @grant        GM_listValues
// @grant        GM_addStyle
// @grant        GM_xmlhttpRequest
// @grant        GM_openInTab
// @grant        GM_registerMenuCommand
// @grant        GM_setClipboard
// @grant        GM_notification
// @grant        GM.setValue
// @grant        GM.getValue
// @grant        GM.deleteValue
// @grant        GM.listValues
// @grant        GM.xmlHttpRequest
// @grant        GM.openInTab
// @grant        GM.setClipboard
// @grant        GM.notification
// @grant        GM_info
// @grant        unsafeWindow
// @run-at       document-start
// @noframes
// @connect      api.uwulose.tech
// @connect      ru.uwulose.tech
// @connect      mail.uwulose.tech
// @connect      unmatched.gg
// ==/UserScript==

/* Uwulose Pompieru Supremacy LOCAL bootstrap
 * Boofed by Pompieru. The app runs from this file; licensing and key prompts
 * have been removed locally. External site/provider APIs may still authenticate
 * requests separately; no server credentials are spoofed or fabricated.
 */
(function () {
  "use strict";
  const page = typeof unsafeWindow !== "undefined" ? unsafeWindow : window;
  const brand = "uwulose_pompieruSUPREMACY";
  if (page.__POMPIERU_SUPREMACY_STUB__) return;
  page.__POMPIERU_SUPREMACY_STUB__ = 1;
  const boot = { version: "1.2.0-menu-fix", status: "starting", at: Date.now(), error: null };
  page.__POMPIERU_SUPREMACY_BOOT__ = boot;
  const syncGet = (key, defaultValue) => typeof GM_getValue === "function" ? GM_getValue(key, defaultValue) : defaultValue;
  const syncSet = (key, value) => typeof GM_setValue === "function" ? GM_setValue(key, value) : undefined;
  const syncDelete = key => typeof GM_deleteValue === "function" ? GM_deleteValue(key) : undefined;
  const syncList = () => typeof GM_listValues === "function" ? GM_listValues() : [];
  const request = (options) => {
    if (typeof GM_xmlhttpRequest === "function") return GM_xmlhttpRequest(options);
    if (typeof GM !== "undefined" && GM && typeof GM.xmlHttpRequest === "function") return GM.xmlHttpRequest(options);
    throw new Error("Tampermonkey HTTP API unavailable");
  };
  function createGmFacade() {
    const fallback = {
      setValue: (key, value) => Promise.resolve(syncSet(key, value)),
      getValue: (key, defaultValue) => Promise.resolve(syncGet(key, defaultValue)),
      deleteValue: key => Promise.resolve(syncDelete(key)),
      listValues: () => Promise.resolve(syncList()),
      xmlHttpRequest: request,
      openInTab: (...args) => typeof GM_openInTab === "function" ? GM_openInTab(...args) : page.open(...args),
      setClipboard: (...args) => typeof GM_setClipboard === "function" ? GM_setClipboard(...args) : undefined,
      notification: (...args) => typeof GM_notification === "function" ? GM_notification(...args) : undefined,
      info: typeof GM_info !== "undefined" ? GM_info : { script: { name: brand } }
    };
    if (typeof GM === "undefined" || !GM) return fallback;
    const facade = Object.create(GM);
    for (const key of ["setValue", "getValue", "deleteValue", "listValues", "openInTab", "setClipboard", "notification"]) {
      const handler = typeof GM[key] === "function" ? GM[key].bind(GM) : fallback[key];
      Object.defineProperty(facade, key, { value: handler, enumerable: true, configurable: true });
    }
    Object.defineProperty(facade, "xmlHttpRequest", { value: request, enumerable: true, configurable: true });
    return facade;
  }
  function notifyError(message) {
    console.error("[" + brand + "]", message);
    const inject = () => {
      if (!document.body || document.getElementById("pompieru-boot-error")) return;
      const el = document.createElement("div");
      el.id = "pompieru-boot-error";
      el.style.cssText = "position:fixed;z-index:2147483640;bottom:46px;left:12px;max-width:400px;padding:11px 13px;border-radius:8px;border:1px solid #bd6174;background:#170b13;color:#fff;font:12px/1.5 system-ui,sans-serif;box-shadow:0 6px 20px #0008;";
      el.textContent = brand + ": startup error — " + message;
      document.body.appendChild(el);
    };
    if (document.body) inject();
    else document.addEventListener("DOMContentLoaded", inject, { once: true });
  }
  if (typeof GM_registerMenuCommand === "function") {
    GM_registerMenuCommand("Pompieru Supremacy | Startup status", () => {
      alert(brand + "\nBoofed by Pompieru\n\nStartup: " + boot.status + (boot.error ? "\nError: " + boot.error : "") + "\nMode: local, no key prompt or handshake");
    });
    GM_registerMenuCommand("Pompieru Supremacy | Open menu", () => {
      if (typeof page.__POMPIERU_OPEN_MENU__ === "function") page.__POMPIERU_OPEN_MENU__();
      else {
        const button = document.getElementById("lightning-btn");
        if (button) button.click();
        else alert("Uwulose menu not initialized. Check Startup status.");
      }
    });
    GM_registerMenuCommand("Pompieru Supremacy | Open Snipe Bot", () => {
      const api = page.__nyzSnipeBot;
      if (api && typeof api.open === "function") api.open();
      else alert("Snipe Bot has not initialized. Check Startup status and the browser console.");
    });
  }
  function mountBrandBadge() {
    if (!document.body || document.getElementById("pompieru-supremacy-credit")) return;
    const badge = document.createElement("div");
    badge.id = "pompieru-supremacy-credit";
    badge.style.cssText = "position:fixed;left:12px;bottom:12px;z-index:9989;max-width:min(310px,80vw);padding:7px 10px;border-radius:7px;background:rgba(18,12,24,.92);border:1px solid rgba(218,121,192,.32);box-shadow:0 5px 18px #0006;pointer-events:none;font-family:Segoe UI,Arial,sans-serif;line-height:1.3;";
    const name = document.createElement("div");
    name.textContent = brand;
    name.style.cssText = "font-size:10px;font-weight:700;color:#ebbae0;overflow-wrap:anywhere;";
    const credit = document.createElement("div");
    credit.textContent = "Boofed by Pompieru";
    credit.style.cssText = "font-size:9px;color:#bc90b5;margin-top:2px;";
    badge.append(name, credit);
    document.body.appendChild(badge);
  }
  function startLocalFeatures() {
    if (boot.status === "started" || boot.status === "launching") return;
    boot.status = "launching";
    try {
      mountBrandBadge();
      const gm = createGmFacade();
      PompieruSitePayload(
        page, page, document, gm,
        syncSet, syncGet, syncDelete,
        typeof GM_addStyle === "function" ? GM_addStyle : () => {},
        request,
        typeof GM_openInTab === "function" ? GM_openInTab : null,
        typeof GM_setClipboard === "function" ? GM_setClipboard : null,
        typeof GM_notification === "function" ? GM_notification : null,
        typeof GM_info !== "undefined" ? GM_info : null,
        "", "" // No access key or HWID. Provider-dependent services may stay unavailable.
      );
      boot.status = "started";
      console.info("[" + brand + "] Local payload initialized — Boofed by Pompieru");
    } catch (error) {
      boot.status = "error";
      boot.error = String(error && error.stack || error);
      notifyError(String(error && error.message || error));
    }
  }
  // The original loader displayed a modal and therefore launched later in the page
  // lifecycle. Waiting for the DOM keeps the captured application UI initialization stable.
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", startLocalFeatures, { once: true });
  else startLocalFeatures();
})();

/* Recovered beta application code. Local source logic unchanged from the previous branded build. */
function PompieruSitePayload(unsafeWindow, window, document, GM, GM_setValue, GM_getValue, GM_deleteValue, GM_addStyle, GM_xmlhttpRequest, GM_openInTab, GM_setClipboard, GM_notification, GM_info, __NYZ_TOKEN__, __NYZ_HWID__) {
/* Uwulose captured server payload, AES-256-GCM authentication verified.
   AST-only formatting and constant syntax normalization; payload NOT executed.
   Source snapshot marker: cd029310e1212c04 / beta.
   No original application logic intentionally removed or rewritten. */
/* SECURE-RUNTIME CLEANUP — Boofed by Pompieru
   Removed original /v1/heartbeat and /v1/devtools reporting, forced debugger
   loops, console clearing, shortcut/context-menu restrictions, forced
   licence storage deletion and about:blank redirect. Normal site logic remains. */
/* SECTION 2 - Main site UI, account management, registration and automation. */
;
(function() {
  const a = true; try {
    if (a)
      unsafeWindow.__POW_BETA__ = true;
  }
    catch (d) { } function b() {
      if (!document.head) {
        requestAnimationFrame(b);
        return;
      } const f = document.createElement("style"); f.textContent = ".toastify{padding:12px 20px;color:#fff;display:inline-block;box-shadow:0 3px 6px -1px rgba(0,0,0,.12),0 10px 36px -4px rgba(77,96,232,.3);background:-webkit-linear-gradient(315deg,#73a5ff,#5477f5);background:linear-gradient(135deg,#73a5ff,#5477f5);position:fixed;opacity:0;transition:all .4s cubic-bezier(.215, .61, .355, 1);border-radius:2px;cursor:pointer;text-decoration:none;max-width:calc(50% - 20px);z-index:2147483647}.toastify.on{opacity:1}.toast-close{background:0 0;border:0;color:#fff;cursor:pointer;font-family:inherit;font-size:1em;opacity:.4;padding:0 5px}.toastify-right{right:15px}.toastify-left{left:15px}.toastify-top{top:-150px}.toastify-bottom{bottom:-150px}.toastify-rounded{border-radius:25px}.toastify-avatar{width:1.5em;height:1.5em;margin:-7px 5px;border-radius:2px}.toastify-center{margin-left:auto;margin-right:auto;left:0;right:0;max-width:fit-content;max-width:-moz-fit-content}@media only screen and (max-width:360px){.toastify-left,.toastify-right{margin-left:auto;margin-right:auto;left:0;right:0;max-width:fit-content}}"; document.head.appendChild(f);
    } b(); !function(f, g) { "object" == typeof module && module.exports ? module.exports = g() : f.Toastify = g(); }(window, function(f) {
      var g = function(m) { return new g.lib.init(m); }; function h(m, n) { return n.offset[m] ? isNaN(n.offset[m]) ? n.offset[m] : n.offset[m] + "px" : "0px"; } function i(m, n) { return !(!m || "string" != typeof n) && !!(m.className && m.className.trim().split(/\s+/gi).indexOf(n) > -1); } const j = { "x": 0, "y": 0 }; const k = { "background": "" }; const l = { "oldestFirst": true, "text": "Toastify is awesome!", "node": void 0, "duration": 3000, "selector": void 0, "callback": function() { }, "destination": void 0, "newWindow": false, "close": false, "gravity": "toastify-top", "positionLeft": false, "position": "", "backgroundColor": "", "avatar": "", "className": "", "stopOnFocus": true, "onClick": function() { }, "offset": j, "escapeMarkup": true, "ariaLive": "polite", "style": k }; return g.defaults = l, g.lib = g.prototype = {
        "toastify": "1.12.0", "constructor": g, "init": function(m) { return m || (m = {}), this.options = {}, this.toastElement = null, this.options.text = m.text || g.defaults.text, this.options.node = m.node || g.defaults.node, this.options.duration = 0 === m.duration ? 0 : m.duration || g.defaults.duration, this.options.selector = m.selector || g.defaults.selector, this.options.callback = m.callback || g.defaults.callback, this.options.destination = m.destination || g.defaults.destination, this.options.newWindow = m.newWindow || g.defaults.newWindow, this.options.close = m.close || g.defaults.close, this.options.gravity = "bottom" === m.gravity ? "toastify-bottom" : g.defaults.gravity, this.options.positionLeft = m.positionLeft || g.defaults.positionLeft, this.options.position = m.position || g.defaults.position, this.options.backgroundColor = m.backgroundColor || g.defaults.backgroundColor, this.options.avatar = m.avatar || g.defaults.avatar, this.options.className = m.className || g.defaults.className, this.options.stopOnFocus = void 0 === m.stopOnFocus ? g.defaults.stopOnFocus : m.stopOnFocus, this.options.onClick = m.onClick || g.defaults.onClick, this.options.offset = m.offset || g.defaults.offset, this.options.escapeMarkup = void 0 !== m.escapeMarkup ? m.escapeMarkup : g.defaults.escapeMarkup, this.options.ariaLive = m.ariaLive || g.defaults.ariaLive, this.options.style = m.style || g.defaults.style, m.backgroundColor && (this.options.style.background = m.backgroundColor), this; }, "buildToast": function() {
          if (!this.options) {
            throw "Toastify is not initialized";
          } var m = document.createElement("div"); for (var n in (m.className = "toastify on " + this.options.className, this.options.position ? m.className += " toastify-" + this.options.position : true === this.options.positionLeft ? (m.className += " toastify-left", console.warn("Property `positionLeft` will be depreciated in further versions. Please use `position` instead.")) : m.className += " toastify-right", m.className += " " + this.options.gravity, this.options.backgroundColor && console.warn("DEPRECATION NOTICE: \"backgroundColor\" is being deprecated. Please use the \"style.background\" property."), this.options.style))
            m.style[n] = this.options.style[n]; if (this.options.ariaLive && m.setAttribute("aria-live", this.options.ariaLive), this.options.node && this.options.node.nodeType === Node.ELEMENT_NODE) {
              m.appendChild(this.options.node);
            }
          else {
            if (this.options.escapeMarkup ? m.innerText = this.options.text : m.innerHTML = this.options.text, "" !== this.options.avatar) {
              var o = document.createElement("img");
              o.src = this.options.avatar;
              o.className = "toastify-avatar";
              "left" == this.options.position || true === this.options.positionLeft ? m.appendChild(o) : m.insertAdjacentElement("afterbegin", o);
            }
          } if (true === this.options.close) {
            var p = document.createElement("button");
            p.type = "button";
            p.setAttribute("aria-label", "Close");
            p.className = "toast-close";
            p.innerHTML = "&#10006;";
            p.addEventListener("click", function(w) { w.stopPropagation(); this.removeElement(this.toastElement); window.clearTimeout(this.toastElement.timeOutValue); }.bind(this));
            var q = window.innerWidth > 0 ? window.innerWidth : screen.width;
            ("left" == this.options.position || true === this.options.positionLeft) && q > 360 ? m.insertAdjacentElement("afterbegin", p) : m.appendChild(p);
          } if (this.options.stopOnFocus && this.options.duration > 0) {
            var r = this;
            m.addEventListener("mouseover", function(w) { window.clearTimeout(m.timeOutValue); });
            m.addEventListener("mouseleave", function() { m.timeOutValue = window.setTimeout(function() { r.removeElement(m); }, r.options.duration); });
          } if (void 0 !== this.options.destination && m.addEventListener("click", function(w) { w.stopPropagation(); true === this.options.newWindow ? window.open(this.options.destination, "_blank") : window.location = this.options.destination; }.bind(this)), "function" == typeof this.options.onClick && void 0 === this.options.destination && m.addEventListener("click", function(w) { w.stopPropagation(); this.options.onClick(); }.bind(this)), "object" == typeof this.options.offset) {
            var s = h("x", this.options), t = h("y", this.options), u = "left" == this.options.position ? s : "-" + s, v = "toastify-top" == this.options.gravity ? t : "-" + t;
            m.style.transform = "translate(" + u + "," + v + ")";
          } return m;
        }, "showToast": function() {
          var m; if (this.toastElement = this.buildToast(), !(m = "string" == typeof this.options.selector ? document.getElementById(this.options.selector) : this.options.selector instanceof HTMLElement || "undefined" != typeof ShadowRoot && this.options.selector instanceof ShadowRoot ? this.options.selector : document.body)) {
            throw "Root element is not defined";
          } var n = g.defaults.oldestFirst ? m.firstChild : m.lastChild; return m.insertBefore(this.toastElement, n), g.reposition(), this.options.duration > 0 && (this.toastElement.timeOutValue = window.setTimeout(function() { this.removeElement(this.toastElement); }.bind(this), this.options.duration)), this;
        }, "hideToast": function() { this.toastElement.timeOutValue && clearTimeout(this.toastElement.timeOutValue); this.removeElement(this.toastElement); }, "removeElement": function(m) { m.className = m.className.replace(" on", ""); window.setTimeout(function() { this.options.node && this.options.node.parentNode && this.options.node.parentNode.removeChild(this.options.node); m.parentNode && m.parentNode.removeChild(m); this.options.callback.call(m); g.reposition(); }.bind(this), 400); }
      }, g.reposition = function() {
        const m = { "top": 15, "bottom": 15 }; for (var n, o = document.getElementsByClassName("toastify"), p = 0; p < o.length; p++) {
          n = true === i(o[p], "toastify-top") ? "toastify-top" : "toastify-bottom";
          var q = o[p].offsetHeight;
          n = n.substr(9, n.length - 1);
          (window.innerWidth > 0 ? window.innerWidth : screen.width) <= 360 ? (o[p].style[n] = U[n] + "px", U[n] += q + 15) : true === i(o[p], "toastify-left") ? (o[p].style[n] = S[n] + "px", S[n] += q + 15) : (o[p].style[n] = m[n] + "px", m[n] += q + 15);
        } return this;
      }, g.lib.init.prototype = g.lib, g;
    }); Toastify.defaults = { ...Toastify.defaults, "duration": 3000, "close": false, "oldestFirst": true, "gravity": "top", "position": "right", "stopOnFocus": false, "escapeMarkup": false }; Toastify.defaults = { ...Toastify.defaults, "duration": 3000, "close": false, "oldestFirst": true, "gravity": "toastify-top", "position": "right", "stopOnFocus": false, "style": { "background": "linear-gradient(to right, #121c43, #131d4a)", "border-radius": "var(--radius)", "border-width": "1px", "border-color": "hsl(var(--border))" }, "escapeMarkup": false }; async function c(f, g, h) {
      if (g.power) {
        return;
      } let i = { "http": null, "ws": null }; g.power = i; const j = (cC, cD = 3000) => { const cE = getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim() || "#e8a8d8"; Toastify({ "text": "<div style=\"display:flex;align-items:center;gap:9px;font-family:Segoe UI,sans-serif;\">" + "<span style=\"font-size:14px;flex-shrink:0;filter:drop-shadow(0 0 4px " + cE + ")\">\uD83D\uDC3E</span>" + "<span style=\"font-size:12px;color:#f0d8f5;line-height:1.4;\">" + cC + "</span>" + "</div>", "duration": cD, "style": { "background": "linear-gradient(145deg,rgba(14,8,24,0.97),rgba(20,11,32,0.97))", "border-radius": "10px", "border": "1px solid " + cE + "55", "box-shadow": "0 6px 24px rgba(0,0,0,0.7), 0 0 0 1px " + cE + "22", "padding": "8px 14px", "min-width": "0", "max-width": "280px", "backdrop-filter": "blur(16px)" } }).showToast(); }; const k = typeof __NYZ_TOKEN__ !== "undefined" ? __NYZ_TOKEN__ : null; const l = typeof __NYZ_HWID__ !== "undefined" ? __NYZ_HWID__ : null; let m = null; const n = () => {
        if (m)
          return Promise.resolve(m); return new Promise(cC => {
            if (!k || !l) {
              cC({ "enabled": false, "reason": "no-license" });
              return;
            } let cD = false; const cE = cF => {
              if (!cD) {
                cD = true;
                m = cF;
                cC(cF);
              }
            }; try {
              GM_xmlhttpRequest({
                "method": "POST", "url": "https://api.uwulose.tech/v1/config", "headers": { "content-type": "application/json", "Accept": "application/json" }, "data": JSON.stringify({ "token": k, "hwid": l, "name": "tempmail" }), "timeout": 8000, "onload": cF => {
                  if (cF.status !== 200) {
                    cE({ "enabled": false, "reason": "http-" + cF.status });
                    return;
                  } let cG; try {
                    cG = JSON.parse(cF.responseText);
                  }
                  catch {
                    cE({ "enabled": false, "reason": "bad-json" });
                    return;
                  } const cH = cG && cG.config || {}; cE({ "enabled": cH.enabled !== false, "domain": cH.domain || "uwulose.tech", "base": cH.base || "https://api.uwulose.tech/v1/tempmail", "poll": Number(cH.poll) > 0 ? Number(cH.poll) : 5000 });
                }, "onerror": () => cE({ "enabled": false, "reason": "neterr" }), "ontimeout": () => cE({ "enabled": false, "reason": "timeout" })
              });
            }
            catch (cF) {
              cE({ "enabled": false, "reason": "ex" });
            }
          });
      }; const o = (cC, cD, cE, cF) => new Promise((cG, cH) => {
        GM_xmlhttpRequest({
          "method": cC, "url": cD, "timeout": 10000, "headers": { "Accept": "application/json", ...cE ? { "Content-Type": "application/json" } : {}, ...cF ? { "Authorization": "Bearer " + cF } : {} }, ...cE ? { "data": JSON.stringify(cE) } : {}, "onload": cI => {
            if (cI.status !== 200) {
              cH(new Error("mail HTTP " + cI.status));
              return;
            } try {
              cG(JSON.parse(cI.responseText));
            }
            catch {
              cH(new Error("mail response"));
            }
          }, "onerror": () => cH(new Error("mail network")), "ontimeout": () => cH(new Error("mail timeout"))
        });
      }); const r = cC => {
        if (typeof cC === "undefined") {
          return "";
        }
        else {
          return cC.replace(/[&<>"']/g, cD => "&#" + cD.charCodeAt(0) + ";");
        }
      }; const s = (cC, cD, cE) => {
        const cF = document.createElement(cC); if (cD) {
          cF.className = cD;
        } if (cE) {
          cF.innerHTML = cE;
        } return cF;
      }; const t = cC => {
        const cD = String(cC || "").toLowerCase().replace(/[^a-z0-9а-яё]+/g, ""); const cE = { "ru": "russia", "rus": "russia", "russia": "russia", "russian": "russia", "moscow": "russia", "pl": "poland", "pol": "poland", "poland": "poland", "polish": "poland", "warsaw": "poland", "de": "germany", "deu": "germany", "germany": "germany", "german": "germany", "deutschland": "germany", "frankfurt": "germany" }; for (const [cF, cG] of Object.entries(cE)) {
          if (cD === cF || cD.includes(cF))
            return cG;
        } return cD || "unknown";
      }; const u = cC => { const cD = t(cC); const cE = { "russia": "Russia", "poland": "Poland", "germany": "Germany" }; return cE[cD] || String(cC || "").replace(/[_-]+/g, " ").trim().replace(/\b\w/g, cF => cF.toUpperCase()); }; const v = (cC, cD = null) => {
        if (!cC || typeof cC !== "object")
          return ""; const cE = cC.country || cC.serverCountry || cC.serverLocation || cC.location || cC.serverName || cC.server?.country || cC.server?.location || cC.server?.name || cC.dedicatedServer?.country || cC.dedicatedServer?.location || cC.dedicatedServer?.name || cC.match?.country || cC.match?.serverCountry || cC.match?.serverLocation || cC.match?.location || cC.match?.server?.country || cC.match?.server?.location || cC.match?.server?.name; if (cE)
          return cE; const cF = Array.isArray(cC.serverVotes) ? cC.serverVotes.find(cH => cH?.country || cH?.serverCountry || cH?.server?.country) : null; if (cF)
          return cF.country || cF.serverCountry || cF.server?.country || ""; const cG = [cC.dedicatedServerId, cC.serverId, cC.server?.dedicatedServerId, cC.server?.serverId, cC.server?.id, cC.dedicatedServer?.dedicatedServerId, cC.dedicatedServer?.serverId, cC.dedicatedServer?.id, cC.match?.dedicatedServerId, cC.match?.serverId, cC.match?.server?.dedicatedServerId, cC.match?.server?.serverId, cC.match?.server?.id].filter(cH => cH !== undefined && cH !== null); if (cD) {
            for (const cH of cG) {
              const cI = cD[String(cH)];
              if (cI)
                return cI;
            }
          } return "";
      }; const w = cC => {
        const cD = ["matches", "matchHistory", "recentMatches", "history", "items", "records", "results", "data"]; const cE = []; const cF = []; const cG = cI => {
          if (!cI || typeof cI !== "object")
            return; const cJ = cI.matchId || cI.id || cI.match?.matchId || cI.match?.id; if (cJ && !cE.includes(String(cJ))) {
              cE.push(String(cJ));
              cF.push({ "id": String(cJ), "date": cI.date || cI.createdAt || cI.startedAt || cI.match?.date || cI.match?.createdAt || 0, "raw": cI });
            }
        }; const cH = (cI, cJ = 0) => {
          if (!cI || cJ > 4)
            return; if (Array.isArray(cI)) {
              cI.forEach(cK => cH(cK, cJ + 1));
              return;
            } if (typeof cI !== "object")
            return; cG(cI); for (const cK of cD) {
              if (cI[cK])
                cH(cI[cK], cJ + 1);
            } if (cI.eloProgression?.data)
            cH(cI.eloProgression.data, cJ + 1);
        }; cH(cC); return cF.sort((cI, cJ) => new Date(cJ.date || 0) - new Date(cI.date || 0)).slice(0, 10);
      }; const y = cC => {
        const cD = {}; for (const cF of cC || []) {
          const cG = v(cF.raw || cF);
          if (!cG)
            continue;
          const cH = u(cG);
          cD[cH] = (cD[cH] || 0) + 1;
        } const cE = Object.values(cD).reduce((cI, cJ) => cI + cJ, 0); return Object.entries(cD).map(([cI, cJ]) => ({ "name": cI, "count": cJ, "total": cE })).sort((cI, cJ) => cJ.count - cI.count);
      }; const B = 90000; const C = new Map(); let a5 = null; let aw = null; const aP = async (cC) => {
        if (a5)
          return a5; if (aw)
          return aw; aw = ((async () => {
            const cD = {}; try {
              const cE = await cC("/dedicated-servers");
              for (const cF of Array.isArray(cE) ? cE : cE?.data || cE?.items || []) {
                const cG = cF?.dedicatedServerId ?? cF?.serverId ?? cF?.id;
                const cH = cF?.country || cF?.serverCountry || cF?.location || cF?.name;
                if (cG !== undefined && cG !== null && cH)
                  cD[String(cG)] = cH;
              }
            }
              catch { } a5 = cD; return cD;
          })()); try {
            return await aw;
          }
        finally {
          aw = null;
        }
      }; const aQ = new Map(); const aR = new Map(); const aS = (cC, cD) => { const cE = w({ "data": cD || [] }).map(cF => cF.id).join(","); return String(cC || "unknown") + "|" + cE; }; const aV = (cC, cD) => { const cE = aQ.get(aS(cC, cD)); return cE && Date.now() - cE.ts < B ? cE.data : []; }; const aW = (cC, cD, cE) => {
        if (Array.isArray(cE) && cE.length)
          aQ.set(aS(cC, cD), { "ts": Date.now(), "data": cE });
      }; const aX = (cC, cD = 3) => {
        const cE = {}; const cF = (cI, cJ = 1) => {
          if (!cI)
            return; const cK = u(cI); cE[cK] = (cE[cK] || 0) + (Number(cJ) || 1);
        }; const cG = (cI, cJ = 0) => {
          if (!cI || cJ > 4)
            return; if (Array.isArray(cI)) {
              cI.forEach(cL => cG(cL, cJ + 1));
              return;
            } if (typeof cI !== "object")
            return; const cK = v(cI); if (cK)
            cF(cK, cI.count || cI.matches || 1); if (cI.topServers)
            cG(cI.topServers, cJ + 1); if (cI.serverVotes)
            cG(cI.serverVotes, cJ + 1); if (cI.servers)
            cG(cI.servers, cJ + 1);
        }; cG(cC); const cH = Object.values(cE).reduce((cI, cJ) => cI + cJ, 0); return Object.entries(cE).map(([cI, cJ]) => ({ "name": cI, "count": cJ, "total": cH })).sort((cI, cJ) => cJ.count - cI.count).slice(0, cD);
      }; const aY = async (cC, cD) => {
        const cE = new Set(); const cF = []; for (const cJ of cC || []) {
          const cK = cJ.id || cJ.matchId;
          if (!cK || cE.has(String(cK)))
            continue;
          cE.add(String(cK));
          cF.push({ ...cJ, "id": String(cK) });
        } const cG = cF.slice(0, 6); const cH = aP(cD); const cI = await Promise.allSettled(cG.map(async (cL) => {
          const cM = cL.id || cL.matchId; if (!cM)
            return null; const cN = C.get(String(cM)); if (cN && Date.now() - cN.ts < B)
            return cN.data; try {
              const cO = await cD("/match/" + cM);
              const cP = await cH;
              const cQ = v(cO, cP);
              const cR = cQ ? { "name": cQ, "country": cQ, "count": 1, "id": cM } : null;
              if (cR)
                C.set(String(cM), { "ts": Date.now(), "data": cR });
              return cR;
            }
          catch { } return null;
        })); return cI.filter(cL => cL.status === "fulfilled" && cL.value && cL.value.name).map(cL => cL.value);
      }; const aZ = cC => { const cD = Math.max(Number(cC?.total) || Number(cC?.count) || 0, 1); const cE = Number(cC?.count) || 0; return cE + "/" + cD + " (" + Math.round(cE / cD * 100) + "%)"; }; const b0 = (cC, cD) => {
        const cE = "Server: ..."; if (!cC)
          return "<span class=\"pow-gm-server-pill\">" + cE + "</span>"; const cF = t(cC); return "<span class=\"pow-gm-server-pill\" style=\"display:inline-flex;align-items:center;gap:5px;color:rgba(130,210,170,0.94);font-weight:700;font-size:11px;line-height:1.25;\">" + "<img src=\"/assets/flags/" + r(cF) + ".png\" style=\"width:16px;height:11px;object-fit:cover;border-radius:2px;box-shadow:0 0 0 1px rgba(255,255,255,0.16);\" onerror=\"this.style.display=&quot;none&quot;\">" + "<span>" + r(u(cC)) + "</span></span>" + (cD ? "<div style=\"color:rgba(200,200,215,0.45);font-size:10px;line-height:1.2;\">" + r(String(cD)) + "</div>" : "");
      }; const b1 = async (cC, cD, cE) => {
        const cF = aV(cC, cD); if (cF.length)
          return cF; const cG = aS(cC, cD); if (aR.has(cG))
          return aR.get(cG); const cH = ((async () => {
            const cI = w({ "data": cD || [] }); let cJ = y(cI); if (!cJ.length) {
              const cK = await aY(cI, cE);
              cJ = aX({ "topServers": cK }, 3);
            } aW(cC, cD, cJ); return cJ;
          })()); aR.set(cG, cH); try {
            return await cH;
          }
        finally {
          aR.delete(cG);
        }
      }; const b2 = new Map(); const b3 = 50; const b4 = (cC, cD = 60000) => {
        const cE = document.location.protocol + "//" + document.location.host + "/api" + cC; const cF = b2.get(cE); if (cF && Date.now() - cF.t < cD) {
          return Promise.resolve({ "json": () => Promise.resolve(cF.data) });
        } return b6.get(cC).then(cG => cG.json()).then(cG => {
          if (b2.size >= b3) {
            const cH = [...b2.entries()].sort((cI, cJ) => cI[1].t - cJ[1].t)[0];
            if (cH)
              b2.delete(cH[0]);
          } b2.set(cE, { "t": Date.now(), "data": cG }); return { "json": () => Promise.resolve(cG) };
        });
      }; const b5 = (cC, cD, cE = 15000) => { const cF = new AbortController(); const cG = setTimeout(() => cF.abort("timeout"), cE); return fetch(cC, { ...cD, "signal": cF.signal }).finally(() => clearTimeout(cG)); }; const b6 = {
        "get": function(cC, cD = {}) {
          if (!cC.startsWith("http") && !cC.startsWith("https")) {
            cC = document.location.protocol + "//" + document.location.host + "/api" + cC;
            if (!cD.hasOwnProperty("Authorization")) {
              const cE = localStorage.getItem("um_token");
              if (cE)
                cD.Authorization = "Bearer " + cE;
            }
          } return b5(cC, { "headers": { "Accept": "application/json", "Priority": "u=0, i", ...cD }, "method": "GET", "cache": "no-cache" });
        }, "post": function(cC, cD = {}, cE = {}) {
          if (!cC.startsWith("http") && !cC.startsWith("https")) {
            cC = document.location.protocol + "//" + document.location.host + "/api" + cC;
            if (!cE.hasOwnProperty("Authorization")) {
              const cF = localStorage.getItem("um_token");
              if (cF)
                cE.Authorization = "Bearer " + cF;
            }
          } return b5(cC, { "headers": { "Accept": "application/json", "Priority": "u=0, i", "Content-Type": "application/json", ...cE }, "body": JSON.stringify(cD), "method": "POST", "cache": "no-cache" });
        }
      }; const b7 = (cC, cD, cE = null, cF = 8000) => {
        const cG = cD.startsWith("http") || cD.startsWith("https") ? cD : document.location.protocol + "//" + document.location.host + "/api" + cD; const cH = localStorage.getItem("um_token"); const cI = { "Accept": "application/json", "Priority": "u=0, i" }; if (cH)
          cI.Authorization = "Bearer " + cH; if (cE !== null)
          cI["Content-Type"] = "application/json"; if (typeof GM_xmlhttpRequest !== "function") {
            const cJ = { "headers": cI, "method": cC, "cache": "no-cache" };
            if (cE !== null)
              cJ.body = JSON.stringify(cE);
            return b5(cG, cJ, cF);
          } return new Promise((cK, cL) => {
            try {
              GM_xmlhttpRequest({ "method": cC, "url": cG, "headers": cI, "data": cE !== null ? JSON.stringify(cE) : undefined, "timeout": cF, "onload": cK, "onerror": cL, "ontimeout": () => cL(new Error("timeout")) });
            }
            catch (cM) {
              cL(cM);
            }
          });
      }; const b8 = async (cC, cD = null) => {
        if (!cC)
          return false; const cE = JSON.stringify({ "arguments": [String(cC)], "invocationId": "-1", "target": "AcceptMatch", "type": 1 }) + bZ; try {
            const cF = cD || c1;
            if (cF && cF.readyState === WebSocket.OPEN)
              cF.send(cE);
          }
        catch (cG) { } try {
          const cH = await b7("GET", "/matchmaking/" + encodeURIComponent(cC) + "/accept", null, 7000);
          if (!("status" in cH) || cH.status >= 200 && cH.status < 300)
            return true;
          throw new Error("HTTP " + cH.status);
        }
        catch (cI) {
          await b6.get("/matchmaking/" + encodeURIComponent(cC) + "/accept");
          return true;
        }
      }; const b9 = (cC, cD = null) => {
        if (!cC)
          return; const cE = [0, 175, 650, 1400]; cE.forEach((cF, cG) => {
            const cH = () => b8(cC, cD).catch(() => {
              if (cG === cE.length - 1)
                j("Failed to accept.");
            }); cF === 0 ? cH() : setTimeout(cH, cF);
          });
      }; await new Promise(cC => {
        if (document.readyState !== "loading")
          return cC(); document.addEventListener("DOMContentLoaded", cC, { "once": true });
      }); const ba = cC => new Promise((cD, cE) => setTimeout(() => cE(new Error("timeout")), cC)); let bb = window.Date.now(); const bc = cC => Promise.race([b6.get(cC), ba(3000)]); let bd, be, bf; try {
        [bd, be, bf] = await Promise.all([bc("/gamemodes/v2").then(cC => cC.json()).catch(() => []), bc("/roles").then(cC => cC.json()).catch(() => []), bc("/customization/avatar-border").then(cC => cC.json()).catch(() => [])]);
      }
      catch {
        bd = [];
        be = [];
        bf = [];
      } const bh = { "CSGO": 0, "CS2": 1 }; const bi = Object.freeze(bh); const bj = Object.freeze(be.reduce((cC, cD) => { cC[cD.name.toUpperCase().replace(/\s+/g, "_")] = cD.id; return cC; }, {})); const bk = Object.fromEntries(bf.sort((cC, cD) => cC.avatarBorderId - cD.avatarBorderId).map(cC => [cC.borderImage.toUpperCase(), cC.avatarBorderId])); const bl = { "None": "none", "Superadmin": "superadmin", "Admin": "admin", "Moderator": "moderator", "NewsPost": "news:post", "NewsDelete": "news:delete", "NewsCommentsDelete": "news:comments:delete", "ManagePolls": "polls:manage", "AwardAdmin": "award:admin", "CampaignAdmin": "campaign:admin", "GamemodeAdmin": "gamemode:admin", "RankAdmin": "rank:admin", "ServerModerator": "server:mod", "ServerAdmin": "server:admin", "UserAdmin": "user:admin", "UserModerator": "user:mod", "UserModeratorLight": "user:mod:light", "UserEdit": "user:edit", "UserBan": "user:ban", "UserDeleteOwnBan": "user:ban:delete:own", "UserDeleteAnyBan": "user:ban:delete:any", "UserSearch": "user:search", "UserModSearch": "user:search:mod", "ShoutboxAdmin": "shoutbox:admin", "SwitchRegion": "switch:region", "ManageReports": "reports:manage", "PermAdmin": "perm:admin", "HostTournament": "tournament:host", "EditOwnTournament": "tournament:edit:own", "DeleteOwnTournament": "tournament:delete:own", "EditOwnTournamentPrizes": "tournament:prizes:own", "EditTournament": "tournament:edit:any", "DeleteTournament": "tournament:delete:any", "EditTournamentPrizes": "tournament:prizes:any", "Reseller": "reseller", "PublicReseller": "public:reseller", "TeamAdmin": "team:admin", "NotificationAdmin": "notification:admin", "ResetStatsAny": "matchmaking:reset", "RecalculateStats": "matchmaking:recalculate", "UnbanFromQueue": "matchmaking:unban", "AccessGotv": "match:gotv", "CancelMatch": "match:cancel", "DeleteMatch": "match:delete", "ManageProducts": "products:manage", "ManageSubscriptions": "subscriptions:manage", "GiveSubscription": "subscriptions:give", "SubscriptionKeys": "subscriptions:keys", "PremiumGeneral": "premium:general", "EarlyAccess": "premium:early_access", "BypassGameLimit": "premium:game_limit", "BypassGameLimitZero": "premium:game_limit:zero", "EarnRewards": "premium:rewards", "ResetStats": "premium:reset", "ResetStatsFast": "premium:reset:fast", "ResetStatsFastest": "premium:reset:fastest", "MultiQueue": "premium:multi_queue", "CustomizeProfile": "premium:customize", "PromoteLiveStream": "premium:promote", "ChangeUsernameWeekly": "premium:username:weekly", "ChangeUsernameDaily": "premium:username:daily", "ChangeUsernameUnlimited": "premium:username:unlimited", "CustomUsernameColor": "premium:username:color", "DoubleServerVotePower": "premium:server:double", "HideUsernameHistory": "premium:username:hide_history", "ClearUsernameHistory": "premium:username:clear_history", "SeeOverallStats": "premium:stats:overall", "HideOverallStats": "premium:stats:hide_overall", "MonthlyGift": "premium:gift:monthly", "Gameserver": "gameserver", "isHovering": false }; const bm = Object.freeze(bl); const bn = Object.freeze(Object.values(bl).filter(cC => typeof cC === "string" && cC.startsWith("premium:"))); const bo = cC => {
        const cD = new Set(); if (Array.isArray(cC)) {
          cC.forEach(cE => {
            if (typeof cE === "string" && cE !== "isHovering")
              cD.add(cE);
          });
        } bn.forEach(cE => cD.add(cE)); return Array.from(cD);
      }; const bp = cC => {
        if (!cC) {
          return undefined;
        } try {
          const cD = cC.split(".");
          if (cD.length !== 3) {
            return undefined;
          }
          const cE = JSON.parse(atob(cD[1]));
          return { "exp": cE.exp, "iat": cE.iat, "uid": cE["unmatched.UserId"], "roles": Array.isArray(cE["unmatched.Roles"]) ? cE["unmatched.Roles"].map(Number) : [Number(cE["unmatched.Roles"])] };
        }
        catch (cF) {
          return undefined;
        }
      }; const bq = () => bp(localStorage.getItem("um_token"))?.uid; const br = Object.freeze({ "getUserById": function(cC) { return b6.get("/user/" + cC, { "Authorization": "" }).then(cD => cD.json()); }, "getPreMatchById": function(cC) { return b6.get("/pre-match/" + cC).then(cD => cD.json()); }, "getMatchById": function(cC) { return b6.get("/match/" + cC).then(cD => cD.json()); }, "getGamemodeByPlayers": function(cC, cD) { return bd.find(cE => cE.game === cC && cE.maxPlayers === cD / 2); }, "getGamemodeById": function(cC) { return bd.find(cD => cD.id === cC); }, "getUserStatsByGamemode": function(cC, cD) { return b6.get("/stats/gamemode/" + cC + "/user/" + cD).then(cE => cE.json()); }, "getUserEloByGamemode": function(cC, cD) { return b6.get("/stats/user/elo/" + cD + "/" + cC).then(cE => cE.json()); }, "getUserStatsById": function(cC) { return b4("/stats/user/" + cC).then(cD => cD.json()); } }); const bs = cC => cC.replace(/([A-Z])/g, " $1").replace(/^./, cD => cD.toUpperCase()); const bt = cC => cC.replace(/(?:^\w|[A-Z]|\s+)/g, (cD, cE) => cE ? cD.toUpperCase() : cD.toLowerCase()).replace(/\s+/g, ""); const bu = (cC, cD = false) => {
        try {
          var cE = /^#?([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i.exec(cC);
          if (!cE)
            return cD ? "0 0% 0%" : "hsl(0 0% 0%)";
          var cF = parseInt(cE[1], 16), cG = parseInt(cE[2], 16), cH = parseInt(cE[3], 16), cI = "";
          cF /= 255;
          var cJ, cK, cL = Math.max(cF, cG /= 255, cH /= 255), cM = Math.min(cF, cG, cH), cN = (cL + cM) / 2;
          if (cL == cM) {
            cJ = cK = 0;
          }
          else {
            var cO = cL - cM;
            switch ((cK = cN > 0.5 ? cO / (2 - cL - cM) : cO / (cL + cM), cL)) {
              case cF:
                cJ = (cG - cH) / cO + (cG < cH ? 6 : 0);
                break;
              case cG:
                cJ = (cH - cF) / cO + 2;
                break;
              case cH: cJ = (cF - cG) / cO + 4;
            }
            cJ /= 6;
          }
          return cJ = Math.round(360 * cJ), cI = cJ + " " + (cK = Math.round(100 * cK)) + "% " + (cN = Math.round(100 * cN)) + "%", cI = cD ? cI : "hsl(" + cI + ")";
        }
        catch (cP) {
          return cD ? "0 0% 0%" : "hsl(0 0% 0%)";
        }
      }; const bv = (cC, cD) => {
        const cE = {}; for (const [cF, cG] of Object.entries(cC)) {
          cE[cF] = { ...cG, "value": cD[cF]?.value ?? cG.value };
        } return cE;
      }; const bw = (cC, cD) => {
        const cE = {}; for (const [cF, cG] of Object.entries(cC)) {
          const cH = cD[cF];
          if (!cH) {
            cE[cF] = JSON.parse(JSON.stringify(cG));
            continue;
          }
          if (!cH.subsettings) {
            cE[cF] = { "enabled": cH.enabled, "subsettings": {} };
            continue;
          }
          const cI = bv(cG.subsettings, cH.subsettings);
          const cJ = { "enabled": cH.enabled, "subsettings": cI };
          cE[cF] = cJ;
        } return JSON.parse(JSON.stringify(cE));
      }; const bx = { ...f }; let by = bx; let bz = by[0]; let bA = by[1]; const bB = bz.get; const bC = bz.set; bz.get = function(cC, cD) {
        if (document.location.host.endsWith("cn")) {
          if (cC === "settings" || cC === "accounts") {
            cC += "cn";
          }
        } return bB.apply(this, arguments);
      }; bz.set = function(cC, cD) {
        if (document.location.host.endsWith("cn")) {
          if (cC === "settings" || cC === "accounts") {
            cC += "cn";
          }
        } return bC.apply(this, arguments);
      }; let bD = {}; class bE {
        constructor() { this.subsettings = {}; }
        ["addBool"](cC, cD = false) { const cE = { "type": "bool", "value": cD }; this.subsettings[cC] = cE; return this; }
        ["addString"](cC, cD = "") { const cE = { "type": "string", "value": cD }; this.subsettings[cC] = cE; return this; }
        ["addNumber"](cC, cD = 0, cE = -Infinity, cF = Infinity, cG = 1) { const cH = { "type": "number", "value": cD, "min": cE, "max": cF, "step": cG }; this.subsettings[cC] = cH; return this; }
        ["addDropdown"](cC, cD = [], cE = cD[0]) { const cF = { "type": "array", "options": cD, "value": cE }; this.subsettings[cC] = cF; return this; }
        ["build"]() { return this.subsettings; }
      } class bF {
        constructor() { this.settings = {}; }
        ["addSetting"](cC, cD, cE = null) { this.settings[cC] = { "enabled": cD, "subsettings": cE ? cE.build() : {} }; return this; }
        ["build"]() { return this.settings; }
      } const bG = new bE(); for (const [cC, cD] of Object.entries(be)) {
        const cE = bt(cD.name);
        bG.addString(cE, "");
      } let bH = new bF().addSetting("autoAccept", false).addSetting("autoServerVote", false, new bE().addDropdown("preferredServer", ["AUTO", "Germany", "Poland", "Russia"])).addSetting("profileModifiers", true, new bE().addString("verifiedName", "").addDropdown("role", ["NONE", ...Object.keys(bj)]).addDropdown("border", ["NONE", ...Object.keys(bk)])).addSetting("websiteModifiers", false, new bE().addString("accentHexColorCode", "c3b1e1").addString("borderHexColorCode", "515156").addString("customBackgroundUrl", "https://files.catbox.moe/32mu7m.jpeg").addNumber("customBackgroundTint", 100, 0, 100, 1).addDropdown("cursorEffect", ["NONE", "ONEKO", "SPARKS", "AQUA", "STARDUST", "BOKEH"]).addDropdown("backgroundEffect", ["NONE", "SNOWFLAKES", "RAIN"])); if (a) {
        bH = bH.addSetting("betaVisuals", false, new bE().addDropdown("livingTheme", ["NONE", "AURORA_DRIFT", "VELVET_FLUX", "EMBER_MIST"]).addNumber("livingThemeSpeed", 36, 0, 100, 1).addNumber("livingThemeStrength", 62, 0, 100, 1).addDropdown("shaderBackground", ["NONE", "LIQUID_PLASMA", "VELVET_FOG", "GLASS_SMOKE", "NEON_GRID", "COSMIC_DUST"]).addNumber("shaderBackgroundIntensity", 58, 0, 100, 1).addDropdown("depthLayers", ["NONE", "GLASS", "FLOATING", "HOLOGRAM", "ABYSS", "PARALLAX"], "GLASS").addNumber("depthLayerStrength", 64, 0, 100, 1).addBool("energyPulseSave", true).addNumber("energyPulseStrength", 72, 0, 100, 1).addDropdown("cursorPhysics", ["NONE", "GRAVITY", "REPEL", "ORBIT", "GHOST", "RIPPLE", "SOFT_PUSH"]).addNumber("cursorPhysicsForce", 54, 0, 100, 1).addBool("cursorOrb", false)).addSetting("aiFarmAssistant", false, new bE().addDropdown("mode", ["PASSIVE", "SMART", "AGGRESSIVE"], "SMART").addBool("autoEnableServerVote", true).addBool("autoEnableAccept", false).addBool("showStatusPanel", true).addDropdown("commandPreset", ["SAFE", "BALANCED", "FAST"], "BALANCED").addNumber("cooldownSeconds", 8, 2, 60, 1).addNumber("logLimit", 6, 3, 12, 1));
      } bH = bH.addSetting("customRoleColors", false, bG).addSetting("stealthStalking", true).addSetting("trueStatus", true).addSetting("streamerMode", false).addSetting("acceptRevealer", true).addSetting("teamChatRevealer", false).addSetting("simpleDiscord", false).addSetting("userCards", true, new bE().addBool("inMainMenu", true).addBool("inMatchMenu", true).addBool("interactable", true).addBool("showStats", true)).addSetting("adBlocker", true).addSetting("compactNavbar", true).build(); const bI = JSON.parse(JSON.stringify(bH)); let bJ = bz.get("settings", {}); try {
        if (bJ && bJ.autoAccept !== undefined) {
          bH = bw(bI, bJ);
        }
      }
      catch (cF) {
        bH = bI;
      } try {
        const cG = 3;
        if ((bz.get("migrationApplied", 0) | 0) < cG) {
          if (bH.websiteModifiers && bH.websiteModifiers.subsettings) {
            let cH = false;
            if (bH.websiteModifiers.subsettings.customBackgroundUrl) {
              const cI = String(bH.websiteModifiers.subsettings.customBackgroundUrl.value || "");
              if (!cI || /138-124-35-12\.sslip\.io\/static\/bg\.jpg/.test(cI)) {
                bH.websiteModifiers.subsettings.customBackgroundUrl.value = "https://api.uwulose.tech/static/bg.jpg";
                cH = true;
              }
            }
            if (cH && bH.websiteModifiers.subsettings.customBackgroundTint) {
              bH.websiteModifiers.subsettings.customBackgroundTint.value = 100;
            }
          }
          bz.set("migrationApplied", cG);
        }
      }
      catch (cJ) { } bz.set("settings", bH); if (true) {
        const cK = document.createElement("style");
        cK.id = "power-nav-compact";
        cK.textContent = "\n                /* Tighten only the inner nav (#nav-section) \u2014 leave user-section\n                   (search/bell/avatar) and other header flex containers alone. */\n                header #nav-section nav { gap: 0.6rem !important; }\n                header #nav-section nav > a,\n                header #nav-section nav > div {\n                    margin: 0 !important;\n                }\n\n                /* Hide text spans in secondary nav links (keep only Play full) */\n                header a[href=\"/home\"] > span,\n                header a[href*=\"/news\"] > span,\n                header a[href*=\"/ranking\"] > span,\n                header a[href*=\"/tournament\"] > span,\n                header a[href*=\"/wager\"] > span {\n                    display: none !important;\n                }\n\n                /* Premium button compact (logged-in). New site uses\n                   from-accent / to-[hsl(var(--accent-dark))] classes; old\n                   \"bg-accent\" no longer matches. Target the wrapping <a>. */\n                body.pow-loggedin header a[href*=\"/premium\"] > button > span {\n                    display: none !important;\n                }\n                body.pow-loggedin header a[href*=\"/premium\"] > button {\n                    padding: 0 !important;\n                    height: 1.6rem !important;\n                    width: 1.6rem !important;\n                    min-width: 1.6rem !important;\n                    border-radius: 6px !important;\n                    display: inline-flex !important;\n                    align-items: center !important;\n                    justify-content: center !important;\n                }\n                body.pow-loggedin header a[href*=\"/premium\"] > button i {\n                    margin: 0 !important;\n                    font-size: 0.9rem !important;\n                }\n\n                /* Ad Blocker */\n                a[href*=\"/api/campaign/\"],\n                img[src*=\"/assets/campaign/\"] {\n                    display: none !important;\n                }\n                a[href*=\"/api/campaign/\"] ~ span,\n                a[href*=\"/api/campaign/\"]:has(img) {\n                    display: none !important;\n                }\n\n                /* Hide login/register on logged-in pages (legacy; new site\n                   already does this server-side, harmless if absent) */\n                body.pow-loggedin header a[href=\"/login\"],\n                body.pow-loggedin header a[href=\"/register\"] {\n                    display: none !important;\n                }\n\n                /* Play link styling \u2014 keep emphasis */\n                header #nav-section a[href=\"/play\"],\n                header #nav-section a[href*=\"/play\"] {\n                    font-weight: 800 !important;\n                }\n                header #nav-section a[href=\"/play\"] > span,\n                header #nav-section a[href*=\"/play\"] > span {\n                    display: inline !important;\n                    font-weight: 800 !important;\n                }\n";
        const cL = () => {
          if (!document.head) {
            requestAnimationFrame(cL);
            return;
          } if (!document.getElementById("power-nav-compact")) {
            document.head.appendChild(cK);
          } if (!document.getElementById("pow-spin")) {
            const cZ = document.createElement("style");
            cZ.id = "pow-spin";
            cZ.textContent = "@keyframes power-spin{to{transform:rotate(360deg)}}#power-popup{scrollbar-width:thin;}#power-popup::-webkit-scrollbar{width:4px;}#power-popup::-webkit-scrollbar-thumb{background:rgba(100,80,160,0.3);border-radius:4px;}";
            document.head.appendChild(cZ);
          }
        };
        cL();
        const cM = () => {
          if (!document.head) {
            requestAnimationFrame(cM);
            return;
          } if (document.getElementById("pow-hover-glow"))
            return; const cZ = document.createElement("style"); cZ.id = "pow-hover-glow"; cZ.textContent = "\n                    /* native um buttons + links-styled-as-buttons; exclude our own UI.\n                       isolation: isolate creates a stacking context so our z-index:-1\n                       ::before stays inside the button (doesn't fall behind body) and\n                       we don't have to touch button children \u2014 bell badge etc. keep\n                       their original positioning. */\n                    button:not([id^=\"power-\"]):not([class*=\"pow-\"]),\n                    a[class*=\"rounded\"]:not([class*=\"pow-\"]) {\n                        position: relative;\n                        isolation: isolate;\n                    }\n                    button:not([id^=\"power-\"]):not([class*=\"pow-\"])::before,\n                    a[class*=\"rounded\"]:not([class*=\"pow-\"])::before {\n                        content: '';\n                        position: absolute;\n                        inset: 0;\n                        border-radius: inherit;\n                        background: radial-gradient(\n                            160px circle at var(--pow-mx, 50%) var(--pow-my, 50%),\n                            color-mix(in srgb, var(--pow-accent, #e1b2d8) 55%, transparent),\n                            color-mix(in srgb, var(--pow-accent, #e1b2d8) 22%, transparent) 35%,\n                            transparent 70%\n                        );\n                        opacity: 0;\n                        transition: opacity .22s ease;\n                        pointer-events: none;\n                        z-index: -1;\n                    }\n                    button:not([id^=\"power-\"]):not([class*=\"pow-\"]):hover::before,\n                    a[class*=\"rounded\"]:not([class*=\"pow-\"]):hover::before {\n                        opacity: 1;\n                    }\n                "; document.head.appendChild(cZ); const d0 = d1 => {
              const d2 = d1.target && d1.target.closest && d1.target.closest("button, a[class*=\"rounded\"]"); if (!d2)
                return; if (d2.id && d2.id.indexOf("power-") === 0)
                return; const d3 = typeof d2.className === "string" ? d2.className : ""; if (d3.indexOf("pow-") !== -1)
                return; const d4 = d2.getBoundingClientRect(); if (d4.width <= 0 || d4.height <= 0)
                return; const d5 = (d1.clientX - d4.left) / d4.width * 100; const d6 = (d1.clientY - d4.top) / d4.height * 100; d2.style.setProperty("--pow-mx", d5 + "%"); d2.style.setProperty("--pow-my", d6 + "%");
            }; document.addEventListener("mousemove", d0, { "passive": true, "capture": true });
        };
        cM();
        const cN = new MutationObserver(() => {
          if (!document.getElementById("power-nav-compact") && document.head) {
            const cZ = document.createElement("style");
            cZ.id = "power-nav-compact";
            cZ.textContent = cK.textContent;
            document.head.appendChild(cZ);
          }
        });
        if (document.head)
          cN.observe(document.head, { "childList": true });
        else
          document.addEventListener("DOMContentLoaded", () => cN.observe(document.head, { "childList": true }));
        /* Pompieru v1.2: React-safe header customisation.
           DO NOT reorder React-owned header nodes or mutate React-owned text nodes;
           React reconciles against its own virtual tree and raises removeChild NotFoundError.
           Draw our text with CSS and attach our launcher only via a delegated event. */
        const pompieruHeaderStyle = document.createElement("style");
        pompieruHeaderStyle.id = "pompieru-react-safe-header";
        pompieruHeaderStyle.textContent = `
          #logo-section #logo-text { position:relative!important; min-width:172px!important; width:172px!important; max-width:172px!important; flex-shrink:0!important; overflow:visible!important; }
          #logo-section #logo-text > div, #logo-section #logo-text > p { visibility:hidden!important; }
          #logo-section #logo-text::before, #logo-section #logo-text::after { position:absolute!important; left:0!important; overflow:hidden!important; white-space:nowrap!important; text-overflow:ellipsis!important; max-width:172px!important; z-index:2!important; font-family:Inter,system-ui,Segoe UI,sans-serif!important; pointer-events:none!important; }
          #logo-section #logo-text::before { content:"uwulose"; top:0px!important; font-weight:900!important; font-size:18px!important; letter-spacing:-.5px!important; line-height:22px!important; color:#ffbf25!important; }
          #logo-section #logo-text::after { content:"Boofed by Pompieru"; top:24px!important; font-size:10px!important; font-weight:500!important; font-style:italic!important; letter-spacing:0!important; color:#a8a6b7!important; line-height:13px!important; }
          #logo-section { cursor:pointer!important; }
          body.pompieru-header-menu #power-popup { top:104px!important; left:16px!important; right:auto!important; bottom:auto!important; max-height:calc(100dvh - 116px)!important; }
          @media (max-width:680px) { #logo-section #logo-text { width:130px!important; min-width:130px!important; max-width:130px!important; } #logo-section #logo-text::before, #logo-section #logo-text::after {max-width:130px!important;} }
        `;
        const injectPompieruHeader = () => {
          if (!document.head || document.getElementById(pompieruHeaderStyle.id)) return;
          document.head.appendChild(pompieruHeaderStyle);
        };
        injectPompieruHeader();
        if (!document.head) document.addEventListener("DOMContentLoaded", injectPompieruHeader, { once: true });
        // Clicking the site logo previously followed its home link, which looks like a menu reset.
        // Capture it without detaching or moving any React-owned elements.
        if (!document.__pompieruHeaderMenuBound) {
          document.__pompieruHeaderMenuBound = true;
          document.addEventListener("click", function pompieruLogoClick(event) {
            const el = event.target && typeof event.target.closest === "function" ? event.target : event.target?.parentElement;
            const logo = el && el.closest("#logo-section");
            if (!logo || !document.body) return;
            event.preventDefault();
            event.stopImmediatePropagation();
            const showing = !!document.getElementById("power-popup");
            if (showing) {
              document.body.classList.remove("pompieru-header-menu");
              ci.removeMenu();
            } else {
              document.body.classList.add("pompieru-header-menu");
              ci.mainPage();
            }
          }, true);
        }
        // Expose the original (not reconstructed) menu for Tampermonkey commands.
        window.__POMPIERU_OPEN_MENU__ = function () {
          if (!document.body) return;
          if (!document.getElementById("power-popup")) ci.mainPage();
        };
      } const bK = d1 => /^#?([0-9A-F]{6})$/i.test(d1); const bL = d1 => {
        try {
          const d2 = d1.replace("#", "");
          const d3 = Math.max(0, parseInt(d2.slice(0, 2), 16) - 20);
          const d4 = Math.max(0, parseInt(d2.slice(2, 4), 16) - 20);
          const d5 = Math.max(0, parseInt(d2.slice(4, 6), 16) - 20);
          return "#" + [d3, d4, d5].map(d6 => d6.toString(16).padStart(2, "0")).join("");
        }
        catch {
          return d1;
        }
      }; if (bH.customRoleColors.enabled) {
        be.forEach(d1 => {
          const d2 = bH.customRoleColors.subsettings[bt(d1.name)].value; if (bK(d2)) {
            d1.customColor = d2;
          }
        });
      } if (bH.websiteModifiers.enabled) {
        const d1 = bH.websiteModifiers.subsettings.accentHexColorCode.value;
        const d2 = bH.websiteModifiers.subsettings.borderHexColorCode.value;
        if (bK(d1)) {
          const d3 = bu(d1, true);
          const d4 = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(d3);
          let d5 = d3;
          if (d4) {
            d5 = d4[1] + " " + d4[2] + "% " + Math.max(0, parseFloat(d4[3]) - 14) + "%";
          }
          const d6 = d1.replace("#", "");
          const d7 = parseInt(d6.slice(0, 2), 16), d8 = parseInt(d6.slice(2, 4), 16), d9 = parseInt(d6.slice(4, 6), 16);
          const da = 0.2126 * d7 + 0.7152 * d8 + 0.0722 * d9 < 140 ? "0 0% 100%" : "0 0% 8%";
          const db = document.documentElement;
          db.style.setProperty("--accent", d3, "important");
          db.style.setProperty("--accent-dark", d5, "important");
          db.style.setProperty("--accent-foreground", da, "important");
          db.style.setProperty("--pow-accent", "#" + d6, "important");
          let dc = document.getElementById("pow-accent-override");
          if (!dc) {
            dc = document.createElement("style");
            dc.id = "pow-accent-override";
            document.head.appendChild(dc);
          }
          dc.textContent = ":root, html, body, [data-theme] { --accent: " + d3 + " !important; --accent-dark: " + d5 + " !important; --accent-foreground: " + da + " !important; --pow-accent: #" + d6 + " !important; }";
          const dd = document.getElementById("lightning-btn");
          if (dd)
            dd.style.background = "#" + d1;
        }
        if (bK(d2)) {
          document.documentElement.style.setProperty("--border", bu(d2, true), "important");
        }
      } const bM = (de, df, dg = "") => { const dh = s("button", "inline-flex items-center justify-center whitespace-nowrap text-sm ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 bg-accent text-accent-foreground hover:bg-accent/90 h-8 rounded-md px-3 w-full font-semibold", df); dh.id = de; dh.style = dg; return dh; }; const bN = de => { const df = s("button", "inline-flex items-center justify-center whitespace-nowrap text-sm ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 bg-accent text-accent-foreground hover:bg-accent/90 h-8 rounded-md px-3 font-semibold"); const dg = s("i", de); df.appendChild(dg); return df; }; const bO = (de, df) => {
        const dg = s("div", "z-[90] rounded-md border bg-popover px-3 py-1.5 text-sm text-popover-foreground", r(df)); dg.style.position = "absolute"; dg.id = "power-tooltip"; dg.style.pointerEvents = "none"; dg.style.transform = "translateX(-50%)"; de.addEventListener("mouseenter", () => { document.body.appendChild(dg); const dh = de.getBoundingClientRect(); const di = dg.getBoundingClientRect().height; dg.style.top = dh.top + window.scrollY - dh.height / 2 - di + "px"; dg.style.left = dh.left + dh.width / 2 + "px"; }); de.addEventListener("mouseleave", () => {
          if (dg.parentNode) {
            document.body.removeChild(dg);
          }
        });
      }; const bP = () => { const de = s("div", "flex items-center space-x-2 w-full"); return de; }; const bQ = { "textContent": "", "width": 0, "clickable": false, "opensNewTab": false, "uid": false, "maxWidth": "3000em", "verified": false }; const bR = (de, df = bQ) => {
        const dg = df.clickable || false; const dh = df.opensNewTab || false; const di = df.uid || false; const dj = df.maxWidth || "3000em"; const dk = bD[de.userId] || {}; const dl = s("div", "flex flex-row items-center space-x-2"); const dm = s("div", "flex items-center space-x-1"); dl.appendChild(dm); const dn = s("div", "whitespace-nowrap overflow-hidden text-ellipsis"); dn.style.cssText = bW(de); dn.style.maxWidth = dj; const dp = s(dg ? "a" : "span", "", r(de.username)); if (dh) {
          dp.target = "_blank";
        } dp.href = "/user/" + de.userId; dn.appendChild(dp); dm.appendChild(dn); if (di) {
          dm.appendChild(s("span", "text-xs text-slate-300", "#" + de.userId));
        } dn.addEventListener("mouseenter", function dr() {
          setTimeout(() => {
            if (dp.scrollWidth > dn.clientWidth) {
              bO(dn, de.username);
            } dn.removeEventListener("mouseenter", dr);
          }, 0);
        }); if (de.verified) {
          const ds = s("i", "text-[#0f6eef] text-[0.75rem] fas fa-check-circle");
          bO(ds, "Verified: " + de.verified);
          dl.appendChild(ds);
        } const dq = dk.badgeColors; if (dq && bK(dq)) {
          dl.querySelectorAll(".text-\\[\\#0f6eef\\]").forEach(dt => { dt.style.color = dq; });
        } return dl;
      }; const bS = (de, df) => {
        if (!bH.userCards.enabled) {
          return;
        } let dg; let dh = null; const di = () => {
          let dq = dh.stats.filter(dQ => dQ?.matchCount > 0 && dQ.game === bi.CSGO); let dr = dh.stats.filter(dQ => dQ?.matchCount > 0 && dQ.game === bi.CS2); let ds = dq.length > 0 || dr.length > 0; const dt = bf.find(dQ => dQ.avatarBorderId === dh.user.avatarBorderId); dg = s("div", "z-[50] rounded-lg px-6 py-4"); dg.id = "power-stats"; dg.style.cssText = "background:rgba(8,8,14,0.72);border:1px solid rgba(255,255,255,0.08);backdrop-filter:blur(18px);color:inherit;border-radius:12px;overflow:hidden;"; if (!bH.userCards.subsettings.interactable.value) {
            dg.style.pointerEvents = "none";
          } const du = s("div", "flex flex-row space-x-4 items-center"); dg.appendChild(du); const dv = s("div", "relative"); du.appendChild(dv); const dw = s("div", "relative border aspect-square rounded-xs " + (dh.user.isOnline ? "border-user-online" : "border-muted")); dv.appendChild(dw); if (!!dt && !!(dh.user != null && dh.user.avatarBorderId) && (dh.user.ownsAvatarBorder || bV(dh.user, bm.CustomUsernameColor) && dt.canBePurchased)) {
            const dQ = s("div", "absolute top-0 left-0 right-0 bottom-0 z-10");
            dw.appendChild(dQ);
            const dR = s("img", "inline-block scale-[1.135] pointer-events-none select-none");
            dR.setAttribute("draggable", "false");
            dR.setAttribute("src", "/assets/borders/avatar/animated/" + dt.borderImage + ".png");
            dQ.appendChild(dR);
            const dS = s("div", "absolute scale-105 blur-[0.25rem] opacity-50 -z-10 top-0 left-0 right-0 bottom-0");
            dQ.appendChild(dS);
            const dT = s("img", "inline-block scale-110 rounded-sm pointer-events-none select-none");
            dT.setAttribute("draggable", "false");
            dT.setAttribute("src", "/assets/borders/avatar/animated/" + dt.borderImage + ".png");
            dS.appendChild(dT);
          } const dx = s("div", "relative aspect-square rounded-xs scale-1 bg-[#242424]"); dw.appendChild(dx); const dy = s("span", "flex h-10 w-10 shrink-0 overflow-hidden relative rounded-xs"); dx.appendChild(dy); const dz = s("img", "aspect-square h-full w-full"); dz.setAttribute("src", dh.user.avatar ? "https://" + window.location.host + "/api/" + dh.user.avatar : "https://" + window.location.host + "/api/avatars/user/default.png"); dy.appendChild(dz); const dA = s("div", "flex flex-col"); du.appendChild(dA); const dB = bR(dh.user, { "clickable": true, "opensNewTab": true, "uid": true, "maxWidth": "10em" }); dA.appendChild(dB); const dC = s("span", "text-xs", bU(dh.user).name); dC.style.color = "rgba(180,175,220,0.75)"; dA.appendChild(dC); const dD = s("div", "shrink-0 w-[1px] h-12"); dD.style.background = "rgba(255,255,255,0.12)"; du.appendChild(dD); const dE = s("div", "flex flex-col text-sm"); du.appendChild(dE); const dF = s("div", "flex gap-2"); dE.appendChild(dF); const dG = s("span", "font-bold", "K/D:"); dG.style.color = "#ffffff"; dF.appendChild(dG); const dH = s("span", "", "N/A"); dH.style.color = "rgba(200,200,215,0.65)"; dF.appendChild(dH); const dI = s("div", "flex gap-2"); dE.appendChild(dI); const dJ = s("span", "font-bold", "MMR:"); dJ.style.color = "#ffffff"; dI.appendChild(dJ); const dK = s("span", "", "N/A"); dK.style.color = "rgba(200,200,215,0.65)"; dI.appendChild(dK); const dL = s("div", "flex gap-2 items-center"); dL.setAttribute("data-pow-gm-server", "profile"); dE.appendChild(dL); const dM = s("div", "pow-gm-server-pill"); dM.innerHTML = b0("", "'Server: ...'"); dL.appendChild(dM); const dN = dh.stats || dh.data || []; const dO = aV(dh.user.userId, dN); if (dO.length) {
            const dU = { ...dO[0], "count": aZ(dO[0]) };
            dM.innerHTML = b0(dU.name, dU.count);
          }; ((async () => {
            try {
              const dV = { "data": dN };
              const dW = w(dV);
              let dX = y(w(dV));
              if (!dX.length) {
                const dZ = await aY(dW, e0 => b6.get(e0).then(e1 => e1.json()));
                dX = aX({ "topServers": dZ }, 3);
              }
              if (!dX.length)
                dX = await b1(dh.user.userId, dh.stats || dh.data || [], e0 => b6.get(e0).then(e1 => e1.json()));
              aW(dh.user.userId, dN, dX);
              let dY = dX[0] || aX(dV, 1)[0];
              if (!dY) {
                dL.remove();
                return;
              }
              dY = { ...dY, "count": aZ(dY) };
              dM.innerHTML = b0(dY.name, dY.count);
            }
            catch {
              dL.remove();
            }
          })()); if (ds) {
            let dV = 0, dW = 0;
            dh.data.forEach(dX => { dV += dX.elo; dW += dX.enemyKills / (dX.deaths == 0 ? 1 : dX.deaths); });
            dV = dV / dh.data.length;
            dW = dW / dh.data.length;
            dK.textContent = ds ? "~" + Math.round(dV) : "N/A";
            dH.textContent = ds ? "~" + dW.toFixed(2) : "N/A";
          } function dP(dX, dY) {
            if (dX.length > 0) {
              const dZ = s("span", "text-lg font-bold", dY);
              dZ.style.cssText = "color:#e8ecff;letter-spacing:0.3px;";
              dg.appendChild(dZ);
              const e0 = s("div", "mt-2 mb-2 flex flex-col");
              e0.style.cssText = "gap:8px;";
              dg.appendChild(e0);
              dX.forEach(e1 => { const e2 = s("div", "flex flex-row space-x-4 items-center justify-between bg-popover border border-white/30 rounded-lg px-4 py-2"); e0.appendChild(e2); const e3 = s("div", "flex flex-row w-16"); e2.appendChild(e3); const e4 = s("img", "size-8"); e4.setAttribute("src", "https://" + window.location.hostname + "/assets/ranks/" + e1.rank + ".png"); e3.appendChild(e4); const e5 = s("img", "size-8"); e5.setAttribute("src", "https://" + window.location.hostname + "/assets/levels/new/" + e1.level + ".png"); e3.appendChild(e5); const e6 = s("a", "text-xl font-bold transition-all", e1.gamemodeName); e6.style.cssText = "color:#ffffff;"; e6.target = "_blank"; e6.href = "/user/" + dh.user.userId + "/stats/" + e1.game + "/" + e1.gamemodeId + "/0"; e2.appendChild(e6); e2.appendChild(s("div")); const e7 = s("div", "flex flex-col items-start text-sm"); e2.appendChild(e7); const e8 = s("div", "font-bold", "Matches"); e8.style.color = "rgba(220,215,255,0.75)"; e7.appendChild(e8); const e9 = s("div", "", e1.matchCount); e9.style.cssText = "color:#ffffff;font-weight:700;"; e7.appendChild(e9); const ea = s("div", "flex flex-col items-start text-sm"); e2.appendChild(ea); const eb = s("div", "font-bold", "Win %"); eb.style.color = "rgba(220,215,255,0.75)"; ea.appendChild(eb); const ec = s("div", "", e1.winRate + "%"); ec.style.cssText = "color:#ffffff;font-weight:700;"; ea.appendChild(ec); });
            }
          } if (ds && bH.userCards.subsettings.showStats.value) {
            const dX = s("div", "shrink-0 h-[1px] w-full my-4");
            dX.style.background = "rgba(255,255,255,0.1)";
            dg.appendChild(dX);
            dP(dq, "CS:GO");
            dP(dr, "CS2");
          } dg.style.visibility = "hidden"; ((async () => {
            try {
              const dY = [...dh.stats || []];
              const dZ = [...new Set(dY.filter(e6 => e6?.matchCount > 0).map(e6 => e6.gamemodeId))];
              if (dZ.length === 0) {
                dg.style.visibility = "visible";
                return;
              }
              const e0 = await Promise.all(dZ.map(e6 => b6.get("/stats/gamemode/" + e6 + "/user/" + dh.user.userId + "/0").then(e7 => e7.json()).catch(() => null)));
              const e1 = {};
              e0.forEach(e6 => {
                if (!e6 || !e6.topMaps)
                  return; e6.topMaps.forEach(e7 => {
                    const e8 = e7.mapName || e7.map || e7.name; if (!e8)
                      return; if (!e1[e8])
                      e1[e8] = { "mapName": e8, "count": 0, "winRate": 0, "winRateCount": 0 }; e1[e8].count++; if (typeof e7.winRate === "number") {
                        e1[e8].winRate += e7.winRate;
                        e1[e8].winRateCount++;
                      }
                  });
              });
              const e2 = Object.values(e1).sort((e6, e7) => e7.count - e6.count).slice(0, 3);
              if (e2.length === 0)
                return;
              const e3 = s("div", "shrink-0 h-[1px] w-full my-4");
              e3.style.background = "rgba(255,255,255,0.1)";
              dg.appendChild(e3);
              const e4 = s("span", "text-lg font-bold", "Top Maps");
              e4.style.cssText = "color:#e8ecff;letter-spacing:0.3px;";
              dg.appendChild(e4);
              const e5 = document.createElement("div");
              e5.style.display = "flex";
              e5.style.flexDirection = "row";
              e5.style.gap = "8px";
              e5.style.marginTop = "8px";
              e5.style.width = "100%";
              e2.forEach(e6 => {
                const e7 = e6.mapName; const e8 = e7.includes("/") ? e7.split("/").pop() : e7; const e9 = e8.replace(/^(de_|cs_|gd_)/, "").replace(/_unm$/, "").replace(/^\w/, ef => ef.toUpperCase()); const ea = document.createElement("div"); ea.style.flex = "1"; ea.style.display = "flex"; ea.style.flexDirection = "column"; ea.style.alignItems = "center"; ea.style.minWidth = "0"; const eb = document.createElement("div"); eb.style.width = "100%"; eb.style.height = "72px"; eb.style.borderRadius = "8px"; eb.style.overflow = "hidden"; eb.style.position = "relative"; const ec = document.createElement("img"); ec.style.width = "100%"; ec.style.height = "100%"; ec.style.objectFit = "cover"; ec.style.display = "block"; ec.setAttribute("draggable", "false"); const ed = e8; ec.src = "https://" + window.location.hostname + "/assets/maps/" + ed + ".jpg"; ec.onerror = function() {
                  if (!this._tried2) {
                    this._tried2 = true;
                    this.src = "https://" + window.location.hostname + "/assets/maps/" + ed + ".png";
                  }
                  else {
                    this.style.display = "none";
                    eb.style.background = "#1e2030";
                  }
                }; eb.appendChild(ec); const ee = document.createElement("div"); ee.style.position = "absolute"; ee.style.bottom = "0"; ee.style.left = "0"; ee.style.right = "0"; ee.style.background = "rgba(0,0,0,0.7)"; ee.style.color = "#ffffff"; ee.style.fontSize = "11px"; ee.style.fontWeight = "600"; ee.style.fontFamily = "inherit"; ee.style.textAlign = "center"; ee.style.padding = "7px 4px"; ee.style.whiteSpace = "nowrap"; ee.style.overflow = "hidden"; ee.style.textOverflow = "ellipsis"; ee.style.pointerEvents = "none"; ee.textContent = e9; eb.appendChild(ee); ea.appendChild(eb); e5.appendChild(ea);
              });
              dg.appendChild(e5);
              dg.style.visibility = "visible";
            }
            catch (e6) {
              dg.style.visibility = "visible";
            }
          })()); return dg;
        }; const dj = () => {
          if (!dg) {
            dg = di();
            document.body.appendChild(dg);
          } dg.relatedNode = de; dk(); document.body.addEventListener("mousemove", dl);
        }; const dk = () => {
          if (!dg || !de) {
            return;
          } const { bottom: dq, left: dr } = de.getBoundingClientRect(); dg.style.position = "absolute"; dg.style.top = dq + window.scrollY + "px"; dg.style.left = dr + "px";
        }; const dl = dq => {
          const dr = document.elementFromPoint(dq.clientX, dq.clientY); if (dg && (dg.contains(dr) || dg.relatedNode?.contains(dr))) {
            if (!dg.parentElement) {
              document.body.appendChild(dg);
            }
          }
          else {
            dm();
          }
        }; const dm = () => {
          if (dg && dg.parentElement) {
            document.body.removeChild(dg);
            document.body.removeEventListener("mousemove", dl);
            dg.relatedNode = null;
          }
        }; const dn = async () => {
          de.isHovering = true; if (dg?.relatedNode === de) {
            dk();
            return;
          } const dq = () => {
            if (!de.isHovering) {
              return;
            } dj(dh);
          }; if (dh) {
            dq(dh);
          }
          else {
            const dr = await br.getUserById(df);
            dr.data = await br.getUserStatsById(dr.user.userId);
            try {
              const ds = await b6.get("/matchmaking/player-stats/" + dr.user.userId).then(dt => dt.json());
              dr.mapStats = ds;
            }
            catch (dt) {
              dr.mapStats = [];
            }
            dh = dr;
            dq();
          }
        }; const dp = () => { de.isHovering = false; }; de.addEventListener("mouseover", dn); de.addEventListener("mouseout", dp);
      }; try {
        unsafeWindow.__gsAttachUserCard = bS;
      }
      catch { } const bT = de => be.some(df => de?.roles.includes(df.id) && df.isPrivileged); function bU(de) {
        const df = { "id": 0, "name": "Free", "description": "Free", "badge": "Member.png", "renderOrder": 0, "customColor": "#fff", "customCss": "", "isPrivileged": false, "isPaid": false }; let dg = df; if (de && de.roles) {
          de.roles.forEach(dh => {
            const di = be ? be.find(dj => dj.id === dh) : null; if (di && di.renderOrder && di.renderOrder > dg.renderOrder) {
              dg = di;
            }
          });
        } return dg;
      } const bV = (de, df) => {
        if (!de) {
          return false;
        } const dg = be == null ? undefined : be.filter(dh => de.roles.includes(dh.id)).map(dh => dh.permissions).flat() ?? []; dg.push(...de.permissions ?? []); return dg.includes(df) || dg.includes(bm.Superadmin);
      }; function bW(de) {
        const df = bV(de, bm.CustomUsernameColor) && !bT(de) ? de == null ? void 0 : de.customColor ?? bU(de).customColor ?? "#fff" : bU(de).customColor ?? "#fff"; const dg = bU(de).customCss + ("color: " + df + ";"); if (bD[de.userId]) {
          const dh = bD[de.userId];
          if (dh.usernameCss?.length > 0) {
            return dh.usernameCss;
          }
        } return dg;
      } const bX = ["Aardvark", "Albatross", "Alligator", "Alpaca", "Ant", "Anteater", "Antelope", "Ape", "Armadillo", "Donkey", "Baboon", "Badger", "Barracuda", "Bat", "Bear", "Beaver", "Bee", "Bison", "Boar", "Buffalo", "Butterfly", "Camel", "Capybara", "Caribou", "Cassowary", "Cat", "Caterpillar", "Cattle", "Chamois", "Cheetah", "Chicken"]; const bY = ["Different", "Used", "Important", "Every", "Large", "Available", "Popular", "Able", "Basic", "Known", "Various", "Difficult", "Several", "United", "Historical", "Hot", "Useful", "Mental", "Scared", "Additional", "Emotional", "Old", "Political", "Similar", "Healthy", "Financial", "Medical", "Traditional", "Federal"]; const bZ = String.fromCharCode(30); let c0; let c1; const c2 = { "matchId": "00000000-0000-0000-0000-000000000000", "type": 0, "playerCount": 0, "au": null, "textContent": "" }; const c3 = { "height": 0, "announceMatchData": {}, "currentUserData": {}, "lobbyData": {}, "matchData": {}, "preMatchData": {}, "matchmakingData": c2, "aZ": null }; let c4 = c3; const c5 = { "A": "\u0410", "B": "\u0412", "C": "\u0421", "D": "\u0414", "E": "\u0415", "F": "\u0424", "G": "\u0413", "H": "\u041D", "I": "\u0406", "J": "\u0408", "K": "\u041A", "L": "\u041B", "M": "\u041C", "N": "\u041D", "O": "\u041E", "P": "\u0420", "Q": "\u051A", "R": "\u042F", "S": "\u0405", "T": "\u0422", "U": "\u054D", "V": "\u0474", "W": "\u051C", "X": "\u0425", "Y": "\u04AE", "Z": "\u0396", "a": "\u0430", "b": "\u044C", "c": "\u0441", "d": "\u0434", "e": "\u0435", "f": "\u0493", "g": "\u0433", "h": "\u04BB", "i": "\u0456", "j": "\u0458", "k": "\u043A", "l": "\u04CF", "m": "\u043C", "n": "\u043F", "o": "\u043E", "p": "\u0440", "q": "\u051B", "r": "\u0433", "s": "\u0455", "t": "\u0442", "u": "\u03C5", "v": "\u0475", "w": "\u051D", "x": "\u0445", "y": "\u0443", "z": "\u03B6", "\u0410": "A", "\u0412": "B", "\u0421": "C", "\u0414": "D", "\u0415": "E", "\u0424": "F", "\u0413": "G", "\u041D": "H", "\u0406": "I", "\u0408": "J", "\u041A": "K", "\u041B": "L", "\u041C": "M", "\u041D": "H", "\u041E": "O", "\u0420": "P", "\u042F": "R", "\u0405": "S", "\u0422": "T", "\u04AE": "Y", "\u0425": "X", "\u0396": "Z", "\u0430": "a", "\u0432": "b", "\u0441": "c", "\u0434": "d", "\u0435": "e", "\u0444": "f", "\u0433": "g", "\u04BB": "h", "\u0456": "i", "\u0458": "j", "\u043A": "k", "\u04CF": "l", "\u043C": "m", "\u043F": "n", "\u043E": "o", "\u0440": "p", "\u051B": "q", "\u0455": "s", "\u0442": "t", "\u0443": "y", "\u0445": "x", "\u03B6": "z" }; const c6 = de => {
        if (!de || /^Deleted User/i.test(de))
          return null; let df = de; const dg = df.split(""); const dh = dg.filter(di => c5[di]); if (dh.length) {
            const di = dh[Math.floor(Math.random() * dh.length)];
            const dj = df.indexOf(di);
            dg[dj] = c5[di];
            df = dg.join("");
          } return df;
      }; async function c7() { const de = 3 + Math.floor(Math.random() * 270000); const df = await br.getUserById(de); const dg = df?.user; return c6(dg?.username); } async function c8() {
        for (let de = 0; de < 20; de++) {
          const df = Math.floor(Math.random() * 270000);
          try {
            const dg = await br.getUserById(df);
            const dh = dg?.user?.avatar;
            if (dh != null)
              return dh;
          }
          catch (di) { }
        } return null;
      } async function c9() {
        const de = await c8(); if (!de)
          return null; const df = "https://unmatched.gg/api/" + de; const dg = await fetch(df, { "mode": "cors" }); if (!dg.ok)
          return null; const dh = await dg.arrayBuffer(); const di = dg.headers.get("content-type") || "image/jpeg"; const dj = new File([dh], "avatar." + di.split("/")[1], { "type": di }); const dk = new FormData(); dk.append("file", dj); const dl = bq(); const dm = localStorage.getItem("um_token"); await fetch("https://unmatched.gg/api/user/" + dl + "/avatar", { "method": "POST", "headers": { "Authorization": "Bearer " + dm }, "body": dk });
      } const ca = { "avatar": "avatars/user/default.png", "badge": "Member.png", "banner": "banner/user/default.png", "customColor": null, "roles": [], "title": "Free", "userId": Math.ceil(Math.random() * 170000), "verified": null, "username": "user" + Math.floor(Math.random() * 9999) }; let cb = false; const cc = (de, df) => { de.setAttribute("style", df); return de; }; const cd = de => {
        const df = document.getElementById("power-blur-overlay"); if (de && !df) {
          const dg = document.createElement("div");
          dg.id = "power-blur-overlay";
          cc(dg, "position:fixed;top:0;left:0;right:0;bottom:0;z-index:9989;backdrop-filter:blur(6px) brightness(0.55);-webkit-backdrop-filter:blur(6px) brightness(0.55);background:rgba(5,4,15,0.45);pointer-events:none;");
          document.body.appendChild(dg);
        }
        else if (!de && df) {
          df.remove();
        }
      }; function ce(de, df) { const dg = document.createElement("div"); cc(dg, "padding:16px 18px 12px;text-align:center;border-bottom:1px solid rgba(200,100,180,0.15);background:rgba(180,80,160,0.06);box-sizing:border-box;"); dg.innerHTML = "<div style=\"font-size:1.05rem;font-weight:700;color:#f0dcf0;letter-spacing:0.2px;font-family:Segoe UI,system-ui,sans-serif;\">" + de + "</div><div style=\"font-size:0.7rem;color:rgba(220,160,210,0.45);margin-top:4px;font-family:Segoe UI,system-ui,sans-serif;\">" + (df || "") + "</div>"; return dg; } function cf(de, df) { const dg = document.createElement("div"); cc(dg, "display:flex;align-items:center;gap:8px;padding:10px 14px;border-bottom:1px solid rgba(200,100,180,0.12);box-sizing:border-box;"); const dh = document.createElement("button"); cc(dh, "width:28px;height:28px;border-radius:7px;border:1px solid rgba(200,120,190,0.25);background:rgba(180,80,160,0.12);color:rgba(220,160,210,0.7);display:flex;align-items:center;justify-content:center;cursor:pointer;font-size:0.68rem;flex-shrink:0;box-sizing:border-box;"); dh.innerHTML = "<i class=\"fas fa-chevron-left\" style=\"pointer-events:none;\"></i>"; dh.onmouseenter = () => { dh.style.background = "rgba(180,80,160,0.28)"; dh.style.color = "#f0c0e8"; }; dh.onmouseleave = () => { dh.style.background = "rgba(180,80,160,0.12)"; dh.style.color = "rgba(220,160,210,0.7)"; }; dh.addEventListener("click", df); const di = document.createElement("span"); cc(di, "font-size:0.9rem;font-weight:700;color:#ecd8f0;font-family:Segoe UI,system-ui,sans-serif;display:flex;align-items:center;gap:7px;"); di.innerHTML = de; dg.appendChild(dh); dg.appendChild(di); return dg; } function cg(de, df = {}) {
        const dg = String(de || "").trim(); if (!dg)
          return false; const dh = dg.includes("=sep="); const di = dh ? dg.indexOf("=sep=") : -1; const dj = di >= 0 ? dg.slice(0, di) : dg; const dk = di >= 0 ? dg.slice(di + 5) : ""; const dl = bp(dj); if (!dl || !dl.uid) {
            j("Invalid token format!");
            return false;
          } const dm = bz.get("accounts", {}); dm[dl.uid] = dk ? dj + "=sep=" + dk : dj; bz.set("accounts", dm); j("Token imported!"); if (df.switchNow) {
            document.cookie = "";
            localStorage.removeItem("um_cache_token");
            localStorage.setItem("um_token", dj);
            localStorage.setItem("um_refresh_token", dk);
            window.location.reload();
          }
        else if (df.refreshList) {
          ci.mainPage();
        } return true;
      } function ch(de = {}) {
        const df = document.getElementById("power-token-modal"); if (df)
          df.remove(); const dg = "cursor:pointer;border-radius:9px;font-size:0.8rem;font-family:Segoe UI,system-ui,sans-serif;display:flex;align-items:center;justify-content:center;gap:7px;box-sizing:border-box;"; const dh = document.createElement("div"); dh.id = "power-token-modal"; cc(dh, "position:fixed;inset:0;z-index:10005;display:flex;align-items:center;justify-content:center;padding:18px;background:rgba(5,3,10,0.48);backdrop-filter:blur(7px);-webkit-backdrop-filter:blur(7px);box-sizing:border-box;"); const di = document.createElement("div"); cc(di, "width:min(430px,100%);border-radius:15px;border:1px solid rgba(220,115,205,0.34);background:linear-gradient(180deg,rgba(38,22,48,0.98),rgba(22,14,31,0.98));box-shadow:0 24px 70px rgba(0,0,0,0.78),0 0 50px rgba(195,70,170,0.12) inset;overflow:hidden;font-family:Segoe UI,system-ui,sans-serif;color:#f4dff3;box-sizing:border-box;"); const dj = document.createElement("div"); cc(dj, "display:flex;align-items:center;gap:11px;padding:15px 16px 12px;border-bottom:1px solid rgba(220,115,205,0.16);background:radial-gradient(circle at 90% 0%,rgba(220,90,200,0.18),transparent 42%);box-sizing:border-box;"); dj.innerHTML = "<div style=\"width:34px;height:34px;border-radius:10px;display:flex;align-items:center;justify-content:center;background:rgba(215,95,195,0.18);border:1px solid rgba(230,140,220,0.28);box-shadow:0 0 18px rgba(215,90,195,0.18);\"><i class=\"fas fa-key\" style=\"font-size:0.9rem;color:#ffd8f6;\"></i></div><div style=\"min-width:0;\"><div style=\"font-size:0.98rem;font-weight:800;color:#ffe5fa;line-height:1.15;\">Import Token</div><div style=\"font-size:0.69rem;color:rgba(235,180,225,0.58);margin-top:3px;\">raw token \u0438\u043B\u0438 token=sep=refresh</div></div>"; const dk = document.createElement("div"); cc(dk, "padding:13px 16px 16px;box-sizing:border-box;"); const dl = document.createElement("div"); cc(dl, "position:relative;border-radius:12px;border:1px solid rgba(220,115,205,0.26);background:rgba(10,6,16,0.48);box-shadow:0 0 0 1px rgba(255,255,255,0.02) inset;box-sizing:border-box;"); const dm = document.createElement("textarea"); dm.className = "pow-token-import-input"; dm.placeholder = "Paste account token here..."; cc(dm, "width:100%;height:112px;resize:none;border:0;outline:0;background:transparent;color:#f7e6f5;padding:13px 13px 36px;font-size:0.78rem;line-height:1.4;font-family:Consolas,Segoe UI Mono,monospace;box-sizing:border-box;"); const dn = document.createElement("div"); cc(dn, "position:absolute;left:12px;right:12px;bottom:9px;display:flex;align-items:center;justify-content:space-between;gap:10px;color:rgba(235,180,225,0.45);font-size:0.66rem;pointer-events:none;"); dn.innerHTML = "<span>Saved Accounts \u043E\u0431\u043D\u043E\u0432\u044F\u0442\u0441\u044F \u043F\u043E\u0441\u043B\u0435 \u0438\u043C\u043F\u043E\u0440\u0442\u0430</span><span>Enter</span>"; dl.appendChild(dm); dl.appendChild(dn); const dp = document.createElement("div"); cc(dp, "display:grid;grid-template-columns:auto 1fr 1fr;gap:8px;margin-top:12px;box-sizing:border-box;"); const dq = document.createElement("button"); cc(dq, dg + "height:36px;padding:0 12px;border:1px solid rgba(200,120,190,0.28);background:rgba(180,80,160,0.12);color:rgba(245,210,240,0.82);"); dq.innerHTML = "<i class=\"fas fa-clipboard\" style=\"pointer-events:none;font-size:0.78rem;\"></i>"; dq.title = "Paste from clipboard"; const dr = document.createElement("button"); cc(dr, dg + "height:36px;padding:0 14px;border:1px solid rgba(200,120,190,0.22);background:rgba(255,255,255,0.06);color:rgba(245,220,242,0.74);font-weight:600;"); dr.textContent = "Cancel"; const ds = document.createElement("button"); cc(ds, dg + "height:36px;padding:0 14px;border:1px solid rgba(235,135,220,0.42);background:linear-gradient(135deg,rgba(210,95,190,0.42),rgba(150,80,215,0.34));color:#fff0fb;font-weight:800;box-shadow:0 0 18px rgba(205,90,190,0.14);"); ds.innerHTML = "<i class=\"fas fa-check\" style=\"pointer-events:none;font-size:0.76rem;\"></i><span style=\"pointer-events:none;\">Import</span>"; const dt = () => dh.remove(); const du = () => {
            if (cg(dm.value, de))
              dt();
          }; dq.onmouseenter = () => dq.style.background = "rgba(180,80,160,0.25)"; dq.onmouseleave = () => dq.style.background = "rgba(180,80,160,0.12)"; dr.onmouseenter = () => dr.style.background = "rgba(255,255,255,0.10)"; dr.onmouseleave = () => dr.style.background = "rgba(255,255,255,0.06)"; ds.onmouseenter = () => ds.style.filter = "brightness(1.08)"; ds.onmouseleave = () => ds.style.filter = ""; dq.addEventListener("click", async () => {
            try {
              dm.value = await navigator.clipboard.readText();
              dm.focus();
            }
            catch {
              j("Clipboard blocked");
            }
          }); dr.addEventListener("click", dt); ds.addEventListener("click", du); dh.addEventListener("mousedown", dv => {
            if (dv.target === dh)
              dt();
          }); dm.addEventListener("keydown", dv => {
            if (dv.key === "Enter" && !dv.shiftKey) {
              dv.preventDefault();
              du();
            } if (dv.key === "Escape")
              dt();
          }); dp.appendChild(dq); dp.appendChild(dr); dp.appendChild(ds); dk.appendChild(dl); dk.appendChild(dp); di.appendChild(dj); di.appendChild(dk); dh.appendChild(di); document.body.appendChild(dh); setTimeout(() => dm.focus(), 30);
      } const ci = Object.freeze({
        "removeMenu": () => {
          document.body?.classList.remove("pompieru-header-menu");
          // Immediate, local cleanup prevents stale timers from removing a newly opened menu.
          document.querySelectorAll("#power-popup, #power-shadow, #power-tooltip").forEach(dg => dg.remove());
          cd(false);
        }, "mainPage": () => {
          document.querySelectorAll("#power-popup, #power-shadow, #power-tooltip").forEach(dy => dy.remove()); cd(true); const de = document.createElement("div"); de.id = "power-shadow"; cc(de, "position:fixed;top:0;left:0;right:0;bottom:0;z-index:9990;background:transparent;"); de.addEventListener("mouseup", dy => {
            if (dy.target === de)
              ci.removeMenu();
          }); document.body.appendChild(de); const df = document.createElement("div"); df.id = "power-popup"; cc(df, "position:fixed;right:1.25rem;bottom:5.5rem;z-index:9991;width:265px;max-height:82vh;overflow-y:auto;overflow-x:hidden;background:#16101f;border:1px solid rgba(200,100,180,0.25);border-radius:16px;box-shadow:0 20px 60px rgba(0,0,0,0.9),0 0 40px rgba(160,60,140,0.12) inset;font-family:Segoe UI,system-ui,sans-serif;box-sizing:border-box;scrollbar-width:thin;transition:width 0.25s cubic-bezier(0.4,0,0.2,1),opacity 0.18s ease,transform 0.18s ease;opacity:0;transform:scale(0.95) translateY(6px);"); document.body.appendChild(df); c0 = df; requestAnimationFrame(() => { df.style.opacity = "1"; df.style.transform = "scale(1) translateY(0)"; }); const pompieruPopupHeader = document.createElement("div");
          pompieruPopupHeader.className = "pompieru-supremacy-popup-header";
          pompieruPopupHeader.style.cssText = "padding:14px 14px 11px;border-bottom:1px solid rgba(200,100,180,.25);font-family:Segoe UI,system-ui,sans-serif;";
          const pompieruPopupName = document.createElement("div");
          pompieruPopupName.style.cssText = "font-size:13px;letter-spacing:.2px;font-weight:700;color:#f3c6e7;overflow-wrap:anywhere;";
          pompieruPopupName.textContent = "uwulose_pompieruSUPREMACY";
          const pompieruPopupCredit = document.createElement("div");
          pompieruPopupCredit.style.cssText = "margin-top:4px;font-size:11px;color:#bf92bc;";
          pompieruPopupCredit.textContent = "Boofed by Pompieru";
          pompieruPopupHeader.append(pompieruPopupName, pompieruPopupCredit);
          df.appendChild(pompieruPopupHeader);
          // Boofed by Pompieru: original popup controls follow unchanged.
          df.appendChild(ce("catbox.me", "Enhancement Suite")); const dg = document.createElement("div"); cc(dg, "font-size:0.7rem;font-weight:600;color:rgba(220,150,205,0.5);letter-spacing:0.5px;padding:11px 16px 5px;display:flex;align-items:center;gap:6px;box-sizing:border-box;"); dg.innerHTML = "<span style=\"font-size:0.85rem;\">\uD83D\uDC3E</span><span style=\"font-family:Segoe UI,system-ui,sans-serif;\">Saved Accounts</span>"; df.appendChild(dg); const dh = document.createElement("div"); cc(dh, "box-sizing:border-box;padding:0 10px;"); const di = bz.get("accounts", {}); const dj = "cursor:pointer;border-radius:9px;font-size:0.8rem;font-family:Segoe UI,system-ui,sans-serif;display:flex;align-items:center;justify-content:center;gap:7px;box-sizing:border-box;"; const dk = "cursor:pointer;border-radius:7px;font-size:0.65rem;width:28px;height:28px;display:flex;align-items:center;justify-content:center;box-sizing:border-box;border:1px solid rgba(200,120,190,0.2);background:rgba(180,80,160,0.1);color:rgba(220,160,210,0.6);flex-shrink:0;"; if (Object.keys(di).length === 0) {
            dh.innerHTML = "<div style=\"padding:14px 6px;font-size:0.8rem;color:rgba(255,255,255,0.3);font-family:Segoe UI,system-ui,sans-serif;\">No saved accounts</div>";
          }
          else {
            const dy = document.createElement("div");
            cc(dy, "padding:14px 6px;display:flex;align-items:center;gap:9px;color:rgba(255,255,255,0.38);font-size:0.8rem;");
            dy.innerHTML = "<div style=\"width:14px;height:14px;border:2px solid rgba(255,255,255,0.08);border-top-color:#8b7fff;border-radius:50%;animation:power-spin 0.65s linear infinite;flex-shrink:0;box-sizing:border-box;\"></div><span>Loading accounts...</span>";
            dh.appendChild(dy);
            cn(di).then(dz => {
              dh.innerHTML = ""; dz.forEach((dA, dB) => {
                const dC = document.createElement("div"); cc(dC, "display:flex;align-items:center;gap:9px;padding:7px 10px;cursor:pointer;box-sizing:border-box;border-radius:10px;margin-bottom:2px;"); dC.onmouseenter = () => dC.style.background = "rgba(180,80,160,0.07)"; dC.onmouseleave = () => dC.style.background = ""; const dD = document.createElement("div"); cc(dD, "width:36px;height:36px;border-radius:9px;background:#201830;flex-shrink:0;overflow:hidden;border:1px solid rgba(200,120,190,0.2);"); const dE = document.createElement("img"); cc(dE, "width:100%;height:100%;object-fit:cover;display:block;"); dE.src = "https://" + document.location.host + "/api/" + (dA.res.user.avatar ?? "avatars/user/default.png"); dD.appendChild(dE); const dF = document.createElement("div"); cc(dF, "flex:1;min-width:0;"); const dG = document.createElement("div"); cc(dG, "display:flex;align-items:center;gap:6px;min-width:0;"); const dH = document.createElement("div"); cc(dH, "font-size:0.84rem;font-weight:600;color:#f0d8ee;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;font-family:Segoe UI,system-ui,sans-serif;min-width:0;"); dH.textContent = dA.res.user?.username || "Unknown"; dG.appendChild(dH); if (dA.level > 0) {
                  const dN = document.createElement("div");
                  cc(dN, "display:inline-flex;align-items:center;gap:3px;flex-shrink:0;padding:1px 5px 1px 2px;border-radius:5px;background:rgba(200,100,180,0.18);border:1px solid rgba(200,120,190,0.3);");
                  const dO = document.createElement("img");
                  cc(dO, "width:14px;height:14px;object-fit:contain;flex-shrink:0;filter:drop-shadow(0 0 2px rgba(0,0,0,0.5));");
                  dO.src = "https://" + document.location.host + "/assets/levels/new/" + dA.level + ".png";
                  dO.onerror = function() { this.style.display = "none"; };
                  const dP = document.createElement("span");
                  cc(dP, "font-size:0.62rem;font-weight:700;color:#f0c8ea;line-height:1;font-family:Segoe UI,system-ui,sans-serif;");
                  dP.textContent = dA.level;
                  dN.appendChild(dO);
                  dN.appendChild(dP);
                  dG.appendChild(dN);
                } if (dA.winStreak >= 2) {
                  const dQ = document.createElement("div");
                  cc(dQ, "display:inline-flex;align-items:center;flex-shrink:0;padding:1px 6px;border-radius:5px;background:linear-gradient(135deg,rgba(255,120,60,0.25),rgba(255,80,40,0.2));border:1px solid rgba(255,130,70,0.4);");
                  dQ.innerHTML = "<span style=\"font-size:0.62rem;font-weight:700;color:#ffb080;line-height:1;font-family:Segoe UI,system-ui,sans-serif;\">WS " + dA.winStreak + "</span>";
                  dG.appendChild(dQ);
                } const dI = document.createElement("div"); cc(dI, "font-size:0.69rem;margin-top:2px;font-family:Segoe UI,system-ui,sans-serif;"); if (dA.note) {
                  dI.textContent = dA.note;
                  dI.style.color = "#ff7878";
                }
                else {
                  dI.textContent = "\u25CF Active Session";
                  dI.style.color = "#d070c0";
                } dF.appendChild(dG); dF.appendChild(dI); const dJ = document.createElement("div"); cc(dJ, "display:flex;gap:4px;flex-shrink:0;"); const dK = document.createElement("button"); cc(dK, dk); dK.innerHTML = "<i class=\"fas fa-copy\" style=\"pointer-events:none;\"></i>"; dK.onmouseenter = () => { dK.style.background = "rgba(180,80,160,0.25)"; dK.style.color = "#f0c0e8"; dK.style.borderColor = "rgba(200,120,190,0.4)"; }; dK.onmouseleave = () => { dK.style.background = "rgba(180,80,160,0.1)"; dK.style.color = "rgba(220,160,210,0.6)"; dK.style.borderColor = "rgba(200,120,190,0.2)"; }; dK.addEventListener("click", dR => { dR.stopPropagation(); const dS = Object.keys(di)[dB]; const dT = bz.get("insert", {})[dS]; const dU = dT ? "Username: " + (dA?.res?.user?.username || dS) + "\nPassword: " + dT.password + "\nEmail: " + dT.identifier + "\nInbox: https://mail.uwulose.tech/#" + String(dT.identifier).split("@")[0] : Object.values(di)[dB]; const dV = dT ? "Copied!" : "Copied token!"; navigator.clipboard.writeText(dU).then(() => j(dV)).catch(() => j("Failed to copy")); }); const dL = document.createElement("button"); cc(dL, dk); dL.innerHTML = "<i class=\"fas fa-trash\" style=\"pointer-events:none;\"></i>"; dL.onmouseenter = () => { dL.style.background = "rgba(200,50,50,0.25)"; dL.style.color = "#ff8080"; dL.style.borderColor = "rgba(200,50,50,0.35)"; }; dL.onmouseleave = () => { dL.style.background = "rgba(180,80,160,0.1)"; dL.style.color = "rgba(220,160,210,0.6)"; dL.style.borderColor = "rgba(200,120,190,0.2)"; }; let dM = 0; dL.addEventListener("click", dR => {
                  dR.stopPropagation(); dM++; if (dM === 1) {
                    dL.style.background = "rgba(60,180,60,0.2)";
                    dL.querySelector("i").className = "fas fa-check";
                    setTimeout(() => { dM = 0; dL.style.background = "rgba(180,80,160,0.1)"; dL.querySelector("i").className = "fas fa-trash"; }, 3000);
                  }
                  else {
                    const dS = Object.keys(di)[dB];
                    delete di[dS];
                    bz.set("accounts", di);
                    ci.mainPage();
                  }
                }); dJ.appendChild(dK); dJ.appendChild(dL); dC.appendChild(dD); dC.appendChild(dF); dC.appendChild(dJ); dC.addEventListener("click", dR => {
                  if (dR.target.closest("button"))
                    return; ci.removeMenu(); const dS = bp(localStorage.getItem("um_token")); if (dS) {
                      di[dS.uid] = localStorage.getItem("um_token") + "=sep=" + localStorage.getItem("um_refresh_token");
                      bz.set("accounts", di);
                    } const dT = Object.values(di)[dB] || ""; const dU = dT.indexOf("=sep="); const dV = dU >= 0 ? dT.slice(0, dU) : dT; const dW = dU >= 0 ? dT.slice(dU + 5) : ""; if (!dV)
                    return; document.cookie = ""; localStorage.removeItem("um_cache_token"); localStorage.setItem("um_token", dV); localStorage.setItem("um_refresh_token", dW); window.location.reload();
                }); dC._nameEl = dH; dC._subEl = dI; dC._img = dE; if (cb) {
                  dH.style.filter = "blur(6px)";
                  dI.style.filter = "blur(6px)";
                  dE.style.filter = "blur(8px)";
                } dh.appendChild(dC);
              });
            }).catch(() => { dh.innerHTML = "<div style=\"padding:10px 6px;font-size:0.8rem;color:rgba(255,80,80,0.7);\">Failed to load accounts</div>"; });
          } df.appendChild(dh); const dl = document.createElement("div"); cc(dl, "height:1px;background:rgba(200,100,180,0.12);margin:6px 0 2px;"); df.appendChild(dl); const dm = document.createElement("div"); cc(dm, "padding:8px 12px 12px;display:flex;flex-direction:column;gap:6px;box-sizing:border-box;"); const dn = document.createElement("button"); const dp = () => cb ? "rgba(180,60,160,0.35)" : "rgba(160,60,140,0.15)"; cc(dn, dj + ("width:100%;padding:9px 14px;border:1px solid rgba(190,100,175,0.3);background:" + dp() + ";color:#f0c0e8;font-weight:500;")); const dq = () => { dn.style.background = dp(); dn.innerHTML = "<i class=\"fas fa-" + (cb ? "eye-slash" : "eye") + "\" style=\"pointer-events:none;font-size:0.8rem;\"></i><span style=\"pointer-events:none;font-family:Segoe UI,system-ui,sans-serif;\">Privacy Mode</span>"; }; dq(); dn.onmouseenter = () => dn.style.background = "rgba(200,70,180,0.35)"; dn.onmouseleave = () => dn.style.background = dp(); dn.addEventListener("click", () => {
            cb = !cb; dq(); dh.querySelectorAll("div").forEach(dz => {
              const dA = dz._nameEl, dB = dz._subEl, dC = dz._img; if (dA)
                dA.style.filter = cb ? "blur(6px)" : ""; if (dB)
                dB.style.filter = cb ? "blur(6px)" : ""; if (dC)
                dC.style.filter = cb ? "blur(8px)" : "";
            });
          }); const dr = document.createElement("button"); dr.className = "pow-import-token-btn"; cc(dr, dj + "width:100%;height:36px;padding:0 14px;border:1px solid rgba(200,100,180,0.35);background:rgba(180,80,160,0.18);color:rgba(240,190,230,0.9);font-weight:500;"); dr.innerHTML = "<i class=\"fas fa-paste\" style=\"pointer-events:none;font-size:0.78rem;\"></i><span style=\"pointer-events:none;font-family:Segoe UI,system-ui,sans-serif;\">Import Token</span>"; dr.onmouseenter = () => { dr.style.background = "rgba(180,80,160,0.32)"; dr.style.color = "#fcd8f5"; }; dr.onmouseleave = () => { dr.style.background = "rgba(180,80,160,0.18)"; dr.style.color = "rgba(240,190,230,0.9)"; }; dr.addEventListener("click", () => { ch({ "refreshList": true }); }); let ds = null; if (a && bH.betaVisuals) {
            ds = document.createElement("button");
            ds.className = "pow-beta-main-btn";
            const dz = () => bH.betaVisuals.enabled ? "rgba(205,80,190,0.30)" : "rgba(160,60,140,0.15)";
            const dA = () => bH.betaVisuals.enabled ? "#ffd8f8" : "rgba(240,190,230,0.86)";
            cc(ds, dj + ("width:100%;height:36px;padding:0 14px;border:1px solid rgba(215,110,200,0.38);background:" + dz() + ";color:" + dA() + ";font-weight:500;"));
            ds.innerHTML = "<i class=\"fas fa-flask\" style=\"pointer-events:none;font-size:0.78rem;\"></i><span style=\"pointer-events:none;font-family:Segoe UI,system-ui,sans-serif;\">Beta Visuals</span>";
            ds.onmouseenter = () => { ds.style.background = "rgba(205,80,190,0.36)"; ds.style.color = "#ffe4fb"; };
            ds.onmouseleave = () => { ds.style.background = dz(); ds.style.color = dA(); };
            ds.addEventListener("click", () => {
              c0.style.width = "265px"; const dB = JSON.parse(JSON.stringify(bH.betaVisuals.subsettings)); setTimeout(() => {
                ci.subSettingEditorPage("Beta Visuals", bH.betaVisuals.subsettings, dC => {
                  bH.betaVisuals.subsettings = dC; bz.set("settings", bH); c0.style.width = "265px"; if (JSON.stringify(dC) !== JSON.stringify(dB)) {
                    ci.removeMenu();
                    window.location.reload();
                  }
                  else {
                    setTimeout(() => ci.mainPage(), 20);
                  }
                }, "betaVisuals");
              }, 120);
            });
          } let dt = null; let du = null; if (a) {
            du = document.createElement("button");
            du.className = "pow-snipe-bot-main-btn";
            const dB = () => {
              try {
                return unsafeWindow.__nyzSnipeBot && unsafeWindow.__nyzSnipeBot.isEnabled();
              }
              catch (dE) {
                return false;
              }
            };
            const dC = () => dB() ? "rgba(220,90,90,0.28)" : "rgba(160,60,140,0.15)";
            const dD = () => dB() ? "#ffe2da" : "rgba(240,190,230,0.86)";
            cc(du, dj + ("width:100%;height:36px;padding:0 14px;border:1px solid rgba(220,110,110,0.34);background:" + dC() + ";color:" + dD() + ";font-weight:500;"));
            du.innerHTML = "<i class=\"fas fa-crosshairs\" style=\"pointer-events:none;font-size:0.78rem;\"></i><span style=\"pointer-events:none;font-family:Segoe UI,system-ui,sans-serif;\">Snipe Bot</span>";
            du.onmouseenter = () => { du.style.background = "rgba(220,90,90,0.38)"; du.style.color = "#fff0eb"; };
            du.onmouseleave = () => { du.style.background = dC(); du.style.color = dD(); };
            du.addEventListener("click", () => {
              try {
                if (unsafeWindow.__nyzSnipeBot && unsafeWindow.__nyzSnipeBot.open)
                  unsafeWindow.__nyzSnipeBot.open();
              }
              catch (dE) {
                try {
                  j("Snipe Bot not ready: " + dE.message, 2000);
                }
                catch (dF) { }
              }
            });
          } let dv = null; try {
            dv = document.createElement("button");
            dv.className = "pow-build-switch-btn";
            const dE = a ? "stable" : "beta";
            cc(dv, dj + "width:100%;height:36px;padding:0 14px;border:1px solid rgba(120,170,240,0.32);background:rgba(70,105,180,0.16);color:rgba(210,225,255,0.9);font-weight:500;");
            dv.innerHTML = "<i class=\"fas fa-code-branch\" style=\"pointer-events:none;font-size:0.78rem;\"></i><span style=\"pointer-events:none;font-family:Segoe UI,system-ui,sans-serif;\">Switch to " + (a ? "Stable" : "Beta") + "</span>";
            dv.onmouseenter = () => { dv.style.background = "rgba(80,125,210,0.30)"; dv.style.color = "#eef4ff"; };
            dv.onmouseleave = () => { dv.style.background = "rgba(70,105,180,0.16)"; dv.style.color = "rgba(210,225,255,0.9)"; };
            dv.addEventListener("click", () => {
              try {
                GM_setValue("nyz_build_channel", dE);
                GM_deleteValue("nyz_payload_cache_v2");
              }
              catch (dF) { } j("Switching to " + (dE === "beta" ? "Beta" : "Stable") + "...", 1800); setTimeout(() => window.location.reload(), 450);
            });
          }
          catch (dF) { } const dw = document.createElement("div"); cc(dw, "display:flex;gap:5px;"); const dx = document.createElement("button"); cc(dx, dj + "flex:1;height:36px;padding:0 14px;border:1px solid rgba(200,100,180,0.35);background:rgba(180,80,160,0.18);color:rgba(240,190,230,0.9);"); dx.innerHTML = "<i class=\"fas fa-cog\" style=\"pointer-events:none;font-size:0.8rem;\"></i><span style=\"pointer-events:none;font-family:Segoe UI,system-ui,sans-serif;\">Settings</span>"; dx.onmouseenter = () => { dx.style.background = "rgba(180,80,160,0.32)"; dx.style.color = "#fcd8f5"; }; dx.onmouseleave = () => { dx.style.background = "rgba(180,80,160,0.18)"; dx.style.color = "rgba(240,190,230,0.9)"; }; dx.addEventListener("click", ci.settingPage); dw.appendChild(dx); dm.appendChild(dn); dm.appendChild(dr); if (dv)
            dm.appendChild(dv); if (ds)
            dm.appendChild(ds); if (du)
            dm.appendChild(du); dm.appendChild(dw); df.appendChild(dm);
        }, "accountActionChoosePage": () => {
          c0.innerHTML = ""; const de = bM("switch-account-btn", "Switch Account"); const df = bM("steam-account-switch-btn", "Switch Steam Account"); const dg = bM("import-account-btn", "Import Account"); const dh = bM("export-account-btn", "Export Account"); const di = bP(); const dj = bN("fas fa-arrow-left"); dj.addEventListener("click", ci.mainPage); di.appendChild(dj); di.appendChild(de); de.addEventListener("click", ci.accountSelectorPage); dg.addEventListener("click", () => { ch(); }); dh.addEventListener("click", () => { const dk = localStorage.getItem("um_token") + "=sep=" + localStorage.getItem("um_refresh_token"); navigator.clipboard.writeText(dk).then(ci.removeMenu).catch(() => { j("Failed to copy to clipboard"); }); }); df.addEventListener("click", () => {
            if (c4.currentUserData.steamId) {
              navigator.clipboard.writeText("tcno:\\\\s:" + c4.currentUserData.steamId).then(() => { j("Command copied to clipboard."); ci.removeMenu(); }).catch(dk => { j("Failed to copy command."); ci.removeMenu(); });
            }
          }); c0.appendChild(di); c0.appendChild(df); c0.appendChild(dg); c0.appendChild(dh);
        }, "accountSelectorPage": () => {
          c0.innerHTML = ""; let de = bz.get("accounts", {}); let df = bz.get("insert", {}); if (Object.keys(de).length === 0) {
            j("You have no saved accounts!");
            ci.mainPage();
            return;
          } c0.innerHTML = "Retrieving data of " + Object.keys(de).length + " accounts..."; cn(de).then(dg => {
            c0.innerHTML = ""; const dh = bN("fas fa-arrow-left mr-2"); dh.innerHTML += "Back"; dh.addEventListener("click", ci.mainPage); c0.appendChild(dh); dg.forEach((di, dj) => {
              const { res: dk, username: dl, usernameStyle: dm, note: dn, noteStyle: dp } = di; const dq = s("div", "flex items-center rounded-md bg-popover border border-white/30 p-2 hover:bg-dark-popover cursor-pointer transition"); const dr = s("div", "flex items-center space-x-2 flex-1 relative pointer-events-none"); dq.appendChild(dr); const ds = s("div", "relative border " + (dk.user.isOnline ? "border-user-online" : "border-muted")); const dt = s("span", "flex h-10 w-10"); const du = s("span", "flex items-center bg-muted h-full justify-center w-full"); const dv = s("img", "bg-[#242424] aspect-square"); dv.src = "https://" + document.location.host + "/api/" + (dk.user.avatar ?? "avatars/user/default.png"); du.appendChild(dv); dt.appendChild(du); ds.appendChild(dt); dr.appendChild(ds); const dw = s("div", "flex flex-col"); const dx = bR(dk.user, { "clickable": false, "maxWidth": "9em" }); dw.appendChild(dx); const dy = s("span", "text-xs"); if (dn.length > 0) {
                dy.textContent = dn;
                dy.setAttribute("style", dp);
              }
              else {
                const dC = Object.values(de)[dj];
                const dD = dC.split("=sep=")[0];
                const dE = bp(dD);
                if (dE) {
                  const dF = new Date().getTime() - dE.iat * 1000;
                  if (dF < 1210000000) {
                    const dG = bU(dk.user);
                    dy.textContent = dG.description;
                  }
                  else {
                    dy.textContent = "Session Expired";
                    dy.style.color = "#eb4034";
                  }
                }
              } dw.appendChild(dy); dr.appendChild(dw); const dz = bP(); dz.classList.remove("w-full"); const dA = bN("fas fa-trash"); dA.classList.remove("h-8"); dA.classList.add("h-10", "w-10"); dA.style.backgroundColor = "#cf3e3e"; let dB = 0; dA.addEventListener("click", () => {
                dB++; if (dB === 1) {
                  dA.style.backgroundColor = "#3ecf62";
                  dA.children[0].className = "fas fa-check";
                  j("Are you sure you want to remove your account?", 5000);
                }
                else {
                  if (dB === 2) {
                    const dH = Object.keys(de)[dj];
                    delete de[dH];
                    bz.set("accounts", de);
                    ci.accountSelectorPage();
                  }
                }
              }); if (df[dk.user.userId]) {
                const dH = df[dk.user.userId];
                const dI = bN("fas fa-key");
                dI.classList.remove("h-8");
                dI.classList.add("h-10", "w-10");
                dI.style.backgroundColor = "#cf3e3e";
                dz.appendChild(dI);
                let dJ = 0;
                dI.addEventListener("click", () => {
                  dJ++; if (dJ === 1) {
                    dI.style.backgroundColor = "#3ecf62";
                    dI.children[0].className = "fas fa-face-frown";
                    j("Are you sure you want to copy your login details?", 5000);
                  }
                  else {
                    if (dJ === 2) {
                      dJ = 0;
                      dI.style.backgroundColor = "#cf3e3e";
                      dI.children[0].className = "fas fa-key";
                      navigator.clipboard.writeText(dH.identifier + "|" + dH.password).then(() => { j("\u26A0\uFE0F DO NOT FORGET WHAT YOU JUST COPIED \u26A0\uFE0F", 60000); }).catch(dK => { j("Failed to copy to clipboard.", 5000); });
                    }
                  }
                });
              } dz.appendChild(dA); dq.appendChild(dz); dq.addEventListener("click", dK => {
                if (dK.target === dq) {
                  ci.removeMenu();
                  const dL = bp(localStorage.getItem("um_token"));
                  if (dL) {
                    de[dL.uid] = localStorage.getItem("um_token") + "=sep=" + localStorage.getItem("um_refresh_token");
                    bz.set("accounts", de);
                  }
                  const dM = Object.values(de)[dj] || "";
                  const dN = dM.indexOf("=sep=");
                  const dO = dN >= 0 ? dM.slice(0, dN) : dM;
                  const dP = dN >= 0 ? dM.slice(dN + 5) : "";
                  if (!dO)
                    return;
                  document.cookie = "";
                  localStorage.removeItem("um_cache_token");
                  localStorage.setItem("um_token", dO);
                  localStorage.setItem("um_refresh_token", dP);
                  window.location.reload();
                }
              }); c0.appendChild(dq);
            });
          }).catch(() => { c0.innerHTML = "<div style=\"padding:10px;color:#ff8080;\">Failed to load accounts</div>"; });
        }, "settingPage": () => {
          c0.innerHTML = ""; c0.style.overflow = "hidden"; c0.style.width = "340px"; setTimeout(() => {
            c0.style.overflow = "auto"; if (!document.getElementById("pow-settings-css")) {
              const dx = document.createElement("style");
              dx.id = "pow-settings-css";
              dx.textContent = "\n                        @keyframes powSetFadeIn { from { opacity:0; transform:translateY(6px); } to { opacity:1; transform:none; } }\n                        @keyframes powSetSweep { 0% { background-position: 0% 50%; } 100% { background-position: 200% 50%; } }\n                        @keyframes powSetPulse { 0%,100% { box-shadow: 0 0 0 0 rgba(200,100,180,0.45); } 70% { box-shadow: 0 0 0 4px rgba(200,100,180,0); } }\n                        @keyframes powSetGlow { 0%,100% { box-shadow: 0 0 12px rgba(200,90,180,0.35), inset 0 0 8px rgba(200,90,180,0.15); } 50% { box-shadow: 0 0 18px rgba(200,90,180,0.55), inset 0 0 10px rgba(200,90,180,0.22); } }\n                        .pow-set-row { animation: powSetFadeIn .25s ease both; position:relative; }\n                        .pow-set-row::before { content:''; position:absolute; left:0; top:6px; bottom:6px; width:2px; border-radius:2px; background:linear-gradient(180deg,rgba(200,90,180,0.9),rgba(140,60,150,0.4)); opacity:0; transition:opacity .2s ease; }\n                        .pow-set-row.on::before { opacity:1; }\n                        .pow-set-icon.on { animation: powSetGlow 3.2s ease-in-out infinite; }\n                        .pow-set-tog.on { animation: powSetPulse 2.4s ease-out infinite; }\n                        .pow-set-section { animation: powSetFadeIn .3s ease both; }\n                        .pow-set-card { transition: border-color .25s ease, transform .15s ease; }\n                        .pow-set-card:hover { border-color: rgba(200,100,180,0.22); }\n                        .pow-set-bar { height:3px; border-radius:99px; background:rgba(255,255,255,0.06); overflow:hidden; position:relative; }\n                        .pow-set-bar > i { display:block; height:100%; border-radius:99px; background:linear-gradient(90deg,#c060b0,#e090d0,#c060b0); background-size:200% 100%; animation: powSetSweep 3s linear infinite; transition:width .35s cubic-bezier(.2,.7,.2,1); }\n                    ";
              document.head.appendChild(dx);
            } const de = { "autoAccept": { "icon": "fa-bolt", "desc": "Instantly accepts found matches" }, "autoServerVote": { "icon": "fa-globe", "desc": "Automatically picks the server vote" }, "acceptRevealer": { "icon": "fa-users", "desc": "Show players as they accept" }, "teamChatRevealer": { "icon": "fa-comments", "desc": "Expose hidden team chat" }, "profileModifiers": { "icon": "fa-id-badge", "desc": "Customize your badge, role, border" }, "customRoleColors": { "icon": "fa-palette", "desc": "Override role colors" }, "streamerMode": { "icon": "fa-video", "desc": "Hide personal info on stream" }, "stealthStalking": { "icon": "fa-user-secret", "desc": "View profiles without a trace" }, "trueStatus": { "icon": "fa-eye", "desc": "Reveal invisible users as online" }, "websiteModifiers": { "icon": "fa-paint-brush", "desc": "Accent, background, effects" }, "betaVisuals": { "icon": "fa-flask", "desc": "Enable Beta Visuals" }, "aiFarmAssistant": { "icon": "fa-robot", "desc": "Beta AI helper for accept, veto, match checks" }, "userCards": { "icon": "fa-address-card", "desc": "Rich hover previews on users" }, "simpleDiscord": { "icon": "fa-discord", "iconPrefix": "fab", "desc": "Cleaner Discord links" }, "adBlocker": { "icon": "fa-ban", "desc": "Remove campaign ads" } }; const df = [{ "title": "Match", "icon": "fa-gamepad", "keys": ["autoAccept", "autoServerVote", "acceptRevealer", "teamChatRevealer"] }, { "title": "Profile", "icon": "fa-user-astronaut", "keys": ["profileModifiers", "customRoleColors", "streamerMode"] }, { "title": "Privacy", "icon": "fa-shield-alt", "keys": ["stealthStalking", "trueStatus"] }, { "title": "Interface", "icon": "fa-magic", "keys": ["websiteModifiers", "userCards", "simpleDiscord", "adBlocker"] }]; if (a && bH.betaVisuals) {
              df.push({ "title": "Beta Visuals", "icon": "fa-flask", "keys": ["betaVisuals"] });
            } if (a && bH.aiFarmAssistant) {
              df.push({ "title": "AI Farm", "icon": "fa-robot", "keys": ["aiFarmAssistant"] });
            } const dg = () => Object.entries(bH).filter(([dy, dz]) => dz.enabled && dy !== "compactNavbar").length; const dh = Object.keys(bH).filter(dy => dy !== "compactNavbar").length; const di = document.createElement("div"); cc(di, "display:flex;align-items:center;gap:11px;padding:14px 16px 13px;border-bottom:1px solid rgba(200,100,180,0.13);background:linear-gradient(180deg,rgba(180,80,160,0.10),rgba(180,80,160,0.02));box-sizing:border-box;position:relative;overflow:hidden;"); const dj = document.createElement("div"); cc(dj, "position:absolute;top:-30px;right:-30px;width:120px;height:120px;border-radius:50%;background:radial-gradient(circle,rgba(200,90,180,0.25),transparent 70%);pointer-events:none;"); di.appendChild(dj); const dk = document.createElement("button"); cc(dk, "width:30px;height:30px;border-radius:8px;border:1px solid rgba(200,120,190,0.25);background:rgba(180,80,160,0.12);color:rgba(220,160,210,0.8);display:flex;align-items:center;justify-content:center;cursor:pointer;flex-shrink:0;font-size:10px;transition:all 0.15s;position:relative;z-index:1;"); dk.innerHTML = "<i class=\"fas fa-chevron-left\" style=\"pointer-events:none;\"></i>"; dk.onmouseenter = () => { dk.style.background = "rgba(180,80,160,0.32)"; dk.style.color = "#f0c0e8"; dk.style.borderColor = "rgba(200,120,190,0.5)"; dk.style.transform = "translateX(-1px)"; }; dk.onmouseleave = () => { dk.style.background = "rgba(180,80,160,0.12)"; dk.style.color = "rgba(220,160,210,0.8)"; dk.style.borderColor = "rgba(200,120,190,0.25)"; dk.style.transform = ""; }; dk.addEventListener("click", () => { c0.style.width = "265px"; setTimeout(() => ci.mainPage(), 20); }); const dl = document.createElement("div"); cc(dl, "display:flex;flex-direction:column;gap:3px;flex:1;min-width:0;position:relative;z-index:1;"); const dm = document.createElement("div"); cc(dm, "display:flex;align-items:center;gap:7px;"); const dn = document.createElement("span"); cc(dn, "font-size:13px;filter:drop-shadow(0 0 6px rgba(200,90,180,0.6));"); dn.textContent = "\uD83D\uDC3E"; const dp = document.createElement("span"); cc(dp, "font-size:14px;font-weight:800;background:linear-gradient(90deg,#f5d4f0,#e0a8d8,#f5d4f0);background-size:200% 100%;-webkit-background-clip:text;background-clip:text;color:transparent;font-family:Segoe UI,system-ui,sans-serif;letter-spacing:0.3px;animation:powSetSweep 5s linear infinite;"); dp.textContent = "Settings"; dm.appendChild(dn); dm.appendChild(dp); const dq = document.createElement("div"); cc(dq, "display:flex;align-items:center;gap:7px;"); const dr = document.createElement("span"); cc(dr, "font-size:10px;color:rgba(220,160,210,0.55);font-family:Segoe UI,system-ui,sans-serif;font-weight:600;letter-spacing:0.2px;flex-shrink:0;"); let ds = dg(); dr.textContent = ds + " / " + dh + " enabled"; const dt = document.createElement("div"); dt.className = "pow-set-bar"; cc(dt, "flex:1;height:3px;border-radius:99px;background:rgba(255,255,255,0.07);overflow:hidden;position:relative;min-width:40px;max-width:90px;"); const du = document.createElement("i"); du.style.cssText = "display:block;height:100%;border-radius:99px;background:linear-gradient(90deg,#c060b0,#e090d0,#c060b0);background-size:200% 100%;animation:powSetSweep 3s linear infinite;transition:width .35s cubic-bezier(.2,.7,.2,1);"; du.style.width = ds / dh * 100 + "%"; dt.appendChild(du); dq.appendChild(dr); dq.appendChild(dt); dl.appendChild(dm); dl.appendChild(dq); di.appendChild(dk); di.appendChild(dl); c0.appendChild(di); const dv = () => { ds = dg(); dr.textContent = ds + " / " + dh + " enabled"; du.style.width = ds / dh * 100 + "%"; }; const dw = document.createElement("div"); cc(dw, "padding:4px 10px 14px;"); df.forEach((dy, dz) => {
              const dA = dy.keys.filter(dH => bH[dH]); if (dA.length === 0)
                return; const dB = document.createElement("div"); dB.className = "pow-set-section"; dB.style.animationDelay = dz * 0.04 + "s"; const dC = document.createElement("div"); cc(dC, "display:flex;align-items:center;gap:8px;font-size:9px;font-weight:800;color:rgba(232,168,216,0.7);letter-spacing:1.4px;padding:14px 6px 7px;text-transform:uppercase;font-family:Segoe UI,system-ui,sans-serif;"); const dD = document.createElement("span"); cc(dD, "display:inline-flex;align-items:center;justify-content:center;width:18px;height:18px;border-radius:5px;background:linear-gradient(135deg,rgba(200,90,180,0.28),rgba(140,60,150,0.18));border:1px solid rgba(200,120,190,0.3);color:#f0c8ea;font-size:9px;flex-shrink:0;box-shadow:0 0 8px rgba(200,90,180,0.2);"); dD.innerHTML = "<i class=\"fas " + dy.icon + "\" style=\"pointer-events:none;\"></i>"; const dE = document.createElement("span"); dE.textContent = dy.title; const dF = document.createElement("span"); cc(dF, "flex:1;height:1px;background:linear-gradient(90deg,rgba(200,100,180,0.25),transparent);"); dC.appendChild(dD); dC.appendChild(dE); dC.appendChild(dF); dB.appendChild(dC); const dG = document.createElement("div"); dG.className = "pow-set-card"; cc(dG, "background:linear-gradient(180deg,rgba(180,80,160,0.06),rgba(180,80,160,0.025));border:1px solid rgba(200,100,180,0.12);border-radius:13px;overflow:hidden;backdrop-filter:blur(8px);box-shadow:0 4px 14px rgba(0,0,0,0.18);"); dA.forEach((dH, dI) => {
                  const dJ = bH[dH]; const dK = de[dH] || { "icon": "fa-circle", "desc": "" }; const dL = dK.iconPrefix || "fas"; const dM = document.createElement("div"); dM.className = "pow-set-row" + (dJ.enabled ? " on" : ""); const dN = dI === dA.length - 1; cc(dM, "display:flex;align-items:center;gap:11px;padding:11px 12px 11px 14px;cursor:pointer;transition:background 0.15s ease;" + (dN ? "" : "border-bottom:1px solid rgba(200,100,180,0.07);")); dM.onmouseenter = () => dM.style.background = "rgba(180,80,160,0.10)"; dM.onmouseleave = () => dM.style.background = "transparent"; const dO = document.createElement("div"); const dP = "width:34px;height:34px;border-radius:9px;background:linear-gradient(135deg,rgba(210,100,190,0.42),rgba(150,60,140,0.28));border:1px solid rgba(220,140,200,0.5);display:flex;align-items:center;justify-content:center;flex-shrink:0;color:#fbe2f5;font-size:13px;transition:all 0.18s ease;"; const dQ = "width:34px;height:34px;border-radius:9px;background:rgba(255,255,255,0.025);border:1px solid rgba(255,255,255,0.05);display:flex;align-items:center;justify-content:center;flex-shrink:0;color:rgba(255,255,255,0.28);font-size:13px;transition:all 0.18s ease;"; dO.className = "pow-set-icon" + (dJ.enabled ? " on" : ""); cc(dO, dJ.enabled ? dP : dQ); dO.innerHTML = "<i class=\"" + dL + " " + dK.icon + "\" style=\"pointer-events:none;\"></i>"; const dR = document.createElement("div"); cc(dR, "flex:1;min-width:0;display:flex;flex-direction:column;gap:2px;pointer-events:none;"); const dS = document.createElement("div"); cc(dS, "font-size:12.5px;font-weight:700;color:" + (dJ.enabled ? "#f5e0f5" : "rgba(255,255,255,0.55)") + ";font-family:Segoe UI,system-ui,sans-serif;line-height:1.2;letter-spacing:0.1px;"); dS.textContent = bs(dH); const dT = document.createElement("div"); cc(dT, "font-size:10px;color:" + (dJ.enabled ? "rgba(225,180,220,0.6)" : "rgba(255,255,255,0.28)") + ";font-family:Segoe UI,system-ui,sans-serif;line-height:1.3;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;"); dT.textContent = dK.desc; dR.appendChild(dS); dR.appendChild(dT); let dU = null; if (Object.keys(dJ.subsettings).length > 0) {
                    dU = document.createElement("button");
                    cc(dU, "width:28px;height:28px;border-radius:8px;border:1px solid rgba(200,120,190,0.2);background:rgba(180,80,160,0.09);color:" + (dJ.enabled ? "rgba(240,160,220,0.78)" : "rgba(255,255,255,0.28)") + ";display:flex;align-items:center;justify-content:center;cursor:pointer;flex-shrink:0;font-size:10px;padding:0;transition:all 0.18s ease;");
                    dU.innerHTML = "<i class=\"fas fa-cog\" style=\"pointer-events:none;transition:transform 0.3s ease;\"></i>";
                    dU.onmouseenter = () => { dU.style.background = "rgba(200,90,180,0.3)"; dU.style.color = "#fbe2f5"; dU.style.borderColor = "rgba(220,140,200,0.5)"; dU.style.boxShadow = "0 0 10px rgba(200,90,180,0.4)"; dU.querySelector("i").style.transform = "rotate(45deg)"; };
                    dU.onmouseleave = () => { dU.style.background = "rgba(180,80,160,0.09)"; dU.style.color = bH[dH].enabled ? "rgba(240,160,220,0.78)" : "rgba(255,255,255,0.28)"; dU.style.borderColor = "rgba(200,120,190,0.2)"; dU.style.boxShadow = "none"; dU.querySelector("i").style.transform = "rotate(0deg)"; };
                    dU.addEventListener("click", e1 => {
                      e1.stopPropagation(); c0.style.width = "265px"; const e2 = JSON.parse(JSON.stringify(dJ.subsettings)); setTimeout(() => {
                        ci.subSettingEditorPage(bs(dH), dJ.subsettings, e3 => {
                          bH[dH].subsettings = e3; bz.set("settings", bH); c0.style.width = "265px"; if (JSON.stringify(e3) !== JSON.stringify(e2)) {
                            ci.removeMenu();
                            window.location.reload();
                          }
                          else {
                            c0.style.width = "340px";
                            setTimeout(() => ci.settingPage(), 20);
                          }
                        }, dH);
                      }, 200);
                    });
                  } const dV = document.createElement("div"); const dW = "width:34px;height:19px;border-radius:11px;position:relative;flex-shrink:0;background:linear-gradient(135deg,#d068c0,#9040a0);transition:background 0.2s ease;box-shadow:0 2px 8px rgba(200,90,180,0.5),inset 0 1px 2px rgba(255,255,255,0.18);"; const dX = "width:34px;height:19px;border-radius:11px;position:relative;flex-shrink:0;background:rgba(255,255,255,0.07);transition:background 0.2s ease;box-shadow:inset 0 1px 2px rgba(0,0,0,0.25);"; dV.className = "pow-set-tog" + (dJ.enabled ? " on" : ""); cc(dV, dJ.enabled ? dW : dX); const dY = document.createElement("div"); const dZ = "position:absolute;top:2px;left:17px;width:15px;height:15px;border-radius:50%;background:linear-gradient(135deg,#fff,#ffe8f5);transition:left 0.22s cubic-bezier(0.4,0,0.2,1);box-shadow:0 1px 4px rgba(0,0,0,0.4),0 0 6px rgba(255,200,235,0.5);"; const e0 = "position:absolute;top:2px;left:2px;width:15px;height:15px;border-radius:50%;background:rgba(255,255,255,0.55);transition:left 0.22s cubic-bezier(0.4,0,0.2,1);"; cc(dY, dJ.enabled ? dZ : e0); dV.appendChild(dY); dM.appendChild(dO); dM.appendChild(dR); if (dU)
                    dM.appendChild(dU); dM.appendChild(dV); dM.addEventListener("click", e1 => {
                      if (e1.target.closest("button"))
                        return; bH[dH].enabled = !bH[dH].enabled; const e2 = bH[dH].enabled; dM.classList.toggle("on", e2); dO.classList.toggle("on", e2); dV.classList.toggle("on", e2); cc(dO, e2 ? dP : dQ); dO.className = "pow-set-icon" + (e2 ? " on" : ""); dO.innerHTML = "<i class=\"" + dL + " " + dK.icon + "\" style=\"pointer-events:none;\"></i>"; cc(dV, e2 ? dW : dX); dV.className = "pow-set-tog" + (e2 ? " on" : ""); dV.innerHTML = ""; cc(dY, e2 ? dZ : e0); dV.appendChild(dY); dS.style.color = e2 ? "#f5e0f5" : "rgba(255,255,255,0.55)"; dT.style.color = e2 ? "rgba(225,180,220,0.6)" : "rgba(255,255,255,0.28)"; if (dU)
                        dU.style.color = e2 ? "rgba(240,160,220,0.78)" : "rgba(255,255,255,0.28)"; bz.set("settings", bH); dv();
                    }); dG.appendChild(dM);
                }); dB.appendChild(dG); dw.appendChild(dB);
            }); c0.appendChild(dw);
          }, 20);
        }, "subSettingEditorPage": (de, df, dg, dh = "") => {
          c0.innerHTML = ""; c0.style.width = "340px"; const di = JSON.parse(JSON.stringify(df)); const dj = (dC, dD) => { dC.setAttribute("style", dD); return dC; }; const dk = a && dh === "betaVisuals"; const dl = a && dh === "aiFarmAssistant"; const dm = bH.betaVisuals && bH.betaVisuals.subsettings ? bH.betaVisuals.subsettings : null; const dn = dk && !(bH.betaVisuals && bH.betaVisuals.enabled); if (!document.getElementById("pow-editor-css")) {
            const dC = document.createElement("style");
            dC.id = "pow-editor-css";
            dC.textContent = "\n                        @keyframes powEdFade { from { opacity:0; transform: translateY(8px); } to { opacity:1; transform:none; } }\n                        @keyframes powEdSweep { 0% { background-position: 0% 50%; } 100% { background-position: 200% 50%; } }\n                        @keyframes powEdSpin { to { transform: rotate(360deg); } }\n                        @keyframes powEdShine { 0% { left: -60%; } 100% { left: 130%; } }\n                        @keyframes powEdPulseRing { 0%,100%{ box-shadow: 0 0 0 0 rgba(200,100,180,0.5);} 70%{ box-shadow: 0 0 0 6px rgba(200,100,180,0);} }\n                        .pow-ed-field { animation: powEdFade .35s cubic-bezier(.2,.7,.2,1.05) both; position:relative; }\n                        .pow-ed-card { background:linear-gradient(180deg,rgba(180,80,160,0.07),rgba(180,80,160,0.025));border:1px solid rgba(200,100,180,0.13);border-radius:11px;padding:11px 12px;backdrop-filter:blur(8px);transition:border-color .2s ease, transform .15s ease;position:relative;overflow:hidden;}\n                        .pow-ed-card:hover { border-color: rgba(200,100,180,0.28); }\n                        .pow-ed-card .pow-ed-shine { position:absolute; top:0; bottom:0; width:50%; background:linear-gradient(90deg,transparent,rgba(255,255,255,0.04),transparent); pointer-events:none; opacity:0; }\n                        .pow-ed-card:hover .pow-ed-shine { opacity:1; animation: powEdShine 1.1s ease forwards; }\n                        .pow-ed-icon { width:24px; height:24px; border-radius:7px; display:inline-flex; align-items:center; justify-content:center; flex-shrink:0; font-size:10px; background:linear-gradient(135deg,rgba(200,90,180,0.32),rgba(140,60,150,0.18)); border:1px solid rgba(200,120,190,0.32); color:#f0c8ea; box-shadow: 0 0 8px rgba(200,90,180,0.18); }\n                        .pow-ed-label { display:flex; align-items:center; gap:8px; font-size:10px; color:rgba(232,168,216,0.78); margin-bottom:8px; text-transform:uppercase; letter-spacing:1.2px; font-family:Segoe UI,sans-serif; font-weight:700; }\n                        .pow-ed-label-text { flex:1; min-width:0; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }\n                        .pow-ed-input { width:100%; padding:9px 11px; border-radius:8px; border:1px solid rgba(180,80,160,0.25); background:rgba(20,10,35,0.6); color:#f0d8f5; font-size:12px; outline:none; box-sizing:border-box; font-family:Segoe UI,sans-serif; transition: border-color .18s ease, background .18s ease, box-shadow .18s ease; }\n                        .pow-ed-input:focus { border-color: rgba(220,140,200,0.6); background:rgba(28,14,42,0.78); box-shadow: 0 0 0 3px rgba(200,90,180,0.12), 0 0 14px rgba(200,90,180,0.18); }\n                        .pow-ed-input::placeholder { color: rgba(220,160,210,0.3); }\n                        .pow-ed-tog { width:34px; height:19px; border-radius:11px; position:relative; flex-shrink:0; transition: background 0.22s ease; cursor:pointer; }\n                        .pow-ed-tog.on { background: linear-gradient(135deg,#d068c0,#9040a0); box-shadow: 0 2px 8px rgba(200,90,180,0.5),inset 0 1px 2px rgba(255,255,255,0.18); animation: powEdPulseRing 2.4s ease-out infinite; }\n                        .pow-ed-tog.off { background: rgba(255,255,255,0.07); box-shadow: inset 0 1px 2px rgba(0,0,0,0.25); }\n                        .pow-ed-dot { position:absolute; top:2px; width:15px; height:15px; border-radius:50%; transition:left .22s cubic-bezier(0.4,0,0.2,1), background .15s ease; }\n                        .pow-ed-tog.on .pow-ed-dot { left:17px; background: linear-gradient(135deg,#fff,#ffe8f5); box-shadow: 0 1px 4px rgba(0,0,0,0.4),0 0 6px rgba(255,200,235,0.5); }\n                        .pow-ed-tog.off .pow-ed-dot { left:2px; background: rgba(255,255,255,0.55); }\n                        .pow-ed-slider { -webkit-appearance:none; appearance:none; width:100%; height:6px; border-radius:99px; background:linear-gradient(90deg,#c060b0 0%,#c060b0 var(--pow-fill,50%),rgba(255,255,255,0.08) var(--pow-fill,50%),rgba(255,255,255,0.08) 100%); outline:none; cursor:pointer; transition:background .1s linear; }\n                        .pow-ed-slider::-webkit-slider-thumb { -webkit-appearance:none; appearance:none; width:16px; height:16px; border-radius:50%; background:linear-gradient(135deg,#fff,#ffe2f5); border:2px solid #c060b0; cursor:grab; box-shadow:0 2px 8px rgba(200,90,180,0.55), 0 0 12px rgba(200,90,180,0.4); transition: transform .15s ease, box-shadow .15s ease; }\n                        .pow-ed-slider::-webkit-slider-thumb:hover { transform: scale(1.2); box-shadow:0 2px 14px rgba(200,90,180,0.75), 0 0 18px rgba(200,90,180,0.55); }\n                        .pow-ed-slider::-webkit-slider-thumb:active { cursor:grabbing; transform: scale(1.1); }\n                        .pow-ed-slider::-moz-range-thumb { width:16px; height:16px; border-radius:50%; background:linear-gradient(135deg,#fff,#ffe2f5); border:2px solid #c060b0; cursor:grab; box-shadow:0 2px 8px rgba(200,90,180,0.55); }\n                        .pow-ed-num-bubble { display:inline-flex; align-items:center; justify-content:center; min-width:36px; padding:2px 9px; border-radius:99px; background:linear-gradient(135deg,rgba(200,90,180,0.35),rgba(140,60,150,0.2)); border:1px solid rgba(220,140,200,0.4); color:#fbe2f5; font-size:11px; font-weight:700; font-family:Segoe UI,sans-serif; box-shadow:0 0 8px rgba(200,90,180,0.25); }\n                        .pow-ed-chip { display:inline-flex; align-items:center; gap:6px; padding:6px 10px; border-radius:8px; cursor:pointer; font-size:11px; font-weight:600; font-family:Segoe UI,sans-serif; user-select:none; border:1px solid rgba(200,100,180,0.18); background:rgba(180,80,160,0.06); color:rgba(220,170,215,0.7); transition: all .18s ease; white-space:nowrap; }\n                        .pow-ed-chip:hover { background:rgba(200,90,180,0.16); color:#f5e0f5; border-color:rgba(220,140,200,0.4); }\n                        .pow-ed-chip.active { background:linear-gradient(135deg,rgba(210,100,190,0.42),rgba(150,60,140,0.28)); color:#fbe2f5; border-color:rgba(220,140,200,0.6); box-shadow: 0 0 10px rgba(200,90,180,0.35), inset 0 0 8px rgba(200,90,180,0.15); }\n                        .pow-ed-chip-row { display:flex; flex-wrap:wrap; gap:6px; }\n                        .pow-ed-swatch { width:42px; height:42px; border-radius:9px; flex-shrink:0; cursor:pointer; position:relative; box-shadow: 0 0 0 1px rgba(255,255,255,0.08), 0 0 12px rgba(0,0,0,0.5); transition: transform .15s ease, box-shadow .2s ease; overflow:hidden; }\n                        .pow-ed-swatch:hover { transform: scale(1.05); }\n                        .pow-ed-swatch::after { content:''; position:absolute; inset:0; background:linear-gradient(135deg,rgba(255,255,255,0.18),transparent 50%); pointer-events:none; }\n                        .pow-ed-save { position:relative; overflow:hidden; padding:11px; border-radius:10px; border:1px solid rgba(220,140,200,0.5); background:linear-gradient(135deg,rgba(210,100,190,0.55),rgba(140,60,150,0.4)); color:#fff; font-size:12px; font-weight:700; cursor:pointer; width:calc(100% - 24px); margin:8px 12px 12px; display:flex; align-items:center; justify-content:center; gap:8px; font-family:Segoe UI,sans-serif; transition: all .18s ease; box-sizing:border-box; letter-spacing:0.4px; }\n                        .pow-ed-save:hover { background:linear-gradient(135deg,rgba(220,110,200,0.7),rgba(160,70,160,0.55)); box-shadow:0 6px 20px rgba(200,90,180,0.45), 0 0 20px rgba(200,90,180,0.3); transform: translateY(-1px); }\n                        .pow-ed-save:active { transform: translateY(0); }\n                        .pow-ed-save .pow-ed-shine-bar { position:absolute; top:0; bottom:0; left:-60%; width:50%; background:linear-gradient(90deg,transparent,rgba(255,255,255,0.3),transparent); pointer-events:none; }\n                        .pow-ed-save:hover .pow-ed-shine-bar { animation: powEdShine 0.9s ease forwards; }\n                        .pow-ed-meta { font-size:10px; color:rgba(220,160,210,0.4); margin-top:6px; font-family:Segoe UI,sans-serif; line-height:1.4; }\n                        .pow-ed-color-preview { display:flex; align-items:center; gap:10px; padding:8px; border-radius:9px; background:rgba(0,0,0,0.25); border:1px solid rgba(200,100,180,0.1); margin-bottom:8px; }\n                        .pow-ed-color-info { flex:1; display:flex; flex-direction:column; gap:2px; min-width:0; }\n                        .pow-ed-color-hex { font-family:'Consolas','Monaco',monospace; font-size:12px; font-weight:700; color:#f5e0f5; letter-spacing:0.5px; }\n                        .pow-ed-color-rgb { font-size:10px; color:rgba(220,160,210,0.5); font-family:Segoe UI,sans-serif; }\n                        .pow-ed-locked { opacity:.56; filter:saturate(.72); pointer-events:none; }\n                        .pow-ed-beta-banner { margin:12px 12px 0; border-radius:11px; border:1px solid rgba(220,140,200,0.24); background:linear-gradient(135deg,rgba(220,120,205,0.14),rgba(120,65,155,0.12)); padding:10px 12px; box-shadow:0 10px 24px rgba(10,0,20,0.26); }\n                        .pow-ed-beta-banner strong { display:block; font-size:11px; color:#f7daf4; font-family:Segoe UI,sans-serif; margin-bottom:4px; letter-spacing:.2px; }\n                        .pow-ed-beta-banner span { display:block; font-size:10px; color:rgba(232,188,228,0.72); line-height:1.45; font-family:Segoe UI,sans-serif; }\n                        .pow-beta-enable-btn { margin-top:9px; width:100%; height:32px; border-radius:9px; border:1px solid rgba(230,150,215,0.46); background:linear-gradient(135deg,rgba(220,100,200,0.52),rgba(140,70,170,0.36)); color:#fff; font-size:11px; font-weight:800; font-family:Segoe UI,sans-serif; cursor:pointer; display:flex; align-items:center; justify-content:center; gap:7px; box-shadow:0 6px 18px rgba(200,90,180,0.28); }\n                        .pow-beta-enable-btn:hover { background:linear-gradient(135deg,rgba(235,120,215,0.68),rgba(160,80,185,0.5)); box-shadow:0 8px 22px rgba(210,100,190,0.42); }\n                        .pow-ed-save.locked { opacity:.55; cursor:not-allowed; box-shadow:none; transform:none; }\n                        .pow-ed-save.locked:hover { background:linear-gradient(135deg,rgba(210,100,190,0.55),rgba(140,60,150,0.4)); box-shadow:none; transform:none; }\n                        .pow-ed-save.pow-beta-pulse::before { content:''; position:absolute; inset:-16px; border-radius:18px; background:radial-gradient(circle,rgba(255,255,255,0.32),rgba(214,100,194,0.14) 35%,transparent 68%); animation:powBetaPulse .7s ease-out forwards; pointer-events:none; }\n                        @keyframes powBetaPulse { 0% { opacity:.15; transform:scale(.84); } 50% { opacity:.9; } 100% { opacity:0; transform:scale(1.18); } }\n                    ";
            document.head.appendChild(dC);
          } const dp = { "accentHexColorCode": { "icon": "fa-fill-drip", "desc": "Main highlight color" }, "borderHexColorCode": { "icon": "fa-border-style", "desc": "Border color across UI" }, "customBackgroundUrl": { "icon": "fa-image", "desc": "Image or video URL" }, "customBackgroundTint": { "icon": "fa-adjust", "desc": "Darkness overlay (%)" }, "cursorEffect": { "icon": "fa-mouse-pointer", "desc": "Trail effect on cursor" }, "backgroundEffect": { "icon": "fa-snowflake", "desc": "Animated background overlay" }, "livingTheme": { "icon": "fa-wave-square", "desc": "Living Theme" }, "livingThemeSpeed": { "icon": "fa-gauge-high", "desc": "Living Theme speed" }, "livingThemeStrength": { "icon": "fa-sun", "desc": "Living Theme glow amount" }, "shaderBackground": { "icon": "fa-panorama", "desc": "Shader Background" }, "shaderBackgroundIntensity": { "icon": "fa-droplet", "desc": "Shader Background intensity" }, "depthLayers": { "icon": "fa-layer-group", "desc": "Depth Layers" }, "depthLayerStrength": { "icon": "fa-cubes", "desc": "Depth Layers depth" }, "energyPulseSave": { "icon": "fa-bolt", "desc": "Energy Pulse Save" }, "energyPulseStrength": { "icon": "fa-burst", "desc": "Energy Pulse Save strength" }, "cursorPhysics": { "icon": "fa-crosshairs", "desc": "Cursor Physics" }, "cursorPhysicsForce": { "icon": "fa-magnet", "desc": "Cursor Physics force" }, "cursorOrb": { "icon": "fa-circle-dot", "desc": "Cursor Orb" }, "mode": { "icon": "fa-brain", "desc": "AI Farm command mode" }, "autoEnableServerVote": { "icon": "fa-server", "desc": "Turn on Auto Server Vote while AI Farm is active" }, "autoEnableAccept": { "icon": "fa-bolt", "desc": "Turn on Auto Accept in aggressive flow" }, "showStatusPanel": { "icon": "fa-terminal", "desc": "Show compact AI Farm status log" }, "commandPreset": { "icon": "fa-sliders", "desc": "Command preset for AI Farm pacing" }, "cooldownSeconds": { "icon": "fa-clock", "desc": "Minimum seconds between AI actions" }, "logLimit": { "icon": "fa-list", "desc": "How many AI log rows to keep" }, "indicatorStyle": { "icon": "fa-tags", "desc": "Party indicator look" }, "preferredServer": { "icon": "fa-server", "label": "Server", "desc": "Preferred veto server" }, "verifiedName": { "icon": "fa-certificate", "desc": "Custom verified label" }, "role": { "icon": "fa-crown", "desc": "Display role" }, "border": { "icon": "fa-border-all", "desc": "Avatar border" }, "inMainMenu": { "icon": "fa-house", "desc": "Show on main menu" }, "inMatchMenu": { "icon": "fa-people-group", "desc": "Show in match views" }, "interactable": { "icon": "fa-hand-pointer", "desc": "Allow clicks on cards" }, "showStats": { "icon": "fa-chart-line", "desc": "Display match stats" } }; const dq = document.createElement("div"); dj(dq, "display:flex;align-items:center;gap:11px;padding:14px 16px 13px;border-bottom:1px solid rgba(200,100,180,0.13);background:linear-gradient(180deg,rgba(180,80,160,0.10),rgba(180,80,160,0.02));box-sizing:border-box;position:relative;overflow:hidden;"); const dr = document.createElement("div"); dj(dr, "position:absolute;top:-30px;right:-30px;width:120px;height:120px;border-radius:50%;background:radial-gradient(circle,rgba(200,90,180,0.25),transparent 70%);pointer-events:none;"); dq.appendChild(dr); const ds = document.createElement("button"); dj(ds, "width:30px;height:30px;border-radius:8px;border:1px solid rgba(200,120,190,0.25);background:rgba(180,80,160,0.12);color:rgba(220,160,210,0.8);display:flex;align-items:center;justify-content:center;cursor:pointer;flex-shrink:0;font-size:10px;transition:all 0.15s;position:relative;z-index:1;"); ds.innerHTML = "<i class=\"fas fa-chevron-left\" style=\"pointer-events:none;\"></i>"; ds.onmouseenter = () => { ds.style.background = "rgba(180,80,160,0.32)"; ds.style.color = "#f0c0e8"; ds.style.borderColor = "rgba(200,120,190,0.5)"; ds.style.transform = "translateX(-1px)"; }; ds.onmouseleave = () => { ds.style.background = "rgba(180,80,160,0.12)"; ds.style.color = "rgba(220,160,210,0.8)"; ds.style.borderColor = "rgba(200,120,190,0.25)"; ds.style.transform = ""; }; const dt = () => {
            for (const [dD, dE] of Object.entries(di)) {
              const dF = document.getElementById("input-" + dD);
              if (!dF)
                continue;
              switch (dE.type) {
                case "string":
                  dE.value = dF.value;
                  break;
                case "number":
                  dE.value = parseFloat(dF.value);
                  break;
                case "bool":
                  dE.value = dF.checked;
                  break;
                case "array":
                  dE.value = dF.value;
                  break;
              }
            } return di;
          }; ds.addEventListener("click", () => { dg(dt()); }); const du = document.createElement("div"); dj(du, "display:flex;flex-direction:column;gap:3px;flex:1;min-width:0;position:relative;z-index:1;"); const dv = document.createElement("div"); dj(dv, "display:flex;align-items:center;gap:7px;"); const dw = document.createElement("span"); dj(dw, "font-size:12px;color:#f5d4f0;filter:drop-shadow(0 0 6px rgba(200,90,180,0.6));"); dw.innerHTML = "<i class=\"fas fa-sliders-h\"></i>"; const dx = document.createElement("span"); dj(dx, "font-size:14px;font-weight:800;background:linear-gradient(90deg,#f5d4f0,#e0a8d8,#f5d4f0);background-size:200% 100%;-webkit-background-clip:text;background-clip:text;color:transparent;font-family:Segoe UI,system-ui,sans-serif;letter-spacing:0.3px;animation:powEdSweep 5s linear infinite;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;"); dx.textContent = de; dv.appendChild(dw); dv.appendChild(dx); const dy = document.createElement("span"); dj(dy, "font-size:10px;color:rgba(220,160,210,0.5);font-family:Segoe UI,system-ui,sans-serif;font-weight:600;letter-spacing:0.2px;"); dy.textContent = Object.keys(di).length + " option" + (Object.keys(di).length === 1 ? "" : "s") + " \u2022 tap to tweak"; du.appendChild(dv); du.appendChild(dy); dq.appendChild(ds); dq.appendChild(du); c0.appendChild(dq); if (dk) {
            const dD = document.createElement("div");
            dD.className = "pow-ed-beta-banner";
            dD.innerHTML = dn ? "<strong>Beta Visuals locked</strong><span>Turn it on here first. After reload, all beta visual controls will become active.</span>" : "<strong>Beta build active</strong><span>These visuals live only in the beta assembly. Tweak them here without touching the stable build.</span>";
            if (dn) {
              const dE = document.createElement("button");
              dE.type = "button";
              dE.className = "pow-beta-enable-btn";
              dE.innerHTML = "<i class=\"fas fa-power-off\" style=\"pointer-events:none;font-size:10px;\"></i><span style=\"pointer-events:none;\">Enable Beta Visuals</span>";
              dE.addEventListener("click", () => { bH.betaVisuals.enabled = true; bz.set("settings", bH); ci.removeMenu(); window.location.reload(); });
              dD.appendChild(dE);
            }
            c0.appendChild(dD);
          } if (dl) {
            const dF = document.createElement("div");
            dF.className = "pow-ed-beta-banner";
            dF.innerHTML = "<strong>AI Farm Assistant</strong><span>Beta-only controller. Passive only reports status; Smart can manage server vote; Aggressive can also enable auto accept.</span>";
            c0.appendChild(dF);
          } const dz = document.createElement("div"); dj(dz, "padding:10px 12px 4px;display:flex;flex-direction:column;gap:9px;box-sizing:border-box;"); let dA = 0; for (const [dG, dH] of Object.entries(di)) {
            const dI = dp[dG] || { "icon": "fa-circle", "desc": "" };
            const dJ = dI.label || bs(dG);
            const dK = document.createElement("div");
            dK.className = "pow-ed-field pow-ed-card";
            dK.style.animationDelay = dA * 0.04 + "s";
            dA++;
            const dL = document.createElement("div");
            dL.className = "pow-ed-shine";
            dK.appendChild(dL);
            let dM;
            if (dH.type === "bool") {
              const dN = document.createElement("label");
              dj(dN, "display:flex;align-items:center;gap:11px;cursor:pointer;user-select:none;margin:-3px -2px;padding:3px 2px;");
              const dO = document.createElement("span");
              dO.className = "pow-ed-icon";
              dO.innerHTML = "<i class=\"fas " + dI.icon + "\" style=\"pointer-events:none;\"></i>";
              const dP = document.createElement("div");
              dj(dP, "flex:1;min-width:0;display:flex;flex-direction:column;gap:1px;pointer-events:none;");
              const dQ = document.createElement("div");
              dj(dQ, "font-size:12.5px;font-weight:700;color:#f5e0f5;font-family:Segoe UI,sans-serif;letter-spacing:0.1px;");
              dQ.textContent = dJ;
              const dR = document.createElement("div");
              dj(dR, "font-size:10px;color:rgba(220,170,215,0.5);font-family:Segoe UI,sans-serif;");
              dR.textContent = dI.desc;
              dP.appendChild(dQ);
              dP.appendChild(dR);
              dM = document.createElement("input");
              dM.type = "checkbox";
              dM.id = "input-" + dG;
              dM.checked = dH.value;
              dj(dM, "position:absolute;opacity:0;width:0;height:0;");
              const dS = document.createElement("div");
              dS.className = "pow-ed-tog " + (dH.value ? "on" : "off");
              const dT = document.createElement("div");
              dT.className = "pow-ed-dot";
              dS.appendChild(dT);
              dM.addEventListener("change", () => { dS.className = "pow-ed-tog " + (dM.checked ? "on" : "off"); dS.appendChild(dT); });
              dN.appendChild(dO);
              dN.appendChild(dP);
              dN.appendChild(dM);
              dN.appendChild(dS);
              dK.appendChild(dN);
            }
            else if (dH.type === "number") {
              const dU = document.createElement("div");
              dU.className = "pow-ed-label";
              const dV = document.createElement("span");
              dV.className = "pow-ed-icon";
              dV.innerHTML = "<i class=\"fas " + dI.icon + "\" style=\"pointer-events:none;\"></i>";
              const dW = document.createElement("span");
              dW.className = "pow-ed-label-text";
              dW.textContent = bs(dG);
              dW.textContent = dJ;
              const dX = document.createElement("span");
              dX.className = "pow-ed-num-bubble";
              dX.textContent = dH.value;
              dU.appendChild(dV);
              dU.appendChild(dW);
              dU.appendChild(dX);
              dK.appendChild(dU);
              dM = document.createElement("input");
              dM.type = "range";
              dM.id = "input-" + dG;
              dM.value = dH.value;
              dM.min = dH.min;
              dM.max = dH.max;
              dM.step = dH.step;
              dM.className = "pow-ed-slider";
              const dY = () => { const dZ = (parseFloat(dM.value) - dM.min) / (dM.max - dM.min) * 100; dM.style.setProperty("--pow-fill", dZ + "%"); dX.textContent = dM.value; };
              dY();
              dM.addEventListener("input", dY);
              dK.appendChild(dM);
              if (dI.desc) {
                const dZ = document.createElement("div");
                dZ.className = "pow-ed-meta";
                dZ.textContent = dI.desc;
                dK.appendChild(dZ);
              }
            }
            else if (dH.type === "array") {
              const e0 = document.createElement("div");
              e0.className = "pow-ed-label";
              const e1 = document.createElement("span");
              e1.className = "pow-ed-icon";
              e1.innerHTML = "<i class=\"fas " + dI.icon + "\" style=\"pointer-events:none;\"></i>";
              const e2 = document.createElement("span");
              e2.className = "pow-ed-label-text";
              e2.textContent = dJ;
              e0.appendChild(e1);
              e0.appendChild(e2);
              dK.appendChild(e0);
              dM = document.createElement("select");
              dM.id = "input-" + dG;
              dH.options.forEach(e4 => {
                const e5 = document.createElement("option"); e5.value = e4; e5.textContent = e4; if (e4 === dH.value)
                  e5.selected = true; dM.appendChild(e5);
              });
              dj(dM, "display:none;");
              dK.appendChild(dM);
              const e3 = document.createElement("div");
              e3.className = "pow-ed-chip-row";
              dH.options.forEach(e4 => { const e5 = document.createElement("div"); e5.className = "pow-ed-chip" + (e4 === dM.value ? " active" : ""); e5.dataset.val = e4; const e6 = String(e4).toLowerCase().split("_").map(e7 => e7.charAt(0).toUpperCase() + e7.slice(1)).join(" "); e5.textContent = e6; e5.addEventListener("click", () => { dM.value = e4; e3.querySelectorAll(".pow-ed-chip").forEach(e7 => e7.classList.remove("active")); e5.classList.add("active"); }); e3.appendChild(e5); });
              dK.appendChild(e3);
              if (dI.desc) {
                const e4 = document.createElement("div");
                e4.className = "pow-ed-meta";
                e4.textContent = dI.desc;
                dK.appendChild(e4);
              }
            }
            else {
              const e5 = dG.toLowerCase().includes("color") || dG.toLowerCase().includes("hex") || dG.toLowerCase().includes("accent") || dG.toLowerCase().includes("border");
              const e6 = document.createElement("div");
              e6.className = "pow-ed-label";
              const e7 = document.createElement("span");
              e7.className = "pow-ed-icon";
              e7.innerHTML = "<i class=\"fas " + dI.icon + "\" style=\"pointer-events:none;\"></i>";
              const e8 = document.createElement("span");
              e8.className = "pow-ed-label-text";
              e8.textContent = dJ;
              e6.appendChild(e7);
              e6.appendChild(e8);
              dK.appendChild(e6);
              if (e5) {
                const e9 = document.createElement("div");
                e9.className = "pow-ed-color-preview";
                const ea = document.createElement("div");
                ea.className = "pow-ed-swatch";
                const eb = document.createElement("div");
                eb.className = "pow-ed-color-info";
                const ec = document.createElement("div");
                ec.className = "pow-ed-color-hex";
                const ed = document.createElement("div");
                ed.className = "pow-ed-color-rgb";
                const ee = ek => {
                  try {
                    const el = ek.replace("#", "");
                    return [parseInt(el.slice(0, 2), 16), parseInt(el.slice(2, 4), 16), parseInt(el.slice(4, 6), 16)];
                  }
                  catch {
                    return [0, 0, 0];
                  }
                };
                const ef = ek => {
                  const el = (ek || "").replace("#", ""); if (/^[0-9a-f]{6}$/i.test(el)) {
                    ea.style.background = "#" + el;
                    ec.textContent = "#" + el.toUpperCase();
                    const [em, en, eo] = ee(el);
                    ed.textContent = "rgb(" + em + ", " + en + ", " + eo + ")";
                  }
                  else {
                    ea.style.background = "rgba(40,20,50,0.6)";
                    ec.textContent = "invalid";
                    ed.textContent = "\u2014";
                  }
                };
                eb.appendChild(ec);
                eb.appendChild(ed);
                e9.appendChild(ea);
                e9.appendChild(eb);
                dK.appendChild(e9);
                const eg = document.createElement("div");
                dj(eg, "display:flex;gap:8px;align-items:center;");
                dM = document.createElement("input");
                dM.type = "text";
                dM.id = "input-" + dG;
                dM.value = dH.value;
                dM.className = "pow-ed-input";
                dM.style.flex = "1";
                dM.placeholder = "hex code (e.g. c3b1e1)";
                eg.appendChild(dM);
                const eh = document.createElement("input");
                eh.type = "color";
                eh.value = "#" + ((dH.value || "").replace("#", "") || "c3b1e1");
                dj(eh, "width:42px;height:38px;border:1px solid rgba(200,120,190,0.3);border-radius:8px;cursor:pointer;padding:2px;background:rgba(20,10,35,0.6);flex-shrink:0;");
                eh.addEventListener("input", () => { dM.value = eh.value.replace("#", ""); ef(dM.value); });
                dM.addEventListener("input", () => {
                  if (/^[0-9a-f]{6}$/i.test(dM.value))
                    eh.value = "#" + dM.value; ef(dM.value);
                });
                eg.appendChild(eh);
                dK.appendChild(eg);
                const ei = ["c3b1e1", "e8a8d8", "9333ea", "ec4899", "06b6d4", "10b981", "f59e0b", "ef4444", "64748b"];
                const ej = document.createElement("div");
                dj(ej, "display:flex;gap:5px;margin-top:8px;flex-wrap:wrap;");
                ei.forEach(ek => { const el = document.createElement("div"); dj(el, "width:20px;height:20px;border-radius:5px;background:#" + ek + ";cursor:pointer;border:1px solid rgba(255,255,255,0.1);transition:transform .15s ease;"); el.onmouseenter = () => el.style.transform = "scale(1.18)"; el.onmouseleave = () => el.style.transform = ""; el.addEventListener("click", () => { dM.value = ek; eh.value = "#" + ek; ef(ek); }); ej.appendChild(el); });
                dK.appendChild(ej);
                ef(dH.value);
              }
              else {
                dM = document.createElement("input");
                dM.type = "text";
                dM.id = "input-" + dG;
                dM.value = dH.value;
                dM.className = "pow-ed-input";
                dK.appendChild(dM);
                if (dI.desc) {
                  const ek = document.createElement("div");
                  ek.className = "pow-ed-meta";
                  ek.textContent = dI.desc;
                  dK.appendChild(ek);
                }
              }
            }
            dz.appendChild(dK);
          } if (dn)
            dz.classList.add("pow-ed-locked"); c0.appendChild(dz); const dB = document.createElement("button"); dB.className = "pow-ed-save"; dB.innerHTML = dn ? "<span class=\"pow-ed-shine-bar\"></span><i class=\"fas fa-lock\" style=\"font-size:10px;pointer-events:none;\"></i><span style=\"pointer-events:none;\">Enable Beta Visuals First</span>" : "<span class=\"pow-ed-shine-bar\"></span><i class=\"fas fa-check\" style=\"font-size:10px;pointer-events:none;\"></i><span style=\"pointer-events:none;\">Save Changes</span>"; if (dn) {
              dB.classList.add("locked");
            } dB.addEventListener("click", () => {
              if (dn) {
                bH.betaVisuals.enabled = true;
                bz.set("settings", bH);
                ci.removeMenu();
                window.location.reload();
                return;
              } const el = !!(dm && dm.energyPulseSave && dm.energyPulseSave.value); if (el) {
                const em = Math.max(18, Math.min(100, dm.energyPulseStrength && dm.energyPulseStrength.value || 70));
                dB.classList.remove("pow-beta-pulse");
                dB.style.boxShadow = "0 6px 20px rgba(200,90,180," + Math.min(0.95, 0.25 + em / 120).toFixed(2) + "), 0 0 28px rgba(200,90,180," + Math.min(0.7, 0.12 + em / 170).toFixed(2) + ")";
                void dB.offsetWidth;
                dB.classList.add("pow-beta-pulse");
                setTimeout(() => { dg(dt()); }, 180);
                return;
              } dg(dt());
            }); c0.appendChild(dB);
        }
      }); const cj = () => {
        const de = g.localStorage.removeItem; g.localStorage.removeItem = function(df) {
          if (df === "um_token") {
            const dg = bp(localStorage.getItem("um_token"));
            if (dg) {
              let dh = bz.get("accounts", {});
              dh[dg.uid] = localStorage.getItem("um_token") + "=sep=" + localStorage.getItem("um_refresh_token");
              bz.set("accounts", dh);
            }
          } return de.apply(this, arguments);
        };
      }; const ck = () => {
        const de = unsafeWindow.XMLHttpRequest; unsafeWindow.XMLHttpRequest = function() {
          const df = new de(); const dg = df.open; const dh = df.send; df.send = function(di) {
            df.addEventListener("load", () => {
              if (df.readyState !== 4 || df.status !== 200 || !df.responseText)
                return; try {
                  const dj = this._url || "";
                  const dk = dj.split("?")[0];
                  if (dj.includes("/api/lobby")) {
                    let dm = JSON.parse(df.responseText);
                    dm.premiumLobby = true;
                    dm.forcePremium = true;
                    if (dm.users) {
                      dm.users.forEach(dn => { dn.isPaid = true; dn.isPrivileged = true; dn.permissions = bo(dn.permissions); });
                    }
                    c4.lobbyData = dm;
                    if (dm.users?.length >= 2)
                      c4._partySnapshot = new Set(dm.users.map(dn => String(dn.userId)));
                    Object.defineProperty(df, "responseText", { "writable": true, "value": JSON.stringify(dm) });
                  }
                  if (dj.includes("/api/matchmaking/live/"))
                    c4.matchmakingData = JSON.parse(df.responseText);
                  if (dj.includes("/api/pre-match/"))
                    c4.preMatchData = JSON.parse(df.responseText);
                  const dl = bq();
                  if (dl && dk.endsWith("/api/user/" + dl + "/full")) {
                    let dn = JSON.parse(df.responseText);
                    const dp = { ...dn };
                    c4.currentUserData = dp;
                    dn.isPaid = true;
                    dn.isPrivileged = true;
                    dn.permissions = bo(dn.permissions);
                    if (dn.user) {
                      dn.user.isPaid = true;
                      dn.user.isPrivileged = true;
                      dn.user.permissions = bo(dn.user.permissions);
                    }
                    if (dn.userWrapper) {
                      dn.userWrapper.isPaid = true;
                      dn.userWrapper.isPrivileged = true;
                      dn.userWrapper.permissions = bo(dn.userWrapper.permissions);
                    }
                    if (bH.profileModifiers?.enabled) {
                      const { verifiedName: dq, border: dr, role: ds } = bH.profileModifiers.subsettings;
                      if (dq?.value?.length > 0) {
                        dn.verified = dq.value;
                        dn.user && (dn.user.verified = dq.value);
                        dn.userWrapper && (dn.userWrapper.verified = dq.value);
                      }
                      if (dr?.value !== "NONE") {
                        const dt = bk[dr.value];
                        if (dt) {
                          dn.avatarBorderId = dt;
                          dn.user && (dn.user.avatarBorderId = dt, dn.user.ownsAvatarBorder = true);
                          dn.userWrapper && (dn.userWrapper.avatarBorderId = dt, dn.userWrapper.ownsAvatarBorder = true);
                        }
                      }
                      if (ds?.value !== "NONE") {
                        const du = bj[ds.value];
                        if (du) {
                          dn.roles = [du];
                          dn.user && (dn.user.roles = [du]);
                          dn.userWrapper && (dn.userWrapper.roles = [du]);
                        }
                      }
                    }
                    Object.defineProperty(df, "responseText", { "writable": true, "value": JSON.stringify(dn) });
                  }
                  if (dl && dk.endsWith("/api/user/" + dl)) {
                    let dv = JSON.parse(df.responseText);
                    dv.isPaid = true;
                    dv.isPrivileged = true;
                    dv.permissions = bo(dv.permissions);
                    if (dv.user) {
                      dv.user.isPaid = true;
                      dv.user.isPrivileged = true;
                      dv.user.permissions = bo(dv.user.permissions);
                    }
                    if (dv.userWrapper) {
                      dv.userWrapper.isPaid = true;
                      dv.userWrapper.isPrivileged = true;
                      dv.userWrapper.permissions = bo(dv.userWrapper.permissions);
                    }
                    if (bH.profileModifiers?.enabled) {
                      const { verifiedName: dw, border: dx, role: dy } = bH.profileModifiers.subsettings;
                      if (dw?.value?.length > 0) {
                        dv.verified = dw.value;
                        dv.user && (dv.user.verified = dw.value);
                      }
                      if (dx?.value !== "NONE") {
                        const dz = bk[dx.value];
                        if (dz) {
                          dv.avatarBorderId = dz;
                          dv.user && (dv.user.avatarBorderId = dz, dv.user.ownsAvatarBorder = true);
                        }
                      }
                      if (dy?.value !== "NONE") {
                        const dA = bj[dy.value];
                        if (dA) {
                          dv.roles = [dA];
                          dv.user && (dv.user.roles = [dA]);
                        }
                      }
                    }
                    Object.defineProperty(df, "responseText", { "writable": true, "value": JSON.stringify(dv) });
                  }
                  if (bH.trueStatus?.enabled && dk.endsWith("/api/user/list/online/full")) {
                    const dB = JSON.parse(df.responseText);
                    dB.invisible = 0;
                    dB.userList?.forEach(dC => dC.public = true);
                    Object.defineProperty(df, "responseText", { "writable": true, "value": JSON.stringify(dB) });
                  }
                }
              catch { }
            }); dh.apply(df, arguments);
          }; df.open = function(di, dj) {
            this._url = dj; const dk = df.onreadystatechange; df.onreadystatechange = function() {
              if (df.readyState === 1) {
                if (bH.stealthStalking?.enabled && window.location.pathname.startsWith("/user/")) {
                  try {
                    const dl = localStorage.getItem("um_token");
                    if (dl) {
                      const dm = String(JSON.parse(atob(dl.split(".")[1]))["unmatched.UserId"]);
                      const dn = window.location.pathname.match(/\/user\/(\d+)/);
                      if (dn && dn[1] !== dm) {
                        const dp = dn[1];
                        if (dj && dj.includes("/api/user/" + dp)) {
                          df.setRequestHeader("Authorization", "");
                        }
                      }
                    }
                  }
                  catch { }
                }
              } if (dk)
                dk.apply(this, arguments);
            }; return dg.apply(df, arguments);
          }; return df;
        };
      }; const cl = () => {
        const de = unsafeWindow.fetch; if (!de || de._gsPatched)
          return; const df = async function(dg, dh) {
            const di = typeof dg === "string" ? dg : dg instanceof URL ? dg.toString() : dg && dg.url || ""; const dj = di.split("?")[0]; if (window.location.hostname === "localhost" && di.includes("/api/")) {
              const dl = di.startsWith("http") ? di.replace(/https?:\/\/localhost:3000/, "https://unmatched.gg") : "https://unmatched.gg" + di;
              return new Promise((dm, dn) => {
                const dp = {}; if (dh && dh.headers) {
                  if (dh.headers instanceof Headers) {
                    dh.headers.forEach((dq, dr) => dp[dr] = dq);
                  }
                  else {
                    Object.assign(dp, dh.headers);
                  }
                } GM_xmlhttpRequest({
                  "method": dh?.method || "GET", "url": dl, "headers": dp, "data": dh?.body, "onload": async function(dq) {
                    const dr = new Headers(); const ds = dq.responseHeaders.split("\r\n"); ds.forEach(du => {
                      const dv = du.split(": "); if (dv.length >= 2) {
                        dr.append(dv[0], dv.slice(1).join(": "));
                      }
                    }); const dt = new Response(dq.responseText, { "status": dq.status, "statusText": dq.statusText, "headers": dr }); if (dq.status >= 200 && dq.status < 300) {
                      try {
                        const du = bq();
                        const dv = async (dw) => {
                          let dx; try {
                            dx = JSON.parse(dq.responseText);
                          }
                            catch {
                              return dt;
                            } try {
                              dw(dx);
                            }
                          catch { } return new Response(JSON.stringify(dx), { "status": dq.status, "statusText": dq.statusText, "headers": dr });
                        };
                        if (di.includes("/api/lobby")) {
                          dm(await dv(dw => {
                            dw.premiumLobby = true; dw.forcePremium = true; if (dw.users) {
                              dw.users.forEach(dx => { dx.isPaid = true; dx.isPrivileged = true; dx.permissions = bo(dx.permissions); });
                            } c4.lobbyData = dw; if (dw.users?.length >= 2)
                              c4._partySnapshot = new Set(dw.users.map(dx => String(dx.userId)));
                          }));
                          return;
                        }
                        if (du && dj.endsWith("/api/user/" + du + "/full")) {
                          dm(await dv(dw => {
                            c4.currentUserData = { ...dw }; dw.isPaid = true; dw.isPrivileged = true; dw.permissions = bo(dw.permissions); if (dw.user) {
                              dw.user.isPaid = true;
                              dw.user.isPrivileged = true;
                              dw.user.permissions = bo(dw.user.permissions);
                            } if (dw.userWrapper) {
                              dw.userWrapper.isPaid = true;
                              dw.userWrapper.isPrivileged = true;
                              dw.userWrapper.permissions = bo(dw.userWrapper.permissions);
                            }
                          }));
                          return;
                        }
                        if (du && dj.endsWith("/api/user/" + du)) {
                          dm(await dv(dw => {
                            dw.isPaid = true; dw.isPrivileged = true; dw.permissions = bo(dw.permissions); if (dw.user) {
                              dw.user.isPaid = true;
                              dw.user.isPrivileged = true;
                              dw.user.permissions = bo(dw.user.permissions);
                            } if (dw.userWrapper) {
                              dw.userWrapper.isPaid = true;
                              dw.userWrapper.isPrivileged = true;
                              dw.userWrapper.permissions = bo(dw.userWrapper.permissions);
                            }
                          }));
                          return;
                        }
                      }
                      catch (dw) { }
                    } dm(dt);
                  }, "onerror": function(dq) { dn(new Error("GM Network Error")); }
                });
              });
            } if (bH.stealthStalking?.enabled && window.location.pathname.startsWith("/user/")) {
              try {
                const dm = localStorage.getItem("um_token");
                if (dm) {
                  const dn = String(JSON.parse(atob(dm.split(".")[1]))["unmatched.UserId"]);
                  const dp = window.location.pathname.match(/\/user\/(\d+)/);
                  if (dp && dp[1] !== dn && di.includes("/api/user/" + dp[1])) {
                    dh = dh || {};
                    const dq = new Headers(dh.headers || typeof dg !== "string" && dg.headers || {});
                    dq.delete("authorization");
                    dq.delete("Authorization");
                    dh.headers = dq;
                  }
                }
              }
              catch { }
            } const dk = await de.call(this, dg, dh); try {
              if (!dk.ok)
                return dk;
              const dr = bq();
              const ds = async (dt) => {
                const du = await dk.clone().text(); let dv; try {
                  dv = JSON.parse(du);
                }
                  catch {
                    return dk;
                  } try {
                    dt(dv);
                  }
                catch { } return new Response(JSON.stringify(dv), { "status": dk.status, "statusText": dk.statusText, "headers": dk.headers });
              };
              if (di.includes("/api/lobby")) {
                return await ds(dt => {
                  dt.premiumLobby = true; dt.forcePremium = true; if (dt.users) {
                    dt.users.forEach(du => { du.isPaid = true; du.isPrivileged = true; du.permissions = bo(du.permissions); });
                  } c4.lobbyData = dt; if (dt.users?.length >= 2)
                    c4._partySnapshot = new Set(dt.users.map(du => String(du.userId)));
                });
              }
              else if (di.includes("/api/matchmaking/live/")) {
                dk.clone().json().then(dt => c4.matchmakingData = dt).catch(() => { });
              }
              else if (di.includes("/api/pre-match/")) {
                dk.clone().json().then(dt => c4.preMatchData = dt).catch(() => { });
              }
              if (dr && dj.endsWith("/api/user/" + dr + "/full")) {
                return await ds(dt => {
                  c4.currentUserData = { ...dt }; dt.isPaid = true; dt.isPrivileged = true; dt.permissions = bo(dt.permissions); if (dt.user) {
                    dt.user.isPaid = true;
                    dt.user.isPrivileged = true;
                    dt.user.permissions = bo(dt.user.permissions);
                  } if (dt.userWrapper) {
                    dt.userWrapper.isPaid = true;
                    dt.userWrapper.isPrivileged = true;
                    dt.userWrapper.permissions = bo(dt.userWrapper.permissions);
                  } if (bH.profileModifiers?.enabled) {
                    const { verifiedName: du, border: dv, role: dw } = bH.profileModifiers.subsettings;
                    if (du?.value?.length > 0) {
                      dt.verified = du.value;
                      dt.user && (dt.user.verified = du.value);
                      dt.userWrapper && (dt.userWrapper.verified = du.value);
                    }
                    if (dv?.value !== "NONE") {
                      const dx = bk[dv.value];
                      if (dx) {
                        dt.avatarBorderId = dx;
                        dt.user && (dt.user.avatarBorderId = dx, dt.user.ownsAvatarBorder = true);
                        dt.userWrapper && (dt.userWrapper.avatarBorderId = dx, dt.userWrapper.ownsAvatarBorder = true);
                      }
                    }
                    if (dw?.value !== "NONE") {
                      const dy = bj[dw.value];
                      if (dy) {
                        dt.roles = [dy];
                        dt.user && (dt.user.roles = [dy]);
                        dt.userWrapper && (dt.userWrapper.roles = [dy]);
                      }
                    }
                  }
                });
              }
              if (dr && dj.endsWith("/api/user/" + dr)) {
                return await ds(dt => {
                  dt.isPaid = true; dt.isPrivileged = true; dt.permissions = bo(dt.permissions); if (dt.user) {
                    dt.user.isPaid = true;
                    dt.user.isPrivileged = true;
                    dt.user.permissions = bo(dt.user.permissions);
                  } if (dt.userWrapper) {
                    dt.userWrapper.isPaid = true;
                    dt.userWrapper.isPrivileged = true;
                    dt.userWrapper.permissions = bo(dt.userWrapper.permissions);
                  } if (bH.profileModifiers?.enabled) {
                    const { verifiedName: du, border: dv, role: dw } = bH.profileModifiers.subsettings;
                    if (du?.value?.length > 0) {
                      dt.verified = du.value;
                      dt.user && (dt.user.verified = du.value);
                    }
                    if (dv?.value !== "NONE") {
                      const dx = bk[dv.value];
                      if (dx) {
                        dt.avatarBorderId = dx;
                        dt.user && (dt.user.avatarBorderId = dx, dt.user.ownsAvatarBorder = true);
                      }
                    }
                    if (dw?.value !== "NONE") {
                      const dy = bj[dw.value];
                      if (dy) {
                        dt.roles = [dy];
                        dt.user && (dt.user.roles = [dy]);
                      }
                    }
                  }
                });
              }
              if (bH.trueStatus?.enabled && dj.endsWith("/api/user/list/online/full")) {
                return await ds(dt => { dt.invisible = 0; dt.userList?.forEach(du => du.public = true); });
              }
            }
            catch { } return dk;
          }; df._gsPatched = true; unsafeWindow.fetch = df;
      }; const cm = () => {
        let de = 0; let df = 0; let dg = null; let dh = []; let di = null; let dj = null; let dk = null; let dl = 0; const dm = new Set(); const dn = new Map(); const dp = new Map(); function dq(dM) {
          if (typeof dM !== "string")
            return []; const dN = dM.split(bZ); dN.pop(); return dN;
        } function dr(dM) {
          try {
            if (!dM)
              return false;
            const dN = dM.getBoundingClientRect();
            const dO = getComputedStyle(dM);
            return dN.width > 20 && dN.height > 20 && dO.display !== "none" && dO.visibility !== "hidden";
          }
          catch {
            return false;
          }
        } function ds() {
          const dM = document.getElementById("root") || document.body || document.documentElement; const dN = document.querySelector("[class=\"[background-size:100%_100%] bg-center bg-no-repeat mx-auto mt-32 mb-auto w-[25em] h-[13em] rounded-lg\"]"); if (dr(dN))
            return { "el": dN, "kind": "match-card" }; const dO = Array.from(document.querySelectorAll("[role=\"dialog\"], [data-radix-dialog-content]")); const dP = dO.find(dS => { const dT = (dS.textContent || "").replace(/\s+/g, " ").trim(); return dr(dS) && /(match found|accept|ready|принять|матч найден)/i.test(dT); }); if (dP)
            return { "el": dP, "kind": "dialog" }; const dQ = Array.from(document.querySelectorAll("[class*=\"fixed\"], [class*=\"modal\"], main [class*=\"rounded-lg\"]")); const dR = dQ.find(dS => { const dT = (dS.textContent || "").replace(/\s+/g, " ").trim(); return dr(dS) && /(match found|accept|ready|принять|матч найден)/i.test(dT); }); if (dR)
            return { "el": dR, "kind": "generic" }; return { "el": dM, "kind": "fallback" };
        } function dt() {
          if (dk)
            clearInterval(dk); dl = 0; dk = setInterval(() => {
              if (!di)
                return; const dM = ds(); if (!dM || dM.kind === "fallback") {
                  dl++;
                  if (dl >= 4)
                    dz();
                  return;
                } dl = 0; dv(di);
            }, 500);
        } function du() {
          if (dk) {
            clearInterval(dk);
            dk = null;
          } dl = 0;
        } function dv(dM) {
          const dN = document.getElementById("root") || document.body || document.documentElement; const dO = () => {
            const dQ = ds(); const dR = dQ && dQ.el; const dS = dQ && dQ.kind; if (!dR || !dM)
              return false; if (dS === "fallback") {
                if (dM.parentElement !== (document.body || dN)) {
                  if (dM.parentElement)
                    dM.parentElement.removeChild(dM);
                  dM.style.position = "fixed";
                  dM.style.left = "50%";
                  dM.style.top = "calc(50% + 110px)";
                  dM.style.transform = "translateX(-50%)";
                  dM.style.zIndex = "2147483647";
                  dM.style.width = "min(430px, calc(100vw - 32px))";
                  dM.style.marginTop = "0";
                  (document.body || dN).appendChild(dM);
                }
                return true;
              } try {
                if (getComputedStyle(dR).position === "static") {
                  dR.style.position = "relative";
                }
                dR.style.overflow = "visible";
              }
            catch (dU) { } const dT = dS === "match-card"; if (dM.parentElement !== dR) {
              if (dM.parentElement)
                dM.parentElement.removeChild(dM);
              dR.appendChild(dM);
            } if (dT) {
              dR.style.overflow = "visible";
              dR.style.zIndex = "2147483647";
              dM.style.position = "absolute";
              dM.style.left = "50%";
              dM.style.top = "calc(100% + 10px)";
              dM.style.transform = "translateX(-50%)";
              dM.style.width = "100%";
              dM.style.margin = "0";
              dM.style.zIndex = "2147483647";
            }
            else {
              dM.style.position = "relative";
              dM.style.left = "";
              dM.style.top = "";
              dM.style.transform = "";
              dM.style.width = "100%";
              dM.style.marginTop = "10px";
              dM.style.zIndex = "2147483647";
            } return true;
          }; if (dO())
            return; const dP = new MutationObserver((dQ, dR) => {
              if (dO())
                dR.disconnect();
            }); dP.observe(dN, { "childList": true, "subtree": true }); setTimeout(() => {
              try {
                dP.disconnect();
              }
              catch (dQ) { } dO();
            }, 15000);
        } function dw(dM) {
          const dN = document.getElementById("pow-accept-block"); if (dN)
            dN.remove(); const dO = document.createElement("div"); dO.id = "pow-accept-block"; dO.className = "bg-background/75 border border-white/30 rounded-lg"; const dP = document.createElement("div"); dP.className = "flex flex-col bg-gradient-to-br from-background/25 to-primary/5 rounded-lg text-popover-foreground w-full h-full p-4 backdrop-blur-[2px]"; dO.appendChild(dP); dg = dP; di = dO; return dO;
        } async function dx(dM, dN = false) {
          if (!bH.acceptRevealer.enabled || !dM)
            return; dM = String(dM); if (dh.map(String).includes(dM))
            return; dh.push(dM); if (!dg) {
              if (di)
                dv(di);
              if (!dg)
                return;
            } const dO = document.createElement("div"); dO.setAttribute("data-pow-accept-user", dM); dO.innerHTML = "<span style=\"color:#a3a3a3;\">Loading #" + r(dM) + "...</span>"; dg.appendChild(dO); try {
              const [dP, dQ] = await Promise.all([br.getUserById(dM).catch(() => null), br.getUserStatsById(dM).catch(() => [])]);
              if (!dP || !dP.user) {
                dO.innerHTML = "<span style=\"color:#ff9b9b;\">Could not load #" + r(dM) + "</span>";
                return;
              }
              const dR = Array.isArray(dQ) ? dQ : [];
              const dS = dR.find(e7 => e7.gamemodeId == c4.announceMatchData.gamemodeInfo?.id) || {};
              const dT = dS?.level ?? 0;
              const dU = dS?.wins ?? 0;
              const dV = dS?.losses ?? 0;
              const dW = dS?.draws ?? 0;
              const dX = dU + dV + dW;
              const dY = Math.round(dX > 0 ? dU / dX * 100 : 0);
              const dZ = document.createElement("span");
              dZ.style.cssText = "display:inline-flex;align-items:center;gap:3px;";
              const e0 = () => { const e7 = document.createElement("span"); e7.style.color = "#a3a3a3"; e7.textContent = " - "; return e7; };
              const e1 = document.createElement("img");
              e1.src = "https://" + window.location.host + "/assets/levels/new/" + dT + ".png";
              e1.style.cssText = "width:20px;height:20px;object-fit:contain;vertical-align:middle;flex-shrink:0;";
              e1.onerror = () => { e1.style.display = "none"; };
              const e2 = document.createElement("span");
              e2.style.color = "#FFFFFF";
              e2.innerHTML = dU + "<span style=\"color: #a3a3a3\">/</span>" + dX + " (" + dY + "%)";
              [e0(), e1, e0(), e2].forEach(e7 => dZ.appendChild(e7));
              const e3 = { "clickable": true, "opensNewTab": true };
              const e4 = bR(dP.user, e3);
              const e5 = document.createElement("img");
              e5.src = dP.user.avatar ? "https://" + window.location.host + "/api/" + dP.user.avatar : "https://" + window.location.host + "/api/avatars/user/default.png";
              e5.style.cssText = "width:20px;height:20px;border-radius:3px;object-fit:cover;flex-shrink:0;vertical-align:middle;border:1.5px solid var(--pow-accent, #e8a8d8);box-sizing:border-box;";
              e5.onerror = () => { e5.src = "https://" + window.location.host + "/api/avatars/user/default.png"; };
              e4.appendChild(e5);
              if (dN) {
                const e7 = document.createElement("span");
                e7.textContent = "YOU";
                e7.style.cssText = "font-size:10px;color:var(--pow-accent,#e8a8d8);border:1px solid rgba(232,168,216,.35);border-radius:999px;padding:1px 5px;flex-shrink:0;";
                e4.appendChild(e7);
              }
              const e6 = document.createElement("img");
              e6.src = "https://" + window.location.host + "/assets/ranks/csgo/" + (dS?.rank ?? 0) + ".png";
              e6.style.cssText = "width:20px;height:20px;object-fit:contain;flex-shrink:0;vertical-align:middle;";
              e6.onerror = () => { e6.style.display = "none"; };
              e4.appendChild(e6);
              e4.appendChild(dZ);
              dO.replaceWith(e4);
              bS(e4, dM);
            }
          catch (e8) {
            dO.innerHTML = "<span style=\"color:#ff9b9b;\">Reveal error #" + r(dM) + "</span>";
          }
        } function dy(dM, dN, dO) {
          c4.announceMatchData = { "matchId": dM, "playerCount": dN, "game": dO, "gamemodeInfo": br.getGamemodeByPlayers(dO, dN) }; if (!bH.acceptRevealer.enabled)
            return; if (dj !== dM || !dg || !di) {
              dj = dM;
              dh = [];
              dw(dM);
            } dv(di); dt(); const dP = bq(); if (dP)
            setTimeout(() => dx(dP, true), 0);
        } function dz() {
          du(); c4.announceMatchData = {}; c4.matchData = {}; c4.preMatchData = {}; const dM = document.getElementById("pow-accept-block"); if (dM)
            dM.remove(); dg = null; dh = []; di = null; dj = null;
        } function dA() { const dM = window.location.pathname; return dM.includes("/veto") || dM.startsWith("/pre-match/"); } function dB() { const dM = window.location.pathname.match(/\/(?:pre-match|veto)\/([a-f0-9-]{36})/i); return dM ? dM[1] : c4.preMatchData && c4.preMatchData.matchId || ""; } function dC(dM) { return String(dM || "").toLowerCase().replace(/[^a-zа-яё0-9]+/gi, ""); } function dD(dM) { const dN = dC(dM); const dO = { "auto": ["auto"], "germany": ["germany", "german", "de", "deu", "deutschland", "frankfurt", "\u0433\u0435\u0440\u043C\u0430\u043D\u0438\u044F"], "poland": ["poland", "polish", "pl", "pol", "warsaw", "\u043F\u043E\u043B\u044C\u0448\u0430"], "russia": ["russia", "russian", "ru", "rus", "moscow", "\u043C\u043E\u0441\u043A\u0432\u0430", "\u0440\u043E\u0441\u0441\u0438\u044F"] }; return dO[dN] || [dN]; } function dE(dM) { const dN = dC(dM); const dO = ["Germany", "Poland", "Russia"]; return dO.find(dP => dD(dP).some(dQ => dN.includes(dC(dQ)))) || ""; } function dF(dM) {
          const dN = String(dM && (dM.currentSrc || dM.src || dM.getAttribute("src")) || "").toLowerCase(); if (!dN.includes("/assets/countries/") && !dN.includes("/assets/flags/"))
            return ""; const dO = (dN.split("/").pop() || "").split(/[?#]/)[0].replace(/\.(png|jpg|jpeg|webp|svg)$/i, ""); return dE(dO);
        } function dG() {
          if (!dA())
            return []; const dM = document.body && document.body.textContent || ""; if (!/Select a server/i.test(dM) && !/server/i.test(dM))
            return []; const dN = dT => {
              try {
                const dU = dT.getBoundingClientRect();
                const dV = getComputedStyle(dT);
                return dU.width > 20 && dU.height > 20 && dV.display !== "none" && dV.visibility !== "hidden" && dV.pointerEvents !== "none";
              }
              catch {
                return false;
              }
            }; const dO = Array.from(document.querySelectorAll("main,section,[role=\"dialog\"],div")); const dP = dO.find(dT => dN(dT) && /Select a server/i.test(dT.textContent || "")) || document.body; const dQ = new Set(); const dR = []; const dS = (dT, dU) => {
              if (!dT || !dN(dT))
                return; if (dQ.has(dT))
                return; dQ.add(dT); const dV = (dT.innerText || dT.textContent || "").replace(/\s+/g, " ").trim(); const dW = dU || dE(dV); if (!dW && dV.length > 40)
                return; if (!dW && !/server/i.test(dV))
                return; dR.push({ "el": dT, "country": dW, "text": dV });
            }; dP.querySelectorAll("img").forEach(dT => {
              const dU = dF(dT); if (!dU)
                return; const dV = dT.closest("button,[role=\"button\"],[class*=\"cursor-pointer\"],[class*=\"rounded\"]") || dT.parentElement; dS(dV, dU);
            }); dP.querySelectorAll("button,[role=\"button\"],[class*=\"cursor-pointer\"]").forEach(dT => { dS(dT, ""); }); return dR;
        } function dH(dM) {
          if (!Array.isArray(dM) || !dM.length)
            return null; const dN = bH.autoServerVote?.subsettings?.preferredServer?.value || "AUTO"; if (dN !== "AUTO") {
              const dO = dD(dN).map(dC);
              const dP = dM.find(dQ => { const dR = dC((dQ.country || "") + " " + (dQ.text || "")); return dO.some(dS => dR.includes(dS)); });
              if (dP)
                return dP;
            } return dM.find(dQ => dQ.country) || dM[0];
        } async function dI(dM = "", dN = 0) {
          if (!bH.autoServerVote?.enabled || !dA())
            return false; const dO = dM || dB() || window.location.pathname; const dP = bH.autoServerVote?.subsettings?.preferredServer?.value || "AUTO"; const dQ = String(dO) + "|" + dP; const dR = Date.now(); for (const [dU, dV] of dn) {
              if (dR - dV > 90000)
                dn.delete(dU);
            } if (dn.has(dQ))
            return true; const dS = dG(); const dT = dH(dS); if (!dT) {
              if (dN < 24)
                setTimeout(() => dI(dM, dN + 1), 500);
              return false;
            } dn.set(dQ, dR); try {
              dT.el.click();
              j("Auto Server Veto: " + r(dT.country || dP), 2500);
              return true;
            }
          catch {
            dn.delete(dQ);
            return false;
          }
        } async function dJ(dM) {
          const dN = dq(dM); for (const dO of dN) {
            let dP;
            try {
              dP = JSON.parse(dO);
            }
            catch {
              continue;
            }
            if (dP.type !== 1)
              continue;
            switch (dP.target) {
              case "VoteServer": {
                if (di)
                  dz();
                const [dQ, dR, dS] = dP.arguments || [];
                if (!dQ || !dR || !dS)
                  break;
                const dT = String(dQ) + "|" + String(dR) + "|" + String(dS);
                const dU = Date.now();
                for (const [dW, dX] of dp) {
                  if (dU - dX > 10000)
                    dp.delete(dW);
                }
                if (dp.has(dT))
                  break;
                dp.set(dT, dU);
                if (!c4.preMatchData?.matchId || c4.preMatchData.matchId !== dQ) {
                  try {
                    const dY = await br.getPreMatchById(dQ);
                    if (dY)
                      c4.preMatchData = dY;
                  }
                  catch { }
                }
                setTimeout(() => dI(dQ), 350);
                const dV = c4.preMatchData?.servers?.find(dZ => dZ.serverId === dR);
                if (dV) {
                  br.getUserById(dS).then(dZ => {
                    if (!dZ || !dZ.user)
                      return; const e0 = getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim() || "#e8a8d8"; j("<span style=\"font-weight:700;color:" + e0 + ";\">" + r(dZ.user.username) + "</span> <span style=\"color:rgba(240,216,245,0.6);\">voted for</span> <span style=\"font-weight:700;color:#a8dadc;\">" + r(dV.country) + "</span>", 6000);
                  }).catch(() => { });
                }
                break;
              }
              case "AnnounceMatch": {
                const [dZ, e0, e1] = dP.arguments || [];
                if (!dZ)
                  break;
                ci.removeMenu();
                dy(dZ, e0, e1);
                if (bH.autoAccept.enabled && !dm.has(dZ)) {
                  dm.add(dZ);
                  b9(dZ, c1);
                }
                setTimeout(() => dI(dZ), 700);
                break;
              }
              case "AcceptMatch": {
                const [e2, e3] = dP.arguments || [];
                if (!e3)
                  break;
                if (e2 && (!dj || dj !== e2)) {
                  dj = e2;
                  if (bH.acceptRevealer.enabled && (!dg || !di))
                    dw(e2);
                  if (di)
                    dv(di);
                }
                await dx(e3, String(e3) === String(bq()));
                break;
              }
              case "ClearAnnouncedMatch": {
                dz();
                break;
              }
            }
          }
        } const dK = Object.getOwnPropertyDescriptor(WebSocket.prototype, "onmessage"); if (dK && dK.set && !WebSocket.prototype._powOnMessagePatched) {
          Object.defineProperty(WebSocket.prototype, "onmessage", {
            "set": function(dM) {
              c1 = this; const dN = async function(dO) {
                try {
                  await dJ(dO.data);
                }
                catch { } if (dM)
                  dM.call(this, dO);
              }; dK.set.call(this, dN);
            }, "get": function() { return dK.get.call(this); }
          });
          WebSocket.prototype._powOnMessagePatched = true;
        } const dL = WebSocket.prototype.send; if (!WebSocket.prototype._powSendPatched) {
          WebSocket.prototype.send = function(dM) {
            c1 = this; if (!this._powMsgHooked) {
              this._powMsgHooked = true;
              this.addEventListener("message", async (dP) => {
                try {
                  await dJ(dP.data);
                }
                catch { }
              });
            } if (typeof dM !== "string")
              return dL.apply(this, arguments); let dN = []; const dO = dq(dM); for (const dP of dO) {
                let dQ;
                try {
                  dQ = JSON.parse(dP);
                }
                catch {
                  dN.push(dP);
                  continue;
                }
                if (dQ.invocationId !== undefined) {
                  let dR = parseInt(dQ.invocationId);
                  if (dR < de) {
                    df = 0;
                    de = 0;
                  }
                  if (dR === -1) {
                    df++;
                  }
                  else {
                    de = dR;
                  }
                  dQ.invocationId = (de + df).toString();
                }
                dN.push(JSON.stringify(dQ));
              } return dL.apply(this, [dN.join(bZ) + bZ]);
          };
          WebSocket.prototype._powSendPatched = true;
        } setInterval(() => {
          try {
            dI();
          }
          catch { }
        }, 1000);
      }; async function cn(de) {
        const df = Object.keys(de); const dg = []; for (let dh = 0; dh < df.length; dh += 3) {
          const di = df.slice(dh, dh + 3);
          const dj = await Promise.all(di.map(dk => Promise.all([br.getUserById(dk).catch(() => null), br.getUserStatsById(dk).catch(() => null)])));
          dg.push(...dj);
          if (dh + 3 < df.length) {
            await new Promise(dk => setTimeout(dk, 250));
          }
        } return dg.map(([dk, dl], dm) => {
          if (!dk || !dk.user)
            return { "username": "#" + df[dm], "usernameStyle": "color:#fff", "note": "Could not load", "noteStyle": "color:#eb4034", "res": { "user": { "userId": df[dm], "username": "#" + df[dm], "avatar": null } }, "level": 0, "winStreak": 0 }; const dn = bH.streamerMode && bH.streamerMode.enabled ? aw() : r(dk.user?.username) || "UNKNOWN"; let dp = "", dq = ""; if (dk.bans?.length > 0) {
              dp = dk.bans[0].permanent ? "Permanently banned" : "Temporarily banned";
              dq = "color:#eb4034";
            }
          else if (dk.user.username === "Deleted User #" + dk.user.userId) {
            dp = "Deleted account";
            dq = "color:#eb4034";
          }
          else if (!dk.steamId) {
            dp = "Steam not linked";
            dq = "color:#34d8eb";
          } let dr = 0, ds = 0; const dt = (du, dv = 0) => {
            if (!du || typeof du !== "object" || dv > 4)
              return; if (Array.isArray(du)) {
                du.forEach(dy => dt(dy, dv + 1));
                return;
              } const dw = Number(du.level ?? du.lvl ?? du.accountLevel ?? 0) || 0; if (dw > dr)
              dr = dw; const dx = Number(du.winStreak ?? du.currentWinStreak ?? du.streak ?? du.winningStreak ?? du.currentStreak ?? 0) || 0; if (dx > ds)
              ds = dx; for (const dy in du) {
                const dz = du[dy];
                if (dz && typeof dz === "object")
                  dt(dz, dv + 1);
              }
          }; dt(dl); dt(dk); return { "username": dn, "usernameStyle": bW(dk.user), "note": dp, "noteStyle": dq, "res": dk, "level": dr, "winStreak": ds };
        });
      } const co = de => { const df = new MutationObserver((dh, di) => { de(di, dh); }); const dg = { "childList": true, "subtree": true }; df.observe(document.body, dg); }; const cp = { "avatarBorderId": null, "ALPHA": "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", "ALPHANUMERIC": "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ01234567890", "ALPHANUMERIC_EXTENDED": "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ01234567890" }; const cq = cp; const cr = (de = 10, df = cq.ALPHANUMERIC_EXTENDED) => { const dg = { "length": de }; return Array.from(dg, () => df.charAt(Math.floor(Math.random() * df.length))).join(""); }; const cs = () => {
        const de = dk => {
          let dl = 0; for (let dm = 0; dm < dk.length; dm++) {
            const dn = dk.charCodeAt(dm);
            dl = (dl << 5) - dl + dn;
            dl = dl & dl;
          } return dl;
        }; const df = de(btoa(cr(25))); const dg = { "length": 4372 }; const dh = Array.from(dg, () => Math.random() < 0.5 ? "0" : "1").join(""); const di = ["ANGLE (NVIDIA, NVIDIA GeForce RTX 3060 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (NVIDIA, NVIDIA GeForce RTX 3070 Ti Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (NVIDIA, NVIDIA GeForce RTX 4060 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (NVIDIA, NVIDIA GeForce RTX 4070 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (NVIDIA, NVIDIA GeForce GTX 1660 SUPER Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (NVIDIA, NVIDIA GeForce GTX 1080 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (AMD, AMD Radeon RX 6700 XT Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (AMD, AMD Radeon RX 6800 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (AMD, AMD Radeon RX 7900 XT Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (Intel, Intel(R) UHD Graphics 770 Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (Intel, Intel(R) Iris(R) Xe Graphics Direct3D11 vs_5_0 ps_5_0, D3D11)", "ANGLE (Intel, Intel(R) Arc(TM) A770 Graphics Direct3D11 vs_5_0 ps_5_0, D3D11)"]; const dj = di[Math.floor(Math.random() * di.length)]; return btoa(df + "###" + dh + "###" + new window.Intl.DateTimeFormat().resolvedOptions().timeZone + "###" + dj);
      }; const ct = () => {
        try {
          const de = bH.betaVisuals && bH.betaVisuals.subsettings;
          if (!de)
            return;
          const df = de.livingTheme && de.livingTheme.value || "NONE";
          const dg = (de.livingThemeSpeed && de.livingThemeSpeed.value || 36) / 100;
          const dh = Math.max(0, Math.min(100, de.livingThemeStrength && de.livingThemeStrength.value || 62));
          const di = de.shaderBackground && de.shaderBackground.value || "NONE";
          const dj = Math.max(0, Math.min(100, de.shaderBackgroundIntensity && de.shaderBackgroundIntensity.value || 58));
          const dk = de.depthLayers && de.depthLayers.value || "GLASS";
          const dl = Math.max(0, Math.min(100, de.depthLayerStrength && de.depthLayerStrength.value || 64));
          const dm = de.cursorPhysics && de.cursorPhysics.value || "NONE";
          const dn = Math.max(0, Math.min(100, de.cursorPhysicsForce && de.cursorPhysics.value !== undefined ? de.cursorPhysicsForce.value : 54));
          const dp = !!(de.cursorOrb && de.cursorOrb.value);
          const dq = "#" + ((((bH.websiteModifiers || {}).subsettings || {}).accentHexColorCode || {}).value || "c3b1e1").replace("#", "");
          if (df !== "NONE") {
            if (!document.getElementById("pow-beta-theme-style")) {
              const dx = document.createElement("style");
              dx.id = "pow-beta-theme-style";
              document.head.appendChild(dx);
            }
            let du = 0;
            const dv = document.getElementById("pow-beta-theme-style");
            const dw = () => {
              if (!dv || document.hidden) {
                requestAnimationFrame(dw);
                return;
              } du += 0.003 + dg * 0.0016; const dy = (Math.sin(du) + 1) / 2; const dz = (Math.sin(du * 0.6 + 1.4) + 1) / 2; const dA = (16 + dh * 0.24).toFixed(1); const dB = (0.14 + dy * (dh / 190)).toFixed(3); const dC = df === "EMBER_MIST" ? (330 + dy * 28).toFixed(1) : df === "VELVET_FLUX" ? (282 + dy * 18).toFixed(1) : (260 + dy * 36).toFixed(1); const dD = (58 + dz * 22).toFixed(1); const dE = (62 + dy * 11).toFixed(1); dv.textContent = "\n                            :root {\n                                --pow-beta-accent-drift: hsl(" + dC + " " + dD + "% " + dE + "%);\n                                --pow-beta-soft-glow: rgba(214,124,210," + dB + ");\n                            }\n                            .pow-set-card, .pow-ed-card {\n                                box-shadow: 0 14px " + dA + "px rgba(10,0,20,0.24), 0 0 18px var(--pow-beta-soft-glow);\n                                border-color: color-mix(in srgb, var(--pow-beta-accent-drift) 36%, rgba(255,255,255,0.08));\n                            }\n                            .pow-ed-save, .pow-set-bar > i {\n                                filter: drop-shadow(0 0 8px var(--pow-beta-soft-glow));\n                            }\n                        "; requestAnimationFrame(dw);
            };
            requestAnimationFrame(dw);
          }
          else {
            const dy = document.getElementById("pow-beta-theme-style");
            if (dy)
              dy.textContent = "";
          }
          const dr = document.getElementById("pow-beta-shader");
          if (di === "NONE") {
            if (dr)
              dr.remove();
          }
          else {
            if (dr)
              dr.remove();
            const dz = document.createElement("div");
            dz.id = "pow-beta-shader";
            dz.style.cssText = "position:fixed;inset:0;pointer-events:none;z-index:0;mix-blend-mode:screen;opacity:" + Math.max(0.18, dj / 180).toFixed(2) + ";";
            if (di === "LIQUID_PLASMA") {
              dz.style.background = "radial-gradient(circle at 18% 20%, rgba(120,70,255,0.32), transparent 34%), radial-gradient(circle at 76% 24%, rgba(255,80,180,0.20), transparent 30%), radial-gradient(circle at 52% 78%, rgba(80,205,255,0.18), transparent 34%)";
            }
            else if (di === "VELVET_FOG") {
              dz.style.background = "radial-gradient(circle at 30% 28%, rgba(180,80,190,0.24), transparent 36%), radial-gradient(circle at 72% 62%, rgba(90,40,130,0.26), transparent 40%), radial-gradient(circle at 50% 92%, rgba(255,255,255,0.08), transparent 26%)";
            }
            else if (di === "NEON_GRID") {
              dz.style.background = "linear-gradient(rgba(210,120,230,0.13) 1px, transparent 1px), linear-gradient(90deg, rgba(120,210,255,0.12) 1px, transparent 1px), radial-gradient(circle at 50% 50%, rgba(220,80,210,0.18), transparent 48%)";
              dz.style.backgroundSize = "42px 42px,42px 42px,100% 100%";
            }
            else if (di === "COSMIC_DUST") {
              dz.style.background = "radial-gradient(circle at 18% 28%, rgba(255,255,255,0.18) 0 1px, transparent 2px), radial-gradient(circle at 62% 44%, rgba(170,220,255,0.16) 0 1px, transparent 2px), radial-gradient(circle at 80% 76%, rgba(240,160,255,0.18) 0 1px, transparent 2px), radial-gradient(circle at 48% 62%, rgba(160,90,230,0.20), transparent 42%)";
              dz.style.backgroundSize = "120px 120px,170px 170px,220px 220px,100% 100%";
            }
            else {
              dz.style.background = "linear-gradient(135deg, rgba(255,255,255,0.05), transparent 42%), radial-gradient(circle at 24% 30%, rgba(220,160,255,0.16), transparent 34%), radial-gradient(circle at 80% 70%, rgba(120,220,255,0.12), transparent 28%)";
            }
            dz.animate([{ "transform": "translate3d(0,0,0) scale(1)" }, { "transform": "translate3d(0,-1.6%,0) scale(1.05)" }, { "transform": "translate3d(-1%,1.2%,0) scale(1.02)" }, { "transform": "translate3d(0,0,0) scale(1)" }], { "duration": 22000 - dj * 70, "iterations": Infinity, "easing": "ease-in-out" });
            document.body.appendChild(dz);
          }
          if (!document.getElementById("pow-beta-depth-style")) {
            const dA = document.createElement("style");
            dA.id = "pow-beta-depth-style";
            document.head.appendChild(dA);
          }
          const ds = document.getElementById("pow-beta-depth-style");
          if (dk === "NONE") {
            ds.textContent = "";
          }
          else {
            const dB = (dl / 18).toFixed(1);
            const dC = (dl / 2.1).toFixed(1);
            const dD = (dl / 160).toFixed(2);
            const dE = dk === "ABYSS" ? "linear-gradient(180deg,rgba(34,12,52,0.58),rgba(8,4,18,0.48))" : dk === "PARALLAX" ? "linear-gradient(145deg,rgba(210,110,220,0.16),rgba(60,120,180,0.08) 48%,rgba(20,8,28,0.22))" : dk === "HOLOGRAM" ? "linear-gradient(180deg,rgba(200,110,220,0.14),rgba(70,20,90,0.08))" : dk === "FLOATING" ? "linear-gradient(180deg,rgba(180,80,160,0.10),rgba(180,80,160,0.03))" : "linear-gradient(180deg,rgba(255,255,255,0.08),rgba(180,80,160,0.03))";
            ds.textContent = "\n                    .pow-set-card, .pow-ed-card {\n                        background:" + dE + ";\n                        backdrop-filter: blur(" + Math.max(8, dC) + "px);\n                        box-shadow: 0 " + Math.max(10, dB * 1.8) + "px " + (18 + dl * 0.5) + "px rgba(0,0,0,0.22), 0 0 18px rgba(212,120,210," + dD + ");\n                    }\n                    .pow-set-row:hover, .pow-ed-card:hover {\n                        transform: translateY(-" + Math.max(1, dB / 4) + "px);\n                    }\n                    " + (dk === "PARALLAX" ? ".pow-set-card, .pow-ed-card { transform-style:preserve-3d; } .pow-set-row:hover, .pow-ed-card:hover { transform: perspective(800px) rotateX(1.2deg) rotateY(-1.2deg) translateY(-" + Math.max(1, dB / 5) + "px); }" : "") + "\n                ";
          }
          const dt = document.getElementById("pow-beta-cursor-orb");
          if (!dp && dt)
            dt.remove();
          if (dm !== "NONE" && !document.documentElement.dataset.powBetaCursorPhysics) {
            document.documentElement.dataset.powBetaCursorPhysics = "1";
            if (dp && !document.getElementById("pow-beta-cursor-orb")) {
              const dM = document.createElement("div");
              dM.id = "pow-beta-cursor-orb";
              dM.style.cssText = "position:fixed;top:0;left:0;width:18px;height:18px;border-radius:50%;pointer-events:none;z-index:10001;background:radial-gradient(circle, rgba(255,255,255,0.72), rgba(195,120,215,0.22) 55%, transparent 72%);mix-blend-mode:screen;filter:blur(.2px);";
              document.body.appendChild(dM);
            }
            let dF = -40, dG = -40, dH = -40, dI = -40;
            const dJ = dN => {
              dH = dN.clientX - 9; dI = dN.clientY - 9; const dO = document.querySelectorAll(".pow-set-card, .pow-ed-card, .pow-ed-save, .pow-ed-chip"); dO.forEach(dP => {
                const dQ = dP.getBoundingClientRect(); if (!dQ.width || !dQ.height)
                  return; const dR = dQ.left + dQ.width / 2; const dS = dQ.top + dQ.height / 2; const dT = dN.clientX - dR; const dU = dN.clientY - dS; const dV = Math.hypot(dT, dU) || 1; const dW = 180; const dX = Math.max(0, 1 - dV / dW) * (dn / 100); let dY = 0; let dZ = 0; if (dm === "GRAVITY") {
                    dY = dT * 0.012 * dX;
                    dZ = dU * 0.012 * dX;
                  }
                else if (dm === "REPEL") {
                  dY = -dT * 0.014 * dX;
                  dZ = -dU * 0.014 * dX;
                }
                else if (dm === "ORBIT") {
                  dY = -dU * 0.009 * dX;
                  dZ = dT * 0.009 * dX;
                }
                else if (dm === "GHOST") {
                  dY = dT * 0.006 * dX;
                  dZ = dU * 0.006 * dX;
                  dP.style.opacity = (0.92 + dX * 0.08).toFixed(2);
                }
                else if (dm === "RIPPLE") {
                  dY = Math.sin(dV / 18) * 7 * dX;
                  dZ = Math.cos(dV / 18) * 7 * dX;
                  dP.style.filter = "brightness(" + (1 + dX * 0.18).toFixed(2) + ")";
                }
                else if (dm === "SOFT_PUSH") {
                  dY = -dT * 0.007 * dX;
                  dZ = -dU * 0.007 * dX;
                } dP.style.transform = "translate(" + dY.toFixed(2) + "px," + dZ.toFixed(2) + "px)";
              });
            };
            const dK = () => { document.querySelectorAll(".pow-set-card, .pow-ed-card, .pow-ed-save, .pow-ed-chip").forEach(dN => { dN.style.transform = ""; dN.style.opacity = ""; dN.style.filter = ""; }); };
            document.addEventListener("mousemove", dJ);
            document.addEventListener("mouseleave", dK);
            const dL = () => {
              const dN = document.getElementById("pow-beta-cursor-orb"); if (!dN) {
                requestAnimationFrame(dL);
                return;
              } dF += (dH - dF) * 0.18; dG += (dI - dG) * 0.18; dN.style.transform = "translate3d(" + dF.toFixed(1) + "px," + dG.toFixed(1) + "px,0)"; requestAnimationFrame(dL);
            };
            requestAnimationFrame(dL);
          }
          document.documentElement.style.setProperty("--pow-beta-accent-base", dq);
        }
        catch (dN) { }
      }; if (a && bH.betaVisuals && bH.betaVisuals.enabled) {
        ct();
      } function cu() {
        try {
          if (!a || !bH.aiFarmAssistant || !bH.aiFarmAssistant.enabled)
            return;
          const de = bH.aiFarmAssistant.subsettings || {};
          const df = de.mode && de.mode.value || "SMART";
          const dg = de.commandPreset && de.commandPreset.value || "BALANCED";
          const dh = Math.max(3, Math.min(12, Number(de.logLimit && de.logLimit.value) || 6));
          const di = Math.max(2000, (Number(de.cooldownSeconds && de.cooldownSeconds.value) || 8) * 1000);
          const dj = !!(de.autoEnableServerVote && de.autoEnableServerVote.value);
          const dk = !!(de.autoEnableAccept && de.autoEnableAccept.value);
          let dl = false;
          const dm = [];
          const dn = du => {
            const dv = new Date().toLocaleTimeString([], { "hour": "2-digit", "minute": "2-digit" }); dm.unshift(dv + " " + du); while (dm.length > dh)
              dm.pop(); dq();
          };
          if ((df === "SMART" || df === "AGGRESSIVE") && dj && bH.autoServerVote && !bH.autoServerVote.enabled) {
            bH.autoServerVote.enabled = true;
            dl = true;
            dn("Auto Server Vote enabled");
          }
          if (df === "AGGRESSIVE" && dk && bH.autoAccept && !bH.autoAccept.enabled) {
            bH.autoAccept.enabled = true;
            dl = true;
            dn("Auto Accept enabled");
          }
          if (dl)
            bz.set("settings", bH);
          let dp = null;
          function dq() {
            if (!(de.showStatusPanel && de.showStatusPanel.value))
              return; if (!document.body)
              return; if (!dp) {
                dp = document.createElement("div");
                dp.id = "pow-ai-farm-panel";
                dp.style.cssText = "position:fixed;right:16px;bottom:76px;z-index:9992;width:230px;max-width:calc(100vw - 32px);border:1px solid rgba(110,220,200,0.28);border-radius:13px;background:rgba(8,10,18,0.78);backdrop-filter:blur(16px);-webkit-backdrop-filter:blur(16px);box-shadow:0 16px 48px rgba(0,0,0,0.52),0 0 26px rgba(90,190,170,0.10);font-family:Segoe UI,system-ui,sans-serif;color:#d8fff5;overflow:hidden;pointer-events:none;";
                document.body.appendChild(dp);
              } const du = dm.length ? dm.map(dv => "<div style=\"white-space:nowrap;overflow:hidden;text-overflow:ellipsis;color:rgba(210,245,238,0.66);font-size:10px;line-height:1.45;\">" + r(dv) + "</div>").join("") : "<div style=\"color:rgba(210,245,238,0.42);font-size:10px;\">waiting...</div>"; dp.innerHTML = "<div style=\"display:flex;align-items:center;gap:8px;padding:9px 10px 7px;border-bottom:1px solid rgba(110,220,200,0.12);background:linear-gradient(135deg,rgba(90,190,170,0.16),rgba(160,80,180,0.08));\"><i class=\"fas fa-robot\" style=\"font-size:11px;color:#9fffea;\"></i><div style=\"min-width:0;flex:1;\"><div style=\"font-weight:800;font-size:11px;letter-spacing:.2px;\">AI Farm Assistant</div><div style=\"font-size:9px;color:rgba(210,245,238,0.56);\">" + r(df) + " / " + r(dg) + "</div></div></div><div style=\"padding:8px 10px 9px;\">" + du + "</div>";
          }
          dq();
          dn(df === "PASSIVE" ? "Passive monitor ready" : "Controller ready");
          let dr = 0;
          let ds = "";
          const dt = () => {
            try {
              const du = window.location.pathname;
              if (du !== ds) {
                ds = du;
                if (/\/(?:pre-match|veto)\//i.test(du))
                  dn("Veto page detected");
                else if (/\/match\//i.test(du))
                  dn("Match page detected");
                else if (/\/play/i.test(du))
                  dn("Queue page detected");
              }
              if (Date.now() - dr < di)
                return;
              if (df !== "PASSIVE" && /\/(?:pre-match|veto)\//i.test(du) && bH.autoServerVote?.enabled) {
                dr = Date.now();
                dn("Server vote watcher active");
              }
              if (df === "AGGRESSIVE" && bH.autoAccept?.enabled) {
                dr = Date.now();
                dn("Accept watcher active");
              }
            }
            catch (dv) { }
          };
          setInterval(dt, Math.max(3000, Math.min(12000, di)));
          dt();
        }
        catch (du) { }
      } if (a && bH.aiFarmAssistant && bH.aiFarmAssistant.enabled) {
        cu();
      } if (bH.websiteModifiers.enabled) {
        const de = bH.websiteModifiers.subsettings.cursorEffect && bH.websiteModifiers.subsettings.cursorEffect.value || "NONE";
        if (de === "ONEKO") {
          fetch("https://raw.githubusercontent.com/adryd325/oneko.js/8fa8a1864aa71cd7a794d58bc139e755e96a236c/oneko.js").then(df => df.text()).then(df => df.replace("./oneko.gif", "https://raw.githubusercontent.com/adryd325/oneko.js/14bab15a755d0e35cd4ae19c931d96d306f99f42/oneko.gif").replace("(isReducedMotion)", "(false)")).then(eval).catch(() => { });
        }
        if (de === "SPARKS" || de === "AQUA" || de === "STARDUST" || de === "BOKEH") {
          const df = [];
          let dg = -999, dh = -999, di = true;
          const dj = document.createElement("canvas");
          dj.style.cssText = "position:fixed;top:0;left:0;pointer-events:none;z-index:9989;";
          document.body.appendChild(dj);
          const dk = dj.getContext("2d");
          const dl = () => { const dp = document.documentElement.clientWidth; const dq = window.visualViewport ? window.visualViewport.height : document.documentElement.clientHeight; dj.width = dp; dj.height = dq; dj.style.width = dp + "px"; dj.style.height = dq + "px"; df.length = 0; };
          dl();
          window.visualViewport ? window.visualViewport.addEventListener("resize", dl) : addEventListener("resize", dl);
          const dm = de === "AQUA" ? [[88, 233, 255], [60, 195, 255], [122, 246, 255], [156, 218, 255], [255, 255, 255]] : de === "STARDUST" ? [[255, 255, 255], [255, 214, 245], [220, 180, 255], [186, 230, 255]] : de === "BOKEH" ? [[120, 200, 255], [80, 180, 255], [160, 220, 255], [200, 240, 255], [255, 255, 255], [180, 230, 255]] : [[220, 180, 255], [255, 200, 240], [180, 160, 255], [255, 240, 255], [200, 220, 255], [255, 255, 255]];
          let dn = 0;
          document.addEventListener("mousemove", dp => {
            dg = dp.clientX; dh = dp.clientY; const dq = Date.now(); if (dq - dn < (de === "BOKEH" ? 8 : 20) || df.length >= (de === "BOKEH" ? 150 : 80))
              return; dn = dq; const dr = de === "AQUA" ? Math.random() < 0.75 ? 4 : 5 : de === "STARDUST" ? Math.random() < 0.45 ? 3 : 4 : de === "BOKEH" ? Math.random() < 0.3 ? 6 : 8 : Math.random() < 0.3 ? 2 : 1; for (let ds = 0; ds < dr; ds++) {
                const dt = Math.random() * Math.PI * 2;
                const du = de === "AQUA" ? Math.random() * 2.2 + 0.9 : de === "STARDUST" ? Math.random() * 2.6 + 0.8 : de === "BOKEH" ? Math.random() * 4 + 1.5 : Math.random() * 3.5 + 1.2;
                const dv = dm[Math.floor(Math.random() * dm.length)];
                df.push({ "x": dg, "y": dh, "vx": Math.cos(dt) * du, "vy": Math.sin(dt) * du - (de === "AQUA" ? 0.8 : de === "BOKEH" ? 1 : 1.5), "life": 1, "decay": de === "AQUA" ? Math.random() * 0.013 + 0.012 : de === "STARDUST" ? Math.random() * 0.016 + 0.014 : de === "BOKEH" ? Math.random() * 0.035 + 0.028 : Math.random() * 0.016 + 0.01, "size": de === "AQUA" ? Math.random() * 1.7 + 1.35 : de === "STARDUST" ? Math.random() * 1.1 + 0.85 : de === "BOKEH" ? Math.random() * 3.5 + 2 : Math.random() * 4.5 + 2.5, "r": dv[0], "g": dv[1], "b": dv[2], "trail": [], "gravity": 0.04 + Math.random() * 0.03, "spin": (Math.random() - 0.5) * 0.3, "angle": Math.random() * Math.PI, "big": false });
              } if (de === "BOKEH" && Math.random() < 0.25 && df.length < 150) {
                const dw = Math.random() * Math.PI * 2;
                const dx = Math.random() * 2 + 0.6;
                const dy = dm[Math.floor(Math.random() * dm.length)];
                df.push({ "x": dg, "y": dh, "vx": Math.cos(dw) * dx, "vy": Math.sin(dw) * dx - 0.8, "life": 1, "decay": Math.random() * 0.018 + 0.014, "size": Math.random() * 6 + 7, "r": dy[0], "g": dy[1], "b": dy[2], "trail": [], "gravity": 0.03 + Math.random() * 0.03, "spin": (Math.random() - 0.5) * 0.1, "angle": Math.random() * Math.PI, "big": true });
              } if (de === "BOKEH" && Math.random() < 0.25 && df.length < 150) {
                const dz = Math.random() * Math.PI * 2;
                const dA = Math.random() * 3 + 1;
                const dB = [[180, 80, 200], [200, 100, 220], [140, 60, 180], [160, 50, 190], [220, 120, 255], [130, 70, 160]];
                const dC = dB[Math.floor(Math.random() * dB.length)];
                const dD = Math.random() < 0.5;
                df.push({ "x": dg, "y": dh, "vx": Math.cos(dz) * dA, "vy": Math.sin(dz) * dA - 1, "life": 1, "decay": Math.random() * 0.028 + 0.02, "size": dD ? Math.random() * 3 + 2.5 : Math.random() * 4 + 3, "r": dC[0], "g": dC[1], "b": dC[2], "trail": [], "gravity": 0.04 + Math.random() * 0.03, "spin": (Math.random() - 0.5) * 0.2, "angle": Math.random() * Math.PI, "big": false, "dim": dD });
              }
          });
          (function dp() {
            if (!di || document.hidden || !dj.isConnected)
              return; dk.clearRect(0, 0, dj.width, dj.height); for (let dq = df.length - 1; dq >= 0; dq--) {
                const dr = df[dq];
                dr.trail.push({ "x": dr.x, "y": dr.y, "life": dr.life });
                if (dr.trail.length > 6)
                  dr.trail.shift();
                dr.x += dr.vx;
                dr.y += dr.vy;
                dr.vy += dr.gravity;
                dr.vx *= 0.96;
                dr.vy *= 0.98;
                dr.angle += dr.spin;
                dr.life -= dr.decay;
                if (dr.life <= 0) {
                  df.splice(dq, 1);
                  continue;
                }
                if (de !== "BOKEH") {
                  for (let dt = 0; dt < dr.trail.length; dt++) {
                    const du = dr.trail[dt];
                    const dv = dt / dr.trail.length * du.life * 0.35;
                    if (dv < 0.01)
                      continue;
                    dk.globalAlpha = dv;
                    dk.fillStyle = "rgb(" + dr.r + "," + dr.g + "," + dr.b + ")";
                    const dw = dr.size * (dt / dr.trail.length) * 0.8;
                    dk.fillRect(du.x - dw / 2, du.y - dw / 2, dw, dw);
                  }
                }
                const ds = dr.size * dr.life;
                if (de === "STARDUST") {
                  dk.shadowColor = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",0.9)";
                  dk.shadowBlur = 10 + ds * 4;
                  dk.globalAlpha = dr.life * 0.9;
                  dk.fillStyle = "rgb(" + dr.r + "," + dr.g + "," + dr.b + ")";
                  dk.beginPath();
                  dk.arc(dr.x, dr.y, Math.max(0.5, ds * 0.78), 0, Math.PI * 2);
                  dk.fill();
                  dk.globalAlpha = dr.life * 0.35;
                  dk.fillStyle = "rgb(255,255,255)";
                  dk.beginPath();
                  dk.arc(dr.x, dr.y, Math.max(0.22, ds * 0.22), 0, Math.PI * 2);
                  dk.fill();
                  dk.shadowBlur = 0;
                }
                else if (de === "BOKEH") {
                  const dx = Math.max(1, ds * 0.65);
                  if (dr.big) {
                    dk.shadowColor = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",0.7)";
                    dk.shadowBlur = 35 + dx * 4;
                    dk.globalAlpha = dr.life * 0.35;
                    dk.fillStyle = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",0.5)";
                    dk.beginPath();
                    dk.arc(dr.x, dr.y, dx, 0, Math.PI * 2);
                    dk.fill();
                    dk.shadowBlur = 8;
                    dk.globalAlpha = dr.life * 0.25;
                    dk.fillStyle = "rgba(255,255,255,0.7)";
                    dk.beginPath();
                    dk.arc(dr.x, dr.y, dx * 0.3, 0, Math.PI * 2);
                    dk.fill();
                    dk.shadowBlur = 0;
                  }
                  else if (dr.dim) {
                    dk.shadowColor = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",0.5)";
                    dk.shadowBlur = 14 + dx * 4;
                    dk.globalAlpha = dr.life * 0.45;
                    dk.fillStyle = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",0.6)";
                    dk.beginPath();
                    dk.arc(dr.x, dr.y, dx, 0, Math.PI * 2);
                    dk.fill();
                    dk.shadowBlur = 0;
                  }
                  else {
                    dk.shadowColor = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",1)";
                    dk.shadowBlur = 18 + dx * 6;
                    dk.globalAlpha = dr.life * 0.85;
                    dk.fillStyle = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",0.9)";
                    dk.beginPath();
                    dk.arc(dr.x, dr.y, dx, 0, Math.PI * 2);
                    dk.fill();
                    dk.shadowBlur = 6;
                    dk.shadowColor = "rgba(255,255,255,0.8)";
                    dk.globalAlpha = dr.life * 0.6;
                    dk.fillStyle = "rgba(255,255,255,0.95)";
                    dk.beginPath();
                    dk.arc(dr.x, dr.y, dx * 0.35, 0, Math.PI * 2);
                    dk.fill();
                    dk.shadowBlur = 0;
                  }
                }
                else if (de === "AQUA") {
                  dk.shadowColor = "rgba(" + dr.r + "," + dr.g + "," + dr.b + ",0.95)";
                  dk.shadowBlur = 14 + ds * 5;
                  dk.globalAlpha = dr.life * 0.95;
                  dk.fillStyle = "rgb(" + dr.r + "," + dr.g + "," + dr.b + ")";
                  dk.beginPath();
                  dk.arc(dr.x, dr.y, Math.max(0.75, ds * 0.82), 0, Math.PI * 2);
                  dk.fill();
                  dk.globalAlpha = dr.life * 0.42;
                  dk.fillStyle = "rgb(255,255,255)";
                  dk.beginPath();
                  dk.arc(dr.x, dr.y, Math.max(0.32, ds * 0.28), 0, Math.PI * 2);
                  dk.fill();
                  dk.shadowBlur = 0;
                }
                else {
                  dk.globalAlpha = dr.life * 0.9;
                  dk.fillStyle = "rgb(" + dr.r + "," + dr.g + "," + dr.b + ")";
                  const dy = Math.cos(dr.angle) * ds, dz = Math.sin(dr.angle) * ds;
                  dk.beginPath();
                  dk.moveTo(dr.x - dy, dr.y - dz);
                  dk.lineTo(dr.x + dy, dr.y + dz);
                  dk.moveTo(dr.x - dz, dr.y + dy);
                  dk.lineTo(dr.x + dz, dr.y - dy);
                  dk.strokeStyle = "rgb(" + dr.r + "," + dr.g + "," + dr.b + ")";
                  dk.lineWidth = Math.max(1, ds * 0.7);
                  dk.globalAlpha = dr.life;
                  dk.stroke();
                }
              } dk.globalAlpha = 1; requestAnimationFrame(dp);
          }());
        }
        if (bH.websiteModifiers.subsettings.backgroundEffect.value !== "NONE" || bH.websiteModifiers.subsettings.cursorEffect.value !== "NONE") {
          const dq = document.createElement("canvas");
          dq.style.cssText = "position:fixed;top:0;left:0;pointer-events:none;z-index:0;opacity:0.55;";
          document.body.appendChild(dq);
          const dr = dq.getContext("2d");
          const ds = () => { const dx = document.documentElement.clientWidth; const dy = window.visualViewport ? window.visualViewport.height : document.documentElement.clientHeight; dq.width = dx; dq.height = dy; dq.style.width = dx + "px"; dq.style.height = dy + "px"; };
          ds();
          window.visualViewport ? window.visualViewport.addEventListener("resize", ds) : addEventListener("resize", ds);
          const dt = Array.from({ "length": 90 }, () => ({ "x": Math.random() * document.documentElement.clientWidth, "y": Math.random() * document.documentElement.clientHeight, "size": Math.random() * 1.3 + 0.35, "life": Math.random() * Math.PI * 2, "speed": Math.random() * 0.035 + 0.01, "maxOpacity": Math.random() * 0.6 + 0.25, "color": Math.random() > 0.5 ? Math.floor(190 + Math.random() * 65) + "," + Math.floor(110 + Math.random() * 90) + "," + Math.floor(210 + Math.random() * 45) : "255,255,255" }));
          let du = true;
          document.addEventListener("visibilitychange", () => { du = !document.hidden; });
          let dv = 0;
          const dw = () => {
            ; (function dx() {
              if (!du || !dq.isConnected)
                return; dr.clearRect(0, 0, dq.width, dq.height); dt.forEach(dy => {
                  dy.life += dy.speed; const dz = (Math.sin(dy.life) * 0.5 + 0.5) * dy.maxOpacity; if (dz < 0.02)
                    return; dr.globalAlpha = dz; dr.fillStyle = "rgba(" + dy.color + ",1)"; dr.beginPath(); dr.arc(dy.x, dy.y, dy.size, 0, Math.PI * 2); dr.fill();
                }); dr.globalAlpha = 1; requestAnimationFrame(dx);
            }());
          };
          if (document.readyState === "complete")
            setTimeout(dw, 1500);
          else
            window.addEventListener("load", () => setTimeout(dw, 1500), { "once": true });
        }
        if (bH.websiteModifiers.subsettings.backgroundEffect.value === "SNOWFLAKES") {
          const dx = document.createElement("canvas");
          dx.style.cssText = "position:fixed;top:0;left:0;width:100%;height:100%;z-index:9999;pointer-events:none;";
          const dy = dx.getContext("2d");
          document.body.appendChild(dx);
          const dz = () => window.visualViewport ? window.visualViewport.height : document.documentElement.clientHeight;
          const dA = () => { dx.width = document.documentElement.clientWidth; dx.height = dz(); dx.style.width = dx.width + "px"; dx.style.height = dx.height + "px"; };
          dA();
          (window.visualViewport || window).addEventListener("resize", dA);
          const dB = (dF, dG) => Math.random() * (dG - dF) + dF;
          const dC = ["\u2744", "\u2745", "\u2746"];
          const dD = Array.from({ "length": 50 }, () => ({ "x": dB(0, dx.width), "y": dB(-50, dx.height), "size": dB(10, 20), "speedX": dB(-0.5, 0.5), "speedY": dB(0.5, 2), "opacity": dB(0.3, 0.8), "rotation": dB(0, 360), "rotationSpeed": dB(-1, 1), "char": dC[Math.floor(Math.random() * dC.length)], "wobble": dB(0, Math.PI * 2), "wobbleSpeed": dB(0.01, 0.03) }));
          const dE = () => {
            if (document.hidden) {
              requestAnimationFrame(dE);
              return;
            } dy.clearRect(0, 0, dx.width, dx.height); dD.forEach(dF => {
              dy.save(); dy.translate(dF.x, dF.y); dy.rotate(dF.rotation * Math.PI / 180); dy.font = dF.size + "px Arial"; dy.fillStyle = "rgba(255,255,255," + dF.opacity + ")"; dy.shadowColor = "rgba(255,255,255,0.5)"; dy.shadowBlur = 5; dy.textAlign = "center"; dy.fillText(dF.char, 0, 0); dy.restore(); dF.wobble += dF.wobbleSpeed; dF.x += dF.speedX + Math.sin(dF.wobble) * 0.5; dF.y += dF.speedY; dF.rotation += dF.rotationSpeed; if (dF.y > dx.height + 20) {
                dF.x = dB(0, dx.width);
                dF.y = -20;
                dF.speedY = dB(0.5, 2);
              }; if (dF.x < -20)
                dF.x = dx.width + 20; if (dF.x > dx.width + 20)
                dF.x = -20;
            }); requestAnimationFrame(dE);
          };
          dE();
        }
        else {
          if (bH.websiteModifiers.subsettings.backgroundEffect.value === "RAIN") {
            const dF = document.createElement("canvas");
            dF.style.cssText = "position:fixed;top:0;left:0;pointer-events:none;z-index:9999;";
            const dG = dF.getContext("2d");
            document.body.appendChild(dF);
            const dH = () => window.visualViewport ? window.visualViewport.height : document.documentElement.clientHeight;
            const dI = () => { dF.width = document.documentElement.clientWidth; dF.height = dH(); dF.style.width = dF.width + "px"; dF.style.height = dF.height + "px"; };
            dI();
            (window.visualViewport || window).addEventListener("resize", dI);
            const dJ = (dU, dV) => Math.random() * (dV - dU) + dU;
            let dK = dJ(-2, 2);
            let dL = dJ(-3, 3);
            let dM = 0;
            const dN = Array.from({ "length": 120 }, () => ({ "x": dJ(0, dF.width), "y": dJ(-dF.height, 0), "len": dJ(12, 28), "speedY": dJ(7, 14), "speedX": dJ(-1.5, 1.5), "opacity": dJ(0.25, 0.55), "width": dJ(0.6, 1.4), "wobble": dJ(0, Math.PI * 2), "wobbleSpeed": dJ(0.02, 0.06) }));
            const dO = [];
            const dP = 8;
            const dQ = () => { dO.push({ "x": dJ(0, dF.width), "y": dF.height - dJ(6, 18), "radius": 1, "maxRadius": dJ(10, 22), "growth": dJ(0.35, 0.65), "life": 1, "decay": dJ(0.015, 0.025), "opacity": dJ(0.55, 0.85), "width": dJ(0.8, 1.4) }); };
            function dR(dU) { const dV = dK + dU.speedX; const dW = dU.x - dV * (dU.len / dU.speedY); const dX = dU.y - dU.len; const dY = dG.createLinearGradient(dW, dX, dU.x, dU.y); dY.addColorStop(0, "rgba(180,220,255,0)"); dY.addColorStop(0.6, "rgba(190,225,255," + dU.opacity * 0.4 + ")"); dY.addColorStop(1, "rgba(210,235,255," + dU.opacity + ")"); dG.strokeStyle = dY; dG.lineWidth = dU.width; dG.lineCap = "round"; dG.beginPath(); dG.moveTo(dW, dX); dG.lineTo(dU.x, dU.y); dG.stroke(); }
            function dS(dU) { const dV = dU.opacity * dU.life; dG.strokeStyle = "rgba(210,235,255," + dV + ")"; dG.lineWidth = dU.width; dG.beginPath(); dG.ellipse(dU.x, dU.y, dU.radius, dU.radius * 0.35, 0, 0, Math.PI * 2); dG.stroke(); dG.strokeStyle = "rgba(255,255,255," + dV * 0.5 + ")"; dG.lineWidth = dU.width * 0.6; dG.beginPath(); dG.ellipse(dU.x, dU.y, dU.radius * 0.6, dU.radius * 0.22, 0, 0, Math.PI * 2); dG.stroke(); }
            function dT() {
              if (document.hidden) {
                requestAnimationFrame(dT);
                return;
              } dG.clearRect(0, 0, dF.width, dF.height); dM++; if (dM > 180) {
                dL = dJ(-4, 4);
                dM = 0;
              } dK += (dL - dK) * 0.008; dN.forEach(dU => {
                dR(dU); dU.wobble += dU.wobbleSpeed; dU.y += dU.speedY; dU.x += dK + dU.speedX + Math.sin(dU.wobble) * 0.3; if (dU.y > dF.height + dU.len) {
                  dU.y = dJ(-80, -10);
                  dU.x = dJ(-50, dF.width + 50);
                  dU.speedY = dJ(7, 14);
                  dU.opacity = dJ(0.25, 0.55);
                } if (dU.x > dF.width + 50)
                  dU.x = -50; if (dU.x < -50)
                  dU.x = dF.width + 50;
              }); if (dO.length < dP && Math.random() < 0.04)
                dQ(); for (let dU = dO.length - 1; dU >= 0; dU--) {
                  const dV = dO[dU];
                  dS(dV);
                  if (dV.radius < dV.maxRadius)
                    dV.radius += dV.growth;
                  dV.life -= dV.decay;
                  if (dV.life <= 0)
                    dO.splice(dU, 1);
                } requestAnimationFrame(dT);
            }
            dT();
          }
        }
      } const cv = { "childList": true, "subtree": true }; new MutationObserver(dU => {
        function dV(dW) {
          const dX = dW.querySelectorAll("a[href^=\"/user/\"]"); dX.forEach(dY => {
            if (!dY.dm) {
              dY.dm = true;
              const dZ = dY.querySelector("span > div");
              if (!dZ) {
                return;
              }
              const e0 = dY.getAttribute("href").substring(6);
              if (window.location.pathname === "/" || window.location.pathname === "/home") {
                if (bH.userCards.subsettings.inMainMenu.value) {
                  bS(dY, e0);
                }
              }
              else {
                if (window.location.pathname.startsWith("/pre-match/") || window.location.pathname.startsWith("/match/") || window.location.pathname.startsWith("/veto/") || window.location.pathname.includes("/veto")) {
                  if (bH.userCards.subsettings.inMatchMenu.value) {
                    bS(dY, e0);
                  }
                }
                else {
                  bS(dY, e0);
                }
              }
            }
          });
        } dU.forEach(dW => {
          dW.addedNodes.forEach(dX => {
            if (dX.nodeType === Node.ELEMENT_NODE) {
              dV(dX);
            }
          });
        });
      }).observe(document.body, cv); ((() => {
        const dU = ["/match/", "/pre-match/", "/veto/"]; const dV = () => dU.some(eo => window.location.pathname.startsWith(eo)); const dW = () => localStorage.getItem("gs_btn_color") || "#a259ff"; const dX = (eo, ep) => {
          try {
            const eq = parseInt(eo.slice(1, 3), 16), er = parseInt(eo.slice(3, 5), 16), es = parseInt(eo.slice(5, 7), 16);
            return "rgba(" + eq + "," + er + "," + es + "," + ep + ")";
          }
          catch (et) {
            return "rgba(162,89,255," + ep + ")";
          }
        }; let dY = new Map(); let dZ = []; let e0 = new Set(); let e1 = null; let e2 = null; let e3 = false; let e4 = false; let e5 = new Set(); const e6 = () => { const eo = window.location.pathname.match(/[/](match|pre-match|veto)[/]([a-f0-9-]{36})/); return eo ? eo[2] : null; }; const e7 = async () => {
          const eo = e6(); if (!eo || eo === e2 || e3)
            return; e3 = true; e2 = eo; dY = new Map(); dZ = []; e0 = new Set(); eb = null; e1 = null; e5 = new Set(); try {
              const ep = window.location.pathname.startsWith("/pre-match/") || window.location.pathname.startsWith("/veto/") || window.location.pathname.includes("/veto");
              const eq = await (ep ? b6.get("/pre-match/" + eo) : b6.get("/match/" + eo)).then(eA => eA.json());
              const er = [...eq.playersA || [], ...eq.playersB || [], ...eq.players || [], ...eq.teamA?.players || [], ...eq.teamB?.players || [], ...eq.teams?.[0]?.players || [], ...eq.teams?.[1]?.players || [], ...eq.match?.playersA || [], ...eq.match?.playersB || [], ...eq.match?.teamA?.players || [], ...eq.match?.teamB?.players || []];
              const es = er.map(eA => eA?.user ? { ...eA.user, ...eA } : eA).filter(Boolean);
              es.forEach(eA => {
                const eB = String(eA.userId || eA.user?.userId || eA.id || ""); const eC = eA.username || eA.user?.username || ""; if (eB && /^Deleted User/i.test(eC))
                  e5.add(eB);
              });
              const et = eA => new Set((eA || []).map(eB => String(eB?.userId || eB?.user?.userId || eB?.id || "")).filter(Boolean));
              const eu = et(eq.playersA || eq.teamA?.players || eq.teams?.[0]?.players || eq.match?.playersA || eq.match?.teamA?.players || []);
              const ev = et(eq.playersB || eq.teamB?.players || eq.teams?.[1]?.players || eq.match?.playersB || eq.match?.teamB?.players || []);
              dZ = [eu, ev].filter(eA => eA.size > 0);
              const ew = String(bq() || "");
              const ex = eu.has(ew) ? eu : ev.has(ew) ? ev : null;
              const ey = ex === eu ? ev : ex === ev ? eu : null;
              const ez = new Map();
              es.forEach(eA => {
                const eB = String(eA.userId || eA.user?.userId || eA.id || ""); if (!eB || eB === "undefined" || eB === "0")
                  return; const eC = eA.username || eA.user?.username || ""; if (/^Deleted User/i.test(eC))
                  return; const eD = eA.lobbyId; if (!eD || eD === "00000000-0000-0000-0000-000000000000")
                  return; if (!ez.has(eD))
                  ez.set(eD, new Set()); ez.get(eD).add(eB);
              });
              ez.forEach(eA => {
                if (eA.size >= 2)
                  eA.forEach(eB => dY.set(eB, eA));
              });
            }
          catch (eA) { } e3 = false; e4 = true; setTimeout(ej, 100);
        }; const e8 = () => {
          try {
            return bH.websiteModifiers.subsettings.indicatorStyle && bH.websiteModifiers.subsettings.indicatorStyle.value || "CLASSIC";
          }
          catch (eo) {
            return "CLASSIC";
          }
        }; const e9 = () => {
          const eo = dW(); const ep = e8(); const eq = (ev, ew) => dX(ev, ew); let er = "", es = "", et = "", eu = ""; if (ep === "CLASSIC") {
            er = "display:inline-flex;align-items:center;gap:6px;padding:5px 14px;border-radius:8px;font-size:11px;font-weight:700;letter-spacing:0.03em;cursor:default;white-space:nowrap;pointer-events:auto;border:1.5px solid;width:fit-content;margin:6px 0px 6px 4px;";
            et = "display:inline-flex;align-items:center;gap:4px;padding:4px 10px;border-radius:999px;font-size:10px;font-weight:700;letter-spacing:0.04em;cursor:default;white-space:nowrap;pointer-events:none;border:1.5px solid rgba(255,255,255,0.2);background:rgba(255,255,255,0.06);color:rgba(255,255,255,0.5);width:fit-content;margin:6px 8px;";
            eu = "content:'\u25CF';font-size:7px;margin-right:1px;opacity:0.5;";
          }
          else if (ep === "NEON") {
            er = "display:inline-flex;align-items:center;gap:7px;padding:4px 12px;border-radius:6px;font-size:11px;font-weight:800;letter-spacing:0.08em;cursor:default;white-space:nowrap;pointer-events:auto;border:1px solid " + eo + ";text-shadow:0 0 8px " + eo + ",0 0 16px " + eo + ";box-shadow:0 0 8px " + eq(eo, 0.5) + ",inset 0 0 8px " + eq(eo, 0.1) + ";background:" + eq(eo, 0.08) + ";color:#fff;";
            et = "display:inline-flex;align-items:center;gap:4px;padding:2px 9px 2px 7px;border-radius:4px;font-size:10px;font-weight:800;letter-spacing:0.07em;cursor:default;white-space:nowrap;pointer-events:none;border:1px solid " + eq(eo, 0.6) + ";background:" + eq(eo, 0.1) + ";color:" + eo + ";margin-top:3px;text-shadow:0 0 6px " + eo + ";box-shadow:0 0 6px " + eq(eo, 0.3) + ";";
            eu = "content:'\u25C6';font-size:6px;margin-right:1px;color:" + eo + ";text-shadow:0 0 6px " + eo + ";";
          }
          else if (ep === "PILL") {
            er = "display:inline-flex;align-items:center;gap:6px;padding:4px 14px;border-radius:999px;font-size:11px;font-weight:700;letter-spacing:0.02em;cursor:default;white-space:nowrap;pointer-events:auto;border:1px solid;";
            et = "display:inline-flex;align-items:center;gap:4px;padding:3px 10px 3px 8px;border-radius:999px;font-size:10px;font-weight:700;letter-spacing:0.03em;cursor:default;white-space:nowrap;pointer-events:none;border:1px solid rgba(255,255,255,0.18);background:rgba(255,255,255,0.08);color:rgba(255,255,255,0.5);margin-top:3px;";
            eu = "content:'\u2022';font-size:9px;margin-right:0px;opacity:0.5;";
          }
          else if (ep === "MINIMAL") {
            er = "display:inline-flex;align-items:center;gap:6px;padding:3px 8px;border-radius:4px;font-size:10px;font-weight:600;letter-spacing:0.05em;cursor:default;white-space:nowrap;pointer-events:auto;border:none;border-left:3px solid;background:rgba(255,255,255,0.03);";
            et = "display:inline-flex;align-items:center;gap:3px;padding:2px 6px;border-radius:3px;font-size:9px;font-weight:600;letter-spacing:0.05em;cursor:default;white-space:nowrap;pointer-events:none;border:none;border-left:2px solid rgba(255,255,255,0.2);background:rgba(255,255,255,0.03);color:rgba(255,255,255,0.35);margin-top:2px;";
            eu = "content:'';";
          }
          else if (ep === "HEXAGON") {
            er = "display:inline-flex;align-items:center;gap:7px;padding:5px 16px 5px 12px;border-radius:0;clip-path:polygon(8px 0%,100% 0%,calc(100% - 8px) 100%,0% 100%);font-size:11px;font-weight:700;letter-spacing:0.05em;cursor:default;white-space:nowrap;pointer-events:auto;border:none;";
            et = "display:inline-flex;align-items:center;gap:4px;padding:2px 10px 2px 7px;border-radius:0;clip-path:polygon(6px 0%,100% 0%,calc(100% - 6px) 100%,0% 100%);font-size:10px;font-weight:700;letter-spacing:0.05em;cursor:default;white-space:nowrap;pointer-events:none;background:rgba(255,255,255,0.07);color:rgba(255,255,255,0.45);margin-top:3px;border:none;";
            eu = "content:'\u25B8';font-size:8px;margin-right:0px;opacity:0.5;";
          } return { "partyBase": er, "randBase": et, "randBefore": eu };
        }; const ea = () => {
          const eo = document.getElementById("gs-party-css"); if (eo)
            eo.remove(); const ep = document.createElement("style"); ep.id = "gs-party-css"; const { partyBase: eq, randBase: er, randBefore: es } = e9(); ep.textContent = "\n                    @keyframes gs-fadein { from { opacity:0; transform:translateY(4px) scale(0.95); } to { opacity:1; transform:translateY(0) scale(1); } }\n                    .gs-full-party { " + eq + " animation:gs-fadein 0.2s ease forwards; }\n                    @keyframes gs-party-glow { 0%,100%{opacity:1} 50%{opacity:0.75} }\n                    .gs-full-party.has-party { animation:gs-fadein 0.2s ease forwards, gs-party-glow 2.5s ease-in-out 0.2s infinite; }\n                    .gs-rand-badge { " + er + " animation:gs-fadein 0.2s ease forwards; }\n                    .gs-rand-badge::before { " + es + " }\n                "; document.head.appendChild(ep);
        }; let eb = null, ec = 0; const ed = () => {
          if (eb && Date.now() - ec < 600)
            return eb; const eo = Array.from(document.querySelectorAll("a[href^=\"/user/\"]")).filter(eu => eu.querySelector("img")); const ep = new Map(); eo.forEach(eu => {
              const ev = eu.getAttribute("href").replace("/user/", "").trim(); if (!ev || isNaN(ev))
                return; if (e5.has(ev))
                return; const ew = (eu.textContent || eu.innerText || "").trim(); if (/^Deleted User/i.test(ew)) {
                  e5.add(ev);
                  return;
                } const ex = (eu.closest("[class]")?.textContent || "").trim(); if (/^Deleted User/i.test(ex)) {
                  e5.add(ev);
                  return;
                } let ey = eu.parentElement; while (ey && ey !== document.body) {
                  const ez = ey.querySelectorAll("a[href^=\"/user/\"]").length;
                  if (ez >= 2) {
                    const eA = ey.parentElement?.querySelectorAll("a[href^=\"/user/\"]").length || 0;
                    if (eA > ez || !ey.parentElement)
                      break;
                  }
                  ey = ey.parentElement;
                } if (!ey || ey === document.body)
                return; if (!ep.has(ey))
                ep.set(ey, new Set()); ep.get(ey).add(ev);
            }); const eq = window.location.pathname.startsWith("/pre-match/") || window.location.pathname.startsWith("/match/") || window.location.pathname.startsWith("/veto/"); const er = new Set(); dY.forEach((eu, ev) => { er.add(ev); }); const es = new Map(); ep.forEach((eu, ev) => {
              const ew = ev.getBoundingClientRect(); if (ew.width > 0 && ew.width < 150)
                return; if (eq) {
                  if (eu.size < 1)
                    return;
                  const ex = window.innerWidth;
                  if (ex > 0 && ew.right < ew.left)
                    return;
                  if (ex > 0 && ew.left > ex * 0.82)
                    return;
                  es.set(ev, eu);
                }
              else {
                if (eu.size < 1)
                  return;
                const ey = window.innerWidth;
                if (ey > 0 && ew.left > ey * 0.82)
                  return;
                es.set(ev, eu);
              }
            }); if ((eq || !eq) && dZ.length > 0) {
              const eu = new Map();
              const ev = new Set();
              dZ.forEach(ew => {
                let ex = null; let ey = -1; es.forEach((ez, eA) => {
                  if (ev.has(eA))
                    return; let eB = 0; let eC = 0; ez.forEach(eE => {
                      if (ew.has(eE))
                        eB++;
                      else
                        eC++;
                    }); if (eB === 0)
                    return; const eD = eB * 10 - eC; if (eD > ey) {
                      ey = eD;
                      ex = eA;
                    }
                }); if (ex) {
                  const ez = new Set();
                  es.get(ex).forEach(eA => {
                    if (ew.has(eA))
                      ez.add(eA);
                  });
                  if (ez.size > 0) {
                    eu.set(ex, ez);
                    ev.add(ex);
                  }
                }
              });
              if (eu.size > 0) {
                eb = eu;
                ec = Date.now();
                return eu;
              }
            } const et = es.size > 0 ? es : ep; eb = et; ec = Date.now(); return et;
        }; const ee = ["#2ecc71", "#3498db", "#2ecc71", "#f39c12", "#9b59b6", "#1abc9c", "#e67e22", "#00bcd4", "#2ecc71", "#a29bfe"]; const ef = (eo, ep, eq) => {
          const er = Array.from(eo.querySelectorAll("a[href^=\"/user/\"]")).find(ev => ev.getAttribute("href") === "/user/" + ep); if (!er)
            return; const es = Array.from(eo.querySelectorAll("a[href^=\"/user/\"]")); let et = eo; if (es.length > 0) {
              let ev = es[0];
              while (ev && ev !== eo) {
                if (es.every(ew => ev.contains(ew))) {
                  et = ev;
                  break;
                }
                ev = ev.parentElement;
              }
            } if (et.querySelector("[data-gs-rand=\"" + ep + "\"]"))
            return; const eu = document.createElement("div"); eu.className = "gs-rand-badge"; eu.setAttribute("data-gs-rand", ep); eu.textContent = "RANDOM"; eu.style.setProperty("--gs-rand-color", eq); eu.style.borderColor = eq; eu.style.color = eq; eu.style.background = dX(eq, 0.08); eu.style.width = "fit-content"; et.appendChild(eu);
        }; const eg = eo => {
          if (!eo || eo === "transparent" || eo === "rgba(0, 0, 0, 0)" || eo === "rgb(0, 0, 0)")
            return null; const ep = eo.match(/[\d.]+/g); if (!ep || ep.length < 3)
            return eo; const eq = Number(ep[0]), er = Number(ep[1]), es = Number(ep[2]); const et = Math.max(eq, er, es), eu = Math.min(eq, er, es); const ev = et > 0 ? (et - eu) / et : 0; if (ev < 0.2)
            return null; return [eq, er, es].map(ew => Math.round(ew / 10) * 10).join(",");
        }; const eh = (eo, ep) => {
          const eq = new Map(); const er = ep.filter(ev => !e5.has(String(ev))); const es = ev => {
            const ew = ev.querySelectorAll("span[class*=\"mx-2\"][style*=\"background-color\"], span[class*=\"w-[2px]\"][style*=\"background-color\"]"); for (const ey of ew) {
              const ez = eg(ey.style.backgroundColor);
              if (ez)
                return ez;
            } const ex = ev.querySelectorAll("span[style*=\"background-color\"]"); for (const eA of ex) {
              const eB = eg(eA.style.backgroundColor);
              if (eB)
                return eB;
            } return null;
          }; er.forEach(ev => {
            const ew = Array.from(document.querySelectorAll("a[href^=\"/user/\"]")).find(ey => ey.getAttribute("href") === "/user/" + ev); if (!ew)
              return; let ex = ew.parentElement; for (let ey = 0; ey < 12 && ex && ex !== document.body; ey++) {
                const ez = es(ex);
                if (ez) {
                  eq.set(ev, ez);
                  break;
                }
                ex = ex.parentElement;
              }
          }); if (eq.size < 1)
            return null; const et = new Map(); eq.forEach((ev, ew) => {
              if (!et.has(ev))
                et.set(ev, new Set()); et.get(ev).add(ew);
            }); const eu = new Map(); et.forEach(ev => {
              if (ev.size >= 2)
                ev.forEach(ew => eu.set(ew, ev));
            }); return eu.size > 0 ? eu : null;
        }; let ei = ""; const ej = () => {
          if (!dV())
            return; if (document.hidden)
            return; ea(); const eo = dY.size; const ep = e2 + "|" + eo + "|" + [...dY.keys()].sort().join(","); if (ep === ei && document.querySelector("[data-gs-party-block],[data-gs-rand]"))
            return; ei = ep; document.querySelectorAll("[data-gs-party-block],[data-gs-rand]").forEach(es => es.remove()); const eq = ed(); let er = 0; eq.forEach((es, et) => {
              const eu = dW(); const ev = new Map(); const ew = new Map(); const ex = String(bq() || ""); const ey = es.has(ex); const ez = "#2ecc71"; const eA = "#e74c3c"; const eB = dY; es.forEach(eK => {
                if (e5.has(eK))
                  return; const eL = eB.get(eK); if (eL && eL.size >= 2) {
                    const eM = [...eL].sort()[0];
                    if (!ev.has(eM)) {
                      ev.set(eM, ez);
                      er++;
                    }
                    ew.set(eK, ev.get(eM));
                  }
              }); es.forEach(eK => {
                if (e5.has(eK))
                  return; if (!ew.has(eK)) {
                    ew.set(eK, ee[er % ee.length]);
                    er++;
                  }
              }); const eC = new Map(); es.forEach(eK => {
                const eL = eB.get(eK); if (eL && eL.size >= 2) {
                  const eM = [...eL].sort()[0];
                  if (!eC.has(eM))
                    eC.set(eM, []);
                  if (!eC.get(eM).includes(eK))
                    eC.get(eM).push(eK);
                }
              }); const eD = [...es].length; const eE = [...es].filter(eK => !e5.has(eK)).length; eC.forEach((eK, eL) => {
                if (eK.length < 2)
                  eC.delete(eL);
              }); const eF = window.location.pathname.includes("/veto") || window.location.pathname.startsWith("/pre-match/"); const eG = [...es].filter(eK => !ew.has(eK) || !(eB.get(eK)?.size >= 2)); const eH = et.querySelectorAll("a[href^=\"/user/\"]"); const eI = eH[eH.length - 1]; let eJ = eI; while (eJ && eJ.parentElement !== et)
                eJ = eJ.parentElement; if (eC.size > 0) {
                  const eK = document.createElement("div");
                  eK.setAttribute("data-gs-party-block", "1");
                  eK.style.cssText = "display:flex;flex-direction:column;gap:4px;padding:4px 0px 6px 0px;width:fit-content;max-width:100%;";
                  eC.forEach((eN, eO) => {
                    const eP = ew.get(eN[0]) || eu; const eQ = document.createElement("div"); eQ.className = "gs-full-party"; eQ.style.background = dX(eP, 0.22); eQ.style.borderColor = dX(eP, 0.8); eQ.style.color = eP; eQ.style.boxShadow = "0 0 4px " + dX(eP, 0.15); eQ.style.pointerEvents = "auto"; eQ.style.cursor = "pointer"; eQ.innerHTML = "<i class=\"fas fa-users\" style=\"font-size:11px;color:inherit;\"></i><span>FULL PARTY (" + eN.length + ")</span>"; eK.appendChild(eQ); let eR = null; eQ.addEventListener("click", async (eS) => {
                      eS.stopPropagation(); eS.preventDefault(); if (eR) {
                        eR.remove();
                        eR = null;
                        return;
                      } const eT = await Promise.all(eN.map(async (eY) => {
                        try {
                          const eZ = await br.getUserById(eY);
                          const f0 = eZ?.user || eZ;
                          const f1 = f0?.avatar || null;
                          return { "uid": eY, "name": f0?.username || eY, "avatar": f1 };
                        }
                        catch (f2) {
                          return { "uid": eY, "name": eY, "avatar": null };
                        }
                      })); if (eR) {
                        eR.remove();
                        eR = null;
                        return;
                      } eR = document.createElement("div"); eR.style.cssText = "position:fixed;z-index:99999;border-radius:10px;padding:10px 13px;font-size:12px;color:#fff;min-width:180px;background:" + dX(eP, 0.97) + ";backdrop-filter:blur(16px);border:1px solid " + dX(eP, 0.45) + ";box-shadow:0 4px 24px " + dX(eP, 0.35) + ";"; const eU = "<div style=\"font-weight:800;font-size:11px;letter-spacing:0.08em;opacity:0.65;margin-bottom:8px;text-transform:uppercase;\">\uD83D\uDC65 Party (" + eN.length + ")</div>"; const eV = eT.map(eY => { const eZ = eY.avatar ? eY.avatar.startsWith("http") ? eY.avatar : "https://" + window.location.hostname + "/api/" + eY.avatar : null; const f0 = eZ ? "<img src=\"" + eZ + "\" style=\"width:26px;height:26px;border-radius:5px;flex-shrink:0;object-fit:cover;\">" : "<div style=\"width:26px;height:26px;border-radius:5px;flex-shrink:0;background:rgba(255,255,255,0.1);\"></div>"; return "<a href=\"/user/" + eY.uid + "\" style=\"display:flex;align-items:center;gap:8px;margin-bottom:5px;text-decoration:none;color:#fff;padding:4px 6px;border-radius:6px;\" onmouseover=\"this.style.background='rgba(255,255,255,0.1)'\" onmouseout=\"this.style.background='transparent'\">" + f0 + "<span style=\"font-weight:700;font-size:12px;\">" + (eY.name || eY.uid) + "</span></a>"; }).join(""); eR.innerHTML = eU + eV; document.body.appendChild(eR); const eW = eQ.getBoundingClientRect(); eR.style.left = eW.left + eW.width / 2 - eR.offsetWidth / 2 + "px"; eR.style.top = eW.top - eR.offsetHeight - 8 + "px"; const eX = eY => {
                        if (eR && !eR.contains(eY.target) && eY.target !== eQ) {
                          eR.remove();
                          eR = null;
                          document.removeEventListener("click", eX, true);
                        }
                      }; setTimeout(() => document.addEventListener("click", eX, true), 0);
                    });
                  });
                  let eL = et;
                  const eM = Array.from(et.querySelectorAll("a[href^=\"/user/\"]"));
                  if (eM.length > 0) {
                    let eN = eM[0];
                    while (eN && eN !== et) {
                      if (eM.every(eO => eN.contains(eO))) {
                        eL = eN;
                        break;
                      }
                      eN = eN.parentElement;
                    }
                  }
                  eL.appendChild(eK);
                } if (eC.size === 0 && eD >= 2) {
                  const eO = "#e74c3c";
                  const eP = document.createElement("div");
                  eP.setAttribute("data-gs-party-block", "1");
                  eP.style.cssText = "display:inline-flex;flex-direction:column;gap:4px;padding:4px 0px 6px 0px;width:fit-content;";
                  const eQ = document.createElement("div");
                  eQ.className = "gs-full-party";
                  eQ.style.background = dX(eO, 0.22);
                  eQ.style.borderColor = dX(eO, 0.8);
                  eQ.style.color = eO;
                  eQ.style.boxShadow = "0 0 4px " + dX(eO, 0.15);
                  eQ.style.margin = "6px 0px 6px 4px";
                  eQ.innerHTML = "<i class=\"fas fa-dice\" style=\"font-size:11px;color:inherit;\"></i><span>ALL RANDOMS</span>";
                  eP.appendChild(eQ);
                  const eR = Array.from(et.querySelectorAll("a[href^=\"/user/\"]"));
                  let eS = et;
                  if (eR.length > 0) {
                    let eT = eR[0];
                    while (eT && eT !== et) {
                      if (eR.every(eU => eT.contains(eU))) {
                        eS = eT;
                        break;
                      }
                      eT = eT.parentElement;
                    }
                  }
                  eS.appendChild(eP);
                }
            });
        }; let ek = location.pathname; let el = false; const em = () => {
          if (el)
            return; el = true; requestAnimationFrame(() => { el = false; ej(); });
        }; setInterval(() => {
          if (location.pathname !== ek) {
            ek = location.pathname;
            e2 = null;
            e4 = false;
            dY = new Map();
            e0 = new Set();
            e5 = new Set();
            eb = null;
            ei = "";
            document.querySelectorAll("[data-gs-party-block],[data-gs-rand]").forEach(ep => ep.remove());
          } if (!dV())
            return; const eo = e6(); if (eo && eo !== e2)
            e7();
        }, 500); let en = null; new MutationObserver(eo => {
          if (!dV() || !e4)
            return; const ep = eo.some(eq => [...eq.addedNodes].some(er => er.nodeType === 1 && er.querySelector?.("a[href^=\"/user/\"]"))); if (!ep)
            return; clearTimeout(en); en = setTimeout(em, 150);
        }).observe(document.body, { "childList": true, "subtree": true }); setTimeout(() => {
          if (dV())
            e7();
        }, 50);
      })()); const cw = async () => {
        try {
          ci.removeMenu();
          const dU = window.location.pathname.match(/\/(pre-match|veto)\/([a-f0-9-]{36})/);
          if (dU && (!c4.preMatchData?.matchId || c4.preMatchData.matchId !== dU[2])) {
            try {
              const dV = await br.getPreMatchById(dU[2]);
              if (dV)
                c4.preMatchData = dV;
            }
            catch { }
          }
          if (localStorage.getItem("um_token")) {
            document.body.classList.add("pow-loggedin");
          }
          else {
            document.body.classList.remove("pow-loggedin");
          }
          if (bH.websiteModifiers.enabled) {
            const dW = bH.websiteModifiers.subsettings.accentHexColorCode.value;
            const dX = bH.websiteModifiers.subsettings.borderHexColorCode.value;
            if (bK(dW)) {
              const dY = bu(dW, true);
              const dZ = /^(-?[\d.]+)\s+([\d.]+)%\s+([\d.]+)%$/.exec(dY);
              let e0 = dY;
              if (dZ) {
                const ea = dZ[1], eb = dZ[2];
                const ec = Math.max(0, parseFloat(dZ[3]) - 14);
                e0 = ea + " " + eb + "% " + ec + "%";
              }
              const e1 = dW.replace("#", "");
              const e2 = parseInt(e1.slice(0, 2), 16), e3 = parseInt(e1.slice(2, 4), 16), e4 = parseInt(e1.slice(4, 6), 16);
              const e5 = 0.2126 * e2 + 0.7152 * e3 + 0.0722 * e4;
              const e6 = e5 < 140 ? "0 0% 100%" : "0 0% 8%";
              const e7 = document.documentElement;
              e7.style.setProperty("--accent", dY, "important");
              e7.style.setProperty("--accent-dark", e0, "important");
              e7.style.setProperty("--accent-foreground", e6, "important");
              e7.style.setProperty("--pow-accent", "#" + e1, "important");
              let e8 = document.getElementById("pow-accent-override");
              if (!e8) {
                e8 = document.createElement("style");
                e8.id = "pow-accent-override";
                document.head.appendChild(e8);
              }
              e8.textContent = "\n                        :root, html, body, [data-theme] {\n                            --accent: " + dY + " !important;\n                            --accent-dark: " + e0 + " !important;\n                            --accent-foreground: " + e6 + " !important;\n                            --pow-accent: #" + e1 + " !important;\n                        }\n                    ";
              const e9 = document.getElementById("lightning-btn");
              if (e9) {
                e9.style.background = "#" + dW;
                e9.onmouseleave = () => e9.style.background = "#" + dW;
              }
            }
            if (bK(dX)) {
              document.documentElement.style.setProperty("--border", bu(dX, true), "important");
            }
          }
          if (bH.websiteModifiers.enabled && bH.websiteModifiers.subsettings.customBackgroundUrl.value.length > 0) {
            const ed = bH.websiteModifiers.subsettings.customBackgroundUrl.value;
            const ee = bH.websiteModifiers.subsettings.customBackgroundTint.value;
            const ef = 1 - ee / 100;
            const eg = /\.(mp4|webm|mov|ogg|avi|mkv)(\?.*)?$/i.test(ed) || ed.includes("video") || /cdn\.discordapp\.com\/attachments\/.*\.(mp4|webm|mov)/i.test(ed) || /media\.discordapp\.net\/attachments\/.*\.(mp4|webm|mov)/i.test(ed);
            const eh = document.getElementById("pow-bg-video");
            if (eh)
              eh.remove();
            const ei = document.getElementById("pow-bg-overlay");
            if (ei)
              ei.remove();
            if (eg) {
              document.body.style.background = "#000";
              const ej = document.createElement("video");
              ej.id = "pow-bg-video";
              ej.src = ed;
              ej.autoplay = true;
              ej.loop = true;
              ej.muted = true;
              ej.playsInline = true;
              ej.style.cssText = "position:fixed;top:0;left:0;width:100vw;height:100vh;object-fit:cover;z-index:-1;pointer-events:none;";
              document.body.prepend(ej);
              ej.play().catch(() => { });
              const ek = document.createElement("div");
              ek.id = "pow-bg-overlay";
              ek.style.cssText = "position:fixed;top:0;left:0;width:100vw;height:100vh;z-index:-1;pointer-events:none;background:rgba(0,0,0," + ef + ");";
              ej.after(ek);
            }
            else {
              document.body.style.background = "linear-gradient(rgba(0, 0, 0, " + ef + "), rgba(0, 0, 0, " + ef + ")), url(\"" + ed + "\") center center/cover no-repeat fixed";
            }
          }
          else {
            document.body.style.background = "";
            const el = document.getElementById("pow-bg-video");
            if (el)
              el.remove();
            const em = document.getElementById("pow-bg-overlay");
            if (em)
              em.remove();
          }
          if (window.location.pathname === "/register") {
            co(en => {
              if (window.location.pathname !== "/register")
                return; const eo = document.querySelector("form"); if (!eo || eo._powDone)
                return; eo._powDone = true; en.disconnect(); const ep = () => getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim() || "#e8a8d8"; const eq = fk => {
                  const fl = (fk || "").replace("#", "").match(/.{1,2}/g); if (!fl || fl.length < 3)
                    return "232,168,216"; return fl.slice(0, 3).map(fm => parseInt(fm, 16)).join(",");
                }; const er = eq(ep()); const es = document.createElement("style"); es.id = "pow-reg-style"; es.textContent = "\n                        @keyframes powRegFade { from { opacity:0; transform: translateY(16px); filter: blur(8px);} to { opacity:1; transform:none; filter: blur(0);} }\n                        @keyframes powRegHalo { 0% { transform: scale(.7); opacity:.55;} 100% { transform: scale(1.7); opacity:0;} }\n                        @keyframes powRegShimmer { 0% { background-position: 0% 50%;} 100% { background-position: 200% 50%;} }\n                        @keyframes powRegBlink { 0%,49% { opacity:1;} 50%,100% { opacity:0;} }\n                        @keyframes powRegSpin { to { transform: rotate(360deg);} }\n                        @keyframes powRegRipple { 0% { transform: scale(0); opacity:.6;} 100% { transform: scale(2.6); opacity:0;} }\n                        @keyframes powRegBreathe { 0%,100% { box-shadow: 0 30px 80px rgba(0,0,0,.7), 0 0 0 1px rgba(" + er + ",.10) inset, 0 0 32px rgba(" + er + ",.10);} 50% { box-shadow: 0 30px 80px rgba(0,0,0,.7), 0 0 0 1px rgba(" + er + ",.20) inset, 0 0 56px rgba(" + er + ",.22);} }\n                        @keyframes powRegScan { 0% { transform: translateX(-110%);} 100% { transform: translateX(110%);} }\n\n                        /* strip site form chrome */\n                        body.pow-reg-page form, body.pow-reg-page form > div { background: transparent !important; border: none !important; box-shadow: none !important; padding: 0 !important; margin: 0 !important; max-width: none !important; width: 100% !important; }\n                        body.pow-reg-page form > div:has(iframe) { display:flex !important; justify-content:center !important; padding: 14px 0 4px !important; animation: powRegFade .55s cubic-bezier(.2,.7,.2,1) .25s both !important; }\n                        body.pow-reg-page form iframe { border-radius: 4px !important; }\n\n                        body.pow-reg-page form button[type=submit] {\n                            width:100% !important; padding: 14px 22px !important; margin-top: 14px !important;\n                            background: linear-gradient(135deg, rgba(" + er + ",.95), rgba(" + er + ",.45), rgba(" + er + ",.95)) !important;\n                            background-size: 200% 100% !important; animation: powRegShimmer 6s linear infinite, powRegFade .55s cubic-bezier(.2,.7,.2,1) .35s both !important;\n                            border: 1px solid rgba(" + er + ",.55) !important; border-radius: 12px !important; color: #fff !important;\n                            font: 800 12px/1 'Segoe UI', sans-serif !important; letter-spacing: 5px !important; text-transform: uppercase !important;\n                            cursor: pointer !important; position: relative !important; overflow: hidden !important;\n                            transition: letter-spacing .3s ease, transform .15s ease, box-shadow .25s ease !important;\n                            box-shadow: 0 10px 28px rgba(0,0,0,.55), 0 0 22px rgba(" + er + ",.22) !important;\n                        }\n                        body.pow-reg-page form button[type=submit]::before { content:'' !important; position:absolute !important; inset:0 !important; background: linear-gradient(120deg, transparent 30%, rgba(255,255,255,.38) 50%, transparent 70%) !important; transform: translateX(-110%) !important; pointer-events:none !important; }\n                        body.pow-reg-page form button[type=submit]:hover:not(:disabled) { letter-spacing: 7px !important; transform: translateY(-1px) !important; box-shadow: 0 16px 40px rgba(0,0,0,.7), 0 0 38px rgba(" + er + ",.5) !important; }\n                        body.pow-reg-page form button[type=submit]:hover:not(:disabled)::before { animation: powRegScan .9s cubic-bezier(.2,.7,.2,1); }\n                        body.pow-reg-page form button[type=submit]:active:not(:disabled) { transform: translateY(0) !important; }\n                        body.pow-reg-page form button[type=submit]:disabled { opacity: .55 !important; cursor: wait !important; animation: none !important; letter-spacing: 5px !important; }\n\n                        body.pow-reg-page form a { color: rgba(" + er + ",1) !important; text-decoration: none !important; font-weight: 700 !important; position: relative !important; }\n                        body.pow-reg-page form a::after { content:''; position:absolute; left:0; right:0; bottom:-2px; height:1px; background: rgba(" + er + ",1); transform: scaleX(0); transform-origin: left center; transition: transform .25s cubic-bezier(.2,.7,.2,1); }\n                        body.pow-reg-page form a:hover::after { transform: scaleX(1); }\n                        body.pow-reg-page form > div:has(a) { font-size: 11px !important; color: rgba(220,180,225,.45) !important; text-align: center !important; padding: 14px 0 0 !important; animation: powRegFade .55s cubic-bezier(.2,.7,.2,1) .45s both !important; }\n\n                        /* === Card === */\n                        .pow-reg-scene { font-family: 'Segoe UI', sans-serif; max-width: 380px; margin: 50px auto; padding: 0 16px; animation: powRegFade .7s cubic-bezier(.2,.7,.2,1) both; }\n                        .pow-reg-card { position: relative; padding: 30px 24px 22px; background: linear-gradient(180deg, rgba(28,16,42,.78), rgba(14,8,22,.88)); border: 1px solid rgba(" + er + ",.18); border-radius: 18px; backdrop-filter: blur(22px); -webkit-backdrop-filter: blur(22px); animation: powRegBreathe 6s ease-in-out infinite; overflow: hidden; }\n                        .pow-reg-card::before { content:''; position:absolute; top:0; left:0; right:0; height:1px; background: linear-gradient(90deg, transparent, rgba(" + er + ",.6), transparent); }\n\n                        /* hero */\n                        .pow-reg-hero { text-align: center; padding-bottom: 16px; }\n                        .pow-reg-ava-wrap { position: relative; width: 92px; height: 92px; margin: 0 auto 16px; }\n                        .pow-reg-halo { position:absolute; inset:0; border-radius:50%; border: 1px solid rgba(" + er + ",.45); animation: powRegHalo 2.4s cubic-bezier(.2,.7,.2,1) infinite; pointer-events:none; }\n                        .pow-reg-halo:nth-of-type(2) { animation-delay: .8s; }\n                        .pow-reg-halo:nth-of-type(3) { animation-delay: 1.6s; }\n                        .pow-reg-ava { width: 92px; height: 92px; border-radius: 50%; object-fit: cover; background: #100818; box-shadow: 0 0 0 1px rgba(" + er + ",.5), 0 0 28px rgba(" + er + ",.3); transition: transform .4s cubic-bezier(.2,.7,.2,1.4), box-shadow .3s ease, filter .3s ease; cursor: pointer; position: relative; z-index: 2; display: block; }\n                        .pow-reg-ava-wrap:hover .pow-reg-ava { transform: scale(1.06); box-shadow: 0 0 0 1px rgba(" + er + ",1), 0 0 44px rgba(" + er + ",.6); }\n                        .pow-reg-ava.loading { filter: grayscale(.5) brightness(.7); }\n                        .pow-reg-ava-refresh { position: absolute; bottom: -3px; right: -3px; width: 28px; height: 28px; border-radius: 50%; background: #100818; border: 1px solid rgba(" + er + ",.6); color: rgba(" + er + ",1); display: flex; align-items: center; justify-content: center; cursor: pointer; font-size: 10px; padding: 0; transition: transform .4s cubic-bezier(.2,.7,.2,1.4), background .25s ease, color .25s ease; z-index: 4; }\n                        .pow-reg-ava-refresh:hover { transform: rotate(180deg); background: rgba(" + er + ",1); color: #100818; }\n                        .pow-reg-ava-refresh.spinning i { animation: powRegSpin .7s linear infinite; }\n                        .pow-reg-ava-grid { display:grid; grid-template-columns: repeat(5, 34px); justify-content:center; gap:7px; margin: -4px 0 14px; min-height:75px; }\n                        .pow-reg-ava-choice { width:34px; height:34px; border-radius:50%; border:1px solid rgba(" + er + ",.18); background:rgba(" + er + ",.05); padding:0; overflow:hidden; cursor:pointer; opacity:.68; transition: transform .2s ease, opacity .2s ease, border-color .2s ease, box-shadow .2s ease; }\n                        .pow-reg-ava-choice img { width:100%; height:100%; object-fit:cover; display:block; }\n                        .pow-reg-ava-choice:hover { opacity:1; transform:translateY(-2px); border-color:rgba(" + er + ",.7); }\n                        .pow-reg-ava-choice.active { opacity:1; border-color:rgba(" + er + ",1); box-shadow:0 0 0 1px rgba(" + er + ",.5), 0 0 16px rgba(" + er + ",.45); }\n\n                        /* name */\n                        .pow-reg-name { font-size: 22px; font-weight: 800; line-height: 1.2; min-height: 28px; margin: 0 0 8px; padding: 0 4px; word-break: break-all; color: transparent; background: linear-gradient(90deg, #fff 0%, rgba(" + er + ",1) 50%, #fff 100%); background-size: 200% 100%; -webkit-background-clip: text; background-clip: text; animation: powRegShimmer 6s linear infinite; transition: opacity .25s ease; }\n                        .pow-reg-name::after { content:'_'; margin-left: 2px; -webkit-text-fill-color: rgba(" + er + ",1); animation: powRegBlink 1s steps(1) infinite; }\n                        .pow-reg-name.loading { opacity: .5; }\n\n                        /* mode badge */\n                        .pow-reg-mode { display: inline-flex; align-items: center; gap: 6px; padding: 3px 11px; border-radius: 99px; border: 1px solid rgba(" + er + ",.22); background: rgba(" + er + ",.06); font-size: 9px; font-weight: 800; letter-spacing: 1.4px; color: rgba(" + er + ",1); text-transform: uppercase; transition: all .25s ease; }\n                        .pow-reg-mode-dot { width: 5px; height: 5px; border-radius: 50%; background: rgba(" + er + ",1); box-shadow: 0 0 6px rgba(" + er + ",.9); }\n\n                        /* === Action dock === */\n                        .pow-reg-dock { display: flex; justify-content: center; gap: 14px; margin-top: 4px; padding: 16px 0 6px; border-top: 1px solid rgba(" + er + ",.10); }\n                        .pow-reg-act { position: relative; width: 44px; height: 44px; border-radius: 50%; border: 1px solid rgba(" + er + ",.22); background: rgba(" + er + ",.05); color: rgba(245,225,240,.85); display: flex; align-items: center; justify-content: center; cursor: pointer; padding: 0; font-size: 14px; overflow: visible; transition: transform .25s cubic-bezier(.2,.7,.2,1.4), border-color .2s ease, background .2s ease, box-shadow .25s ease, color .2s ease; }\n                        .pow-reg-act > i { transition: transform .3s cubic-bezier(.2,.7,.2,1.4); pointer-events: none; }\n                        .pow-reg-act:hover { transform: translateY(-3px); border-color: rgba(" + er + ",.65); background: rgba(" + er + ",.14); color: #fff; box-shadow: 0 10px 22px rgba(0,0,0,.5), 0 0 22px rgba(" + er + ",.4); }\n                        .pow-reg-act:hover > i { transform: scale(1.18); }\n                        .pow-reg-act.active { border-color: rgba(" + er + ",.9); background: rgba(" + er + ",.22); color: #fff; box-shadow: 0 0 0 1px rgba(" + er + ",.55) inset, 0 0 24px rgba(" + er + ",.45); }\n                        .pow-reg-act-label { position: absolute; top: calc(100% + 6px); left: 50%; transform: translateX(-50%) translateY(-3px); font-size: 9px; font-weight: 800; letter-spacing: 1.4px; text-transform: uppercase; color: rgba(" + er + ",1); opacity: 0; pointer-events: none; transition: opacity .2s ease, transform .2s ease; white-space: nowrap; }\n                        .pow-reg-act:hover .pow-reg-act-label, .pow-reg-act.active .pow-reg-act-label { opacity: 1; transform: translateX(-50%) translateY(0); }\n                        .pow-reg-act .pow-reg-rip { position: absolute; inset: 0; border-radius: 50%; background: radial-gradient(circle, rgba(" + er + ",.55), transparent 60%); transform: scale(0); opacity: 0; pointer-events: none; }\n                        .pow-reg-act.ripping .pow-reg-rip { animation: powRegRipple .6s cubic-bezier(.2,.7,.2,1) both; }\n\n                        /* === Custom input \u2014 slides down on demand === */\n                        .pow-reg-custom { max-height: 0; overflow: hidden; opacity: 0; transition: max-height .35s cubic-bezier(.2,.7,.2,1), opacity .25s ease, margin-top .3s ease; margin-top: 0; }\n                        .pow-reg-custom.open { max-height: 64px; opacity: 1; margin-top: 14px; }\n                        .pow-reg-input-wrap { position: relative; }\n                        .pow-reg-input-wrap::before { content:''; position: absolute; left:0; right:0; bottom:0; height:1px; background: rgba(" + er + ",.20); }\n                        .pow-reg-input-wrap::after { content:''; position: absolute; left:50%; right:50%; bottom:0; height:1px; background: rgba(" + er + ",1); box-shadow: 0 0 8px rgba(" + er + ",.6); transition: left .3s cubic-bezier(.2,.7,.2,1), right .3s cubic-bezier(.2,.7,.2,1); }\n                        .pow-reg-input-wrap:focus-within::after { left: 0; right: 0; }\n                        .pow-reg-input { width: 100%; padding: 11px 60px 11px 26px; border: none; background: transparent; color: #f5e3f5; font: 600 13px/1.2 'Segoe UI', sans-serif; outline: none; box-sizing: border-box; }\n                        .pow-reg-input::placeholder { color: rgba(220,180,225,.32); font-weight: 400; transition: transform .25s ease; }\n                        .pow-reg-input:focus::placeholder { transform: translateX(2px); }\n                        .pow-reg-input-icon { position: absolute; left: 4px; top: 50%; transform: translateY(-50%); color: rgba(" + er + ",.7); font-size: 12px; pointer-events: none; transition: color .2s ease, transform .25s ease; }\n                        .pow-reg-input-wrap:focus-within .pow-reg-input-icon { color: rgba(" + er + ",1); transform: translateY(-50%) scale(1.15); }\n                        .pow-reg-input-apply { position: absolute; right: 0; top: 50%; transform: translateY(-50%); padding: 0 6px; background: transparent; border: none; color: rgba(" + er + ",.7); cursor: pointer; font: 800 10px/1 'Segoe UI', sans-serif; letter-spacing: 1.5px; text-transform: uppercase; transition: color .2s ease, transform .2s ease; }\n                        .pow-reg-input-apply:hover { color: rgba(" + er + ",1); transform: translateY(-50%) translateX(-2px); }\n\n                        .pow-reg-verify { margin-top: 4px; }\n                    "; document.head.appendChild(es); document.body.classList.add("pow-reg-page"); const et = () => {
                  let fk = eo; for (let fl = 0; fl < 6; fl++) {
                    fk = fk?.parentElement;
                    if (!fk || fk === document.body)
                      break;
                    fk.style.setProperty("background", "transparent", "important");
                    fk.style.setProperty("border", "none", "important");
                    fk.style.setProperty("box-shadow", "none", "important");
                    fk.style.setProperty("padding", "0", "important");
                  }
                }; et(); setTimeout(et, 500); document.querySelectorAll("h1,h2,h3,p").forEach(fk => {
                  if (!fk.closest("form"))
                    fk.style.display = "none";
                }); const eu = () => {
                  Array.from(eo.children).forEach(fk => {
                    const fl = fk.querySelector("iframe[src*=\"hcaptcha\"]") || fk.querySelector("[class*=\"captcha\"]") || fk.querySelector("[data-sitekey]") || fk.querySelector(".h-captcha") || fk.className?.includes?.("captcha"); const fm = fk.tagName === "BUTTON" && fk.type === "submit" || fk.querySelector("button[type=\"submit\"]"); const fn = fk.textContent?.includes("Already"); if (!fl && !fm && !fn) {
                      fk.style.setProperty("display", "none", "important");
                    }
                    else {
                      fk.style.removeProperty("display");
                    }
                  });
                }; const ev = new MutationObserver(eu); ev.observe(eo, { "childList": true, "subtree": true }); eu(); const ew = document.createElement("div"); ew.className = "pow-reg-scene"; const ex = document.createElement("div"); ex.className = "pow-reg-card"; const ey = document.createElement("div"); ey.className = "pow-reg-hero"; const ez = document.createElement("div"); ez.className = "pow-reg-ava-wrap"; for (let fk = 0; fk < 3; fk++) {
                  const fl = document.createElement("div");
                  fl.className = "pow-reg-halo";
                  ez.appendChild(fl);
                } const eA = document.createElement("img"); eA.className = "pow-reg-ava"; eA.src = "https://unmatched.gg/api/avatars/user/default.png"; const eB = document.createElement("button"); eB.type = "button"; eB.className = "pow-reg-ava-refresh"; eB.innerHTML = "<i class=\"fas fa-sync\" style=\"pointer-events:none;\"></i>"; ez.appendChild(eA); ez.appendChild(eB); ey.appendChild(ez); const eC = document.createElement("div"); eC.className = "pow-reg-ava-grid"; ey.appendChild(eC); const eD = document.createElement("div"); eD.className = "pow-reg-name loading"; eD.textContent = "generating"; ey.appendChild(eD); const eE = document.createElement("div"); eE.className = "pow-reg-mode"; const eF = document.createElement("span"); eF.className = "pow-reg-mode-dot"; const eG = document.createElement("span"); eG.textContent = "Random Identity"; eE.appendChild(eF); eE.appendChild(eG); ey.appendChild(eE); ex.appendChild(ey); const eH = document.createElement("div"); eH.className = "pow-reg-dock"; const eI = (fm, fn) => { const fo = document.createElement("button"); fo.type = "button"; fo.className = "pow-reg-act"; fo.innerHTML = "<i class=\"fas " + fm + "\" style=\"pointer-events:none;\"></i><span class=\"pow-reg-rip\"></span><span class=\"pow-reg-act-label\">" + fn + "</span>"; fo.addEventListener("click", () => { fo.classList.remove("ripping"); void fo.offsetWidth; fo.classList.add("ripping"); setTimeout(() => fo.classList.remove("ripping"), 650); }); return fo; }; const eJ = eI("fa-dice-d20", "Roll"); const eK = eI("fa-image", "Face"); const eL = eI("fa-pen", "Custom"); const eM = eI("fa-skull", "Deleted"); eH.appendChild(eJ); eH.appendChild(eK); eH.appendChild(eL); eH.appendChild(eM); ex.appendChild(eH); const eN = document.createElement("div"); eN.className = "pow-reg-custom"; const eO = document.createElement("div"); eO.className = "pow-reg-input-wrap"; const eP = document.createElement("i"); eP.className = "fas fa-pen pow-reg-input-icon"; const eQ = document.createElement("input"); eQ.type = "text"; eQ.maxLength = 32; eQ.placeholder = "Type your own name\u2026"; eQ.className = "pow-reg-input"; const eR = document.createElement("button"); eR.type = "button"; eR.className = "pow-reg-input-apply"; eR.textContent = "Apply"; eO.appendChild(eP); eO.appendChild(eQ); eO.appendChild(eR); eN.appendChild(eO); ex.appendChild(eN); eL.addEventListener("click", () => {
                  const fm = !eN.classList.contains("open"); eN.classList.toggle("open", fm); eL.classList.toggle("active", fm); if (fm)
                    setTimeout(() => eQ.focus(), 200);
                }); const eS = document.createElement("div"); eS.className = "pow-reg-verify"; ex.appendChild(eS); ew.appendChild(ex); const eT = document.createElement("input"); eT.type = "checkbox"; eT.style.display = "none"; ew.appendChild(eT); eM.addEventListener("click", () => {
                  eT.checked = !eT.checked; eM.classList.toggle("active", eT.checked); if (eT.checked && eL.classList.contains("active")) {
                    eL.classList.remove("active");
                    eN.classList.remove("open");
                  } eT.dispatchEvent(new Event("change"));
                }); eK.addEventListener("click", () => { eB.classList.add("spinning"); eB.dispatchEvent(new Event("click", { "bubbles": true })); }); window.__powRegSetStep = () => { }; eo.parentElement.insertBefore(ew, eo); eS.appendChild(eo); eQ.addEventListener("keydown", fm => {
                  if (fm.key === "Enter") {
                    fm.preventDefault();
                    eR.click();
                  }
                }); eR.addEventListener("click", () => {
                  const fm = eQ.value.trim(); if (fm.length > 0) {
                    eV = fm;
                    f1 = true;
                    eD.classList.remove("loading");
                    eD.textContent = eV;
                    eG.textContent = "Custom Name";
                    j("Custom username set!", 2000);
                  }
                }); eT.addEventListener("change", () => {
                  f2 = eT.checked; if (f2) {
                    const fm = Math.floor(Math.random() * 900000) + 100000;
                    eV = eU("DeletedUser" + fm);
                    f1 = true;
                    eD.classList.remove("loading");
                    eD.textContent = eV;
                    eG.textContent = "Deleted User";
                  }
                  else {
                    f1 = false;
                    eQ.value = "";
                    eG.textContent = "Random Identity";
                    ff();
                  }
                }); const eU = fm => {
                  let fn = fm; const fo = fn.split(""); const fp = fo.filter(fq => c5[fq]); if (fp.length) {
                    const fq = 1 + Math.floor(Math.random() * 2);
                    const fr = new Set();
                    for (let fs = 0; fs < fq && fr.size < fp.length; fs++) {
                      let ft;
                      do {
                        ft = fp[Math.floor(Math.random() * fp.length)];
                      } while (fr.has(ft) && fr.size < fp.length);
                      fr.add(ft);
                      const fu = fn.indexOf(ft);
                      if (fu !== -1 && c5[ft]) {
                        const fv = fn.split("");
                        fv[fu] = c5[ft];
                        fn = fv.join("");
                      }
                    }
                  } return fn;
                }; let eV = "", eW = null, eX = null, eY = false, eZ = false; let f0 = []; let f1 = false, f2 = false; const f3 = "avatars/user/default.png"; const f4 = fm => "https://unmatched.gg/api/" + String(fm || "").replace(/^\/+/, ""); let f5 = new Set(); let f6 = new Set(); let f7 = false; let f8 = 0; const f9 = new Map(); const fa = fm => {
                  if (!fm)
                    return false; const fn = String(fm).toLowerCase().split("?")[0].split("#")[0]; if (fn.includes("default"))
                    return false; if (fn.endsWith(".png"))
                    return false; return true;
                }; const fb = fm => {
                  if (!fa(fm))
                    return Promise.resolve(false); const fn = String(fm).toLowerCase(); if (f9.has(fn))
                    return Promise.resolve(f9.get(fn)); return new Promise(fo => {
                      let fp = false; let fq = null; const fr = new Image(); const fs = ft => {
                        if (fp)
                          return; fp = true; if (fq)
                          clearTimeout(fq); fr.onload = null; fr.onerror = null; f9.set(fn, ft); fo(ft);
                      }; fq = setTimeout(() => {
                        try {
                          fr.src = "";
                        }
                        catch { } fs(false);
                      }, 3000); fr.onload = () => { fs(!(fr.naturalWidth === 200 && fr.naturalHeight === 200)); }; fr.onerror = () => fs(false); fr.src = f4(fm);
                    });
                }; const fc = fm => {
                  if (!fm)
                    return false; const fn = String(fm).toLowerCase(); if (f6.has(fn))
                    return false; f6.add(fn); return true;
                }; const fd = fm => {
                  if (!fm || f0.length - 1 >= 10)
                    return false; f0.push(fm); fe(); return true;
                }; const fe = () => { eC.innerHTML = ""; f0.forEach(fm => { const fn = document.createElement("button"); fn.type = "button"; fn.className = "pow-reg-ava-choice" + (fm === eW ? " active" : ""); const fo = document.createElement("img"); fo.src = f4(fm); fn.appendChild(fo); fn.addEventListener("click", () => { eW = fm; eA.src = f4(eW); fe(); }); eC.appendChild(fn); }); }; const ff = async () => {
                  if (eY)
                    return; if (f2) {
                      const fm = Math.floor(Math.random() * 900000) + 100000;
                      eV = eU("DeletedUser" + fm);
                      eD.classList.remove("loading");
                      eD.textContent = eV;
                      return;
                    } f1 = false; if (eQ)
                    eQ.value = ""; eY = true; eD.classList.add("loading"); eD.textContent = "generating\u2026"; try {
                      let fn = 0;
                      do {
                        const fo = 3 + Math.floor(Math.random() * 270000);
                        const fp = await br.getUserById(fo);
                        const fq = fp?.user?.username || "";
                        fn++;
                        if (/^Deleted User/i.test(fq) && fn < 15)
                          continue;
                        eV = c6(fq) || "user" + Math.floor(Math.random() * 9999);
                        break;
                      } while (fn < 15);
                      if (!eV)
                        eV = "user" + Math.floor(Math.random() * 9999);
                    }
                  catch {
                    eV = "user" + Math.floor(Math.random() * 9999);
                  } eD.classList.remove("loading"); eD.textContent = eV; eY = false;
                }; const fg = async () => {
                  if (f7)
                    return; f7 = true; const fm = f8; const fn = 10; const fo = 20; const fp = 1400; let fq = 0; try {
                      await new Promise(fr => {
                        let fs = 0; let ft = false; const fu = () => {
                          if (ft)
                            return; ft = true; fr();
                        }; const fv = () => {
                          while (fq < fp) {
                            const fx = Math.floor(Math.random() * 270000);
                            fq++;
                            if (f5.has(fx))
                              continue;
                            f5.add(fx);
                            return fx;
                          } return null;
                        }; const fw = () => {
                          if (ft)
                            return; if (fm !== f8) {
                              fu();
                              return;
                            } if (f0.length - 1 >= fn) {
                              fu();
                              return;
                            } while (fs < fo && f0.length - 1 < fn && fq < fp) {
                              const fx = fv();
                              if (fx === null)
                                break;
                              fs++;
                              ((async () => {
                                try {
                                  const fy = await br.getUserById(fx);
                                  const fz = fy?.user?.avatar;
                                  if (fm === f8 && fz && fa(fz) && fc(fz)) {
                                    const fA = await fb(fz);
                                    if (fm === f8 && fA && f0.length - 1 < fn) {
                                      fd(fz);
                                      if (f0.length - 1 >= fn)
                                        fu();
                                    }
                                  }
                                }
                                catch { } fs--; if (ft)
                                  return; if (f0.length - 1 >= fn)
                                  fu();
                                else if (fq >= fp && fs === 0)
                                  fu();
                                else
                                  fw();
                              })());
                            } if (!ft && fq >= fp && fs === 0)
                            fu();
                        }; fw();
                      });
                    }
                  finally {
                    f7 = false;
                  }
                }; const fh = async () => {
                  if (eZ)
                    return; eZ = true; f8++; f0 = []; eW = null; f5 = new Set(); f6 = new Set([f3.toLowerCase()]); eA.classList.add("loading"); eB.classList.add("spinning"); f0.push(f3); eW = f3; eA.src = f4(f3); fe(); try {
                      await fg();
                      eA.src = f4(eW);
                    }
                  finally {
                    eA.classList.remove("loading");
                    eB.classList.remove("spinning");
                    eZ = false;
                  }
                }; const fi = () => {
                  const fm = document.querySelector("form select"); if (!fm)
                    return []; return Array.from(fm.children).map(fn => fn.value).filter(Boolean);
                }; ff(); fh(); eJ.addEventListener("click", ff); eB.addEventListener("click", fh); const fj = eo.querySelector("button[type=\"submit\"]"); if (fj) {
                  fj.addEventListener("click", async (fm) => {
                    fm.preventDefault(); fm.stopImmediatePropagation(); const fn = document.querySelector("[name=\"h-captcha-response\"]")?.value; if (!fn) {
                      j("Please complete the captcha.");
                      return;
                    } const fo = fi(); const fp = fo[Math.floor(Math.random() * fo.length)] || "US"; const fq = eV || "user" + Math.floor(Math.random() * 9999); const fr = cr(22, cq.ALPHANUMERIC_EXTENDED); const fs = await n(); if (!fs.enabled) {
                      j("Auto-register is temporarily unavailable.", 6000);
                      return;
                    } let ft; try {
                      ft = await o("POST", fs.base + "/new", { "token": k, "hwid": l });
                      if (!ft.address || !ft.mailbox || !ft.access)
                        throw new Error("missing mailbox");
                    }
                    catch (fx) {
                      j("Temporary mailbox unavailable: " + fx.message, 6000);
                      return;
                    } const fu = ft.address; const fv = ft.mailbox; const fw = ft.access; eD.textContent = fq; fj.disabled = true; fj.textContent = "Registering..."; try {
                      window.__powRegSetStep && window.__powRegSetStep(2);
                    }
                    catch { } j("Creating account...", 3000); try {
                      const fy = await b6.post("/user/register", { "username": fq, "password": fr, "email": fu, "country": fp, "captchaToken": fn + " " + cs(), "allowGuestbook": false, "allowBuddyRequest": false }).then(fG => fG.json());
                      if (fy.message || fy.title) {
                        j(fy.message || fy.title, 5000);
                        fj.disabled = false;
                        fj.textContent = "Register";
                        return;
                      }
                      const fz = fy.userId;
                      try {
                        window.__powRegSetStep && window.__powRegSetStep(3);
                      }
                      catch { }
                      j("Account created! Verifying email...", 5000);
                      const fA = getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim() || "#e8a8d8";
                      const fB = "Username: " + fq + "\nPassword: " + fr + "\nEmail: " + fu;
                      const fC = Toastify({ "text": "<div style=\"display:flex;align-items:flex-start;gap:9px;font-family:Segoe UI,sans-serif;cursor:pointer;\">" + "<span style=\"font-size:16px;flex-shrink:0;margin-top:1px;filter:drop-shadow(0 0 4px " + fA + ")\">\uD83D\uDC3E</span>" + "<div style=\"display:flex;flex-direction:column;gap:3px;\">" + "<div style=\"font-size:10px;color:rgba(220,160,210,0.5);text-transform:uppercase;letter-spacing:0.6px;font-weight:700;\">Click to copy</div>" + "<div style=\"font-size:12px;color:#f0d8f5;\"><span style=\"color:rgba(200,150,210,0.55);\">User: </span>" + fq + "</div>" + "<div style=\"font-size:12px;color:#f0d8f5;\"><span style=\"color:rgba(200,150,210,0.55);\">Pass: </span>\u2022\u2022\u2022\u2022\u2022\u2022\u2022\u2022</div>" + "<div style=\"font-size:11px;color:rgba(200,160,210,0.6);\">" + fu + "</div>" + "</div></div>", "duration": 120000, "style": { "background": "linear-gradient(145deg,rgba(14,8,24,0.97),rgba(20,11,32,0.97))", "border-radius": "10px", "border": "1px solid " + fA + "55", "box-shadow": "0 6px 24px rgba(0,0,0,0.7)", "cursor": "pointer", "backdrop-filter": "blur(16px)" }, "onClick": () => { navigator.clipboard.writeText(fB).then(() => j("Copied!")).catch(() => { }); } });
                      fC.showToast();
                      let fD = false;
                      const fE = Date.now();
                      const fF = setInterval(async () => {
                        if (fD)
                          return; if (Date.now() - fE > 19 * 60000) {
                            clearInterval(fF);
                            j("Verification email did not arrive. Please check the address and try again.", 8000);
                            fj.disabled = false;
                            fj.textContent = "Register";
                            return;
                          } fD = true; try {
                            const fG = await o("GET", fs.base + "/" + encodeURIComponent(fv), null, fw);
                            const fH = Array.isArray(fG) ? fG : fG.messages || [];
                            if (!fH.length)
                              return;
                            fH.sort((fN, fO) => (fO["posix-millis"] || 0) - (fN["posix-millis"] || 0));
                            const fI = fH[0].body?.text || fH[0].body?.html || "";
                            const fJ = fI.match(/https?:\/\/[^\s"'<>\]]+/g) || [];
                            const fK = fJ.map(fN => fN.replace(/[).,;]+$/, "")).find(fN => /^https?:\/\/(?:[\w-]+\.)?unmatched\.gg\//i.test(fN) && /confirm|verif|activ/i.test(fN));
                            if (!fK)
                              return;
                            const fL = new URL(fK);
                            const fM = fL.searchParams.get("code") || fL.pathname.split("/").filter(Boolean).pop();
                            if (!fM)
                              return;
                            clearInterval(fF);
                            b6.post("/auth/confirm/" + encodeURIComponent(fM), { "value": cs() }).then(fN => fN.json()).then(async (fN) => {
                              if (!fN.token) {
                                j("Activation failed");
                                window.open(fK);
                                return;
                              } const fO = bz.get("accounts", {}); fO[fz] = fN.token + "=sep=" + fN.refreshToken.split(" ")[0]; bz.set("accounts", fO); const fP = bz.get("insert", {}); fP[fz] = { "identifier": fu, "password": fr }; bz.set("insert", fP); localStorage.setItem("um_token", fN.token); localStorage.setItem("um_refresh_token", fN.refreshToken.split(" ")[0]); if (eW && !eW.includes("default")) {
                                await new Promise(fT => setTimeout(fT, 500));
                                const fQ = fT => /png/i.test(fT) ? "png" : /webp/i.test(fT) ? "webp" : /gif/i.test(fT) ? "gif" : "jpg";
                                let fR = false;
                                let fS = "";
                                for (let fT = 0; fT < 3 && !fR; fT++) {
                                  try {
                                    if (fT > 0)
                                      await new Promise(g0 => setTimeout(g0, 700 * fT));
                                    const fU = await fetch("https://unmatched.gg/api/" + eW, { "mode": "cors" });
                                    if (!fU.ok) {
                                      fS = "src " + fU.status;
                                      continue;
                                    }
                                    const fV = await fU.arrayBuffer();
                                    if (!fV.byteLength) {
                                      fS = "empty src";
                                      continue;
                                    }
                                    const fW = fU.headers.get("content-type") || "image/jpeg";
                                    const fX = new File([fV], "avatar." + fQ(fW), { "type": fW });
                                    const fY = new FormData();
                                    fY.append("file", fX);
                                    const fZ = await fetch("https://unmatched.gg/api/user/" + fz + "/avatar", { "method": "POST", "headers": { "Authorization": "Bearer " + fN.token }, "body": fY });
                                    if (fZ.ok) {
                                      fR = true;
                                      break;
                                    }
                                    fS = "upload " + fZ.status;
                                  }
                                  catch (g0) {
                                    fS = g0 && g0.message || "net";
                                  }
                                }
                                if (!fR) {
                                  try {
                                    j("\u26A0 Avatar upload failed (" + fS + ") \u2014 set it manually from profile", 6000);
                                  }
                                  catch { }
                                }
                              } window.location = "/";
                            }).catch(fN => j("Confirm error: " + fN.message, 5000));
                          }
                        catch (fN) {
                          if (Date.now() - fE > 30000)
                            j("Waiting for mail: " + fN.message, 3000);
                        }
                        finally {
                          fD = false;
                        }
                      }, fs.poll);
                    }
                    catch (fG) {
                      j("Registration error: " + fG.message, 5000);
                      fj.disabled = false;
                      fj.textContent = "Register";
                    }
                  }, true);
                }
            });
          }
          if (window.location.pathname.startsWith("/user/")) {
            const en = window.location.pathname.match(/\d+/);
            if (en) {
              const eo = en[0];
              const ep = null;
              const eq = new MutationObserver((er, es) => {
                const et = document.querySelector(".fab.fa-discord"); if (et) {
                  es.disconnect();
                  const eu = et.parentElement.parentElement;
                  const ev = document.getElementById("userBannerContainer");
                  const ew = ev.parentElement.lastChild;
                  const ex = ew.querySelectorAll(".bg-white\\/30");
                  const ey = ew.querySelectorAll(".border-white\\/30");
                  [...document.querySelectorAll("#lightning")].forEach(ez => ez.remove());
                  [...document.querySelectorAll("#pirex-leak")].forEach(ez => ez.remove());
                  ex.forEach(ez => { ez.style.backgroundColor = ""; });
                  ey.forEach(ez => { ez.style.borderColor = ""; });
                  ew.style.removeProperty("--accent");
                  ev.style.removeProperty("--accent");
                  if (bH.simpleDiscord && bH.simpleDiscord.enabled) {
                    const ez = et.parentElement.getAttribute("href");
                    if (ez && !ez.includes("lookup")) {
                      const eA = "https://id.rappytv.com/" + ez.substring(ez.indexOf("users/") + 6);
                      et.parentElement.setAttribute("href", eA);
                    }
                  }
                  if (ep) {
                    const eB = s("div", "relative group transition-all hover:text-accent");
                    eB.id = "pirex-leak";
                    const eC = s("i", "fas fa-user-secret");
                    eB.appendChild(eC);
                    bO(eC, "Leak: " + ep);
                    eu.appendChild(eB);
                  }
                }
              });
              eq.observe(document.body, { "childList": true, "subtree": true });
            }
          }
        }
        catch (er) {
          console.error("[power] aJ error:", er);
        }
      }; const cx = () => {
        if (!bH.adBlocker?.enabled)
          return; document.querySelectorAll("a[href*=\"/api/campaign/\"]").forEach(dU => { const dV = dU.closest("div"); dU.style.setProperty("display", "none", "important"); }); document.querySelectorAll("img[src*=\"/assets/campaign/\"]").forEach(dU => { const dV = dU.closest("div"); dU.style.setProperty("display", "none", "important"); });
      }; const cy = () => {
        if (document.querySelector("#lightning-btn"))
          return; const dU = document.createElement("button"); dU.id = "lightning-btn"; dU.style.cssText = "position:fixed;right:5.5rem;bottom:1rem;width:2.8rem;height:2.8rem;display:flex;align-items:center;justify-content:center;background:var(--pow-accent,#e8a8d8);border:none;border-radius:12px;box-shadow:0 4px 18px rgba(200,140,190,0.5);cursor:pointer;z-index:99999;padding:0;transition:all 0.2s;"; dU.innerHTML = "<i class=\"fas fa-paw\" style=\"color:#fff;font-size:1.1rem;pointer-events:none;\"></i>"; dU.onmouseenter = () => { const dV = getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim(); dU.style.background = bL(dV || "#e8a8d8"); dU.style.transform = "scale(1.07)"; }; dU.onmouseleave = () => { dU.style.background = "var(--pow-accent,#e8a8d8)"; dU.style.transform = ""; }; dU.addEventListener("click", () => {
            document.body.classList.remove("pompieru-header-menu");
            if (document.getElementById("power-popup")) {
              ci.removeMenu();
            }
            else {
              ci.mainPage();
            }
          }); document.body.appendChild(dU);
      }; const cz = () => { const dU = history.pushState; history.pushState = function(...dW) { dU.apply(this, dW); cw(); }; const dV = history.replaceState; history.replaceState = function(...dW) { dV.apply(this, dW); cw(); }; g.addEventListener("popstate", cw); document.addEventListener("DOMContentLoaded", cw); }; cw().catch(() => { }); if (bH.adBlocker?.enabled) {
        new MutationObserver(cx).observe(document.documentElement, { "childList": true, "subtree": true });
      } if (document.body)
        cy();
      else
        document.addEventListener("DOMContentLoaded", cy); const cA = new MutationObserver(() => {
          if (!document.querySelector("#lightning-btn") && document.body)
            cy();
        }); cA.observe(document.documentElement, { "childList": true, "subtree": false }); const cB = async () => {
          cm(); ck(); cl(); cz(); try {
            const dV = localStorage.getItem("um_token");
            const dW = localStorage.getItem("um_refresh_token");
            if (dV && dW) {
              const dX = JSON.parse(atob(dV.split(".")[1]))["unmatched.UserId"];
              if (dX) {
                const dY = bz.get("accounts", {});
                dY[dX] = dV + "=sep=" + dW.split(" ")[0];
                Object.keys(dY).forEach(dZ => {
                  if (!dZ || dZ === "0" || dZ === "undefined")
                    delete dY[dZ];
                });
                bz.set("accounts", dY);
              }
            }
          }
            catch (dZ) { } let dU = bz.get("accounts", {}); for (let [e0, e1] of Object.entries(dU)) {
              let [e2, e3] = e1.split("=sep=");
              if (bq() === e0) {
                continue;
              }
              const e4 = bp(e2);
              if (!e4) {
                continue;
              }
              const e5 = new Date().getTime() - e4.iat * 1000;
              if (e5 > 43200000 && e5 < 1210000000) {
                const e6 = { "token": e2, "refreshToken": e3 };
                b6.post("/auth/refresh-token", e6, { "Authorization": "Bearer " + e2 }).then(e7 => e7.json()).then(e7 => {
                  if (e7.token) {
                    dU[e0] = e7.token + "=sep=" + e7.refreshToken.split(" ")[0];
                    bz.set("accounts", dU);
                  }
                }).catch(() => { });
              }
            } bz.set("accounts", dU); setTimeout(() => {
              let e7 = bq(); if (e7) {
                br.getUserById(e7).then(e8 => {
                  if (bV(e8.user, bm.MonthlyGift) && bV(e8.user, bm.SubscriptionKeys)) {
                    b6.post("/keys/gift/info").then(e9 => e9.json()).then(e9 => {
                      if (e9.canGift) {
                        j("You can generate a gift key!", 5000);
                      }
                    });
                  }
                }).catch(e8 => { });
              }
            }, 2500);
        }; cB();
    }; (async function() {
      if (unsafeWindow.__POWER_INNER__)
        return; unsafeWindow.__POWER_INNER__ = true; var f = {
          "set": function(g, h) {
            try {
              GM_setValue(g, typeof h === "object" ? "__j:" + JSON.stringify(h) : h);
            }
            catch (i) { }
          }, "get": function(g, h) {
            try {
              const i = GM_getValue(g);
              if (!i)
                return h;
              if (typeof i === "string" && i.startsWith("__j:"))
                return JSON.parse(i.slice(4));
              return i;
            }
            catch (j) {
              return h;
            }
          }
        }; if (document.title === "Just a moment...")
        return; if (window.location.href.includes("unmatched.gg/api/"))
        return; if (window.location.href.includes("unmatched.gg/assets/"))
        return; if (!unsafeWindow.__POWER_MAIN__) {
          unsafeWindow.__POWER_MAIN__ = true;
          c([f, GM_addStyle, GM.notification, GM.getValue, GM.setValue, GM.listValues], unsafeWindow, () => { });
        }
    }());
}());
((() => {
  const a = () => {
    try {
/* SECTION 3 - Additional navigation spacing fix. */
      let b = document.getElementById("godsense-user-section-gap-fix-lite");
      if (!b) {
        b = document.createElement("style");
        b.id = "godsense-user-section-gap-fix-lite";
        (document.head || document.documentElement).appendChild(b);
      }
      b.textContent = "\nbody.pow-loggedin #user-section > button {\n    min-width: 0;\n}\n#user-section > div.cursor-pointer.rounded-lg.transition.hover\\:bg-popover {\n    margin-left: 4px;\n}\n";
    }
    catch (c) { }
  }; if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", a, { "once": true });
  }
  else {
    a();
  } window.addEventListener("load", () => setTimeout(a, 300), { "once": true });
})());
/* SECTION 4 - Queue inspector / queue peek widget. */
;
(function _queuePeek() {
  const a = "https://api.uwulose.tech/v1/qx-niyua-queues-142a3785"; const b = /^(1v1|2v2|3v3|5v5|premier)$/i; const c = /(?:in queue|\u0432\s+\u043f\u043e\u0438\u0441\u043a\u0435|\u0432\s+\u043e\u0447\u0435\u0440\u0435\u0434\u0438)/i; function d(S, T = 6000) {
    return new Promise((U, V) => {
      if (typeof GM_xmlhttpRequest === "function") {
        try {
          GM_xmlhttpRequest({
            "method": "GET", "url": S, "timeout": T, "onload": W => {
              try {
                U(JSON.parse(W.responseText));
              }
              catch (X) {
                V(X);
              }
            }, "onerror": V, "ontimeout": () => V(new Error("timeout"))
          });
        }
        catch (W) {
          V(W);
        }
      }
      else {
        const X = new AbortController();
        const Y = setTimeout(() => X.abort(), T);
        fetch(S, { "signal": X.signal, "cache": "no-store" }).then(Z => Z.json()).then(U).catch(V).finally(() => clearTimeout(Y));
      }
    });
  } function e() {
    const S = document.querySelectorAll("div, button, a"); let T = null; let U = null, V = null; for (const W of S) {
      if (W.children.length > 6)
        continue;
      const X = (W.textContent || "").trim();
      if (X.length > 80)
        continue;
      if (!c.test(X))
        continue;
      const Y = /(^|[^a-z])CS2([^a-z]|$)/i.test(X) && !/cs:?go/i.test(X);
      const Z = /cs:?go/i.test(X) && !/(^|[^a-z])CS2([^a-z]|$)/i.test(X);
      if (!Y && !Z)
        continue;
      const a0 = Y ? "cs2" : "csgo";
      if (a0 === "cs2" && !U)
        U = W;
      if (a0 === "csgo" && !V)
        V = W;
      const a1 = W.className && W.className.baseVal || W.className || "";
      if (typeof a1 === "string" && /border-accent|shadow-\[.*accent.*\]/i.test(a1)) {
        T = a0;
      }
    } if (T)
      return T; if (U && !V)
      return "cs2"; if (V && !U)
      return "csgo"; return "csgo";
  } function f(S) {
    let T = S; for (let U = 0; T && U < 6; U++, T = T.parentElement) {
      const V = (T.textContent || "").trim();
      if (V.length > 80)
        continue;
      if (!c.test(V))
        continue;
      if (g.test(V))
        return false;
      if (/CS2|CS:?GO/i.test(V))
        return true;
    } return false;
  } const g = /(?:^|\D)(1v1|2v2|3v3|5v5|premier)/i; const h = /(?:^|\D)(1v1|2v2|3v3|5v5|premier)/gi; function i(S) {
    let T = S; for (let U = 0; T && U < 8; U++, T = T.parentElement) {
      if (!T.textContent)
        continue;
      const V = T.textContent.trim();
      if (V.length > 300)
        continue;
      const W = V.match(g);
      if (!W)
        continue;
      if (!c.test(V))
        continue;
      const X = [...V.matchAll(h)].map(Z => Z[1].toLowerCase());
      const Y = new Set(X);
      if (Y.size !== 1)
        continue;
      return T;
    } return null;
  } function j(S) { const T = (S.textContent || "").trim(); const U = T.match(g); return U ? U[1].toLowerCase() : null; } let k = null; let l = null; let m = null; function n() {
    if (document.getElementById("gs-qp-style"))
      return; const S = document.createElement("style"); S.id = "gs-qp-style"; S.textContent = "\n            .gs-qp {\n                position: fixed; z-index: 2147483600;\n                min-width: 280px; max-width: 360px;\n                background: rgba(16,16,24,.96);\n                color: #e9e9f4;\n                border: 1px solid rgba(150,120,255,.45);\n                border-radius: 12px;\n                box-shadow: 0 12px 40px rgba(0,0,0,.55), 0 0 0 1px rgba(150,120,255,.15);\n                padding: 12px 14px;\n                font: 13px/1.4 -apple-system,BlinkMacSystemFont,Segoe UI,sans-serif;\n                backdrop-filter: blur(6px);\n                animation: gsQpIn .14s ease-out;\n            }\n            @keyframes gsQpIn { from { opacity:0; transform:translateY(-4px) } to { opacity:1; transform:translateY(0) } }\n            .gs-qp__hd { display:flex; align-items:center; justify-content:space-between; margin-bottom:8px; }\n            .gs-qp__ttl { font-weight:600; font-size:13px; color:#cfc6ff; letter-spacing:.3px; }\n            .gs-qp__hint { font-size:11px; color:#7a7898; }\n            .gs-qp__x { cursor:pointer; opacity:.6; padding:2px 6px; border-radius:4px; }\n            .gs-qp__x:hover { opacity:1; background:rgba(255,255,255,.08); }\n            .gs-qp__lob { padding:6px 0; border-top:1px dashed rgba(150,120,255,.18); }\n            .gs-qp__lob:first-of-type { border-top:none; padding-top:2px; }\n            .gs-qp__lobh { font-size:11px; color:#9590bb; margin-bottom:3px; letter-spacing:.4px; text-transform:uppercase; }\n            .gs-qp__ps { display:flex; flex-wrap:wrap; gap:6px; }\n            .gs-qp a.gs-qp__p {\n                display:inline-block;\n                background: rgba(150,120,255,.13);\n                border:1px solid rgba(150,120,255,.28);\n                color:#dcd4ff; text-decoration:none;\n                padding:3px 8px; border-radius:6px;\n                font-size:12px; font-weight:500;\n                transition: all .12s ease;\n            }\n            .gs-qp a.gs-qp__p:hover { background:rgba(150,120,255,.28); color:#fff; transform:translateY(-1px); }\n            .gs-qp__empty { color:#7a7898; font-size:12px; padding:8px 0; text-align:center; font-style:italic; }\n            .gs-qp__age { color:#5f5e7a; font-size:10px; margin-left:6px; }\n\n            /* --- user hover preview card (mirrors the site's own profile card) --- */\n            .gs-up {\n                position: fixed; z-index: 2147483601;\n                width: 420px;\n                background: hsl(240 10% 6% / 0.98);\n                color: #e9e9f4;\n                border: 1px solid rgba(255,255,255,0.08);\n                border-radius: 14px;\n                box-shadow: 0 18px 50px rgba(0,0,0,.7);\n                padding: 18px 20px;\n                font: 14px/1.45 -apple-system,BlinkMacSystemFont,Segoe UI,sans-serif;\n                pointer-events: none;\n                animation: gsQpIn .14s ease-out;\n            }\n            .gs-up__top { display:flex; gap:14px; align-items:center; }\n            .gs-up__av  { width:80px; height:80px; border-radius:10px; background:#1c1a26; flex-shrink:0; object-fit:cover; }\n            .gs-up__who { flex:1; min-width:0; }\n            .gs-up__name { font-size:18px; font-weight:700; color:#fff; }\n            .gs-up__id   { font-size:12px; color:rgba(220,215,255,0.55); margin-left:6px; font-weight:500; }\n            .gs-up__tag  { font-size:12px; color:rgba(220,215,255,0.65); margin-top:2px; }\n            .gs-up__nums { display:flex; flex-direction:column; gap:2px; text-align:right; }\n            .gs-up__numrow { display:flex; gap:6px; justify-content:flex-end; align-items:center; }\n            .gs-up__numl   { font-size:12px; font-weight:700; color:#fff; }\n            .gs-up__numv   { font-size:12px; color:rgba(200,200,215,0.65); }\n            .gs-up__servers { display:flex; flex-wrap:wrap; gap:6px; margin-top:8px; }\n            .gs-up__server-inline { margin-top:2px; display:flex; flex-direction:column; align-items:flex-end; }\n            .gs-up__sect { margin-top:14px; padding-top:14px; border-top:1px solid rgba(255,255,255,0.08); }\n            .gs-up__sect h5 {\n                margin:0 0 8px 0; font-size:16px; font-weight:700;\n                color:#e8ecff; letter-spacing:0.3px;\n            }\n            .gs-up__mrow {\n                display:flex; align-items:center; justify-content:space-between;\n                background: hsl(240 10% 10%);\n                border: 1px solid rgba(255,255,255,0.15);\n                border-radius: 8px; padding: 8px 14px; margin-top: 8px;\n            }\n            .gs-up__mrow:first-of-type { margin-top:0; }\n            .gs-up__mrl { display:flex; gap:4px; align-items:center; min-width:48px; }\n            .gs-up__mri { width:24px; height:24px; object-fit:contain; }\n            .gs-up__mrm { font-size:18px; font-weight:700; color:#fff; }\n            .gs-up__mrs { display:flex; flex-direction:column; align-items:flex-start; font-size:13px; min-width:54px; }\n            .gs-up__mrsl { font-weight:700; color:rgba(220,215,255,0.75); }\n            .gs-up__mrsv { color:#fff; font-weight:700; }\n            .gs-up__maps { display:flex; gap:8px; margin-top:8px; width:100%; }\n            .gs-up__map  { flex:1; display:flex; flex-direction:column; align-items:center; min-width:0; }\n            .gs-up__mapimg {\n                width:100%; height:72px; border-radius:8px; overflow:hidden;\n                background:#1c1a26 center/cover no-repeat;\n            }\n            .gs-up__mapn { margin-top:4px; font-size:12px; color:#fff; font-weight:600; text-align:center; }\n        "; document.documentElement.appendChild(S);
  } function o() {
    L(); t(); if (k) {
      k.remove();
      k = null;
    } if (l) {
      clearInterval(l);
      l = null;
    } m = null; document.removeEventListener("keydown", u, true); document.removeEventListener("mousedown", v, true);
  } let p = null; let q = null; function r(S) {
    if (!k || !S)
      return; const T = k.getBoundingClientRect(); const U = S.offsetWidth || 420; const V = S.offsetHeight || 200; let W = T.right + 10; if (W + U > window.innerWidth - 8)
      W = Math.max(8, T.left - U - 10); let X = T.top + window.scrollY; if (X + V > window.scrollY + window.innerHeight - 8) {
        X = Math.max(8 + window.scrollY, window.scrollY + window.innerHeight - V - 8);
      } S.style.position = "absolute"; S.style.left = W + "px"; S.style.top = X + "px";
  } function s() {
    if (p)
      return; p = new MutationObserver(S => {
        for (const T of S) {
          for (const U of T.addedNodes) {
            if (U && U.id === "power-stats") {
              r(U);
              if (q)
                q.disconnect();
              q = new MutationObserver(() => r(U));
              q.observe(U, { "childList": true, "subtree": true, "attributes": true });
            }
          }
        }
      }); p.observe(document.body, { "childList": true });
  } function t() {
    if (p) {
      p.disconnect();
      p = null;
    } if (q) {
      q.disconnect();
      q = null;
    }
  } function u(S) {
    if (S.key === "Escape")
      o();
  } function v(S) {
    if (k && !k.contains(S.target))
      o();
  } function w(S) {
    const T = S.getBoundingClientRect(); const U = k.offsetWidth || 300; const V = k.offsetHeight || 200; let W = T.right + 10; let X = T.top; if (W + U > window.innerWidth - 8)
      W = Math.max(8, T.left - U - 10); if (X + V > window.innerHeight - 8)
      X = Math.max(8, window.innerHeight - V - 8); k.style.left = W + "px"; k.style.top = X + "px";
  } function x(S, T, U) {
    if (!k)
      return; const V = S && S.queues && S.queues[T]; const W = V && V.lobbies ? V.lobbies : []; const X = V ? "<span class=\"gs-qp__age\">" + V.age + "s ago</span>" : ""; let Y = ""; if (!W.length || W.every(Z => !Z.players || !Z.players.length)) {
        Y = "<div class=\"gs-qp__empty\">No one in queue</div>";
      }
    else {
      for (const Z of W) {
        if (!Z.players || !Z.players.length)
          continue;
        const a0 = Z.players.map(a1 => "<a class=\"gs-qp__p\" data-uid=\"" + a1.id + "\" href=\"/user/" + a1.id + "\" target=\"_blank\" rel=\"noopener\">" + y(a1.name) + "</a>").join("");
        Y += "<div class=\"gs-qp__lob\"><div class=\"gs-qp__lobh\">Lobby #" + Z.n + "</div><div class=\"gs-qp__ps\">" + a0 + "</div></div>";
      }
    } k.innerHTML = "<div class=\"gs-qp__hd\">\n                <div class=\"gs-qp__ttl\">" + T.replace(":", " \u00B7 ").toUpperCase() + " " + X + "</div>\n                <span class=\"gs-qp__x\" data-close>\u2715</span>\n             </div>" + Y; k.querySelector("[data-close]").onclick = o; w(U); O();
  } function y(S) { return String(S).replace(/[&<>"']/g, T => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;", "'": "&#39;" }[T])); } async function z(S, T) {
    const U = j(T); if (!U) {
      o();
      return;
    } const V = e() + ":" + U; if (V !== m)
      m = V; try {
        const W = await d(a + "?t=" + Date.now(), 5000);
        x(W, m, T);
      }
    catch (X) {
      if (k) {
        k.innerHTML = "<div class=\"gs-qp__hd\"><div class=\"gs-qp__ttl\">Error</div><span class=\"gs-qp__x\" data-close>\u2715</span></div><div class=\"gs-qp__empty\">" + y(X.message || "fail") + "</div>";
        k.querySelector("[data-close]").onclick = o;
      }
    }
  } const A = new Map(); let B = null; let C = null; let D = null; function E(S) { return "https://" + document.location.host + "/api" + S; } async function F(S) {
    try {
      const T = { "Accept": "application/json" };
      const U = typeof localStorage !== "undefined" ? localStorage.getItem("um_token") : null;
      if (U)
        T.Authorization = "Bearer " + U;
      const V = await fetch(E(S), { "headers": T, "credentials": "include", "cache": "no-store" });
      if (!V.ok)
        return null;
      return await V.json();
    }
    catch {
      return null;
    }
  } async function G(S) {
    const T = A.get(S); if (T && Date.now() - T.ts < 60000)
      return T.data; const [U, V] = await Promise.all([F("/user/" + S), F("/stats/user/" + S)]); const W = U && U.user ? U.user : U || {}; const X = { "user": W, "stats": Array.isArray(V) ? V : [] }; A.set(S, { "data": X, "ts": Date.now() }); return X;
  } async function H(S, T) {
    const U = (T || []).filter(Y => Y && Y.matchCount > 0); if (!U.length)
      return []; const V = U.slice().sort((Y, Z) => (Z.matchCount || 0) - (Y.matchCount || 0)).slice(0, 2); const W = await Promise.all(V.map(Y => F("/stats/gamemode/" + Y.gamemodeId + "/user/" + S + "/0"))); const X = {}; for (const Y of W) {
        if (!Y || !Array.isArray(Y.topMaps))
          continue;
        for (const Z of Y.topMaps) {
          const a0 = Z.mapName || Z.map || Z.name;
          if (!a0)
            continue;
          if (!X[a0])
            X[a0] = { "name": a0, "count": 0, "winRate": 0, "n": 0 };
          X[a0].count++;
          if (typeof Z.winRate === "number") {
            X[a0].winRate += Z.winRate;
            X[a0].n++;
          }
        }
      } return Object.values(X).sort((a1, a2) => a2.count - a1.count).slice(0, 3);
  } function I(S) { const T = S.includes("/") ? S.split("/").pop() : S; return T.replace(/^(de_|cs_|gd_)/, "").replace(/_unm$/, "").replace(/^\w/, U => U.toUpperCase()); } function J(S, T, U, V = []) {
    const W = T.user || {}; const X = T.stats || []; const Y = W.username || W.name || "user#" + (W.userId || W.id || ""); const Z = W.userId || W.id || ""; const a0 = (W.avatar || "avatars/user/default.png").replace(/^\/+/, ""); const a1 = "https://" + document.location.host + "/api/" + a0; let a2 = "Free"; if (W.isPaid)
      a2 = "Premium";
    else if (Array.isArray(W.roles)) {
      const ae = W.roles.find(af => af && (af.name || af.description));
      if (ae)
        a2 = ae.name || ae.description;
    } const a3 = X.filter(af => af && af.matchCount > 0); let a4 = null, a5 = null; if (a3.length) {
      const af = a3.reduce((ag, ah) => ag + ah.enemyKills / Math.max(1, ah.deaths || 1), 0);
      a4 = "~" + (af / a3.length).toFixed(2);
      a5 = "~" + Math.round(a3.reduce((ag, ah) => ag + (ah.elo || 0), 0) / a3.length);
    } const a6 = { "csgo": [], "cs2": [] }; for (const ag of a3) {
      const ah = (ag.game || "").toLowerCase();
      if (ah === "csgo" || ah === "cs2")
        a6[ah].push(ag);
    } const a7 = document.location.host; function a8(ai, aj) {
      if (!aj.length)
        return ""; let ak = ""; for (const al of aj) {
          const am = al.rank ? "https://" + a7 + "/assets/ranks/" + al.rank + ".png" : "";
          const an = al.level ? "https://" + a7 + "/assets/levels/new/" + al.level + ".png" : "";
          ak += "\n                    <div class=\"gs-up__mrow\">\n                        <div class=\"gs-up__mrl\">\n                            " + (am ? "<img class=\"gs-up__mri\" src=\"" + am + "\" onerror=\"this.style.display='none'\">" : "") + "\n                            " + (an ? "<img class=\"gs-up__mri\" src=\"" + an + "\" onerror=\"this.style.display='none'\">" : "") + "\n                        </div>\n                        <div class=\"gs-up__mrm\">" + y(al.gamemodeName || "") + "</div>\n                        <div class=\"gs-up__mrs\"><div class=\"gs-up__mrsl\">Matches</div><div class=\"gs-up__mrsv\">" + al.matchCount + "</div></div>\n                        <div class=\"gs-up__mrs\"><div class=\"gs-up__mrsl\">Win %</div><div class=\"gs-up__mrsv\">" + (al.winRate ?? 0) + "%</div></div>\n                    </div>";
        } return "<div class=\"gs-up__sect\"><h5>" + ai + "</h5>" + ak + "</div>";
    } let a9 = ""; if (U && U.length) {
      a9 = "<div class=\"gs-up__sect\"><h5>Top Maps</h5><div class=\"gs-up__maps\">";
      for (const ai of U) {
        const aj = ai.name.includes("/") ? ai.name.split("/").pop() : ai.name;
        const ak = "https://" + a7 + "/assets/maps/" + aj + ".jpg";
        a9 += "<div class=\"gs-up__map\"><div class=\"gs-up__mapimg\" style=\"background-image:url('" + ak + "')\"></div><div class=\"gs-up__mapn\">" + y(I(ai.name)) + "</div></div>";
      }
      a9 += "</div></div>";
    } const aa = V && V.length ? V[0] : null; const ab = aa ? "<div class=\"gs-up__server-inline\">" + serverPillHtml(aa.name, formatServerCount(aa)) + "</div>" : ""; const ac = "Top Servers"; const ad = a4 != null || a5 != null || aa ? "\n            <div class=\"gs-up__nums\">\n                " + (a4 != null ? "<div class=\"gs-up__numrow\"><span class=\"gs-up__numl\">K/D:</span><span class=\"gs-up__numv\">" + a4 + "</span></div>" : "") + "\n                " + (a5 != null ? "<div class=\"gs-up__numrow\"><span class=\"gs-up__numl\">MMR:</span><span class=\"gs-up__numv\">" + a5 + "</span></div>" : "") + "\n                " + ab + "\n            </div>" : ""; S.innerHTML = "\n            <div class=\"gs-up__top\">\n                <img class=\"gs-up__av\" src=\"" + y(a1) + "\" onerror=\"this.style.visibility='hidden'\">\n                <div class=\"gs-up__who\">\n                    <div><span class=\"gs-up__name\">" + y(Y) + "</span><span class=\"gs-up__id\">#" + y(String(Z)) + "</span></div>\n                    <div class=\"gs-up__tag\">" + y(String(a2)) + "</div>\n                </div>\n                " + ad + "\n            </div>\n            " + a8("CS:GO", a6.csgo) + "\n            " + a8("CS2", a6.cs2) + "\n            " + a9 + "\n        ";
  } function K(S, T) {
    const U = T.getBoundingClientRect(); const V = S.offsetWidth || 270; const W = S.offsetHeight || 200; let X = U.left - V - 10; if (X < 8)
      X = U.right + 10; let Y = U.top; if (Y + W > window.innerHeight - 8)
      Y = Math.max(8, window.innerHeight - W - 8); S.style.left = X + "px"; S.style.top = Y + "px";
  } function L() {
    if (C) {
      clearTimeout(C);
      C = null;
    } if (D) {
      clearTimeout(D);
      D = null;
    } if (B) {
      B.remove();
      B = null;
    }
  } let M = 0; function N(S) {
    const T = (S.getAttribute("href") || "").match(/\/(?:user|u)\/(\d+)/)?.[1]; if (!T)
      return; L(); const U = ++M; ((async () => {
        let V, W = [], X = []; try {
          V = await G(T);
          if (U !== M)
            return;
          if (V && Array.isArray(V.stats) && V.stats.length) {
            const Z = ((async () => {
              const a0 = getCachedTopServers(T, V.stats); if (a0.length)
                return a0; const a1 = collectRecentMatches({ "data": V.stats }); const a2 = await fetchRecentMatchServers(a1, F); let a3 = collectTopServers({ "topServers": a2 }, 3); if (!a3.length)
                a3 = await fetchTopServers(T, V.stats, F); _setCachedTopServers(T, V.stats, a3); return a3;
            })());
            [X, W] = await Promise.all([Z, H(T, V.stats)]);
          }
        }
          catch {
            return;
          } if (U !== M)
          return; if (!V || !V.user)
          return; if (!S.matches(":hover"))
          return; const Y = document.createElement("div"); Y.className = "gs-up"; J(Y, V, W, X); Y.style.left = "-9999px"; Y.style.top = "-9999px"; document.body.appendChild(Y); K(Y, S); B = Y;
      })());
  } function O() {
    if (!k)
      return; const S = k.querySelectorAll("a.gs-qp__p[data-uid]"); const T = typeof unsafeWindow !== "undefined" && unsafeWindow.__gsAttachUserCard || null; for (const U of S) {
        if (U.__gsBound)
          continue;
        U.__gsBound = true;
        const V = parseInt(U.getAttribute("data-uid"), 10);
        if (T && !isNaN(V)) {
          try {
            T(U, V);
            continue;
          }
          catch { }
        }
        U.addEventListener("mouseover", () => {
          if (D) {
            clearTimeout(D);
            D = null;
          } if (C)
            clearTimeout(C); C = setTimeout(() => N(U), 280);
        });
        U.addEventListener("mouseout", () => {
          if (C) {
            clearTimeout(C);
            C = null;
          } if (D)
            clearTimeout(D); D = setTimeout(L, 150);
        });
      }
  } async function P(S) {
    const T = j(S); if (!T)
      return; const U = e(); const V = U + ":" + T.toLowerCase(); if (m === V && k)
      return; o(); n(); k = document.createElement("div"); k.className = "gs-qp"; k.innerHTML = "<div class=\"gs-qp__hd\"><div class=\"gs-qp__ttl\">" + V.toUpperCase() + "</div><span class=\"gs-qp__x\">\u2715</span></div><div class=\"gs-qp__empty\">loading\u2026</div>"; document.body.appendChild(k); w(S); m = V; O(); s(); setTimeout(() => { document.addEventListener("keydown", u, true); document.addEventListener("mousedown", v, true); }, 0); await z(V, S); l = setInterval(() => z(V, S), 10000);
  } let Q = null; let R = 0; document.addEventListener("click", S => {
    if (k && f(S.target)) {
      o();
      return;
    } const T = i(S.target); if (!T)
      return; const U = j(T); if (!U)
      return; const V = Date.now(); if (Q === U && V - R < 500) {
        Q = null;
        R = 0;
        try {
          console.log("[gs-qp] open", U);
        }
        catch { }
        P(T);
      }
    else {
      Q = U;
      R = V;
    }
  }, true); try {
    unsafeWindow.__gsQueuePeek = S => {
      const T = document.querySelectorAll("*"); for (const U of T) {
        const V = i(U);
        if (V && j(V) === (S || "").toLowerCase()) {
          P(V);
          return true;
        }
      } return false;
    };
  }
  catch { }
}());
/* SECTION 5 - Beta Snipe Bot. */
;
(function _snipeBot() {
  try {
    if (!unsafeWindow.__POW_BETA__)
      return;
  }
  catch (a0) {
    return;
  } const a = "https://api.uwulose.tech/v1/qx-niyua-queues-142a3785"; const b = /(?:in queue|\u0432\s+\u043f\u043e\u0438\u0441\u043a\u0435|\u0432\s+\u043e\u0447\u0435\u0440\u0435\u0434\u0438)/i; const c = "nyz_snipe_v1"; const d = 30000; const f = 6000; const g = 30000; const h = 15000; const i = 2; let j = { "enabled": false, "targets": [], "gameFilter": "any", "modeFilter": "any", "lastClick": {}, "log": [], "activeSnipe": null }; function k() {
    try {
      const a1 = typeof GM_getValue === "function" ? GM_getValue(c, null) : null;
      if (a1) {
        const a2 = JSON.parse(a1);
        Object.assign(j, a2, { "lastClick": {}, "log": [] });
      }
    }
    catch (a3) { }
  } function l() {
    try {
      const a1 = { "enabled": j.enabled, "targets": j.targets, "gameFilter": j.gameFilter, "modeFilter": j.modeFilter };
      if (typeof GM_setValue === "function")
        GM_setValue(c, JSON.stringify(a1));
    }
    catch (a2) { }
  } k(); function m(a1, a2) {
    try {
      if (typeof Toastify !== "function") {
        console.log("[snipe]", a1);
        return;
      }
      const a3 = getComputedStyle(document.documentElement).getPropertyValue("--pow-accent").trim() || "#e8a8d8";
      Toastify({ "text": "<div style=\"display:flex;align-items:center;gap:9px;font-family:Segoe UI,sans-serif;\">" + "<span style=\"font-size:14px;flex-shrink:0;filter:drop-shadow(0 0 4px " + a3 + ")\">\uD83C\uDFAF</span>" + "<span style=\"font-size:12px;color:#f0d8f5;line-height:1.4;\">" + a1 + "</span>" + "</div>", "duration": a2 || 2400, "style": { "background": "linear-gradient(145deg,rgba(14,8,24,0.97),rgba(20,11,32,0.97))", "border-radius": "10px", "border": "1px solid " + a3 + "55", "box-shadow": "0 6px 24px rgba(0,0,0,0.7), 0 0 0 1px " + a3 + "22", "padding": "8px 14px", "min-width": "0", "max-width": "280px", "backdrop-filter": "blur(16px)" } }).showToast();
    }
    catch (a4) { }
  } function n(a1) {
    const a2 = new Date().toLocaleTimeString(); j.log.unshift("[" + a2 + "] " + a1); if (j.log.length > 20)
      j.log.pop(); W();
  } function o(a1) {
    const a2 = new Set(); const a3 = String(a1 || "").split(/[\s,;]+/); for (const a4 of a3) {
      if (!a4)
        continue;
      const a5 = a4.match(/(\d{3,})/);
      if (a5)
        a2.add(a5[1]);
    } return [...a2];
  } function p(a1, a2) {
    a2 = a2 || 6000; return new Promise((a3, a4) => {
      if (typeof GM_xmlhttpRequest === "function") {
        try {
          GM_xmlhttpRequest({
            "method": "GET", "url": a1, "timeout": a2, "onload": a5 => {
              try {
                a3(JSON.parse(a5.responseText));
              }
              catch (a6) {
                a4(a6);
              }
            }, "onerror": a4, "ontimeout": () => a4(new Error("timeout"))
          });
        }
        catch (a5) {
          a4(a5);
        }
      }
      else {
        const a6 = new AbortController();
        const a7 = setTimeout(() => a6.abort(), a2);
        fetch(a1, { "signal": a6.signal, "cache": "no-store" }).then(a8 => a8.json()).then(a3).catch(a4).finally(() => clearTimeout(a7));
      }
    });
  } const q = /(?:^|\D)(1v1|2v2|3v3|5v5|premier)/i; function r(a1) {
    const a2 = document.querySelectorAll("div, button, a"); let a3 = null, a4 = Infinity; for (const a5 of a2) {
      const a6 = (a5.textContent || "").trim();
      if (a6.length > 300)
        continue;
      if (!b.test(a6))
        continue;
      const a7 = a6.match(q);
      if (!a7 || a7[1].toLowerCase() !== a1)
        continue;
      const a8 = [...a6.matchAll(/(?:^|\D)(1v1|2v2|3v3|5v5|premier)/gi)].map(a9 => a9[1].toLowerCase());
      if (new Set(a8).size !== 1)
        continue;
      if (a6.length < a4) {
        a3 = a5;
        a4 = a6.length;
      }
    } return a3;
  } function s() {
    try {
      const a1 = document.querySelectorAll("div, button, a");
      let a2 = null, a3 = null, a4 = null;
      for (const a5 of a1) {
        if (a5.children.length > 6)
          continue;
        const a6 = (a5.textContent || "").trim();
        if (a6.length > 80)
          continue;
        if (!b.test(a6))
          continue;
        const a7 = /(^|[^a-z])CS2([^a-z]|$)/i.test(a6) && !/cs:?go/i.test(a6);
        const a8 = /cs:?go/i.test(a6) && !/(^|[^a-z])CS2([^a-z]|$)/i.test(a6);
        if (!a7 && !a8)
          continue;
        const a9 = a7 ? "cs2" : "csgo";
        if (a9 === "cs2" && !a3)
          a3 = a5;
        if (a9 === "csgo" && !a4)
          a4 = a5;
        const aa = a5.className && a5.className.baseVal || a5.className || "";
        if (typeof aa === "string" && /border-accent|shadow-\[.*accent.*\]/i.test(aa))
          a2 = a9;
      }
      return a2 || (a3 && !a4 ? "cs2" : a4 && !a3 ? "csgo" : "csgo");
    }
    catch (ab) {
      return "csgo";
    }
  } function t(a1) {
    try {
      const a2 = a1 === "cs2" ? "cs2" : "csgo";
      const a3 = document.querySelectorAll("div, button, a");
      for (const a4 of a3) {
        if (a4.children.length > 6)
          continue;
        const a5 = (a4.textContent || "").trim();
        if (a5.length > 80)
          continue;
        if (!b.test(a5))
          continue;
        const a6 = /(^|[^a-z])CS2([^a-z]|$)/i.test(a5) && !/cs:?go/i.test(a5);
        const a7 = /cs:?go/i.test(a5) && !/(^|[^a-z])CS2([^a-z]|$)/i.test(a5);
        const a8 = a6 ? "cs2" : a7 ? "csgo" : null;
        if (a8 === a2)
          return a4;
      }
    }
    catch (a9) { } return null;
  } function u(a1) {
    if (!a1)
      return false; try {
        a1.scrollIntoView({ "block": "center", "inline": "center" });
        a1.dispatchEvent(new MouseEvent("mousedown", { "bubbles": true, "cancelable": true, "view": window }));
        a1.dispatchEvent(new MouseEvent("mouseup", { "bubbles": true, "cancelable": true, "view": window }));
        a1.dispatchEvent(new MouseEvent("click", { "bubbles": true, "cancelable": true, "view": window }));
        return true;
      }
    catch (a2) {
      return false;
    }
  } const v = /^(play|find match|search|enter queue|start|queue up|join|\u0438\u0433\u0440\u0430\u0442\u044c)$/i; const w = /^(cancel|searching|stop|leave queue|in queue|\u043e\u0442\u043c\u0435\u043d\u0438\u0442\u044c|\u043f\u043e\u0438\u0441\u043a|\u0432\s+\u043f\u043e\u0438\u0441\u043a\u0435)/i; function x(a1) { return String(a1 || "").replace(/\s+/g, " ").trim(); } function y() {
    const a1 = document.querySelectorAll("button, [role=\"button\"], a"); let a2 = null, a3 = null, a4 = null; for (const a5 of a1) {
      if (a5.disabled || a5.getAttribute("aria-disabled") === "true")
        continue;
      const a6 = x(a5.textContent);
      const a7 = x(a5.getAttribute("aria-label"));
      if (w.test(a6) || w.test(a7))
        continue;
      const a8 = a5.className && a5.className.baseVal || a5.className || "";
      const a9 = typeof a8 === "string" ? a8 : "";
      const aa = /from-accent/.test(a9) && /bg-gradient-to-r/.test(a9);
      const ab = !!a5.querySelector("i.fa-play, i.fa-solid.fa-play");
      if (aa && ab && !a2) {
        a2 = a5;
        continue;
      }
      if (!a3 && (v.test(a6) || v.test(a7))) {
        a3 = a5;
        continue;
      }
      if (!a4) {
        const ac = a5.querySelector("i.fa-play, i.fa-search, i.fa-crosshairs, i.fa-magnifying-glass");
        if (ac && (a6.length > 0 || a5.offsetWidth >= 60))
          a4 = a5;
      }
    } return a2 || a3 || a4 || null;
  } function z() {
    let a1 = 0; const a2 = 8; const a3 = () => {
      a1++; const a4 = y(); if (a4) {
        u(a4);
        n("\u2192 PLAY clicked");
        return;
      } if (a1 < a2) {
        setTimeout(a3, 200);
      }
      else {
        n("? PLAY button not found after " + a2 * 200 + "ms");
      }
    }; setTimeout(a3, 200);
  } const A = /^(cancel|stop|leave queue|stop searching|\u043e\u0442\u043c\u0435\u043d\u0438\u0442\u044c)/i; function B() {
    const a1 = document.querySelectorAll("button, [role=\"button\"]"); for (const a2 of a1) {
      if (a2.disabled || a2.getAttribute("aria-disabled") === "true")
        continue;
      const a3 = x(a2.textContent);
      if (A.test(a3))
        return a2;
    } return null;
  } function C(a1, a2) { j.activeSnipe = { "game": a1, "mode": a2, "startedAt": Date.now(), "missing": 0 }; } function D(a1) {
    const a2 = j.activeSnipe; if (!a2)
      return; const a3 = Date.now(); if (a3 - a2.startedAt < h)
      return; const a4 = a2.game + ":" + a2.mode; const a5 = a1 && a1.queues && a1.queues[a4]; const a6 = new Set(j.targets.map(String)); let a7 = false; if (a5 && a5.lobbies) {
        for (const a9 of a5.lobbies) {
          for (const aa of a9.players || []) {
            if (a6.has(String(aa.id))) {
              a7 = true;
              break;
            }
          }
          if (a7)
            break;
        }
      } if (a7) {
        a2.missing = 0;
        return;
      } a2.missing = (a2.missing || 0) + 1; if (a2.missing < i)
      return; const a8 = B(); if (a8) {
        u(a8);
        m("Target left " + a2.mode + " \u2014 search cancelled", 2500);
        n("\u2717 target left \u2192 CANCEL clicked (" + a2.game + "/" + a2.mode + ")");
      }
    else {
      n("? target left but no Cancel button (" + a2.game + "/" + a2.mode + ")");
    } j.activeSnipe = null;
  } async function E() {
    if (!j.enabled || j.targets.length === 0)
      return; let a1; try {
        a1 = await p(a);
      }
    catch (a4) {
      return;
    } if (!a1 || !a1.queues)
      return; D(a1); const a2 = new Set(j.targets.map(String)); const a3 = Date.now(); for (const a5 of Object.keys(a1.queues)) {
        const [a6, a7] = a5.split(":");
        if (!a6 || !a7)
          continue;
        if (j.gameFilter !== "any" && j.gameFilter !== a6)
          continue;
        if (j.modeFilter !== "any" && j.modeFilter !== a7)
          continue;
        const a8 = a1.queues[a5];
        const a9 = a8 && a8.lobbies || [];
        for (const aa of a9) {
          for (const ab of aa.players || []) {
            if (!a2.has(String(ab.id)))
              continue;
            const ac = a6 + ":" + a7;
            if ((j.lastClick[ac] || 0) + g > a3)
              continue;
            j.lastClick[ac] = a3;
            const ad = s();
            if (ad !== a6) {
              const ag = t(a6);
              if (ag) {
                u(ag);
                n("switching to " + a6.toUpperCase() + " (target " + (ab.name || ab.id) + " in " + a7 + ")");
                setTimeout(() => {
                  const ah = r(a7); if (ah) {
                    u(ah);
                    m("Snipe: " + (ab.name || ab.id) + " \u2192 " + a6.toUpperCase() + "/" + a7, 3000);
                    n("\u2713 clicked " + a7 + " (snipe)");
                    z();
                    C(a6, a7);
                  }
                  else {
                    n("\u2717 mode card " + a7 + " not found after game switch");
                  }
                }, 250);
                return;
              }
            }
            const ae = y();
            if (ae) {
              u(ae);
              m("Snipe: " + (ab.name || ab.id) + " \u2192 PLAY", 3000);
              n("\u2713 direct PLAY for " + (ab.name || ab.id) + " (" + a6 + "/" + a7 + ")");
              C(a6, a7);
              return;
            }
            const af = r(a7);
            if (af) {
              u(af);
              m("Snipe: " + (ab.name || ab.id) + " \u2192 " + a6.toUpperCase() + "/" + a7, 3000);
              n("\u2713 snipe " + (ab.name || ab.id) + " \u2192 " + a6 + "/" + a7);
              z();
              C(a6, a7);
            }
            else {
              n("\u2717 mode card " + a7 + " not on page");
            }
            return;
          }
        }
      }
  } let F = null; let G = null; let H = null; let I = null; let J = 0; const K = 1500; const L = 400; function M(a1) {
    const a2 = Date.now(); if (a2 - J < K)
      return; J = a2; E().catch(() => { });
  } function N(a1) {
    if (I)
      clearTimeout(I); I = setTimeout(() => { I = null; M(a1); }, L);
  } function O() {
    const a1 = document.querySelectorAll("div, section, main"); for (const a2 of a1) {
      const a3 = a2.textContent || "";
      if (!b.test(a3))
        continue;
      const a4 = [...a3.matchAll(/(1v1|2v2|3v3|5v5|premier)/gi)];
      if (a4.length >= 2 && a2.children.length < 30)
        return a2;
    } return document.body;
  } function P() {
    if (H)
      return; try {
        const a1 = O();
        H = new MutationObserver(() => N("mutation"));
        H.observe(a1, { "childList": true, "subtree": true, "characterData": true });
      }
    catch (a2) { }
  } function Q() {
    if (H) {
      try {
        H.disconnect();
      }
      catch (a1) { }
      ;
      H = null;
    }
  } function R() {
    if (F)
      return; P(); F = setInterval(() => {
        M("fallback"); if (H) {
          const a1 = O();
          try {
            H.disconnect();
          }
          catch (a2) { }
          try {
            H.observe(a1, { "childList": true, "subtree": true, "characterData": true });
          }
          catch (a3) { }
        } if (j.activeSnipe && !G) {
          G = setInterval(() => {
            if (!j.activeSnipe) {
              clearInterval(G);
              G = null;
              return;
            } M("armed-snipe");
          }, f);
        }
      }, d); M("startup");
  } function S() {
    if (F) {
      clearInterval(F);
      F = null;
    } if (G) {
      clearInterval(G);
      G = null;
    } if (I) {
      clearTimeout(I);
      I = null;
    } Q(); j.activeSnipe = null;
  } let T = null, U = null; function V() {
    if (document.getElementById("nyz-snipe-style"))
      return; const a1 = document.createElement("style"); a1.id = "nyz-snipe-style"; a1.textContent = "\n            .nyz-snipe-back { position: fixed; inset: 0; z-index: 2147483600; background: rgba(0,0,0,0.55); backdrop-filter: blur(2px); display: flex; align-items: center; justify-content: center; font: 13px/1.4 -apple-system,BlinkMacSystemFont,Segoe UI,sans-serif; }\n            .nyz-snipe { width: 440px; max-width: 92vw; background: rgba(20,18,28,0.97); border: 1px solid rgba(220,110,110,0.45); border-radius: 12px; box-shadow: 0 18px 50px rgba(0,0,0,.7); color: #f3e8e8; padding: 16px 18px; }\n            .nyz-snipe h3 { margin: 0 0 10px; font-size: 15px; letter-spacing: .4px; color: #ffdcd3; display:flex; align-items:center; gap:8px; }\n            .nyz-snipe h3 i { color: #ff8c75; }\n            .nyz-snipe label { display:block; font-size: 11px; color: #c6b4b4; margin: 10px 0 4px; letter-spacing: .3px; text-transform: uppercase; }\n            .nyz-snipe textarea, .nyz-snipe select { width: 100%; box-sizing: border-box; background: rgba(40,30,38,0.85); border: 1px solid rgba(220,110,110,0.28); border-radius: 6px; padding: 8px 10px; color: #fff; font: inherit; }\n            .nyz-snipe textarea { min-height: 100px; resize: vertical; font-family: monospace; }\n            .nyz-snipe .row { display:flex; gap:10px; }\n            .nyz-snipe .row > div { flex:1; }\n            .nyz-snipe .switch-row { display:flex; align-items:center; justify-content:space-between; background: rgba(40,30,38,0.6); padding: 8px 12px; border-radius: 6px; margin-top: 10px; border: 1px solid rgba(220,110,110,0.18); }\n            .nyz-snipe .toggle { width: 38px; height: 20px; border-radius: 10px; background: rgba(120,80,80,0.5); position: relative; cursor: pointer; transition: background .15s; }\n            .nyz-snipe .toggle::after { content: ''; position: absolute; left: 2px; top: 2px; width: 16px; height: 16px; border-radius: 50%; background: #fff; transition: left .15s; }\n            .nyz-snipe .toggle.on { background: rgba(220,110,110,0.7); }\n            .nyz-snipe .toggle.on::after { left: 20px; }\n            .nyz-snipe .log { margin-top: 10px; padding: 8px 10px; background: rgba(0,0,0,0.4); border-radius: 6px; font: 11px/1.5 monospace; max-height: 100px; overflow-y: auto; border: 1px solid rgba(255,255,255,0.05); color: #b8b8b8; }\n            .nyz-snipe .log:empty::before { content: 'no events yet'; color: #6a5a5a; font-style: italic; }\n            .nyz-snipe .footer { display:flex; gap:8px; margin-top: 14px; justify-content: flex-end; }\n            .nyz-snipe button { padding: 7px 14px; border-radius: 6px; cursor: pointer; background: rgba(220,110,110,0.25); border: 1px solid rgba(220,110,110,0.45); color: #fff; font: inherit; transition: background .15s; }\n            .nyz-snipe button:hover { background: rgba(220,110,110,0.42); }\n            .nyz-snipe button.secondary { background: rgba(80,70,90,0.4); border-color: rgba(255,255,255,0.15); }\n            .nyz-snipe button.secondary:hover { background: rgba(110,95,120,0.5); }\n        "; document.documentElement.appendChild(a1);
  } function W() {
    if (!U)
      return; U.innerHTML = j.log.map(a1 => "<div>" + a1.replace(/</g, "&lt;") + "</div>").join("");
  } function X() {
    if (T) {
      T.remove();
      T = null;
      U = null;
    } document.removeEventListener("keydown", Y, true);
  } function Y(a1) {
    if (a1.key === "Escape")
      X();
  } function Z() {
    if (T)
      return; V(); const a1 = document.createElement("div"); a1.className = "nyz-snipe-back"; a1.addEventListener("click", a7 => {
        if (a7.target === a1)
          X();
      }); const a2 = document.createElement("div"); a2.className = "nyz-snipe"; a2.innerHTML = "\n            <h3><i class=\"fas fa-crosshairs\"></i>Snipe Bot <span style=\"margin-left:auto;font-size:10px;font-weight:400;color:#d5a4c9\">Boofed by Pompieru</span></h3>\n            <label>Target user IDs (one per line, URL or numeric)</label>\n            <textarea id=\"nyz-snipe-tg\" placeholder=\"12345&#10;https://unmatched.gg/user/67890\">" + (j.targets || []).join("\n") + "</textarea>\n            <div class=\"row\">\n                <div>\n                    <label>Game</label>\n                    <select id=\"nyz-snipe-game\">\n                        <option value=\"any\">Any</option>\n                        <option value=\"cs2\">CS2</option>\n                        <option value=\"csgo\">CS:GO</option>\n                    </select>\n                </div>\n                <div>\n                    <label>Mode</label>\n                    <select id=\"nyz-snipe-mode\">\n                        <option value=\"any\">Any</option>\n                        <option value=\"1v1\">1v1</option>\n                        <option value=\"2v2\">2v2</option>\n                        <option value=\"3v3\">3v3</option>\n                        <option value=\"5v5\">5v5</option>\n                        <option value=\"premier\">premier</option>\n                    </select>\n                </div>\n            </div>\n            <div class=\"switch-row\">\n                <div><div style=\"font-weight:600;color:#ffd6cb;\">Enabled</div><div style=\"font-size:11px;color:#a09595;\">Event-driven (DOM observer + " + d / 1000 + "s fallback). Auto-cancels if target leaves.</div></div>\n                <div id=\"nyz-snipe-toggle\" class=\"toggle " + (j.enabled ? "on" : "") + "\"></div>\n            </div>\n            <label>Event log</label>\n            <div class=\"log\" id=\"nyz-snipe-log\"></div>\n            <div class=\"footer\">\n                <button class=\"secondary\" id=\"nyz-snipe-cancel\">Close</button>\n                <button id=\"nyz-snipe-save\">Save</button>\n            </div>\n        "; a1.appendChild(a2); document.body.appendChild(a1); T = a1; U = a2.querySelector("#nyz-snipe-log"); const a3 = a2.querySelector("#nyz-snipe-game"); const a4 = a2.querySelector("#nyz-snipe-mode"); const a5 = a2.querySelector("#nyz-snipe-tg"); const a6 = a2.querySelector("#nyz-snipe-toggle"); a3.value = j.gameFilter || "any"; a4.value = j.modeFilter || "any"; a6.addEventListener("click", () => {
        j.enabled = !j.enabled; a6.classList.toggle("on", j.enabled); if (j.enabled)
          R();
        else
          S(); m("Snipe Bot " + (j.enabled ? "ON" : "OFF"), 1200); l();
      }); a2.querySelector("#nyz-snipe-save").addEventListener("click", () => {
        j.targets = o(a5.value); j.gameFilter = a3.value; j.modeFilter = a4.value; if (j.targets.length > 0 && !j.enabled) {
          j.enabled = true;
          a6.classList.add("on");
          R();
        } l(); m(j.targets.length > 0 ? "Saved " + j.targets.length + " target(s) \u2014 bot ARMED" : "Cleared targets \u2014 bot stopped", 1800); if (j.targets.length === 0 && j.enabled) {
          j.enabled = false;
          a6.classList.remove("on");
          S();
        } W();
      }); a2.querySelector("#nyz-snipe-cancel").addEventListener("click", X); W(); document.addEventListener("keydown", Y, true);
  } if (j.enabled)
    R(); try {
      unsafeWindow.__nyzSnipeBot = {
        "open": Z, "isEnabled": () => j.enabled, "toggle": a1 => {
          j.enabled = !!a1; if (j.enabled)
            R();
          else
            S(); l();
        }, "setTargets": a1 => { j.targets = a1.map(String); l(); }, "getState": () => JSON.parse(JSON.stringify({ "enabled": j.enabled, "targets": j.targets, "gameFilter": j.gameFilter, "modeFilter": j.modeFilter, "log": j.log }))
      };
    }
  catch (a1) { }
}());

/* Boofed by Pompieru — credit displayed on the site without rewriting feature DOM. */
(function PompieruVisibleBranding() {
  const BRAND_NAME = "uwulose_pompieruSUPREMACY";
  const BRAND_CREDIT = "Boofed by Pompieru";
  function mount() {
    if (!document.body || document.getElementById("pompieru-supremacy-credit")) return;
    const badge = document.createElement("div");
    badge.id = "pompieru-supremacy-credit";
    badge.style.cssText = "position:fixed;left:12px;bottom:12px;z-index:9989;max-width:min(310px,80vw);padding:7px 10px;box-sizing:border-box;border-radius:7px;background:rgba(18,12,24,.90);border:1px solid rgba(218,121,192,.32);box-shadow:0 5px 18px rgba(0,0,0,.35);pointer-events:none;font-family:Segoe UI,Arial,sans-serif;line-height:1.3;";
    const name = document.createElement("div");
    name.textContent = BRAND_NAME;
    name.style.cssText = "font-size:9px;font-weight:700;color:#ebbae0;overflow-wrap:anywhere;";
    const credit = document.createElement("div");
    credit.textContent = BRAND_CREDIT;
    credit.style.cssText = "font-size:9px;color:#bc90b5;margin-top:2px;";
    badge.append(name, credit);
    document.body.appendChild(badge);
  }
  if (document.body) mount();
  else document.addEventListener("DOMContentLoaded", mount, { once: true });
})();

}
