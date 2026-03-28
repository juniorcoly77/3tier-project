const express  = require('express');
const router   = express.Router();
const produits = require('../data/produits.json');

router.get('/status', (req, res) => {
  res.json({
    success : true,
    serveur : 'VM3 — Serveur Web (DMZ)',
    heure   : new Date().toISOString()
  });
});

router.get('/produits', (req, res) => {
  res.json({ success: true, data: produits });
});

router.get('/produits/:id', (req, res) => {
  const produit = produits.find(p => p.id === parseInt(req.params.id));
  if (!produit) {
    return res.status(404).json({ success: false, message: 'Produit non trouvé' });
  }
  res.json({ success: true, data: produit });
});

module.exports = router;
