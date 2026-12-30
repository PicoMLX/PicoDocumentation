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

## Switch locations

Finish the current reply and send or clear your draft. Click the location at the bottom of the sidebar. Choose **This Mac**, a saved account or **Connect to Pico Server…**. Each location has its own history. A temporary connection leaves saved accounts intact.

Choose **Locations and Accounts…** to see the saved addresses. Click the minus button beside one account and confirm **Forget** to remove its key from this Mac. Your chats stay on the server. Renaming or deleting a server chat changes it for other clients using the same account.

In **PicoOne → Settings… → General**, turn off **Reopen the last location at launch** to start at the chooser.

## Troubleshoot missing chats

- If the server does not appear, enter its address manually and check [Bonjour discovery](../networking/bonjour-discovery.md).
- If the sidebar is empty, verify your account and confirm the WebUI saved the chat on the server. Browser-only chats stay in that browser.
- If a connection drops, wait for the account to reconnect or click **Reconnect Now**. PicoOne also checks for changes when you return to its window. Refresh the chat before repeating a message. A new request starts a new answer.
