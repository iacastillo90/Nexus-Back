/**
 * @fileoverview Páginas legales públicas que piden Google Play y App Store:
 * términos, privacidad y cómo pedir el borrado de la cuenta.
 *
 * Son un borrador escrito a partir de lo que el código hace hoy. Mientras
 * LEGAL_REVIEWED no sea true, cada página lo avisa arriba: un abogado tiene
 * que revisarlas antes de publicar la app.
 * @module modules/legal/legal.pages
 */
const express = require('express');
const { config } = require('../../config');
const { escape, send } = require('../../utils/webPage');

const router = express.Router();

const UPDATED = '19 de diciembre de 2026';

function contact() {
    const { supportEmail } = config.legal;
    return supportEmail
        ? `<a href="mailto:${escape(supportEmail)}">${escape(supportEmail)}</a>`
        : 'el correo de soporte que publicaremos aquí antes del lanzamiento';
}

function header(title) {
    const draft = config.legal.reviewed
        ? ''
        : '<p class="note">Borrador pendiente de revisión legal. No es la versión definitiva.</p>';
    return `${draft}<h1>${escape(title)}</h1><p>Última actualización: ${UPDATED}.</p>`;
}

const nav = () => '<p><a href="/legal/terms">Términos</a> · <a href="/legal/privacy">Privacidad</a>'
    + ' · <a href="/legal/delete-account">Borrar tu cuenta</a></p>';

function render(res, title, body) {
    send(res, 200, title, header(title) + body + nav(), { wide: true });
}

router.get('/legal/terms', (req, res) => {
    const { name, minAge } = config.legal;
    render(res, 'Términos de uso', `
<p>Estos términos rigen el uso de Nexus, la app y el servicio que opera ${escape(name)}.
Al crear una cuenta los aceptas.</p>
<h2>Quién puede usar Nexus</h2>
<p>Necesitas tener al menos ${escape(minAge)} años. Eres responsable de lo que pase con tu cuenta,
así que cuida tu contraseña.</p>
<h2>Tu contenido</h2>
<p>Lo que publicas sigue siendo tuyo. Nos das permiso para guardarlo, mostrarlo a quien elegiste
(todos, tus seguidores o solo tú) y procesarlo para que el servicio funcione, por ejemplo para
buscarlo, analizar su tono o convertirlo en audio. Ese permiso termina cuando lo borras.</p>
<h2>Qué no se permite</h2>
<ul>
<li>Spam, publicidad no pedida o cuentas automatizadas.</li>
<li>Acoso, amenazas, discurso de odio o violencia.</li>
<li>Contenido sexual explícito, y cualquier contenido sexual con menores.</li>
<li>Promover la autolesión o el suicidio.</li>
<li>Información falsa que pueda causar daño, o hacerse pasar por otra persona.</li>
<li>Clonar la voz de otra persona sin su permiso.</li>
<li>Infringir derechos de autor u otras leyes.</li>
</ul>
<h2>Moderación</h2>
<p>Puedes reportar publicaciones y cuentas, y bloquear a quien quieras. Revisamos los reportes y
podemos borrar contenido o suspender cuentas que no cumplan estos términos.</p>
<h2>Funciones con inteligencia artificial</h2>
<p>Algunas funciones usan servicios de IA de terceros (mentores, sugerencias, voz). Sus respuestas
pueden equivocarse y no son consejo profesional.</p>
<h2>Nexus Premium</h2>
<p>Premium es una suscripción que se paga y se cancela en Google Play o en App Store, según dónde la
compraste. Se renueva sola hasta que la canceles allí. Los reembolsos los gestiona la tienda.</p>
<h2>Fin del servicio</h2>
<p>Puedes borrar tu cuenta cuando quieras desde la app. Podemos suspenderla si no cumples estos
términos.</p>
<h2>Responsabilidad</h2>
<p>Ofrecemos Nexus tal como está. En la medida que la ley lo permita, no respondemos por daños
indirectos ni por el contenido que publican otras personas.</p>
<h2>Cambios y contacto</h2>
<p>Si cambiamos estos términos te avisaremos en la app. Para cualquier consulta escribe a ${contact()}.</p>`);
});

