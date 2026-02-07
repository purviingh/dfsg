# Polymarket Trading Bot - Quick Start

## 🚀 Getting Started in 5 Minutes

### Step 1: Install Rust
```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source $HOME/.cargo/env
```

### Step 2: Clone and Setup
```bash
cd polymarket-bot
cp .env.example .env
```

### Step 3: Configure Your Wallet

Edit `.env` and add:

```bash
# Your MetaMask private key (export from MetaMask)
PRIVATE_KEY=0x...

# Your Polymarket proxy wallet (from polymarket.com after connecting)
PROXY_WALLET=0x...

# Free Polygon RPC (get from infura.io, alchemy.com, or use public)
RPC_URL=https://polygon-rpc.com

# Polymarket API credentials (get from polymarket.com)
POLY_API_KEY=...
POLY_API_SECRET=...
POLY_API_PASSPHRASE=...
```

### Step 4: Build
```bash
cargo build --release
```

### Step 5: Run
```bash
# Test mode (no real trading)
cargo run

# Production mode
cargo run --release
```

## 🔑 Getting Your Credentials

### MetaMask Private Key
1. Open MetaMask
2. Click three dots → Account Details
3. Click "Show Private Key"
4. Enter password
5. Copy the key → Put in `PRIVATE_KEY`

### Proxy Wallet Address
1. Go to polymarket.com
2. Connect your MetaMask
3. Copy the address shown → Put in `PROXY_WALLET`

### Polygon RPC
Get free RPC from:
- **Infura**: https://infura.io (recommended)
- **Alchemy**: https://www.alchemy.com
- **Public**: https://polygon-rpc.com (free but slower)

### Polymarket API Credentials
1. Log in to polymarket.com
2. Go to API settings
3. Generate new API key
4. Copy key, secret, and passphrase

## 📊 Checking Everything Works

```bash
# Run with verbose logging
RUST_LOG=info cargo run

# You should see:
✅ Wallet signer initialized
   Signer address: 0x...
   Proxy wallet: 0x...
✅ Balance tracker initialized
✅ RPC connection verified
✅ USDC contract verified
💰 Starting USDC balance: $150.50
```

## ⚙️ Configuration

Create `config.json` (optional, env vars take priority):

```json
{
  "polymarket": {
    "gamma_api_url": "https://gamma-api.polymarket.com",
    "clob_api_url": "https://clob.polymarket.com",
    "ws_url": "wss://ws-subscriptions-clob.polymarket.com/ws/market"
  },
  "trading": {
    "min_profit_threshold": 0.01,
    "max_position_size": 100.0,
    "check_interval_ms": 1000,
    "read_only": false,
    "balance_buffer_percent": 5.0
  },
  "wallet": {
    "chain_id": 137,
    "proxy_wallet": "0x...",
    "rpc_url": "https://polygon-rpc.com",
    "usdc_contract": "0x2791Bca1f2de4661ED88A30C99A7a9449Aa84174"
  }
}
```

## 🔒 Security Checklist

Before running:
- [ ] `.env` file created
- [ ] Private key added to `.env` (NOT config.json)
- [ ] `.env` listed in `.gitignore`
- [ ] Proxy wallet address is correct
- [ ] Tested in read-only mode first
- [ ] RPC URL is from trusted provider

## 🧪 Testing

```bash
# Run all tests
cargo test

# Run with logs
RUST_LOG=debug cargo test -- --nocapture

# Test specific module
cargo test wallet::
```

## 📝 Common Issues

### "Invalid private key format"
- Must be 64 hex characters
- Can start with `0x` or not
- Export correctly from MetaMask

### "Failed to fetch USDC balance"
- Check RPC URL is correct
- Try different RPC provider
- Verify internet connection

### "Order rejected"
- Check API credentials are correct
- Verify you have USDC balance
- Make sure market is still active

## 📚 More Information

See `RUST_BOT_IMPROVEMENTS.md` for detailed documentation of all features and security improvements.

## 🆘 Need Help?

1. Check error messages (they're detailed!)
2. Run with `RUST_LOG=debug` for more info
3. Verify all configuration values
4. Test in read-only mode first
