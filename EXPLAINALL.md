# Teaching Guide - Blockchain Developer Interview Questions

This guide walks through the questions in order. Each item provides a short explanation and key takeaways.

---

## Q1 - Basic Token (Solidity)
Summary: Minimal ERC-20 style balances, allowances, and transfers.
Key takeaways:
- Balance and allowance mappings are core state.
- Emit `Transfer` and `Approval` events for indexing.

## Q2 - Block Header Validation
Summary: Serialize a block header, hash it, and compare to a target.
Key takeaways:
- PoW validation is hash vs target.
- Serialization order matters.

## Q3 - Merkle Tree Verification
Summary: Recompute Merkle root from leaf and proof.
Key takeaways:
- Proof order (left/right) is critical.
- Root equality confirms inclusion.

## Q4 - Extract Chain Data to DB
Summary: Off-chain indexer stores blocks and transactions on-chain.
Key takeaways:
- On-chain cannot query historical chain data.
- Use off-chain indexing for storage.

## Q5 - DApp Interaction
Summary: On-chain contract exposed for a UI to call.
Key takeaways:
- UI runs off-chain; contract is the backend.
- Keep public getters simple.

## Q6 - Average Gas Price
Summary: Off-chain aggregation of gas price stats.
Key takeaways:
- On-chain lacks historical tx access.
- Store aggregates if needed.

## Q7 - PoW or PoS Consensus
Summary: Toy PoW hash and PoS validator selection.
Key takeaways:
- PoW is hash difficulty; PoS is stake-weighted choice.
- Real consensus is off-chain network logic.

## Q8 - Custom Blockchain + Client
Summary: On-chain block storage stub for a custom chain.
Key takeaways:
- A blockchain network is off-chain.
- Contract can model block data.

## Q9 - Bitcoin Private Key
Summary: Private keys are random 32 bytes (off-chain).
Key takeaways:
- Secure randomness is off-chain.
- On-chain randomness is unsafe for keys.

## Q10 - Secure Hashing
Summary: Use SHA-256 or Keccak-256 as hash primitives.
Key takeaways:
- Hashes provide integrity.
- Keccak is native in Solidity.

## Q11 - File Hash Registry
Summary: Store file hashes and URIs for integrity checks.
Key takeaways:
- Store hashes on-chain, files off-chain.
- Verify integrity by matching hashes.

## Q12 - Privacy Chain with ZKPs
Summary: Verify ZK proofs before accepting commitments.
Key takeaways:
- Proof verification gates state updates.
- ZK proof generation is off-chain.

## Q13 - Network Simulation
Summary: Simulate node set and proposer selection.
Key takeaways:
- Multi-node networking is off-chain.
- On-chain can model node state.

## Q14 - ERC-20 DEX
Summary: Constant product AMM swaps tokens.
Key takeaways:
- Reserves drive price.
- Slippage checks protect users.

## Q15 - Sealed-Bid Auction
Summary: Commit-reveal to hide bids until reveal phase.
Key takeaways:
- Commitment is hash of amount and salt.
- Reveal validates commitment.

## Q16 - HD Wallet (BIP-39/44)
Summary: HD derivation is off-chain; on-chain stub only.
Key takeaways:
- Mnemonic and derivation are off-chain.
- Use on-chain as a registry, not generator.

## Q17 - Bitcoin Address from PubKey
Summary: Address generation is off-chain; on-chain stub.
Key takeaways:
- Bitcoin uses HASH160 and Base58Check.
- Solidity lacks RIPEMD-160 by default.

## Q18 - Voting System
Summary: One vote per eligible address.
Key takeaways:
- Track eligibility and vote status.
- Emit vote events for transparency.

## Q19 - IPFS DApp
Summary: Store IPFS CIDs on-chain.
Key takeaways:
- CIDs reference off-chain content.
- On-chain just records metadata.

## Q20 - Payment Channel
Summary: Off-chain signed state, on-chain settlement.
Key takeaways:
- Only latest signed state should be claimed.
- Timeouts enable refunds.

## Q21 - Decentralized Identity
Summary: DID registry with owner and metadata URI.
Key takeaways:
- Ownership controls updates.
- Store minimal on-chain data.

## Q22 - Sidechain Bridge
Summary: Lock on mainnet, unlock via operator.
Key takeaways:
- Bridge logic is event-driven.
- Operator trust or proofs required.

