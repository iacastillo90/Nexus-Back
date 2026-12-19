/**
 * @fileoverview Páginas legales públicas que piden Google Play y App Store:
 * términos, privacidad, normas de la comunidad y cómo borrar la cuenta.
 *
 * Escritas para Chile (Ley 19.496 del consumidor, Ley 19.628 de datos y la
 * Ley 21.719 que la reemplaza desde el 15 de octubre de 2027) y para las
 * reglas de las tiendas, a partir de lo que el código hace hoy. Mientras
 * LEGAL_REVIEWED no sea true, cada página avisa que falta la revisión final.
 * Si cambias un texto de forma relevante, sube TERMS_VERSION en
 * legal.version.js: la app le pedirá a cada persona aceptarlo de nuevo.
 * @module modules/legal/legal.pages
 */
const express = require('express');
const { config } = require('../../config');
const { escape, send } = require('../../utils/webPage');
const { TERMS_UPDATED_LABEL } = require('./legal.version');

const router = express.Router();

const pending = (label) => `<em>[${label} por completar]</em>`;

/** Nombre, RUT y domicilio del responsable, o un aviso visible de que faltan. */
function operator() {
    const { name, taxId, address } = config.legal;
    return `${name ? escape(name) : pending('razón social')}, RUT ${taxId ? escape(taxId) : pending('RUT')}, `
        + `con domicilio en ${address ? escape(address) : pending('domicilio')}, Chile`;
}

const operatorName = () => (config.legal.name ? escape(config.legal.name) : 'el responsable de Nexus');

function contact() {
    const { supportEmail } = config.legal;
    return supportEmail
        ? `<a href="mailto:${escape(supportEmail)}">${escape(supportEmail)}</a>`
        : pending('correo de contacto');
}

function header(title) {
    const draft = config.legal.reviewed
        ? ''
        : '<p class="note">Versión preliminar: falta completar los datos del responsable y la revisión final antes de publicar la app.</p>';
    return `${draft}<h1>${escape(title)}</h1><p>Vigente desde el ${TERMS_UPDATED_LABEL}.</p>`;
}

const nav = () => '<p><a href="/legal/terms">Términos</a> · <a href="/legal/privacy">Privacidad</a>'
    + ' · <a href="/legal/community">Normas de la comunidad</a>'
    + ' · <a href="/legal/delete-account">Borrar tu cuenta</a></p>';

function render(res, title, body) {
    send(res, 200, title, header(title) + body + nav(), { wide: true });
}

