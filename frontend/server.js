const express = require('express');
const path = require('path');
const compression = require('compression');

const app = express();
app.use(compression());

// Serve static files from the build/web directory
app.use(express.static(path.join(__dirname, 'build', 'web')));

// Fallback to index.html for SPA routing (needed for Flutter routing)
app.get('*', (req, res) => {
    res.sendFile(path.join(__dirname, 'build', 'web', 'index.html'));
});

const PORT = process.env.PORT || 8080;
app.listen(PORT, () => {
    console.log(`Servidor rodando na porta ${PORT}`);
});