## Q23 - ZK Computation Proof
Summary: Verify computation proofs via verifier contract.
Key takeaways:
- Public signals anchor inputs/outputs.
- Proofs are generated off-chain.

## Q24 - Dynamic Storage Pricing
Summary: Price adjusts based on utilization.
Key takeaways:
- Utilization can be oracle-driven.
- Simple linear model is easy to reason about.

## Q25 - Oracle DApp
Summary: Oracle updates a value on-chain.
Key takeaways:
- Access control prevents spoofing.
- Emit updates for auditing.

## Q26 - Bitcoin Multisig
Summary: Approvals tracked on-chain as a stub.
Key takeaways:
- Real Bitcoin tx signing is off-chain.
- On-chain can track intent or approvals.

## Q27 - Sharding Consensus
Summary: Track shard block heights on-chain.
Key takeaways:
- Shards are independent state partitions.
- Coordination is off-chain.

## Q28 - Encrypted Messaging
Summary: Store ciphertext on-chain, decrypt off-chain.
Key takeaways:
- Never store plaintext on-chain.
- Events notify recipients.

## Q29 - Crowdfunding
Summary: Collect funds until deadline and goal.
Key takeaways:
- Track contributions.
- Handle withdraw/refund conditions.

## Q30 - Event Monitor
Summary: Emit events for off-chain listeners.
Key takeaways:
- Monitoring is off-chain.
- Events are the trigger mechanism.

## Q31 - Reputation System
Summary: Track reputation scores on-chain.
Key takeaways:
- Use signed updates or admin controls.
- Emit changes for auditability.

## Q32 - Proof of Authority
Summary: Authorities propose blocks; whitelist enforced.
Key takeaways:
- Centralized validator set.
- Access control is key.

## Q33 - Atomic Swap (HTLC)
Summary: Hashlock + timelock for atomic swaps.
Key takeaways:
- Preimage unlocks funds.
- Timelock enables refund.

## Q34 - Off-chain Scaling (Plasma/Raiden)
Summary: On-chain settlement of off-chain state.
Key takeaways:
- Off-chain state is signed.
- On-chain exit validates state.

## Q35 - Prediction Market
Summary: Users bet on outcomes; oracle resolves.
Key takeaways:
- Oracle resolves outcome.
- Payouts are proportional to stake.

## Q36 - Homomorphic Encryption
Summary: Store ciphertext and verify off-chain compute.
Key takeaways:
- Computation is off-chain.
- On-chain stores results.

## Q37 - Supply Chain Tracking
Summary: Track item status and ownership.
Key takeaways:
- Use enums for lifecycle states.
- Emit status updates.

## Q38 - ZK Identity Verification
Summary: Verifier contract validates identity proof.
Key takeaways:
- Proofs hide private data.
- Verification is on-chain.

## Q39 - Ring Signatures
Summary: Ring signature verification is off-chain; stub event.
Key takeaways:
- Anonymity comes from ring members.
- On-chain can record verified claims.

## Q40 - NFT Game
Summary: Simple NFT mint and transfer.
Key takeaways:
- Track ownership by tokenId.
- Emit `Transfer` events.

## Q41 - Privacy DEX
Summary: Stealth address and ring signature concepts.
Key takeaways:
- Privacy logic is off-chain.
- On-chain stores commitments.

## Q42 - BFT Consensus
Summary: Record proposals and approvals.
Key takeaways:
- BFT requires quorum off-chain.
- On-chain tracks votes.

## Q43 - Insurance Platform
Summary: Policies and claims payouts.
Key takeaways:
- Admin or oracle controls claims.
- Funds must be escrowed.

## Q44 - Sidechain DApp
Summary: Commit sidechain state roots.
Key takeaways:
- Operator posts state.
- Users verify via proofs off-chain.

## Q45 - Token Issuance
Summary: Mint and distribute tokens.
Key takeaways:
- Track total supply.
- Emit issuance events.

## Q46 - Hash Identifier
Summary: Hash data to create a unique identifier.
Key takeaways:
- Hashes are deterministic.
- Use Keccak-256 in Solidity.

## Q47 - Carbon Credits
Summary: Issue and retire credits.
Key takeaways:
- Credits are simple balances.
- Retirement reduces balance.

