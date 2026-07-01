# Common Nginx Mistakes I've Made So You Don't Have To

## 1. Forgetting the Proxy Headers

Without `proxy_set_header`, your backend sees every request as coming from 127.0.0.1. Your logs become useless. You can't trace issues or detect attacks.

## 2. Wrong Timeout Settings

Default timeouts are 60 seconds. If your backend occasionally takes 90 seconds for a valid operation, Nginx kills the connection. The client sees an error. Set timeouts based on your actual application behavior.

## 3. Load Balancing Without Health Checks

Without `max_fails` and `fail_timeout`, Nginx keeps sending traffic to dead servers. Users see errors even though healthy servers are available.

## 4. Caching User-Specific Data

If you cache a response that contains user-specific data (names, account details), other users might see it. Never cache authenticated responses unless you include the user in the cache key.

## 5. Rate Limiting Too Aggressively

Setting `rate=1r/s` sounds safe until you realize a single page load makes 5-10 requests (HTML, CSS, JS, images, fonts). Legitimate users get blocked. Test your limits with real page loads.

## 6. Not Testing Before Reloading

Always run `nginx -t` before `nginx -s reload`. A syntax error in your config will prevent Nginx from reloading — but it won't tell you unless you test first.

## 7. SSL Protocols Too Permissive

Enabling TLSv1.0 and TLSv1.1 for "compatibility" actually makes your site less secure. Modern browsers all support TLSv1.2. Drop the old protocols.