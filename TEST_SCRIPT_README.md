# 🧪 Polymarket Bot Test Script

A Rust-based automated test script that verifies your Polymarket trading bot configuration by placing a real $2 test order.

## 🎯 What This Script Does

This test script **automatically**:

1. ✅ **Validates** your API credentials and wallet configuration
2. 🔍 **Auto-discovers** active 15-minute ETH/BTC markets  
3. 💰 **Checks** your USDC balance
4. 💹 **Fetches** current market prices
5. 📊 **Calculates** potential arbitrage opportunities
6. 🚀 **Places** a real test trade using your full $2 balance
7. ✅ **Verifies** everything works end-to-end

**No manual input needed** - just run the script and confirm the trade!

## 🚀 Quick Start

### Prerequisites

1. **Rust installed** (get it from https://rustup.rs/)
2. **Polymarket account** with API credentials
3. **At least $2 USDC.e** in your Polymarket wallet

### Setup

1. **Configure your `.env` file** in the bot root directory:

```bash
# Your wallet private key (without 0x prefix)
PRIVATE_KEY=your_private_key_here

# Your Polymarket proxy wallet address
PROXY_WALLET=0xYourProxyWalletAddress

# Polymarket API credentials (from polymarket.com settings)
POLY_API_KEY=your_api_key
POLY_API_SECRET=your_api_secret
POLY_API_PASSPHRASE=your_passphrase
```

2. **Run the test script**:

```bash
cargo run --bin test_trade
```

## 📋 Example Output

```
======================================================================
🧪 POLYMARKET BOT TEST - Auto Trading Verification
======================================================================

📋 Validating configuration...
✅ Wallet Configuration:
   Signer: 0x1234...5678
   Proxy:  0xabcd...ef01

💰 Checking USDC balance...
   Balance: $2.00

🔍 Auto-discovering active 15-minute markets...
   ✅ Found ETH: eth-updown-15m-1738913400
   ✅ Found BTC: btc-updown-15m-1738913400

💹 Fetching current prices...
   ETH UP:   $0.4850
   ETH DOWN: $0.5120
   Total:    $0.9970 (should be ~$1.00)

   BTC UP:   $0.5030
   BTC DOWN: $0.4950
   Total:    $0.9980

   🎯 ARBITRAGE OPPORTUNITY!
   ETH UP + BTC DOWN = $0.9800
   Profit: $0.0200 (2.00%)

======================================================================
📚 HOW THIS BOT WORKS - Arbitrage Explanation
======================================================================

The bot looks for arbitrage between ETH and BTC 15-minute markets.

🎯 Strategy:
   1. ETH UP token + BTC DOWN token should = $1.00
   2. If the sum < $1.00, profit = $1.00 - sum
   3. Bot buys both, waits 15 mins, collects profit

📈 Example Scenario:
   ETH UP:   $0.48
   BTC DOWN: $0.50
   Total:    $0.98  ← Less than $1.00!
   Profit:   $0.02 per pair (2% return)

🔄 What happens at expiry:
   • One of ETH UP/DOWN will be worth $1.00
   • One of BTC UP/DOWN will be worth $1.00
   • You spent $0.98, you get back $1.00
   • Guaranteed profit!

======================================================================
🧪 TEST TRADE - Placing Order with Full Balance
======================================================================

📝 Test Trade Details:
   Market: Will ETH price go up or down in next 15 minutes?
   Token: UP
   Side: BUY
   Price: $0.485000
   Shares: 4.123711
   Cost: $2.00

⚠️  This will place a REAL trade on Polymarket!
   Amount: ~$2.00
   Using your full balance: $2.00

Press Enter to continue (Ctrl+C to cancel)...

🚀 Placing test order...
🔐 Signing order with EIP-712...
✅ Signature created
📡 Submitting order to Polymarket...

======================================================================
✅ ORDER PLACED SUCCESSFULLY!
======================================================================

📋 Order Details:
   Order ID: 0x1234567890abcdef...
   Status: LIVE

🎉 SUCCESS! Your bot is working correctly!

✅ What this proves:
   • API credentials are correct
   • Wallet signing works
   • Proxy wallet is configured properly
   • Bot can place real trades

📊 Check your order:
   Visit: https://polymarket.com/
   Go to: Your Profile → Open Orders

======================================================================
```

## 🔧 How It Works

### 1. **Environment Loading**
The script loads your credentials from `.env` using the same configuration as your main bot.

### 2. **Market Discovery**
It automatically searches for active 15-minute markets by:
- Getting the current time rounded to 15-minute intervals
- Checking the last 4 time slots (up to 1 hour back)
- Finding markets with slugs like `eth-updown-15m-1738913400`

### 3. **Price Fetching**
Uses the Polymarket CLOB API to get real-time BUY prices for:
- ETH UP token
- ETH DOWN token  
- BTC UP token (if available)
- BTC DOWN token (if available)

### 4. **Order Signing**
Uses **EIP-712** typed data signing (same as your main bot):
```rust
ClobOrder {
    token_id: H256,     // Keccak hash of token ID
    side: 0,            // 0 = BUY, 1 = SELL
    price: U256,        // Scaled by 1e6
    size: U256,         // Scaled by 1e6
    expiration: U256,   // Unix timestamp
    nonce: U256,        // Unique nonce
}
```

### 5. **Order Submission**
Sends the signed order to Polymarket with HMAC authentication:
```
POST https://clob.polymarket.com/orders
Headers:
  - POLY-API-KEY
  - POLY-API-SIGNATURE (HMAC-SHA256)
  - POLY-API-TIMESTAMP
  - POLY-API-PASSPHRASE
```

## 🎓 Understanding the Strategy

### The 15-Minute Arbitrage

This bot exploits a mathematical guarantee in prediction markets:

**Basic Principle:**
- ETH UP + ETH DOWN = $1.00 (they're complementary)
- BTC UP + BTC DOWN = $1.00 (they're complementary)

**Arbitrage Opportunity:**
If `ETH UP + BTC DOWN < $1.00`, you can:
1. Buy ETH UP token
2. Buy BTC DOWN token
3. Wait 15 minutes for markets to settle
4. Collect profit!

**Why it works:**
- At expiry, ONE of {ETH UP, ETH DOWN} will be worth $1.00
- At expiry, ONE of {BTC UP, BTC DOWN} will be worth $1.00
- You always get back $1.00 per pair
- Your profit = $1.00 - (ETH UP + BTC DOWN)

**Example:**
```
ETH UP:   $0.48
BTC DOWN: $0.50
Total:    $0.98  ← You spend $0.98

After 15 minutes:
- If ETH went UP: ETH UP = $1.00, BTC DOWN = $0 or $1.00
- If ETH went DOWN: ETH UP = $0, BTC DOWN = $0 or $1.00
- You always get back $1.00!

Profit: $1.00 - $0.98 = $0.02 (2% return in 15 minutes!)
```

## 🐛 Troubleshooting

### "Insufficient balance"
- Make sure you have at least $2 USDC.e in your Polymarket wallet
- USDC.e is **bridged USDC** on Polygon, not regular USDC

### "No active ETH market found"
- Markets are created every 15 minutes on the hour (e.g., 9:00, 9:15, 9:30)
- Try again in a few minutes when the next market opens

### "Order rejected"
Common causes:
1. **Wrong proxy wallet** - Check your `PROXY_WALLET` in `.env`
2. **API credentials expired** - Regenerate on polymarket.com
3. **Market closed** - The 15-minute window may have ended
4. **Price moved** - The price changed between fetch and order placement

### "Wallet signer missing"
- Verify `PRIVATE_KEY` in `.env` is correct (without 0x prefix)
- Make sure the private key matches your Polymarket account

## 📊 What Happens After the Trade

1. **Check your order** on polymarket.com → Profile → Open Orders
2. **Wait 15 minutes** for the market to settle
3. **Profit automatically credited** to your wallet
4. **No manual claiming needed** - it's automatic!

## 🔐 Security Notes

- ⚠️ **Never commit your `.env` file**
- ✅ Keep your `PRIVATE_KEY` secure
- ✅ Use a dedicated wallet for trading bots
- ✅ Start with small amounts ($2-10) to test

## 🚀 Next Steps

Once this test succeeds, you can:

1. **Run your main bot** - it's now verified to work!
2. **Increase position size** - edit `max_position_size` in `config.json`
3. **Monitor profits** - the bot tracks all trades
4. **Scale up gradually** - don't go all-in immediately

## 📚 Additional Resources

- [Polymarket API Docs](https://docs.polymarket.com/)
- [EIP-712 Specification](https://eips.ethereum.org/EIPS/eip-712)
- [Your Bot Documentation](./QUICKSTART.md)

---

**Good luck! 🚀**

If you encounter issues, check the logs carefully - they're very detailed and will help you debug!
