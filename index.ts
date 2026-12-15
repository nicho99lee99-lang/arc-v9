// Supabase Edge Function starter for a future live ARC Coach integration.
// Configure provider credentials as server-side secrets; never expose them to app.js.
import { serve } from "https://deno.land/std@0.224.0/http/server.ts";
serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders() });
  if (req.method !== "POST") return new Response("Method not allowed", { status: 405 });
  const { message } = await req.json().catch(() => ({ message: "" }));
  if (typeof message !== "string" || !message.trim() || message.length > 4000) {
    return Response.json({ error: "Provide a message up to 4000 characters." }, { status: 400, headers: corsHeaders() });
  }
  // TODO: call your selected AI provider using a server-side environment secret.
  return Response.json({ mode: "starter", reply: "ARC Coach backend is not connected yet. The local Coach remains available in the app." }, { headers: corsHeaders() });
});
function corsHeaders() { return { "Access-Control-Allow-Origin": "*", "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type", "Access-Control-Allow-Methods": "POST, OPTIONS", "Content-Type": "application/json" }; }
