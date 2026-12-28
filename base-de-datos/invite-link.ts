import { createClient } from "npm:@supabase/supabase-js@2";

const SITE = "https://TU-SITIO.netlify.app/";
const cors = {
  "Access-Control-Allow-Origin": "https://TU-SITIO.netlify.app",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const json = (b: unknown, s = 200) =>
  new Response(JSON.stringify(b), { status: s, headers: { ...cors, "Content-Type": "application/json" } });

// Crea un enlace personal de ingreso para un familiar invitado.
// Solo lo puede pedir un administrador del archivo.
Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  try {
    const admin = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
      auth: { persistSession: false, autoRefreshToken: false },
    });
    const jwt = (req.headers.get("Authorization") || "").replace(/^Bearer\s+/i, "");
    const { data: { user }, error: ue } = await admin.auth.getUser(jwt);
    if (ue || !user) return json({ error: "No autorizado" }, 401);
    const { data: me } = await admin.from("members").select("role").eq("email", (user.email || "").toLowerCase()).maybeSingle();
    if (!me || me.role !== "admin") return json({ error: "Solo el administrador puede crear enlaces" }, 403);

    const body = await req.json().catch(() => ({}));
    const email = String(body.email || "").trim().toLowerCase();
    const { data: m } = await admin.from("members").select("email").eq("email", email).maybeSingle();
    if (!m) return json({ error: "Ese correo no está invitado" }, 400);

    let r = await admin.auth.admin.generateLink({ type: "magiclink", email, options: { redirectTo: SITE } });
    if (r.error) r = await admin.auth.admin.generateLink({ type: "invite", email, options: { redirectTo: SITE } });
    if (r.error) return json({ error: r.error.message }, 400);
    return json({ link: r.data.properties.action_link });
  } catch (err) {
    return json({ error: String(err) }, 500);
  }
});
