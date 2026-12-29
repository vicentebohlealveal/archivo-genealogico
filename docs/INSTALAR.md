# Instalación

Necesitas una cuenta en [Supabase](https://supabase.com) y otra en [Netlify](https://netlify.com). Revisa los límites de sus planes gratuitos.

## 1. La base
1. Crea un proyecto nuevo en Supabase.
2. En `base-de-datos/esquema.sql`, busca la línea `insert into public.members` y pon tu correo, en minúsculas, y tu nombre. `P001` eres tú en el árbol.
3. Copia todo el archivo en **SQL Editor** y córrelo una sola vez.
4. En `base-de-datos/primeros-datos.sql` pon tu nombre y córrelo también.

## 2. La página
1. En Supabase, abre los ajustes de API y copia la dirección del proyecto y la clave **pública** (*publishable* o *anon*).
2. Pégalas en `config.js`. **Nunca pongas la clave `secret` ni `service_role`:** abre toda la base.
3. Sube `index.html` y `config.js` a Netlify.
4. En Supabase, en los ajustes de autenticación, pon la dirección de tu página como *Site URL* y como dirección de redirección permitida.

## 3. Entrar
Abre tu página, escribe tu correo y toca el enlace que te llega.

**Ojo:** el correo incluido en Supabase manda muy pocos mensajes por hora. Si va a entrar mucha gente, configura tu propio SMTP o usa los enlaces de invitación.

## 4. Invitar a la familia (opcional)
1. En `base-de-datos/invite-link.ts` cambia las dos direcciones por la de tu página.
2. Publícalo como *Edge Function* con el nombre `invite-link`, con la verificación de JWT activada.
3. En la página, botón **Familia**: agrega a la persona y mándale su enlace por WhatsApp. Es personal: no se reenvía.

Quien no tenga acceso puede tocar «Pide acceso». Antes de aprobar, confirma por otro medio que fue esa persona.

## 5. Antes de invitar a nadie
- Entra con un correo que no esté invitado y comprueba que no se ve nada.
- Descarga un respaldo desde el menú y guárdalo.
- Si guardas tu copia en GitHub, que el repositorio sea **privado**.

## Otra familia
Cada familia necesita **su propia base y su propia página**. No mezcles dos familias en el mismo proyecto de Supabase: los permisos se dan por base, y quien entra a una vería la otra.

1. Descarga este repositorio de nuevo, en otra carpeta.
2. Repite los pasos 1 a 5 con un proyecto nuevo.
3. Sigue [la metodología](METODOLOGIA.md#empezar-con-una-familia-nueva) para partir.
