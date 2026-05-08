# Blockchain-project
================================================================================
BlockTix — Web3 Ticketing DApp
Blockchain Technologies and Applications — Block 8
================================================================================

OVERVIEW
--------
BlockTix is a decentralised ticketing application built on the Ethereum Sepolia
Testnet. Tickets are issued as ERC-20 tokens (TKT) via a Solidity smart
contract. Users can create wallets, purchase tickets using Sepolia ETH (SETH),
check balances, and return tickets to the vendor — all through a browser-based
frontend with no backend server required.


PROJECT STRUCTURE
-----------------
/project
  index.html          — Home page and navigation
  wallet.html         — Create or import an Ethereum wallet
  balance.html        — Check SETH and TKT balance for any wallet
  buy.html            — Purchase a ticket token using MetaMask
  return.html         — Return a ticket token to the vendor
  contract.js         — Contract address and ABI (update after deployment)
  TicketToken.sol     — Solidity smart contract source code
  README.txt          — This file


REQUIREMENTS
------------
- A modern browser (Chrome or Firefox recommended)
- MetaMask browser extension installed and set up
  Download: https://metamask.io
- MetaMask connected to the Sepolia Testnet (Chain ID: 11155111)
- Visual Studio Code with the Live Server extension installed
  Extension ID: ritwickdey.LiveServer


HOW TO RUN
----------
1. Open the project folder in Visual Studio Code

2. Make sure contract.js contains the correct deployed contract address and ABI:

     const CONTRACT_ADDRESS = "0xYourContractAddressHere";
     const CONTRACT_ABI = [ ... ];

3. Right click index.html in the VS Code file explorer and select:
     "Open with Live Server"

4. Your browser will open at:
     http://127.0.0.1:5500/index.html

5. Click "Connect MetaMask" in the top right and approve the connection.
   Make sure MetaMask is on the Sepolia Testnet before connecting.


METAMASK SETUP
--------------
If Sepolia is not visible in MetaMask:
  1. Open MetaMask
  2. Go to Settings → Advanced → turn on "Show test networks"
  3. Select "Sepolia" from the network dropdown

To get free Sepolia test ETH visit one of these faucets:
  - https://sepoliafaucet.com
  - https://cloud.google.com/application/web3/faucet/ethereum/sepolia
  - https://faucet.quicknode.com/ethereum/sepolia


USING THE APPLICATION
---------------------
WALLET PAGE (wallet.html)
  - Enter a password and click "Generate Wallet" to create a new Ethereum wallet
  - Download the encrypted keystore file for safe storage
  - Use "Import Wallet" to derive an address from an existing private key
  - To use a generated wallet in MetaMask:
      MetaMask → Import Account → JSON File → upload keystore → enter password

BALANCE PAGE (balance.html)
  - Enter any wallet address and click "Check"
  - Displays SETH balance, TKT token balance, ticket price, and tickets remaining
  - Shows a clear ticket valid / not valid status (useful for doorman verification)
  - Select a role (Attendee / Doorman / Venue) to change the view context
  - Click "My Wallet" to auto-fill your connected MetaMask address

BUY TICKET PAGE (buy.html)
  - Connect MetaMask with a wallet that holds SETH
  - Confirm the ticket price shown matches expectations
  - Click "Confirm Purchase" and approve the transaction in MetaMask
  - Wait for block confirmation — a success summary with Etherscan link will appear

RETURN TICKET PAGE (return.html)
  - Connect MetaMask with a wallet that holds at least 1 TKT token
  - Review the return details — note there is no SETH refund on return
  - Click "Return Ticket", confirm the modal prompt, then approve in MetaMask
  - The TKT token is transferred to the vendor wallet address on-chain


SMART CONTRACT
--------------
File:       TicketToken.sol
Standard:   ERC-20
Network:    Ethereum Sepolia Testnet
Chain ID:   11155111
Token Name: TicketToken
Symbol:     TKT

Contract Address:
  [INSERT DEPLOYED CONTRACT ADDRESS]

Deployment Transaction:
  [INSERT ETHERSCAN TRANSACTION LINK]

The contract was compiled using Solidity ^0.8.20 and deployed via Remix IDE
using the Injected Provider (MetaMask) environment.


WALLET ADDRESSES
----------------
Contract Creator:   [INSERT ADDRESS]
Ticket Purchaser:   [INSERT ADDRESS]
Vendor / Doorman:   [INSERT ADDRESS]


KNOWN BEHAVIOUR
---------------
- Returned tickets are transferred to the vendor wallet, not back to the
  contract. The available ticket count will not increase after a return.
  This matches the assignment requirement to "transfer a ticket back to the vendor".

- The ticket price must be sent as an exact amount in wei. The buy page
  handles this automatically using the price read from the contract.

- The balance page pulls recent TKT transfer history from the Etherscan
  Sepolia API. If no transfers have occurred this section will show empty.


TROUBLESHOOTING
---------------
"CONTRACT_ADDRESS is not defined"
  → contract.js is missing or not in the same folder as the HTML files.
    Make sure contract.js is in the project root alongside the HTML files.

"Wrong network detected"
  → Switch MetaMask to Sepolia Testnet and refresh the page.

"Incorrect SETH amount sent"
  → The contract requires the exact ticket price in wei. Do not modify the
    value field manually — let the buy page handle it automatically.

"You do not hold a ticket"
  → The connected wallet has 0 TKT tokens. Purchase a ticket first via buy.html.

MetaMask not popping up
  → Click the MetaMask extension icon in your browser toolbar to unlock it,
    then try again.