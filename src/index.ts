/**
 * Welcome to Cloudflare Workers! This is your first worker.
 *
 * - Run `npm run dev` in your terminal to start a development server
 * - Open a browser tab at http://localhost:8787/ to see your worker in action
 * - Run `npm run deploy` to publish your worker
 *
 * Bind resources to your worker in `wrangler.jsonc`. After adding bindings, a type definition for the
 * `Env` object can be regenerated with `npm run cf-typegen`.
 *
 * Learn more at https://developers.cloudflare.com/workers/
 */

interface Env {
  X_API_KEY: string;
}

export default {
  async fetch(request: Request, env: Env, ctx: ExecutionContext): Promise<Response> {
    const corsHeaders = {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type',
    };

    if (request.method === 'OPTIONS') {
      return new Response(null, { headers: corsHeaders });
    }

    try {
      const url = new URL(request.url);
      let targetUrl = '';

      if (url.pathname === '/sponsorships') {
        targetUrl = 'https://api.tracc.jp/api/v1/sponsorships?conferenceId=vcCtJY5JRtNy7Wf9xBQ8';
      } else if (url.pathname === '/sessions') {
        targetUrl = 'https://api.tracc.jp/api/v1/sessions?conferenceId=vcCtJY5JRtNy7Wf9xBQ8';
      } else {
        //
      }

      const response = await fetch(targetUrl, {
        method: 'GET',
        headers: {
          'X-API-Key': env.X_API_KEY,
          'Content-Type': 'application/json',
        },
      });

      const data = await response.text();
      return new Response(data, {
        status: response.status,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json',
        },
      });
    } catch (error) {
      return new Response(JSON.stringify({ error: 'Internal Server Error' }), {
        status: 500,
        headers: corsHeaders,
      });
    }
  },
};