## Q48 - IPFS/IPLD DApp
Summary: Store CID and IPLD path on-chain.
Key takeaways:
- IPLD references data structure.
- On-chain is metadata only.

## Q49 - ZK Data Exchange
Summary: Verify proof for private data exchange.
Key takeaways:
- Proofs are off-chain generated.
- On-chain verifies and records.

## Q50 - Lottery with VRF
Summary: Use verifiable randomness to pick winner.
Key takeaways:
- Randomness should be verifiable.
- On-chain uses callback result.

## Q51 - Marketplace Escrow
Summary: Hold funds until release by buyer/admin.
Key takeaways:
- Escrow protects both parties.
- Release conditions are explicit.

## Q52 - DAG Consensus
Summary: Track DAG vertices and parents.
Key takeaways:
- DAGs allow parallel blocks.
- On-chain stores references only.

## Q53 - Voting Integrity
Summary: Track eligible voters and votes.
Key takeaways:
- Prevent double voting.
- Emit vote events.

## Q54 - Sidechain Governance
Summary: Emit proposals and votes.
Key takeaways:
- Governance is mostly off-chain.
- On-chain logs provide audit trail.

## Q55 - Affiliate Platform
Summary: Record commissions and withdrawals.
Key takeaways:
- Commission accounting is simple balances.
- Withdraw pattern avoids push payments.

## Q56 - Schnorr Signatures
Summary: Signature verification is off-chain; stub.
Key takeaways:
- Schnorr is not native in Solidity.
- Use off-chain verification.

## Q57 - Real Estate Platform
Summary: Listings and purchase flow.
Key takeaways:
- Escrow funds until sale.
- Ownership transfer is explicit.

## Q58 - Filecoin/Storj DApp
Summary: Store storage CIDs on-chain.
Key takeaways:
- Decentralized storage is off-chain.
- On-chain tracks references.

## Q59 - Secure MPC
Summary: Record encrypted shares for off-chain MPC.
Key takeaways:
- MPC computation is off-chain.
- On-chain logs shares/events.

## Q60 - NFT DEX
Summary: Listing and purchase for NFTs.
Key takeaways:
- Track listings by id.
- Handle payments and state changes.

## Q61 - Lending/Borrowing
Summary: Collateral and debt accounting.
Key takeaways:
- Enforce collateralization ratio.
- Track debt and repayments.

## Q62 - PoS Consensus
Summary: Stake-based validator selection stub.
Key takeaways:
- Stake weight drives selection.
- Full validator set needs off-chain logic.

## Q63 - Reputation Incentives
Summary: Reward or penalize behavior.
Key takeaways:
- Reputation can be signed or admin controlled.
- Keep balances simple.

## Q64 - Private Transactions DApp
Summary: Store note commitments for privacy.
Key takeaways:
- Notes are off-chain encrypted.
- On-chain stores hashes.

## Q65 - Crowdfunding Platform
Summary: Raise funds toward a goal.
Key takeaways:
- Track contributions and goal.
- Allow withdrawal on success.

## Q66 - Polynomial Commitment
Summary: Commit to data with hash placeholder.
Key takeaways:
- Real polynomial commitments are off-chain.
- On-chain can store commitments.

## Q67 - Healthcare Platform
Summary: Store patient record hashes.
Key takeaways:
- Never store raw health data on-chain.
- Hashes allow integrity checks.

## Q68 - Oracle DApp
Summary: Oracle pushes off-chain data.
Key takeaways:
- Access control is required.
- Emit updates for auditability.

## Q69 - State Channel
Summary: Off-chain signed state with on-chain settlement.
Key takeaways:
- Verify signatures for closure.
- Use timeouts for refunds.

## Q70 - Escrow Service
Summary: Buyer locks funds; seller receives on release.
Key takeaways:
- Escrow reduces counterparty risk.
- Release conditions must be clear.

## Q71 - Scalar Prediction Market
Summary: Weighted voting on a numeric outcome.
Key takeaways:
- Weighted average gives result.
- Prevent multiple votes per address.

## Q72 - Gossip Consensus
Summary: Track rumors to model propagation.
Key takeaways:
- Gossip is off-chain networking.
- On-chain tracks summaries only.

