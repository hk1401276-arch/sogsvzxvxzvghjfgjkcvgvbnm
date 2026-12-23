# Lavalink YouTube & Bot Fix (v2)

এই জিপ ফাইলে আপনার সর্বশেষ লগ অনুযায়ী সব ফিক্স একসাথে দেওয়া হয়েছে।

## কী কী ফিক্স করা হয়েছে
1. `application.yml`:
   - `youtube-plugin` ভার্সন `1.18.2` রাখা হয়েছে।
   - Deprecated warning বন্ধ করতে `lavalink.server.sources.youtube: false` করা হয়েছে।
   - অকার্যকর `WEB_REMIX` এবং `TVHTML5_SIMPLY_EMBEDDED_PLAYER` বাদ দিয়ে শুধু কাজ করা ক্লায়েন্ট `WEB` ও `ANDROID_VR` রাখা হয়েছে।
2. `start.sh`:
   - পুরোনো `youtube-plugin-1.11.4.jar` ডিলিট করে নেয়।
   - Lavalink ব্যাকগ্রাউন্ডে চালু করে পোর্ট `2333` রেডি হওয়া পর্যন্ত অপেক্ষা করে।
   - এরপর অটোমেটিক আপনার Discord Bot (`index.js` / `src/index.js` / `npm start`) চালু করে দেয়।
3. `owner-bypass-snippet.js`:
   - সার্ভার ওনার আইডিতে যাতে "Only the requester, admins, or server managers can control the music!" এরর না আসে, তার রেডিমেড কোড।

## ব্যবহারের নিয়ম
1. এই জিপ ফাইল এক্সট্র্যাক্ট করে আপনার GitHub রিপোজিটরিতে থাকা `application.yml` এবং `start.sh` রিপ্লেস করুন।
2. Railway বা সার্ভারে Redeploy / Restart দিন।
3. লগে `Lavalink is ready!`, `Authentication successful` এবং `LavaLink node connected` দেখালে VC-তে গান প্লে করে টেস্ট করুন।
