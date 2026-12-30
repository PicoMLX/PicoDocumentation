---
title: Connect PicoOne to Pico Server
sidebar_position: 2
---

Continue a WebUI conversation on your Mac. Ask the server administrator for a personal invitation link or the server address and your personal API key. The server needs accounts enabled and an available chat model. Keep the key and invitation private.

## Connect your account

1. Open PicoOne and choose **Connect to Pico Server…**. If a chat is open, click the location at the bottom of the sidebar first.
2. Choose **Invitation Link** and paste the entire personal link. With **API Key**, choose **Nearby Servers** or enter the address, then paste your key. An example address is `http://studio.local:7426`. Replace the host and port with the ones your administrator provides.
3. Check **Destination** before connecting. HTTP exposes both the key and chat messages to anyone who can read that traffic. Prefer HTTPS. Only allow unencrypted HTTP on a trusted network.
4. On a private Mac, choose **Remember this account in Keychain** if you want to reconnect automatically. Click **Connect**.

## Verify it worked

Open a saved WebUI conversation under the same account. In PicoOne, send `What was my previous question?` and wait for the reply to finish. Reopen the conversation in the WebUI and check for the new question and answer.

In PicoOne, click **Regenerate** below the latest answer. After the new reply saves, reopen the chat in WebUI. Check the last question and its new answer. In PicoOne, choose the original answer from **Branches** to return to it. Both clients use the branch saved on the server.

## Check server tools

1. Click the location at the bottom of the sidebar and choose **Server Tool Permissions…**. Some tools appear only in a saved chat.
2. Check the account and server address. Tools marked **Automatic** can run without another prompt. For **Ask each time**, check the arguments before choosing **Allow Once** or **Decline**.
3. If the calculator is available, open a chat without document passages and send `Use the calculator tool to multiply 347 by 23.` Check **Reply Info** for the call and compare the answer with 7,981.

The server controls which tools your account can use. To turn off tools for future server messages, open **PicoOne → Settings… → Tools** and turn off **Use Pico Server tools**. If PicoOne cannot read the tool list, it sends the question without tools.

If a tool offers a file, click **Download** beside its name while signed in to that account. PicoOne shows the saved copy in Finder. Check **Reply Info** for the outcome of each call before repeating a request. An interrupted answer can still include a completed action.

## Switch locations

Finish the current reply and send or clear your draft. Click the location at the bottom of the sidebar. Choose **This Mac**, a saved account or **Connect to Pico Server…**. Each location has its own history. A temporary connection leaves saved accounts intact.

Choose **Locations and Accounts…** to see the saved addresses. Click the minus button beside one account and confirm **Forget** to remove its key from this Mac. Your chats stay on the server. Renaming or deleting a server chat changes it for other clients using the same account.

In **PicoOne → Settings… → General**, turn off **Reopen the last location at launch** to start at the chooser.

## Recover a draft

If a chat becomes unavailable, look under **Recovered Drafts** in the sidebar. Clear the message field in **New Chat**, then click a recovered draft. Review its text and files before sending. Check for a second draft if you were also editing a question. Save any important text before leaving the account.

## Troubleshoot missing chats

- If the server does not appear, enter its address manually and check [Bonjour discovery](../networking/bonjour-discovery.md).
- If the sidebar is empty, verify your account and confirm the WebUI saved the chat on the server. Browser-only chats stay in that browser.
- If a connection drops, wait for the account to reconnect or click **Reconnect Now**. PicoOne also checks for changes when you return to its window. Refresh the chat before repeating a message. A new request starts a new answer.
