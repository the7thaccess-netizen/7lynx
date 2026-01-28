<script>
(function(){
  const mountId = "sevenlynx-smile";
  const host = document.getElementById(mountId);
  if(!host){ console.warn("[7Lynx] Container #sevenlynx-smile nicht gefunden."); return; }

  // Shadow DOM, damit sich Styles NICHT mit deiner Seite beißen
  const root = host.attachShadow ? host.attachShadow({mode:"open"}) : host;

  const css = `
    :host{ all:initial }
    :root{
      --bg:#0a0a0a;
      --text:#ffffff;
      --lynx:#00baff;
      --glow: rgba(0,186,255,0.7);
    }
    *{ box-sizing:border-box; font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif; }
    .wrap{
      display:flex; flex-direction:column; align-items:center; justify-content:center;
      gap:14px; text-align:center; padding:12px;
      color: var(--text);
    }
    .smile{
      font-size: clamp(60px, 10vw, 120px); line-height:1;
      filter: drop-shadow(0 0 10px var(--glow));
      animation: pulse 2.2s ease-in-out infinite;
      user-select:none;
    }
    @keyframes pulse{
      0%,100%{ transform: scale(1) }
      50%    { transform: scale(1.12) }
    }
    .logo{
      font-weight:800; letter-spacing:.22em; text-transform:uppercase;
      color: var(--lynx);
      text-shadow: 0 0 12px var(--glow);
      font-size: clamp(22px, 4vw, 46px);
    }
    .base-glow{
      width:min(420px, 70vw); height:24px;
      background: radial-gradient(60% 100% at 50% 50%, var(--glow), transparent 70%);
      filter: blur(10px); opacity:.6; margin-top:4px;
    }
  `;

  const html = `
    <div class="wrap" role="group" aria-label="7Lynx Markenelement">
      <div class="smile" aria-hidden="true">😊</div>
      <div class="logo">7Lynx</div>
      <div class="base-glow" aria-hidden="true"></div>
    </div>
  `;

  const style = document.createElement('style');
  style.textContent = css;
  root.appendChild(style);

  const container = document.createElement('div');
  container.innerHTML = html;
  root.appendChild(container);
})();
</script>
