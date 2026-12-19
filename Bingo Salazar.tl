<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Bingo Salazar — Edición Nocturna</title>
  <style>
    :root {
      --bg: #07090e;
      --panel: #10141f;
      --card: #151b2a;
      --gold: #d4af37;
      --gold-bright: #f5d76e;
      --text: #f8fafc;
      --muted: #94a3b8;
      --libre: #16a34a;
      --pendiente: #d97706;
      --pagado: #2563eb;
      --danger: #dc2626;
      --border: #2a3347;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      font-family: system-ui, -apple-system, sans-serif;
      background: radial-gradient(circle at top, #131a2b 0%, var(--bg) 55%);
      color: var(--text);
      padding: 14px;
      padding-bottom: 88px;
    }
    .wrap { max-width: 1080px; margin: 0 auto; }
    header {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
      border-bottom: 1px solid rgba(212, 175, 55, 0.35);
      padding-bottom: 12px;
      margin-bottom: 14px;
    }
    .brand { display: flex; align-items: center; gap: 10px; }
    .brand-icon {
      width: 42px; height: 42px; border-radius: 50%;
      background: linear-gradient(135deg, var(--gold-bright), #8b6914);
      color: #090b10; font-weight: 900; display: grid; place-items: center;
      box-shadow: 0 0 18px rgba(212, 175, 55, 0.35);
    }
    h1 { margin: 0; font-size: 1.45rem; color: var(--gold-bright); letter-spacing: 0.4px; }
    .sub { font-size: 0.8rem; color: var(--muted); }
    .row { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
    button, input, select {
      border-radius: 9px;
      border: 1px solid var(--border);
      padding: 9px 12px;
      font-size: 0.9rem;
    }
    input, select { background: #090d16; color: var(--text); }
    button { background: #1e273a; color: var(--text); font-weight: 600; cursor: pointer; }
    button:hover { filter: brightness(1.12); }
    .btn-gold { background: linear-gradient(135deg, var(--gold-bright), var(--gold)); color: #0a0d14; border: none; }
    .btn-ok { background: var(--libre); border: none; color: #fff; }
    .btn-warn { background: var(--pendiente); border: none; color: #0b0e14; }
    .btn-danger { background: var(--danger); border: none; color: #fff; }
    .panel {
      background: var(--panel);
      border: 1px solid rgba(212, 175, 55, 0.25);
      border-radius: 14px;
      padding: 14px;
      margin-bottom: 14px;
      box-shadow: 0 8px 28px rgba(0, 0, 0, 0.45);
    }
    .tabs { display: flex; gap: 8px; overflow-x: auto; padding-bottom: 4px; }
    .tab { white-space: nowrap; border: 1px solid var(--border); background: #0b101b; }
    .tab.active { border-color: var(--gold); background: rgba(212, 175, 55, 0.16); color: var(--gold-bright); }
    .stats {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(145px, 1fr));
      gap: 10px;
      margin-top: 10px;
    }
    .stat { background: #0a0f1a; border: 1px solid var(--border); border-radius: 10px; padding: 10px; }
    .stat .label { font-size: 0.76rem; color: var(--muted); }
    .stat .val { font-size: 1.12rem; font-weight: 800; color: var(--gold-bright); margin-top: 2px; }
    .pago-box { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 8px; margin-top: 8px; }
    .pago-item { background: #0a0f1a; border: 1px dashed rgba(212, 175, 55, 0.4); border-radius: 10px; padding: 8px 10px; font-size: 0.86rem; }
    .board { display: grid; grid-template-columns: repeat(15, minmax(0, 1fr)); gap: 4px; margin-top: 10px; }
    @media (max-width: 720px) { .board { grid-template-columns: repeat(10, minmax(0, 1fr)); } }
    .ball-cell {
      text-align: center; font-size: 0.74rem; padding: 5px 0; border-radius: 6px;
      background: #0a0f1a; color: #64748b; border: 1px solid #1e293b; font-weight: 700;
    }
    .ball-cell.called { background: linear-gradient(135deg, var(--gold-bright), var(--gold)); color: #090b10; border-color: var(--gold-bright); }
    .last-ball {
      width: 54px; height: 54px; border-radius: 50%;
      background: radial-gradient(circle at 30% 30%, #fff4b8, var(--gold));
      color: #090b10; font-weight: 900; font-size: 1.02rem;
      display: grid; place-items: center;
      box-shadow: 0 0 20px rgba(212, 175, 55, 0.45);
    }
    .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(172px, 1fr)); gap: 10px; }
    .carton {
      background: var(--card); border: 2px solid var(--border); border-radius: 12px;
      padding: 10px; display: flex; flex-direction: column; gap: 7px;
    }
    .carton.libre { border-color: rgba(22, 163, 74, 0.7); }
    .carton.pendiente { border-color: rgba(217, 119, 6, 0.85); }
    .carton.pagado { border-color: var(--gold); }
    .badge { font-size: 0.68rem; padding: 2px 8px; border-radius: 999px; text-transform: uppercase; font-weight: 800; }
    .libre .badge { background: rgba(22, 163, 74, 0.2); color: #86efac; }
    .pendiente .badge { background: rgba(217, 119, 6, 0.22); color: #fcd34d; }
    .pagado .badge { background: rgba(212, 175, 55, 0.22); color: var(--gold-bright); }
    .mini-bingo { display: grid; grid-template-columns: repeat(5, 1fr); gap: 2px; font-size: 0.68rem; text-align: center; }
    .mini-cell { background: #0a0f1a; border-radius: 4px; padding: 3px 0; color: #cbd5e1; }
    .mini-cell.hit { background: var(--gold); color: #090b10; font-weight: 800; }
    .mini-cell.free { background: rgba(212, 175, 55, 0.25); color: var(--gold-bright); font-weight: 700; }
    .verify-box { background: #0a0f1a; border: 1px solid rgba(212, 175, 55, 0.35); border-radius: 12px; padding: 12px; margin-top: 12px; }
    .verify-item {
      border-top: 1px solid #1e293b; padding: 10px 0;
      display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 8px;
    }
    .verify-item:first-child { border-top: none; }
    .hidden { display: none !important; }
    dialog {
      background: var(--panel); color: var(--text); border: 1px solid var(--gold);
      border-radius: 14px; padding: 18px; max-width: 430px; width: 92%;
    }
    dialog::backdrop { background: rgba(0, 0, 0, 0.75); }
    form { display: flex; flex-direction: column; gap: 10px; }
    .wa-float {
      position: fixed; bottom: 16px; left: 16px;
      background: #22c55e; color: #052e16; text-decoration: none;
      font-weight: 800; padding: 11px 16px; border-radius: 999px;
      box-shadow: 0 6px 20px rgba(34, 197, 94, 0.4); z-index: 50; font-size: 0.9rem;
    }
    #toast {
      position: fixed; bottom: 18px; right: 16px;
      background: #0b101b; border: 1px solid var(--gold); color: var(--gold-bright);
      padding: 10px 14px; border-radius: 10px; opacity: 0; pointer-events: none;
      transition: opacity 0.2s; z-index: 60;
    }
    #toast.show { opacity: 1; }
  </style>
</head>
<body>
  <div class="wrap">
    <header>
      <div class="brand">
        <div class="brand-icon">BS</div>
        <div>
          <h1>Bingo Salazar</h1>
          <div class="sub">Salas simultáneas · 20 cartones por bloque · Modo local guardado</div>
        </div>
      </div>
      <div class="row">
        <button id="btnVoz" type="button">🔊 Narrador: ON</button>
        <button id="btnAdmin" class="btn-gold" type="button">Admin</button>
      </div>
    </header>

    <!-- Selector de bloques -->
    <section class="panel">
      <div class="row" style="justify-content: space-between; margin-bottom: 8px;">
        <strong style="color: var(--gold-bright);">Bloques de partidas activos</strong>
        <span class="sub">Guardado en este dispositivo</span>
      </div>
      <div id="tabsBloques" class="tabs"></div>
      <div class="stats">
        <div class="stat"><div class="label">Estado del bloque</div><div id="stEstado" class="val">—</div></div>
        <div class="stat"><div class="label">Cartones vendidos</div><div id="stVendidos" class="val">0 / 20</div></div>
        <div class="stat"><div class="label">Premio estimado</div><div id="stPremio" class="val">Bs. 0</div></div>
        <div class="stat"><div class="label">Cuenta regresiva</div><div id="stConteo" class="val">En venta</div></div>
      </div>
    </section>

    <!-- Pago Móvil Mercantil -->
    <section class="panel">
      <div class="row" style="justify-content: space-between;">
        <strong style="color: var(--gold-bright);">Pago Móvil Oficial (Mercantil)</strong>
        <button id="btnCopiarPago" class="btn-gold" type="button">Copiar datos</button>
      </div>
      <div class="pago-box">
        <div class="pago-item"><strong>Banco:</strong> Mercantil (0105)</div>
        <div class="pago-item"><strong>Teléfono:</strong> 0426-3594224</div>
        <div class="pago-item"><strong>Cédula:</strong> V-32.076.984</div>
        <div class="pago-item"><strong>Precio cartón:</strong> <span id="precioCartonTxt">Bs. 100</span></div>
      </div>
    </section>

    <!-- Panel Admin -->
    <section id="panelAdmin" class="panel hidden">
      <div class="row" style="justify-content: space-between; margin-bottom: 10px;">
        <strong style="color: var(--gold-bright);">Panel Admin (Activo)</strong>
        <button id="btnLogout" type="button">Salir de Admin</button>
      </div>
      <div class="row" style="margin-bottom: 8px;">
        <button id="btnIniciarConteo" class="btn-warn" type="button">Iniciar conteo (60s)</button>
        <button id="btnSortearBola" class="btn-gold" type="button">Cantar piedra aleatoria</button>
        <button id="btnReiniciarBloque" class="btn-danger" type="button">Reiniciar piedras</button>
      </div>
      <div class="row">
        <input id="nuevoBloqueNombre" type="text" placeholder="Nuevo bloque (ej. Bloque VIP #4)" style="flex: 1; min-width: 180px;" />
        <input id="nuevoBloquePrecio" type="number" placeholder="Precio Bs." value="100" style="width: 110px;" />
        <button id="btnCrearBloque" class="btn-ok" type="button">+ Crear bloque</button>
      </div>

      <!-- Bandeja dedicada de Verificar pagos -->
      <div class="verify-box">
        <div class="row" style="justify-content: space-between; margin-bottom: 6px;">
          <strong style="color: var(--gold-bright);">Bandeja: Verificar pagos (<span id="countPendientes">0</span>)</strong>
          <select id="filtroVerify">
            <option value="TODOS">Todos los bloques</option>
          </select>
        </div>
        <div id="listaVerify"></div>
      </div>

      <!-- Cola de premios por pagar -->
      <div class="verify-box">
        <strong style="color: var(--gold-bright);">Premios pendientes de pago (<span id="countPremios">0</span>)</strong>
        <div id="listaPremios" style="margin-top: 6px;"></div>
      </div>
    </section>

    <!-- Tablero maestro -->
    <section class="panel">
      <div class="row" style="justify-content: space-between;">
        <div class="row">
          <div id="lastBall" class="last-ball">—</div>
          <div>
            <strong style="color: var(--gold-bright);">Tablero Maestro (1 - 75)</strong>
            <div id="textoUltima" class="sub">Esperando primera piedra...</div>
          </div>
        </div>
        <span id="totalBolas" class="sub">0 / 75 piedras</span>
      </div>
      <div id="tableroBolas" class="board"></div>
    </section>

    <!-- Banner ganador -->
    <section id="bannerGanador" class="panel hidden" style="border-color: var(--gold-bright); background: rgba(212, 175, 55, 0.14);">
      <strong style="color: var(--gold-bright); font-size: 1.15rem;">🏆 ¡BINGO EN ESTE BLOQUE!</strong>
      <div id="detalleGanador" style="margin-top: 4px;"></div>
    </section>

    <!-- 20 Cartones -->
    <main id="gridCartones" class="grid"></main>
  </div>

  <!-- WhatsApp Soporte -->
  <a class="wa-float" target="_blank" rel="noopener"
     href="https://wa.me/584263597224?text=Hola%2C%20necesito%20soporte%20con%20Bingo%20Salazar">
    💬 Soporte WhatsApp
  </a>

  <!-- Modal Reserva -->
  <dialog id="modalReserva">
    <form id="formReserva">
      <h3 id="tituloReserva" style="margin: 0; color: var(--gold-bright);">Reservar cartón</h3>
      <div class="sub">Realiza el Pago Móvil y coloca tu número de referencia para verificación.</div>
      <input type="hidden" id="resId" />
      <input id="resNombre" type="text" required placeholder="Nombre y apellido" />
      <input id="resTel" type="tel" required placeholder="Teléfono (para recibir premio)" />
      <input id="resRef" type="text" required placeholder="Número de referencia Pago Móvil" />
      <div class="row" style="justify-content: flex-end;">
        <button type="button" id="cerrarReserva">Cancelar</button>
        <button type="submit" class="btn-gold">Enviar reserva</button>
      </div>
    </form>
  </dialog>

  <div id="toast"></div>

  <script>
    const STORAGE_KEY = "bingo_salazar_local_v1";
    const DATOS_PAGO = "Bingo Salazar | Mercantil (0105) | Tel: 04263594224 | CI: 32076984";
    const $ = (id) => document.getElementById(id);

    let esAdmin = false;
    let vozActiva = true;
    let timerConteo = null;

    function generarCarton5x5(seedStr) {
      let seed = 0;
      for (let i = 0; i < seedStr.length; i++) seed = (seed * 31 + seedStr.charCodeAt(i)) >>> 0;
      const rand = () => {
        seed = (seed * 1664525 + 1013904223) >>> 0;
        return seed / 4294967296;
      };
      const cols = [];
      for (let c = 0; c < 5; c++) {
        const pool = [];
        for (let n = c * 15 + 1; n <= c * 15 + 15; n++) pool.push(n);
        for (let i = pool.length - 1; i > 0; i--) {
          const j = Math.floor(rand() * (i + 1));
          [pool[i], pool[j]] = [pool[j], pool[i]];
        }
        cols.push(pool.slice(0, 5));
      }
      const grid = [];
      for (let r = 0; r < 5; r++) {
        for (let c = 0; c < 5; c++) {
          grid.push(r === 2 && c === 2 ? "FREE" : cols[c][r]);
        }
      }
      return grid;
    }

    function estadoInicial() {
      const bloques = [
        { id: "B1", nombre: "Bloque Oro #1", estado: "venta", precio_carton: 100, porcentaje_premio: 70, inicio_programado: null, bolas: [], ganador_carton_id: null, ganador_nombre: null, premio_final: null },
        { id: "B2", nombre: "Bloque Diamante #2", estado: "venta", precio_carton: 150, porcentaje_premio: 75, inicio_programado: null, bolas: [], ganador_carton_id: null, ganador_nombre: null, premio_final: null },
        { id: "B3", nombre: "Bloque Nocturno #3", estado: "venta", precio_carton: 200, porcentaje_premio: 80, inicio_programado: null, bolas: [], ganador_carton_id: null, ganador_nombre: null, premio_final: null }
      ];
      const cartones = [];
      bloques.forEach((b) => {
        for (let i = 1; i <= 20; i++) {
          const id = `${b.id}-C${String(i).padStart(2, "0")}`;
          cartones.push({
            id, bloque_id: b.id, numero: i, estado: "libre",
            jugador: null, telefono_jugador: null, referencia: null,
            numeros: generarCarton5x5(id)
          });
        }
      });
      return { bloques, cartones, premios: [], bloqueActivoId: "B1" };
    }

    let state = (() => {
      try {
        const raw = localStorage.getItem(STORAGE_KEY);
        return raw ? JSON.parse(raw) : estadoInicial();
      } catch {
        return estadoInicial();
      }
    })();

    function save() {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    }

    function toast(msg) {
      const t = $("toast");
      t.textContent = msg;
      t.classList.add("show");
      setTimeout(() => t.classList.remove("show"), 2600);
    }

    function letraDe(n) {
      if (n <= 15) return "B";
      if (n <= 30) return "I";
      if (n <= 45) return "N";
      if (n <= 60) return "G";
      return "O";
    }

    function narrar(texto) {
      if (!vozActiva || !("speechSynthesis" in window)) return;
      try {
        window.speechSynthesis.cancel();
        const u = new SpeechSynthesisUtterance(texto);
        u.lang = "es-VE";
        u.rate = 0.95;
        window.speechSynthesis.speak(u);
      } catch {}
    }

    function bloqueActual() {
      return state.bloques.find((b) => b.id === state.bloqueActivoId) || state.bloques[0];
    }

    function actualizarConteoUI(b) {
      if (timerConteo) clearInterval(timerConteo);
      if (!b.inicio_programado) {
        $("stConteo").textContent = b.estado === "juego" ? "EN JUEGO" : "En venta";
        return;
      }
      const tick = () => {
        const diff = Math.max(0, Math.floor((new Date(b.inicio_programado).getTime() - Date.now()) / 1000));
        if (diff <= 0) {
          $("stConteo").textContent = "¡YA EMPEZÓ!";
          clearInterval(timerConteo);
        } else {
          const m = String(Math.floor(diff / 60)).padStart(2, "0");
          const s = String(diff % 60).padStart(2, "0");
          $("stConteo").textContent = `${m}:${s}`;
        }
      };
      tick();
      timerConteo = setInterval(tick, 1000);
    }

    function renderVerifyAndPremios() {
      const sel = $("filtroVerify");
      const valActual = sel.value || "TODOS";
      sel.innerHTML = `<option value="TODOS">Todos los bloques</option>` +
        state.bloques.map((b) => `<option value="${b.id}">${b.nombre}</option>`).join("");
      sel.value = state.bloques.some((b) => b.id === valActual) ? valActual : "TODOS";

      const pendientes = state.cartones.filter((c) => {
        if (c.estado !== "pendiente") return false;
        return sel.value === "TODOS" || c.bloque_id === sel.value;
      });
      $("countPendientes").textContent = pendientes.length;

      $("listaVerify").innerHTML = pendientes.length
        ? pendientes.map((c) => `
            <div class="verify-item">
              <div>
                <strong>${c.id}</strong> — ${c.jugador} (${c.telefono_jugador || "s/t"})<br/>
                <span class="sub">Ref Mercantil: <strong style="color:var(--gold-bright)">${c.referencia}</strong></span>
              </div>
              <div class="row">
                <button type="button" data-copy-ref="${c.referencia}">Copiar ref</button>
                <button type="button" class="btn-ok" data-aprobar="${c.id}">Aprobar</button>
                <button type="button" class="btn-danger" data-liberar="${c.id}">Rechazar</button>
              </div>
            </div>
          `).join("")
        : `<div class="sub">No hay pagos pendientes por verificar.</div>`;

      const porPagar = state.premios.filter((p) => p.estado_pago === "por_pagar");
      $("countPremios").textContent = porPagar.length;
      $("listaPremios").innerHTML = state.premios.length
        ? state.premios.map((p, idx) => `
            <div class="verify-item">
              <div>
                <strong>${p.carton_id}</strong> — ${p.jugador} (${p.telefono_jugador || "s/t"})<br/>
                <span class="sub">Premio: Bs. ${Number(p.monto).toLocaleString("es-VE")} · ${p.estado_pago === "pagado" ? "PAGADO" : "POR PAGAR"}</span>
              </div>
              ${p.estado_pago === "por_pagar"
                ? `<button type="button" class="btn-gold" data-pagar-premio="${idx}">Marcar pagado</button>`
                : `<span class="badge pagado">Pagado</span>`}
            </div>
          `).join("")
        : `<div class="sub">Aún no hay ganadores registrados.</div>`;
    }

    function render() {
      const b = bloqueActual();
      $("tabsBloques").innerHTML = state.bloques.map((x) => `
        <button class="tab ${x.id === b.id ? "active" : ""}" data-bloque="${x.id}" type="button">
          ${x.nombre} (${x.estado.toUpperCase()})
        </button>
      `).join("");

      const delBloque = state.cartones.filter((c) => c.bloque_id === b.id);
      const vendidos = delBloque.filter((c) => c.estado === "pagado").length;
      const pozo = vendidos * Number(b.precio_carton || 0);
      const premio = Math.round((pozo * Number(b.porcentaje_premio || 7
