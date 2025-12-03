nargo compile
nargo execute
bb write_vk -b target/zkecdsa.json -o target --oracle_hash keccak
bb prove -b target/zkecdsa.json -w target/zkecdsa.gz -o target --oracle_hash keccak
bb verify -i target/public_inputs -p target/proof -k ./target/vk --oracle_hash keccak
bb write_solidity_verifier -k target/vk -o target/zkecdsaVerifier.sol