// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract TicketToken is ERC20, Ownable, ReentrancyGuard {

    // --- State Variables ---
    uint256 public ticketPrice;
    uint256 public maxTickets;
    uint256 public maxTicketsPerWallet = 5;
    address public vendor;

    // --- Events ---
    event TicketPurchased(address indexed buyer, uint256 amount);
    event TicketReturned(address indexed returner, uint256 amount);
    event VendorUpdated(address indexed oldVendor, address indexed newVendor);

    // --- Constructor ---
    constructor(
        uint256 _ticketPrice,
        uint256 _maxTickets,
        address _vendor
    )
        ERC20("TicketToken", "TKT")
        Ownable(msg.sender)
    {
        require(_vendor != address(0),  "Invalid vendor address");
        require(_ticketPrice > 0,       "Price must be greater than zero");
        require(_maxTickets > 0,        "Must have at least one ticket");

        ticketPrice = _ticketPrice;
        maxTickets  = _maxTickets;
        vendor      = _vendor;

        _mint(address(this), _maxTickets);
    }

    // --- Buy a Ticket ---
    function buyTicket() external payable {
        require(msg.value == ticketPrice,              "Incorrect SETH amount sent");
        require(balanceOf(address(this)) >= 1,         "No tickets remaining");
        require(balanceOf(msg.sender) < maxTicketsPerWallet, "Wallet limit reached");

        _transfer(address(this), msg.sender, 1);
        emit TicketPurchased(msg.sender, 1);
    }

    // --- Return a Ticket to the Vendor ---
    function returnTicket() external {
        require(balanceOf(msg.sender) >= 1, "You do not hold a ticket");

        _transfer(msg.sender, vendor, 1);
        emit TicketReturned(msg.sender, 1);
    }

    // --- Withdraw SETH (owner only) ---
    function withdraw() external onlyOwner nonReentrant {
        uint256 balance = address(this).balance;
        require(balance > 0, "Nothing to withdraw");
        (bool success, ) = payable(owner()).call{value: balance}("");
        require(success, "Transfer failed");
    }

    // --- Update vendor address (owner only) ---
    function updateVendor(address _newVendor) external onlyOwner {
        require(_newVendor != address(0), "Invalid address");
        emit VendorUpdated(vendor, _newVendor);
        vendor = _newVendor;
    }

    // --- View: tickets remaining ---
    function ticketsRemaining() external view returns (uint256) {
        return balanceOf(address(this));
    }
}