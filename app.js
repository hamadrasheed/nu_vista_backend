const express = require('express');
const cors = require('cors');
const fetch = require('node-fetch'); // npm i node-fetch@2
const app = express();
const PORT = 8000;

app.use(cors());
app.use(express.json());

app.post('/chat', async (req, res) => {
  try {
    const { text, sender = 'web-user-1' } = req.body;

    const r = await fetch('http://localhost:5005/webhooks/rest/webhook', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ sender, message: text }),
    });

    const messages = await r.json(); // array of messages
    const reply =
      messages
        .map(m => m.text || m.image || m.attachment || '')
        .filter(Boolean)
        .join('\n') || '...';

    res.json({ reply, raw: messages });
  } catch (err) {
    console.error(err);
    res.status(500).json({ reply: 'Sorry, assistant is unavailable right now.' });
  }
});

app.listen(PORT, () => console.log(`VISTA backend on http://localhost:${PORT}`));
