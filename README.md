# NearFix | Mall & Home Utility Services Aggregator

Full-stack academic demo for Unified Mentor. Urban Company is a reference. All listings, portraits, sample ratings and document fixtures are fictional. Use fictional details only.

## Windows par kaise chalayein

1. Node.js 24 LTS install karein. ZIP ko Extract All karke C:\Projects\NearFix jaisi short path mein rakhein. .openai folder bhi zaroori hai.
2. START.bat par double-click karein. First run ke liye internet chahiye. Dependencies download hone dein.
3. Terminal mein jo local URL dikhe, use browser mein kholein. Terminal khula rakhein. Server ko band karne ke liye Ctrl+C dabayein.
4. Source edit karne ke liye poora NearFix folder VS Code mein open karein. First setup ke baad npm run dev chalayein. Source changes ko production build mein lane ke liye npm run build chalayein.
5. Local database aur uploaded photos .wrangler/state mein rehte hain. Cloud demo alag hai. Local testing ke liye hosting login, payment account ya maps key ki zarurat nahi hai.

## Terminal setup on Windows, macOS or Linux

From the extracted NearFix directory, with Node.js 24 and npm installed, run these commands in order.

    npm ci
    npm run build
    node scripts/setup-local.mjs
    npm start

To test backend logic directly, run node tests/workflow.mjs with Node 24. It uses built-in SQLite and an in-memory image store. It never touches your demo bookings.

## Demo kaise dikhayein

1. Lucknow select karein. Electrician → View profile → Book now par click karein. Example mein Mall, Test Mall Shop 12 aur Replace display lights fill karein.
2. Confirm request ke baad My bookings mein Demo as provider choose karein. Accept → Start job → Complete job. Earnings screen par visit fee dekhein.
3. Demo roles → Customer → My bookings → History mein review submit karein. Raise dispute se issue banayein. Demo roles → Admin → Disputes mein resolve karein. Export CSV se report download karein.
4. Scheduled service ke liye future date aur IST slot select karein. Booking accept ho sakti hai, kaam uske scheduled time se shuru hoga.
5. Naye provider ke liye Demo roles → Join as provider kholein. Fictional email aur unique demo password use karein. Profile se docs/samples/identity.png aur docs/samples/skill.png upload karein. Real ID kabhi upload na karein.
6. Sign out karein. Usi browser mein Demo roles → Admin → Providers → Review documents → Approve. Ab provider selected city mein customer search se milega. Registered provider Sign in se apne jobs dekh sakta hai.
7. Do alag browsers mein test karna ho to original browser ke Demo roles se workspace code copy karein. Doosre browser mein registration ke samay us code ko paste karein. Original browser admin rahega. Registered login ek browser ke tabs mein shared hai.

## Files

- docs/PRD.md covers problem, scope, users, functional acceptance and KPIs.
- docs/TECHNICAL.md covers storage, API actions, booking rules and deployment.
- docs/TESTING.md explains checks, limitations and manual test cases.
- app/page.tsx and app/globals.css contain the UI. app/api/route.ts connects the server.
- lib/data.mjs holds cities, services, pricing examples and fixtures. lib/service.mjs enforces permissions and state changes.
- db/schema.ts and drizzle/ contain table definitions and the migration.
- dist/ is the built application in the distributed ZIP. The build can be regenerated from source.
- FRAMEWORK.md is background on the starter. Use this README for project setup.

## Troubleshooting

If npm is blocked in PowerShell, use Command Prompt or START.bat. If the server reports a missing table, stop it and run node scripts/setup-local.mjs from the project root. For an occupied port, use npm start -- --port 8790. If a booking changed in another window, refresh and check its latest status before retrying.
