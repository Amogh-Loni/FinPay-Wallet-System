const fs = require('fs');
const path = require('path');

const summary = {
  app: 'finpay-app',
  modules: [
    'auth', 'cashback', 'merchant', 'payment', 'reconciliation', 'student', 'wallet'
  ],
  verifiedAt: new Date().toISOString()
};

fs.mkdirSync('build', { recursive: true });
fs.writeFileSync('build/bundle_summary.json', JSON.stringify(summary, null, 2));
console.log('Bundle summary generated successfully.');
