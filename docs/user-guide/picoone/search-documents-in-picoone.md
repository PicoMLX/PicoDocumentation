---
title: Search documents in PicoOne
sidebar_position: 3
---

## Add files to a message

In a server chat, sending shares filenames and selected text with the server shown above the message field. The original files stay on your Mac. Choose **This Mac** to keep the chat local.

1. Click **+** below **Message** and choose **Add Files…**. You can also press Command-O or drag files onto the message field.
2. Type your question. Include a distinctive name or phrase from the document to help PicoOne find relevant passages.
3. Click a filename above your draft to preview the text for this question. Changing the question can change the selection. Click the cross beside a file to remove it.
4. Send the question. Click a numbered source below the answer to compare it with the saved passage.

PicoOne uses PicoDocs on your Mac to read Word, Excel, PowerPoint, Pages, Numbers and Keynote files, PDFs, EPUB books and plain text. Use modern Office files such as DOCX and XLSX. Save iWork documents as single files.

Attach up to 10 files of up to 32 MB each. PicoOne can extract up to 8 MB of text in total. When the text exceeds 32 KB, PicoOne selects up to 32 KB across the files. A summary can miss details outside those passages. For repeated searches of the full document, use a local library.

## Ask a follow-up

**Using previous passages** means the next question uses the saved excerpts on this branch. A selected library runs a fresh search instead. To ask about another part of a long file, attach it again and preview the new selection. To leave the saved passages out, click the cross beside **Using previous passages**. Tools stay off while the question includes passages.

When you queue a question during a reply, PicoOne remembers your source choice. A selected library runs a search for the queued question when its turn starts. Check the numbered passages under that question before relying on the answer.

**Regenerate** reuses the saved passages for the question. A long attachment from WebUI can exceed the 32 KB limit. Open the numbered sources under the new answer to see which text PicoOne used.

## Search a local library

Use **This Mac** to search private documents. PicoOne stores the search index on your Mac. For documents on Pico AI Server, see [Search Your Documents](../documents/search-your-documents.md).

1. Save a plain text file named `guide.txt` with the sentence `Use cobalt for the sign.`
2. Open a local chat with a chat model selected. Click **+** below **Message** and choose **Document Libraries…**.
3. Choose **Set Up Document Search** if prompted. The first setup downloads MiniLM, a separate model that helps find relevant passages.
4. Choose **Import Files…**, select `guide.txt` and wait for indexing. Turn on that library under **Search in this chat**.
5. Search for `cobalt` under **Preview passages**. Expand the numbered result. Click **Done** and ask `What color should the sign be? Cite the passage.`

## Verify it worked

Expand the numbered source below your question. Check that the excerpt contains the word `cobalt`. Compare the model’s answer with that text. Numbers identify the passages supplied for this question.

Click the cross beside a library to stop searching it. Its index stays in **Document Libraries**. To also leave out the last saved excerpts, dismiss **Using previous passages**.

## Keep a folder up to date

Choose **Add Folder…** to follow a folder in place. PicoOne monitors changes while you use **This Mac**. Click **Rescan** after reconnecting a drive. An imported file is a copy, so changing its original leaves the copy unchanged.

Removing a library deletes its index and any private imported copy. The original survives. Excerpts already saved in chat history remain there. When you change chats, select the libraries again.

## Troubleshoot missing passages

Check the library status for a failed file, a disconnected volume or expired access. Reconnect the volume and choose **Rescan**. If access expired, remove the library and select the folder again. Use supported nonempty files up to 64 MB.