router.get('/legal/privacy', (req, res) => {
    const { name, backupDays } = config.legal;
    render(res, 'Política de privacidad', `
<p>${escape(name)} opera Nexus y es responsable de tus datos. Aquí explicamos qué guardamos, para qué
y con quién lo compartimos.</p>
<h2>Qué datos guardamos</h2>
<ul>
<li><strong>Cuenta:</strong> nombre de usuario, nombre, correo y tu contraseña cifrada (nunca en texto).</li>
<li><strong>Perfil:</strong> foto, portada, biografía, ubicación y sitio web, si los agregas.</li>
<li><strong>Lo que publicas:</strong> textos, fotos, videos, comentarios, mensajes directos, sueños y aportes.</li>
<li><strong>Ubicación:</strong> solo cuando eliges mostrar una publicación en el mapa.</li>
<li><strong>Voz:</strong> las muestras que grabas para clonar tu voz, si usas esa función.</li>
<li><strong>Actividad:</strong> a quién sigues, bloqueas o reportas, tus me gusta y guardados.</li>
<li><strong>Seguridad:</strong> la dirección IP y los datos técnicos de cada sesión, para evitar abusos.</li>
<li><strong>Compras:</strong> si tienes Premium y hasta cuándo. No vemos tu tarjeta: la cobra la tienda.</li>
</ul>
<h2>Para qué los usamos</h2>
<ul>
<li>Darte el servicio: mostrar tu contenido a quien elegiste, el feed, la búsqueda y el mapa.</li>
<li>Funciones de IA: analizar el tono de las publicaciones, mentores, sugerencias y audio.</li>
<li>Seguridad y moderación: limitar abusos, revisar reportes y verificar el origen del contenido.</li>
<li>Avisarte por correo de tu cuenta: verificación, recuperación de contraseña y cambios.</li>
</ul>
<p>No vendemos tus datos ni los usamos para publicidad de terceros.</p>
<h2>Con quién los compartimos</h2>
<ul>
<li><strong>Cloudinary:</strong> guarda tus fotos, videos y audios.</li>
<li><strong>OpenAI y Google (Gemini):</strong> procesan textos para las funciones de IA.</li>
<li><strong>ElevenLabs:</strong> procesa tus muestras de voz si clonas tu voz.</li>
<li><strong>RevenueCat, Google Play y App Store:</strong> gestionan la suscripción Premium.</li>
<li><strong>Firebase (Google):</strong> entrega las notificaciones.</li>
<li><strong>El proveedor de correo y el de hosting</strong> donde corre el servicio.</li>
</ul>
<p>Cada uno usa los datos solo para darnos ese servicio. También los entregaríamos si la ley nos obliga.</p>
<h2>Cuánto tiempo los guardamos</h2>
<p>Mientras tengas tu cuenta. Al borrarla, borramos al instante tu cuenta, tu contenido, tus archivos y tu
voz clonada. Las copias de seguridad de la base de datos se borran solas a los ${escape(backupDays)} días.</p>
<h2>Tus derechos</h2>
<p>Puedes ver y corregir tus datos en la app, borrar tu cuenta cuando quieras y pedirnos una copia o
cualquier aclaración escribiendo a ${contact()}.</p>
<h2>Menores</h2>
<p>Nexus no es para menores de ${escape(config.legal.minAge)} años. Si sabemos que una cuenta es de un
menor, la borramos.</p>`);
});

router.get('/legal/delete-account', (req, res) => {
    render(res, 'Borrar tu cuenta de Nexus', `
<h2>Desde la app</h2>
<ol>
<li>Abre Nexus y entra a tu perfil.</li>
<li>Toca Ajustes y luego Cuenta y seguridad.</li>
<li>Toca Eliminar cuenta y confirma.</li>
</ol>
<h2>Qué se borra</h2>
<p>Tu cuenta, tu perfil, tus publicaciones, comentarios, mensajes, me gusta, seguidores, tus archivos y tu
voz clonada. Se borran al instante y no se pueden recuperar. Las copias de seguridad se borran solas a
los ${escape(config.legal.backupDays)} días.</p>
<p>Si tienes Nexus Premium, cancélalo también en Google Play o App Store: borrar la cuenta no detiene
el cobro de la tienda.</p>
<h2>Si ya no puedes entrar</h2>
<p>Escribe a ${contact()} desde el correo de tu cuenta, con tu nombre de usuario, y la borraremos.</p>`);
});

module.exports = router;