## Q73 - Supply Chain Transparency
Summary: Track item status changes.
Key takeaways:
- Use enum for lifecycle.
- Ownership or roles should gate updates.

## Q74 - ZK-SNARK DApp
Summary: Verify proof on-chain.
Key takeaways:
- Proof generation is off-chain.
- Public signals anchor state.

## Q75 - Insurance Platform
Summary: Policy creation and claim payout.
Key takeaways:
- Admin or oracle triggers claims.
- Ensure funds are available.

## Q76 - Homomorphic Data
Summary: Store ciphertext and verify off-chain results.
Key takeaways:
- Heavy crypto is off-chain.
- On-chain records data and events.

## Q77 - Biometric Identity
Summary: Store biometric hashes for verification.
Key takeaways:
- Do not store raw biometric data.
- Hashes enable checks without exposure.

## Q78 - Reputation DApp
Summary: Rate users with on-chain scores.
Key takeaways:
- Scores can be gamed without controls.
- Use signed ratings in practice.

## Q79 - DAO
Summary: Proposals and voting records.
Key takeaways:
- Track votes per proposal.
- Execution logic is separate.

## Q80 - Threshold Signatures
Summary: Count partial signatures off-chain.
Key takeaways:
- Aggregation happens off-chain.
- On-chain can track partials.

## Q81 - Multi-token Marketplace
Summary: Trade multiple token types.
Key takeaways:
- Track balances per token id.
- Handle payment and transfer atomically.

## Q82 - BFT Consensus
Summary: Record proposal approvals.
Key takeaways:
- Quorum is off-chain logic.
- On-chain stores approvals.

## Q83 - Carbon Credits Trading
Summary: Issue and trade credits.
Key takeaways:
- Credits are balances.
- Trades are transfers.

## Q84 - Sharding DApp
Summary: Store shard state roots.
Key takeaways:
- Shards partition state.
- Root updates are logged.

## Q85 - Real-Time Bidding Ads
Summary: Highest bid wins per slot.
Key takeaways:
- Maintain top bid per slot.
- Emit bid events.

## Q86 - Threshold Cryptosystem
Summary: Record share submissions.
Key takeaways:
- DKG is off-chain.
- On-chain tracks participation.

## Q87 - Gaming NFT Platform
Summary: Mint NFT game assets.
Key takeaways:
- Ownership tracked by tokenId.
- Emit mint events.

## Q88 - IPFS DApp
Summary: Store CIDs for content.
Key takeaways:
- CIDs point to off-chain data.
- On-chain stores references.

## Q89 - Freelancer Reputation
Summary: Rate freelancers on-chain.
Key takeaways:
- Reputation needs anti-sybil controls.
- Keep updates auditable.

## Q90 - Distributed Randomness
Summary: Aggregate contributions for randomness.
Key takeaways:
- Use commit-reveal in production.
- On-chain aggregation only.

## Q91 - Asset Management
Summary: Track multi-collateral deposits.
Key takeaways:
- Separate collateral per token.
- Valuation is off-chain.

## Q92 - PoS Consensus
Summary: Stake and total stake tracking.
Key takeaways:
- Stake amount influences selection.
- Real selection is off-chain.

## Q93 - Voting Platform
Summary: One vote per address.
Key takeaways:
- Prevent double voting.
- Keep votes public for transparency.

## Q94 - Cross-chain DApp
Summary: Emit cross-chain messages.
Key takeaways:
- Relayers bridge messages off-chain.
- On-chain stores message events.

## Q95 - Liquidity Pool DEX
Summary: Constant product swap stub.
Key takeaways:
- Reserves determine price.
- Slippage checks are important.

## Q96 - MPC Protocol
Summary: Store MPC shares as events.
Key takeaways:
- MPC compute is off-chain.
- On-chain logs inputs.

## Q97 - Real Estate Ownership
Summary: Register and transfer property ownership.
Key takeaways:
- Ownership mapping is core.
- Transfers require owner check.

## Q98 - Oracle System
Summary: Store oracle values by key.
Key takeaways:
- Use access control.
- Emit updates for audit.

## Q99 - Milestone Crowdfunding
Summary: Release funds by milestones.
Key takeaways:
- Track remaining balance.
- Release only by creator.

