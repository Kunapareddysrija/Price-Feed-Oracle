# PriceFeedOracle Smart Contract

A simple and secure price oracle smart contract built on the Aptos blockchain that allows authorized entities to update asset prices with timestamp tracking.

## Overview

The PriceFeedOracle contract provides a decentralized solution for storing and updating asset prices on-chain. It features an authorization system to ensure only trusted sources can update price data, making it suitable for DeFi applications, trading platforms, and other blockchain applications requiring reliable price feeds.

## Features

- **Authorized Updates**: Only pre-approved addresses can update prices
- **Timestamp Tracking**: Automatic tracking of when prices were last updated
- **Flexible Asset Support**: Support for any asset with custom naming
- **Precision Pricing**: Prices stored in cents for high precision
- **Security**: Built-in authorization checks prevent unauthorized price manipulation

## Contract Structure

### Struct: PriceFeed
```move
struct PriceFeed has store, key {
    asset_name: vector<u8>,           // Name of the asset (e.g., "BTC", "ETH")
    current_price: u64,               // Current price in cents
    last_updated: u64,                // Timestamp of last update
    authorized_updaters: vector<address>, // Authorized updater addresses
}
```

## Functions

### 1. create_price_feed
Creates a new price feed oracle for an asset.

**Parameters:**
- `creator: &signer` - The account creating the oracle
- `asset_name: vector<u8>` - Name of the asset (e.g., b"BTC", b"ETH")
- `initial_price: u64` - Initial price in cents
- `authorized_updaters: vector<address>` - List of addresses authorized to update prices

**Usage:**
```move
create_price_feed(&creator, b"BTC", 5000000, vector[updater1_addr, updater2_addr]);
```

### 2. update_price
Updates the price of an existing asset (only authorized updaters).

**Parameters:**
- `updater: &signer` - The authorized updater account
- `oracle_owner: address` - Address of the oracle owner
- `new_price: u64` - New price in cents

**Usage:**
```move
update_price(&authorized_updater, oracle_owner_addr, 5100000);
```

## Price Format

Prices are stored as `u64` values representing cents to maintain precision:
- $50,000.00 = 5,000,000 cents
- $1,234.56 = 123,456 cents
- $0.0012 = 0 cents (rounded down)

## Error Codes

- `Error Code 1`: Unauthorized updater - The caller is not in the authorized_updaters list

## Deployment Steps

1. **Compile the Contract**
   ```bash
   aptos move compile
   ```

2. **Deploy to Aptos**
   ```bash
   aptos move publish --named-addresses MyModule=<your_address>
   ```

3. **Create a Price Feed**
   ```bash
   aptos move run --function-id <deployed_address>::PriceFeedOracle::create_price_feed \
     --args string:"BTC" u64:5000000 "vector<address>:[0x123...]"
   ```

4. **Update Price**
   ```bash
   aptos move run --function-id <deployed_address>::PriceFeedOracle::update_price \
     --args address:<oracle_owner> u64:5100000
   ```

## Use Cases

- **DeFi Protocols**: Lending, borrowing, and liquidation systems
- **DEX Platforms**: Price discovery and trading pair valuation
- **Derivatives Trading**: Options and futures pricing
- **Portfolio Management**: Asset valuation and tracking
- **Insurance Protocols**: Risk assessment and premium calculation

## Security Considerations

1. **Authorization Management**: Carefully manage the authorized_updaters list
2. **Price Validation**: Consider implementing price change limits in production
3. **Timestamp Checks**: Applications should verify price freshness using last_updated
4. **Multiple Sources**: Consider using multiple oracles for price aggregation

## Contract Details
0x1eef20b3df0d5c114ff71481ddaa6032e172f01e165244d6c63f4fe737c3a57b
![alt text](image.png)