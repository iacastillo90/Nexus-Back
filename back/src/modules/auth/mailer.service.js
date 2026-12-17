/**
 * Correos de cuenta (recuperar contraseña, verificar correo).
 *
 * - Los enlaces salen de APP_PUBLIC_URL.
 * - Los registros nunca llevan el enlace ni el correo completo, porque el
 *   enlace funciona como una contraseña de un solo uso.
 * - Sin SMTP_PASS solo se simula el envío fuera de producción; en
 *   producción es un error, para no dejar cuentas sin poder recuperarse.
 */
const nodemailer = require('nodemailer');
const { env } = require('../../config');
const logger = require('../../utils/logger');

/** "ana@correo.com" → "a***@correo.com" */
const maskEmail = (email) => String(email).replace(/^(.).*(@.*)$/, '$1***$2');

const layout = (title, body, cta, link) => `
  <div style="font-family: Arial, sans-serif; max-width: 600px; margin: auto; padding: 20px; border: 1px solid #333; background-color: #050505; color: #fff;">
    <h2 style="color: #00E5FF; text-align: center;">${title}</h2>
    ${body}
    <div style="text-align: center; margin: 30px 0;">
      <a href="${link}" style="background-color: #00E5FF; color: #000; padding: 12px 24px; text-decoration: none; border-radius: 4px; font-weight: bold;">${cta}</a>
    </div>
    <p style="color: #888; font-size: 12px;">Si el botón no funciona, copia este enlace en tu navegador:<br>${link}</p>
    <p style="color: #888; font-size: 12px; text-align: center;">© ${new Date().getFullYear()} Nexus Social</p>
  </div>`;

class MailerService {
  constructor() {
    this.transporter = nodemailer.createTransport({
      host: env.SMTP_HOST,
      port: env.SMTP_PORT,
      secure: env.SMTP_PORT === 465,
      auth: { user: env.SMTP_USER, pass: env.SMTP_PASS },
    });
  }

  link(path, token) {
    const base = env.APP_PUBLIC_URL.replace(/\/+$/, '');
    return `${base}${path}?token=${encodeURIComponent(token)}`;
  }

  async send(kind, to, subject, html, link) {
    if (!env.SMTP_PASS) {
      if (env.NODE_ENV === 'production') {
        throw new Error('El correo no está configurado (falta SMTP_PASS).');
      }
      logger.warn(`[MailerService] SMTP sin configurar: correo de ${kind} simulado para ${maskEmail(to)}`);
      if (env.NODE_ENV === 'development') logger.debug(`[MailerService] Enlace de ${kind} (solo desarrollo): ${link}`);
      return true;
    }
    try {
      await this.transporter.sendMail({ from: env.MAIL_FROM, to, subject, html });
      logger.info(`[MailerService] Correo de ${kind} enviado a ${maskEmail(to)}`);
      return true;
    } catch (error) {
      logger.error(`[MailerService] Falló el envío de ${kind}: ${error.message}`);
      throw error;
    }
  }

  async sendPasswordRecoveryEmail(to, token) {
    const link = this.link('/recover-password', token);
    const html = layout(
      'Nexus: recupera tu contraseña',
      '<p>Recibimos una solicitud para cambiar tu contraseña. El enlace vale por 15 minutos y se puede usar una sola vez.</p><p>Si no fuiste tú, ignora este correo.</p>',
      'Cambiar contraseña',
      link,
    );
    return this.send('recuperación', to, 'Recupera tu contraseña de Nexus', html, link);
  }

  async sendVerificationEmail(to, token) {
    const link = this.link('/verify-email', token);
    const html = layout(
      'Bienvenido a Nexus',
      '<p>Confirma tu correo para activar todas las funciones de tu cuenta.</p>',
      'Verificar correo',
      link,
    );
    return this.send('verificación', to, 'Verifica tu correo en Nexus', html, link);
  }
}

module.exports = new MailerService();
module.exports.maskEmail = maskEmail;