## Q100 - Sia Storage
Summary: Store Sia skylinks on-chain.
Key takeaways:
- Skylinks are off-chain references.
- On-chain stores identifiers.

## Q101 - Is Contract
Summary: Check code size at an address.
Key takeaways:
- `extcodesize` detects contracts.
- Not reliable during construction.

## Q102 - Token Transfer
Summary: Move tokens between addresses.
Key takeaways:
- Check balances before transfer.
- Emit transfer events.

## Q103 - Withdraw Funds
Summary: Owner withdraws from contract.
Key takeaways:
- Use access control.
- Protect against reentrancy in production.

## Q104 - Check Balance
Summary: Return ETH balance of an address.
Key takeaways:
- `address.balance` is built-in.
- View function only.

## Q105 - Time Lock
Summary: Release funds after a time delay.
Key takeaways:
- Use block timestamps.
- Only beneficiary can withdraw.

## Q106 - Vote Once
Summary: Track vote status per address.
Key takeaways:
- Prevent double voting.
- Emit vote events.

## Q107 - Basic ERC-20
Summary: Minimal ERC-20 token logic.
Key takeaways:
- Track total supply and balances.
- Emit `Transfer` on mint and transfer.

## Q108 - Crowdsale
Summary: Sell tokens at fixed rate for ETH.
Key takeaways:
- Convert ETH to tokens via rate.
- Track buyer balances.

## Q109 - DEX (ERC-20)
Summary: Swap two tokens at fixed ratio.
Key takeaways:
- Use `transferFrom` and approvals.
- Real DEX uses AMM pricing.

## Q110 - Multisig Wallet
Summary: Require multiple approvals.
Key takeaways:
- Track approvals by tx id.
- Enforce threshold.

## Q111 - Staking Rewards
Summary: Track staked balances and rewards.
Key takeaways:
- Reward distribution is separate.
- Use clear accounting.

## Q112 - Lottery
Summary: Collect entries and pick a winner.
Key takeaways:
- Randomness should be verifiable.
- Clear payout rules.

## Q113 - Blind Auction
Summary: Commit-reveal for sealed bids.
Key takeaways:
- Commit hash of amount and salt.
- Reveal validates commitment.

## Q114 - Rentable Storage
Summary: Rent storage for a duration.
Key takeaways:
- Store expiration timestamp.
- Payments are time-based.

## Q115 - Trustless Escrow
Summary: Escrow funds until release condition.
Key takeaways:
- Buyer controls release.
- Track released state.

## Q116 - Decentralized Identity
Summary: Register DID hash per user.
Key takeaways:
- Store minimal identity data.
- Updates should be controlled by owner.

## Q117 - Prediction Market
Summary: Record YES/NO bets.
Key takeaways:
- Outcome resolution is separate.
- Payout logic depends on result.

## Q118 - Supply Chain
Summary: Track items and status.
Key takeaways:
- Use enums for lifecycle.
- Ensure authorized updates.

## Q119 - DAO Governance
Summary: Proposals and vote tallies.
Key takeaways:
- Separate proposal creation and execution.
- Votes should be transparent.

## Q120 - Insurance Policy
Summary: Single policy with one-time payout.
Key takeaways:
- Verify claimant is insured.
- Pay once and deactivate.

## Q121 - Token Swap
Summary: Swap two tokens at fixed ratio.
Key takeaways:
- Use approvals and `transferFrom`.
- Real swaps require pricing logic.

## Q122 - Token Vesting
Summary: Release tokens over time.
Key takeaways:
- Calculate vested amount by time.
- Track released balance.

## Q123 - Gasless Transfer
Summary: Meta-transaction relay stub.
Key takeaways:
- Verify signatures off-chain or on-chain.
- Relayer pays gas.

## Q124 - Cross-chain Bridge
Summary: Lock and unlock funds with events.
Key takeaways:
- Relayers validate events off-chain.
- Bridges require trust or proofs.

## Q125 - Decentralized File Storage
Summary: Store file references or CIDs.
Key takeaways:
- Files are off-chain.
- On-chain stores metadata.

## Q126 - NFT Contract
Summary: Mint unique tokens.
Key takeaways:
- Track ownership by tokenId.
- Emit `Transfer` on mint.

## Q127 - Tokenized Real Estate
Summary: Issue shares for a property.
Key takeaways:
- Track share balances.
- Distribution is off-chain logic.

