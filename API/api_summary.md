# API Summary

## What is a REST API?
REST API ek tarika hai jisse do software HTTP ke through baat karte hain. Client (jaise curl ya browser) kisi URL par request bhejta hai aur server data (aksar JSON ma) wapas deta hai. Har URL ek resource (user, post, etc.) ko represent karta hai.

## HTTP Status Codes Observed
- **200 OK**: request successful thi aur server ne data sahi se wapas diya (jaise mera apna GitHub profile fetch karna).
- **404 Not Found**: jo resource maanga tha wo server par exist nahi karta (jaise ek fake username).

## jq Filter Used

`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `jq`: JSON ko read/filter karne wala command-line tool.
- `{ ... }`: naya JSON object banata hai sirf chune hue fields ke saath.
- `name:.name`: original JSON ka name field nikal ke name key ma rakhta hai.
- `repos:.public_repos`: public repositories ki ginti.
- `followers:.followers`: followers ki ginti.
- `joined:.created_at`: account banne ki date.