router.get('/legal/terms', (req, res) => {
    const { minAge } = config.legal;
    render(res, 'Términos y condiciones de uso', `
<p>Estos términos regulan el uso de Nexus, la app y el servicio que presta ${operator()}
(en adelante, "Nexus" o "nosotros"). Para crear una cuenta tienes que aceptarlos, junto con la
<a href="/legal/privacy">Política de privacidad</a> y las <a href="/legal/community">Normas de la comunidad</a>.</p>

<h2>1. Quién puede usar Nexus</h2>
<p>Tienes que tener al menos ${escape(minAge)} años. Al registrarte declaras que los tienes. La cuenta es
personal: no la compartas ni la vendas, y cuida tu contraseña. Eres responsable de lo que se haga con ella,
salvo que nos avises de un uso que no autorizaste.</p>

<h2>2. El servicio</h2>
<p>Nexus es una red social para publicar textos, fotos, videos y audio, seguir a otras personas, conversar
por mensajes, participar en proyectos en grupo ("sueños") y usar funciones con inteligencia artificial.
La mayoría de las funciones son gratuitas. Nexus Premium amplía algunas de ellas (punto 8).</p>

<h2>3. Normas de convivencia</h2>
<p>Al usar Nexus aceptas las <a href="/legal/community">Normas de la comunidad</a>. No toleramos contenido
ofensivo ni usuarios abusivos: si alguien las infringe, borramos el contenido y podemos suspender su cuenta.</p>

<h2>4. Tu contenido</h2>
<p>Lo que publicas sigue siendo tuyo. Para que el servicio funcione nos das una licencia no exclusiva,
gratuita y mundial para guardarlo, reproducirlo, adaptarlo a cada pantalla y mostrarlo a quien tú elijas
(todas las personas, solo tus seguidores o solo tú), y para procesarlo con las funciones que uses (búsqueda,
análisis de tono, conversión a audio). La licencia termina cuando borras el contenido o tu cuenta.</p>
<p>Eres responsable de lo que publicas y de tener los derechos para hacerlo. Si alguien publica algo tuyo
protegido por derechos de autor (Ley 17.336) sin tu permiso, escríbenos a ${contact()} indicando qué es
y dónde está, y lo revisaremos.</p>

<h2>5. Moderación</h2>
<p>Puedes reportar publicaciones y cuentas y bloquear a quien quieras desde la app. Revisamos los reportes
dentro de las 24 horas siguientes. Si algo infringe estos términos o la ley, lo borramos y, según la
gravedad o si se repite, suspendemos la cuenta. Te diremos el motivo, y si crees que nos equivocamos puedes
escribirnos a ${contact()} para que lo revisemos otra vez.</p>

<h2>6. Inteligencia artificial</h2>
<ul>
<li>Los mentores y las sugerencias son respuestas generadas por inteligencia artificial de proveedores
externos. Pueden equivocarse y no son consejo médico, psicológico, legal ni financiero. Si estás en riesgo,
llama a los servicios de emergencia o a una persona de confianza.</li>
<li>El audio que la app genera a partir de texto es una voz sintética, no una grabación real.</li>
<li>Solo puedes clonar tu propia voz. Para hacerlo nos das tu autorización expresa en la app, y puedes
retirarla cuando quieras borrando tu voz. Está prohibido usar una voz clonada para engañar o hacerse pasar
por otra persona.</li>
</ul>

<h2>7. Verificación de origen</h2>
<p>Cada publicación lleva una huella de contenido. Cualquier persona que la tenga puede comprobar en nuestra
web quién la publicó y cuándo, para distinguir el original de las copias.</p>

<h2>8. Nexus Premium</h2>
<ul>
<li>Premium es una suscripción que compras y pagas en Google Play o en App Store. El precio, con impuestos,
es el que muestra la tienda antes de pagar.</li>
<li>Se renueva sola al final de cada período, al mismo precio, hasta que la canceles. Puedes cancelarla
cuando quieras en los ajustes de suscripciones de tu tienda; sigue activa hasta el final del período pagado.
Si cambiamos el precio, la tienda te avisará antes y te pedirá aceptarlo cuando la ley lo exija.</li>
<li>De acuerdo con el artículo 3 bis de la Ley 19.496, la suscripción no tiene derecho a retracto, porque
el servicio digital empieza a prestarse apenas pagas. Te lo informamos antes de comprar. Esto no afecta
tus demás derechos como consumidor ni los reembolsos que ofrece la propia tienda.</li>
<li>Borrar tu cuenta no cancela la suscripción en la tienda: cancélala allí también.</li>
</ul>

<h2>9. Cambios y disponibilidad del servicio</h2>
<p>Podemos mejorar, cambiar o dejar de ofrecer funciones. Si dejamos de prestar el servicio te avisaremos
con anticipación razonable para que puedas pedir una copia de tus datos.</p>

<h2>10. Responsabilidad</h2>
<p>Respondemos por el servicio de acuerdo con la ley chilena. Nada en estos términos limita los derechos que
la Ley 19.496 te da como consumidor. No respondemos por el contenido que publican otras personas, salvo que
nos lo hayan reportado y no actuemos como dicen estos términos.</p>

<h2>11. Fin de la relación</h2>
<p>Puedes dejar de usar Nexus y borrar tu cuenta cuando quieras desde la app. Podemos suspender una cuenta por
infracciones graves o repetidas a estos términos, informando el motivo.</p>

<h2>12. Cambios a estos términos</h2>
<p>Si los cambiamos de forma relevante te avisaremos en la app y te pediremos aceptarlos antes de seguir.
Si no estás de acuerdo, puedes borrar tu cuenta sin costo.</p>

<h2>13. Ley aplicable y reclamos</h2>
<p>Estos términos se rigen por las leyes de Chile. Puedes escribirnos a ${contact()} y responderemos en un
plazo razonable. Si eres consumidor, también puedes reclamar ante el SERNAC o el juzgado de policía local
de tu domicilio, como establece la Ley 19.496.</p>`);
});