## Q128 - Identity Verification
Summary: Validators mark users as verified.
Key takeaways:
- Validator set needs access control.
- Verification is a boolean flag.

## Q129 - Marketplace
Summary: List and buy goods with ETH.
Key takeaways:
- Track listing state.
- Transfer funds to seller.

## Q130 - Stablecoin
Summary: Mint stablecoin balances.
Key takeaways:
- Peg is off-chain policy.
- Track total supply.

## Q131 - Sports Prediction Market
Summary: Accept bets for sports outcomes.
Key takeaways:
- Resolution is off-chain.
- Payout logic needed for completion.

## Q132 - Lending Platform
Summary: Track deposits and borrows.
Key takeaways:
- Collateral checks needed in production.
- Interest accounting is separate.

## Q133 - AMM DEX
Summary: Constant product swap stub.
Key takeaways:
- Reserves determine output.
- Slippage controls recommended.

## Q134 - VRF Lottery
Summary: Use VRF result to select winner.
Key takeaways:
- Randomness should be verifiable.
- Payout logic after selection.

## Q135 - DALP
Summary: Users add liquidity to pool.
Key takeaways:
- Track provider balances.
- Reward distribution is separate.

## Q136 - Yield Farming
Summary: Stake and reward accounting.
Key takeaways:
- Rewards accrue over time.
- Track stake amounts per user.

## Q137 - Healthcare Identity
Summary: Store medical record hashes.
Key takeaways:
- Do not store raw records on-chain.
- Hashes allow integrity checks.

## Q138 - Governance Platform
Summary: Vote on proposals by id.
Key takeaways:
- Store votes and emit events.
- Off-chain UI needed for proposals.

## Q139 - Swap Aggregator
Summary: Select best swap route off-chain.
Key takeaways:
- Aggregation is off-chain logic.
- On-chain records chosen route.

## Q140 - Social Media
Summary: Emit posts as events.
Key takeaways:
- Content can be off-chain with hashes.
- Events enable indexing.

## Q141 - Reputation System
Summary: Record reputation scores on-chain.
Key takeaways:
- Scores should be controlled to avoid abuse.
- Emit updates for transparency.

## Q142 - Insurance Platform
Summary: Mark insured users and pay claims.
Key takeaways:
- Admin or oracle triggers payouts.
- Funds must be escrowed.

## Q143 - Job Marketplace
Summary: Post jobs with escrowed budget.
Key takeaways:
- Escrow protects payments.
- Completion logic is separate.

## Q144 - Advertising Platform
Summary: Reward users for ad interactions.
Key takeaways:
- Track reward balances.
- Disburse via withdrawals.

## Q145 - Real-time Bidding
Summary: Track highest bid per slot.
Key takeaways:
- Always compare against current bid.
- Emit bids for transparency.

## Q146 - Credit Scoring
Summary: Store credit scores on-chain.
Key takeaways:
- Scoring model is off-chain.
- On-chain is a registry.

## Q147 - Decentralized Voting
Summary: One vote per address.
Key takeaways:
- Prevent double voting.
- Transparent tallying.

## Q148 - Data Marketplace
Summary: List data products for sale.
Key takeaways:
- Data delivery is off-chain.
- On-chain handles listing metadata.

## Q149 - Energy Trading
Summary: Trade renewable certificates.
Key takeaways:
- Track REC balances.
- Transfers update balances.

## Q150 - Weather Prediction
Summary: Accept bets on weather events.
Key takeaways:
- Oracle needed for outcomes.
- Payout logic required.

## Q151 - Music Streaming
Summary: Emit events for streams.
Key takeaways:
- Content storage is off-chain.
- Events track usage.

## Q152 - P2P Lending
Summary: Record loan intents.
Key takeaways:
- Real lending needs escrow and collateral.
- On-chain tracks obligations.

## Q153 - Ride Sharing
Summary: Emit ride offers.
Key takeaways:
- Matching is off-chain.
- On-chain logs offers.

## Q154 - Supply Chain Financing
Summary: Track financing against receivables.
Key takeaways:
- Receivables are accounting entries.
- External verification needed.

## Q155 - Sports Betting
Summary: Accept sports bets.
Key takeaways:
- Outcome resolution is off-chain.
- Payout logic required.
