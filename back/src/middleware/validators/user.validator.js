/**
 * @fileoverview Esquemas de validación para usuarios y autenticación (Zod).
 * Los esquemas de body son estrictos en el sentido de que el middleware `validate`
 * deja pasar solo los campos declarados.
 * @module middleware/validators/userValidator
 */
const { z } = require('zod');

const email = z.string().trim().toLowerCase().email('Email inválido').max(255);
const password = z
    .string()
    .min(8, 'La contraseña debe tener al menos 8 caracteres')
    .max(128, 'La contraseña es demasiado larga');
const username = z
    .string()
    .trim()
    .min(3, 'El nombre de usuario debe tener al menos 3 caracteres')
    .max(30, 'El nombre de usuario puede tener hasta 30 caracteres')
    .regex(/^[a-zA-Z0-9_.]+$/, 'El nombre de usuario solo puede tener letras, números, punto y guion bajo');
const name = z.string().trim().max(50);

const createUserSchema = z.object({
    body: z.object({
        email,
        username,
        password,
        firstName: name.optional(),
        lastName: name.optional(),
        // Constancia de que aceptó los términos y la privacidad (y declara tener la edad mínima).
        acceptTerms: z.literal(true, { error: 'Debes aceptar los términos y la política de privacidad.' }),
    }),
});

const acceptTermsSchema = z.object({
    body: z.object({ version: z.string().trim().min(1).max(20) }),
});

const loginUserSchema = z.object({
    body: z.object({
        email,
        password: z.string().min(1, 'La contraseña es requerida').max(128),
    }),
});

/** Campos que el propio usuario puede cambiar en su perfil. */
const updateUserSchema = z.object({
    body: z
        .object({
            username: username.optional(),
            email: email.optional(),
            firstName: name.nullable().optional(),
            lastName: name.nullable().optional(),
            avatarUrl: z.string().url().max(500).startsWith('https://').nullable().optional(),
            // Se pide para cambiar el correo: con una sesión robada no se
            // puede tomar la cuenta cambiando el correo de recuperación.
            currentPassword: z.string().min(1).max(128).optional(),
        })
        .refine(
            (data) => Object.keys(data).some((k) => k !== 'currentPassword'),
            'No hay cambios para guardar'
        ),
    params: z.object({ userId: z.string().uuid() }),
});

const userIdParamSchema = z.object({
    params: z.object({ userId: z.string().uuid() }),
});

const changePasswordSchema = z.object({
    body: z.object({
        currentPassword: z.string().min(1).max(128),
        newPassword: password,
    }),
});

const recoverPasswordSchema = z.object({
    body: z.object({ email }),
});

const resetPasswordSchema = z.object({
    body: z.object({
        token: z.string().min(10).max(2000),
        newPassword: password,
    }),
});

const tokenBodySchema = z.object({
    body: z.object({ token: z.string().min(10).max(2000) }),
});

const refreshSchema = z.object({
    body: z.object({ refreshToken: z.string().min(20).max(200) }),
});

const logoutSchema = z.object({
    body: z.object({ refreshToken: z.string().max(200).optional() }),
});


/** userId uuid o "me" (el propio). */
const userRefParamSchema = z.object({
    params: z.object({ userId: z.union([z.string().uuid(), z.literal('me')]) }),
});

const httpsUrl = z.string().url().max(255).refine((u) => u.startsWith('https://'), { message: 'Debe ser un enlace https.' });

const updateProfileSchema = z.object({
    body: z.object({
        bio: z.string().trim().max(255).nullable().optional(),
        location: z.string().trim().max(100).nullable().optional(),
        website: httpsUrl.nullable().optional(),
        avatar: httpsUrl.nullable().optional(),
        coverImage: httpsUrl.nullable().optional(),
    }),
});

module.exports = {
    userRefParamSchema,
    updateProfileSchema,
    createUserSchema,
    acceptTermsSchema,
    loginUserSchema,
    updateUserSchema,
    userIdParamSchema,
    changePasswordSchema,
    recoverPasswordSchema,
    resetPasswordSchema,
    tokenBodySchema,
    refreshSchema,
    logoutSchema,
};
