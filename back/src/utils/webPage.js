/**
 * @fileoverview Páginas web mínimas del servidor (correo, enlaces compartidos).
 * Sin scripts, con todo el contenido escapado.
 * @module utils/webPage
 */

const escape = (value) => String(value)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');

const page = (title, body, { wide = false } = {}) => `<!DOCTYPE html>
<html lang="es"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="referrer" content="no-referrer">
<title>${escape(title)} · Nexus</title>
<style>
body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;
background:#05060A;color:#E8EAF0;font-family:system-ui,-apple-system,Segoe UI,Roboto,sans-serif}
main{width:100%;max-width:380px;padding:32px 24px}
main.wide{max-width:720px;align-self:flex-start}
h2{font-size:17px;margin:28px 0 8px;color:#E8EAF0}
li{line-height:1.5;color:#A9AFBF;margin:4px 0}
a{color:#00E5FF}
.note{padding:12px;border-radius:8px;background:#2A1F00;color:#FFD27A}
h1{font-size:22px;margin:0 0 8px;color:#00E5FF}
p{line-height:1.5;color:#A9AFBF}
label{display:block;margin:16px 0 6px;font-size:14px}
input{width:100%;box-sizing:border-box;padding:12px;border-radius:8px;border:1px solid #2A2F3A;
background:#10131A;color:#E8EAF0;font-size:16px}
button{margin-top:24px;width:100%;padding:12px;border:0;border-radius:8px;background:#00E5FF;
color:#000;font-weight:700;font-size:16px;cursor:pointer}
.error{color:#FF5C7A}
.btn{display:block;margin-top:16px;padding:12px;border-radius:8px;background:#00E5FF;
color:#000;font-weight:700;text-align:center;text-decoration:none}
</style></head><body><main${wide ? ' class="wide"' : ''}>${body}</main></body></html>`;

const send = (res, status, title, body, options) => {
    res.set('Cache-Control', 'no-store');
    res.status(status).type('html').send(page(title, body, options));
};

module.exports = { escape, page, send };
