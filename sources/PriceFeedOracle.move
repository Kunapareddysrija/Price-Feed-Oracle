module s_addr::PriceFeedOracle {
    use aptos_framework::signer;
    use aptos_framework::timestamp;
    use std::vector;

    /// Struct representing a price feed oracle
    struct PriceFeed has store, key {
        asset_name: vector<u8>,    // Name of the asset (e.g., "BTC", "ETH")
        current_price: u64,        // Current price in cents (e.g., $50,000 = 5000000)
        last_updated: u64,         // Timestamp of last price update
        authorized_updaters: vector<address>, // Addresses allowed to update price
    }

    /// Function to create a new price feed oracle
    public fun create_price_feed(
        creator: &signer, 
        asset_name: vector<u8>, 
        initial_price: u64,
        authorized_updaters: vector<address>
    ) {
        let price_feed = PriceFeed {
            asset_name,
            current_price: initial_price,
            last_updated: timestamp::now_seconds(),
            authorized_updaters,
        };
        move_to(creator, price_feed);
    }

    /// Function to update the price (only authorized updaters can call this)
    public fun update_price(
        updater: &signer, 
        oracle_owner: address, 
        new_price: u64
    ) acquires PriceFeed {
        let updater_addr = signer::address_of(updater);
        let price_feed = borrow_global_mut<PriceFeed>(oracle_owner);
        
        // Check if updater is authorized
        let i = 0;
        let len = vector::length(&price_feed.authorized_updaters);
        let is_authorized = false;
        while (i < len) {
            if (*vector::borrow(&price_feed.authorized_updaters, i) == updater_addr) {
                is_authorized = true;
                break
            };
            i = i + 1;
        };
        
        assert!(is_authorized, 1); // Error: Unauthorized updater
        
        // Update the price and timestamp
        price_feed.current_price = new_price;
        price_feed.last_updated = timestamp::now_seconds();
    }
}