router.get('/legal/privacy', (req, res) => {
    const { minAge, backupDays } = config.legal;
    render(res, 'Política de privacidad', `
<p>Esta política explica qué datos personales tratamos en Nexus, para qué, con qué fundamento, con quién los
compartimos y cómo puedes ejercer tus derechos. Se ajusta a la Ley 19.628 sobre protección de la vida privada
y a la Ley 21.719, que la reemplaza a partir del 15 de octubre de 2027. Si vives en la Unión Europea, también
te reconocemos los derechos del Reglamento General de Protección de Datos (RGPD).</p>

<h2>1. Responsable</h2>
<p>El responsable de tus datos es ${operator()}. Contacto para temas de privacidad: ${contact()}.</p>

<h2>2. Qué datos tratamos, para qué y con qué fundamento</h2>
<ul>
<li><strong>Cuenta:</strong> nombre de usuario, nombre, correo y contraseña, que guardamos cifrada y nunca en
texto. Sirven para crear y proteger tu cuenta y avisarte por correo de cambios en ella. Fundamento: el contrato
que aceptas en los términos.</li>
<li><strong>Perfil:</strong> foto, portada, biografía, ubicación y sitio web, solo si los agregas. Fundamento:
el contrato.</li>
<li><strong>Tu contenido:</strong> publicaciones, fotos, videos, comentarios, mensajes directos, sueños y
aportes. Los mostramos solo a quien elegiste. Fundamento: el contrato.</li>
<li><strong>Ubicación precisa:</strong> solo cuando eliges mostrar una publicación en el mapa. Fundamento: tu
consentimiento, que das cada vez.</li>
<li><strong>Voz:</strong> si clonas tu voz, usamos tus grabaciones para crear un modelo de voz. La voz es un dato
biométrico, y por eso un dato sensible. Solo la tratamos con tu autorización expresa, no guardamos las
grabaciones después de crear la voz, y puedes borrarla cuando quieras. Fundamento: tu consentimiento expreso.</li>
<li><strong>Actividad:</strong> a quién sigues, bloqueas o reportas, tus me gusta y guardados. Fundamento: el
contrato.</li>
<li><strong>Seguridad y errores:</strong> datos técnicos de cada conexión, como la dirección IP; informes de
fallos de la app (modelo del teléfono, versión del sistema y el error), y comprobaciones de que la app no fue
modificada. Sirven para limitar abusos, proteger las cuentas y corregir errores. Fundamento: nuestro interés
legítimo en la seguridad y el funcionamiento del servicio.</li>
<li><strong>Moderación:</strong> los reportes y su resultado. Fundamento: el contrato, nuestro interés legítimo
en mantener la comunidad segura, y las obligaciones legales.</li>
<li><strong>Premium:</strong> si tienes la suscripción y hasta cuándo. No vemos tu tarjeta: la cobra la tienda.
Fundamento: el contrato.</li>
</ul>
<p>Si publicas datos sensibles sobre ti, como tu salud o tus creencias, lo haces por decisión propia y se
muestran solo a quien elegiste. No deducimos datos sensibles a partir de lo que publicas. No vendemos tus datos
ni los usamos para publicidad de terceros.</p>

<h2>3. Inteligencia artificial y decisiones automatizadas</h2>
<p>Usamos servicios de inteligencia artificial para analizar el tono de las publicaciones, ordenar el feed según
afinidad, generar las respuestas de los mentores y convertir texto en audio. Ninguna de estas funciones toma
decisiones con efectos jurídicos ni que te afecten de forma significativa: borrar contenido o suspender una
cuenta lo decide una persona. Puedes oponerte a que tu contenido se use para ordenar el feed escribiéndonos.</p>

<h2>4. Con quién compartimos los datos</h2>
<p>Con estas empresas, que actúan por encargo nuestro y solo pueden usar los datos para prestarnos su servicio:</p>
<ul>
<li><strong>Cloudinary:</strong> almacena tus fotos, videos y audios.</li>
<li><strong>OpenAI y Google (Gemini):</strong> procesan textos para las funciones de inteligencia artificial.</li>
<li><strong>ElevenLabs:</strong> crea y guarda tu voz clonada, si usas esa función.</li>
<li><strong>RevenueCat, Google Play y App Store:</strong> gestionan la suscripción Premium.</li>
<li><strong>Firebase (Google):</strong> entrega las notificaciones a tu teléfono y nos envía los informes de fallos.</li>
<li><strong>Pinecone:</strong> guarda los índices que permiten buscar publicaciones por su significado.</li>
<li><strong>Talsec (freeRASP):</strong> comprueba que la app no fue modificada ni corre en un entorno inseguro.</li>
<li><strong>El proveedor de correo y el de alojamiento</strong> donde funciona el servicio.</li>
</ul>
<p>Además, quien tú elijas ve lo que publicas, y cualquiera puede verificar el autor y la fecha de una
publicación con su huella de contenido. Entregaremos datos a autoridades solo cuando la ley nos obligue.</p>

<h2>5. Transferencias internacionales</h2>
<p>Varias de estas empresas guardan o procesan los datos fuera de Chile, principalmente en Estados Unidos y la
Unión Europea. Las transferencias se hacen bajo sus acuerdos de tratamiento de datos, que incluyen cláusulas
contractuales tipo u otras garantías adecuadas para proteger tus datos.</p>

<h2>6. Cuánto tiempo los guardamos</h2>
<ul>
<li>Tu cuenta y tu contenido, mientras tengas la cuenta. Al borrarla eliminamos al instante tu cuenta, tus
publicaciones, comentarios, mensajes, archivos y tu voz clonada.</li>
<li>Las copias de seguridad de la base de datos se borran solas a los ${escape(backupDays)} días.</li>
<li>Los registros técnicos de seguridad se borran automáticamente a medida que se generan otros nuevos.</li>
<li>Podemos guardar por más tiempo lo que la ley nos obligue a conservar.</li>
</ul>

<h2>7. Seguridad</h2>
<p>Las conexiones van cifradas, las contraseñas se guardan con un algoritmo de hash, las sesiones caducan y el
acceso interno es restringido. Si ocurre una vulneración de seguridad que ponga en riesgo tus datos, la
informaremos a la autoridad y, cuando corresponda, a ti, como exige la ley.</p>

<h2>8. Tus derechos</h2>
<p>Tienes derecho a acceder a tus datos, rectificarlos, suprimirlos, oponerte a su tratamiento, pedir su
portabilidad, pedir el bloqueo temporal mientras revisamos una solicitud, y retirar tu consentimiento cuando
lo hayas dado (por ejemplo, borrando tu voz). Muchos los ejerces directo en la app: editar tu perfil, elegir
quién ve cada publicación, borrar publicaciones, borrar tu voz o borrar tu cuenta. Para lo demás, escríbenos a ${contact()} desde
el correo de tu cuenta.</p>
<p>Es gratis. Responderemos dentro de 30 días corridos, prorrogables una vez por otros 30 si hace falta, y en
2 días hábiles si pides un bloqueo temporal. Si no estás conforme, puedes reclamar ante la Agencia de
Protección de Datos Personales, desde que entre en funciones, o ante los tribunales que señala la ley. En la
Unión Europea, ante la autoridad de protección de datos de tu país.</p>

<h2>9. Menores de edad</h2>
<p>Nexus es solo para personas de ${escape(minAge)} años o más. No pedimos ni tratamos a sabiendas datos de
menores de esa edad. Si sabemos que una cuenta es de un menor, la borramos.</p>

<h2>10. Publicidad y rastreo</h2>
<p>La app no muestra publicidad ni usa rastreadores publicitarios de terceros. Los informes de fallos no se
usan para publicidad. Las páginas web de Nexus no usan cookies de seguimiento.</p>

<h2>11. Cambios a esta política</h2>
<p>Si la cambiamos de forma relevante, te avisaremos en la app y te pediremos aceptarla antes de seguir.
Siempre encontrarás aquí la versión vigente y su fecha.</p>`);
});

