use keccak256;

fn main(
    hashed_message: [u8; 32],
    pub_key_x: [u8; 32],
    pub_key_y: [u8; 32],
    signature: [u8; 64],
    expected_address: [u8; 20],
) {
    let valid_signature =
        std::ecdsa_secp256k1::verify_signature(pub_key_x, pub_key_y, signature, hashed_message);
    assert(valid_signature);
    let pubkey_hash = keccak256::keccak256(pub_key_x.concat(pub_key_y), 64);
    for i in 0..20 {
        assert(pubkey_hash[12 + i] == expected_address[i]);
    }
}
