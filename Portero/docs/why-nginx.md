# Why Nginx — The Problems It Solves

## The Restaurant Analogy

Imagine a restaurant. Customers walk in. A host stands at the front door.

The host doesn't cook. The host doesn't take orders. The host does one thing: decides where everyone goes. Family of four? Table by the window. Couple on a date? Quiet corner. Someone being loud? Asked to leave.

That host is Nginx.

## What Happens Without Nginx

Your application handles everything. Every request goes straight to it — checking who the user is, serving images, encrypting traffic, managing connections. When traffic spikes, your application buckles under all that extra work.

## What Nginx Actually Does

- **Reverse Proxy**: Routes traffic to your application. Your app never touches the internet directly.
- **Load Balancing**: Spreads requests across multiple servers. One server goes down, nobody notices.
- **Caching**: Saves copies of frequent responses. Serves them instantly without touching your app.
- **SSL Termination**: Handles encryption. Your app speaks plain HTTP on localhost.
- **Rate Limiting**: Prevents abuse. One aggressive user can't take down the whole site.
- **Compression**: Shrinks responses before sending. Pages load faster on slow connections.
- **Security Headers**: Adds protections against XSS, clickjacking, and other attacks.

## When You Need Nginx

- Your application receives more than a handful of requests per second
- You have multiple instances of your application running
- You need HTTPS
- You serve static files (images, CSS, JavaScript)
- You want to protect your application from abuse
- You want your application to stay fast under load