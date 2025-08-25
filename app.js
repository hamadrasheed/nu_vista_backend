// Import required packages
const express = require('express');   // Express framework for building the API
const cors = require('cors');         // Middleware to allow cross-origin requests
const fetch = require('node-fetch');  // Used to make HTTP requests to Python (Rasa)

// Initialize express app
const app = express();
const PORT = process.env.PORT || 8000; // Server runs on port 8000 (default)

// Middleware
app.use(cors());            // Allow cross-origin requests (frontend <-> backend)
app.use(express.json());    // Parse incoming JSON requests

// Define /chat endpoint (handles chat requests from frontend)
app.post('/chat', async (req, res) => {
  try {
    // Extract user message and assign a sender ID
    const { text, sender = 'web-user-1' } = req.body;

    // Forward user message to Rasa server (running on localhost:5005)
    const r = await fetch('http://localhost:5005/webhooks/rest/webhook', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ sender, message: text }),
    });

    // Parse response from Rasa
    const messages = await r.json();

    // Collect text/image/attachment messages into a single reply string
    const reply = messages
      .map(m => m.text || m.image || m.attachment || '')
      .filter(Boolean)
      .join('\n') || '...';

    // Send reply back to the frontend
    res.json({ reply, raw: messages });
    return;

  } catch (err) {
    // Error handling in case Rasa server is unavailable
    console.error(err);
    res.status(500).json({ reply: 'Sorry, assistant is unavailable right now.' });
    return;
  }
});

// Start backend server
app.listen(PORT, () =>
  console.log(`VISTA backend running on http://localhost:${PORT}`)
);