router.get('/legal/community', (req, res) => {
    render(res, 'Normas de la comunidad', `
<p>Nexus es para compartir y crear con otras personas. Estas normas son parte de los
<a href="/legal/terms">Términos</a>. No toleramos contenido ofensivo ni usuarios abusivos.</p>

<h2>Qué no se permite</h2>
<ul>
<li>Acoso, intimidación, amenazas o incitación a la violencia.</li>
<li>Discurso de odio o discriminación por origen, religión, género, orientación sexual, discapacidad u otra condición.</li>
<li>Contenido sexual explícito y, sin excepción, cualquier contenido sexual que involucre a menores de edad.</li>
<li>Promover la autolesión, el suicidio o los trastornos alimentarios.</li>
<li>Violencia gráfica o contenido que glorifique el terrorismo o el crimen.</li>
<li>Venta o promoción de drogas, armas u otros bienes y servicios ilegales.</li>
<li>Spam, estafas, enlaces engañosos o cuentas automatizadas.</li>
<li>Información falsa que pueda causar daño, y hacerse pasar por otra persona, también con voces clonadas.</li>
<li>Publicar datos privados de otras personas sin su permiso, como su dirección, teléfono o documentos.</li>
<li>Infringir derechos de autor o cualquier otra ley.</li>
</ul>

<h2>Cómo reportar</h2>
<p>En cada publicación y perfil tienes las opciones de reportar y bloquear. También puedes escribirnos a
${contact()}. Si hay un riesgo inmediato para alguien, llama primero a los servicios de emergencia.</p>

<h2>Qué hacemos</h2>
<p>Revisamos los reportes dentro de las 24 horas siguientes. Si el contenido infringe estas normas lo borramos,
y según la gravedad o si se repite, suspendemos la cuenta de quien lo publicó. Cuando la ley lo exija,
informaremos a las autoridades. Si crees que nos equivocamos, escríbenos y lo revisaremos otra vez.</p>`);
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
<p>Tu cuenta, tu perfil, tus publicaciones, comentarios, mensajes, me gusta, seguidores, tus archivos y tu voz
clonada. Se borran al instante y no se pueden recuperar. Las copias de seguridad se borran solas a los
${escape(config.legal.backupDays)} días.</p>
<p>Si solo quieres borrar tu voz clonada, hazlo en la app, en la pantalla Tu voz, sin borrar la cuenta.</p>
<p>Si tienes Nexus Premium, cancélalo también en Google Play o App Store: borrar la cuenta no detiene el cobro
de la tienda.</p>
<h2>Si ya no puedes entrar</h2>
<p>Escribe a ${contact()} desde el correo de tu cuenta, con tu nombre de usuario. Borraremos la cuenta dentro
de 30 días corridos y te avisaremos cuando esté hecho.</p>
<p>Responsable: ${operatorName()}.</p>`);
});

module.exports = router;
