// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;
import {PriceConverter} from "./PriceConverter.sol";

error NotOwner();

contract FundMe{
    // The immutable keyword allows values to be set at runtime, while the constant keyword requires values to be set at compile time.
    // Making this constant saves gas
    uint256 public constant MINIMUM_USD = 5e18;
    address[] public funders;
    mapping(address funder => uint256 amountFunded) public addressToAmountFunded;

    using PriceConverter for uint256;

    // Making this constant saves gas
    // 'Owner' is only assigned once, thus we are marking it as 'immutable'
    address public immutable i_owner;
    constructor() {
        i_owner = msg.sender;
    }

    function fund() public payable {
        // 1 ETH = 1 * 10 ** 18 WEI
        // If some code is written above this 'require', and this 'require' fails
        // somehow than all the above lines of code will revert

        // How to do this?
        // In variable we are using USD as the currency and here it is WEI
        // So here Oracles(offchain) come into play 
        // require(msg.value >= MINIMUM_USD);

        // Or use this below line and uncomment - using PriceConverter for uint256;
        // msg.value.getConversion();
        require(PriceConverter.getConversion(msg.value) >= MINIMUM_USD, "Didn't send enough ETH");
        funders.push(msg.sender);
        addressToAmountFunded[msg.sender] += msg.value;
    }

    function withdraw() public onlyOwner {
        // require(msg.sender == owner, "Must be owner!");
        for(uint256 i = 0; i < funders.length; i++){
            addressToAmountFunded[funders[i]] = 0;
        }
        // Resetting the 'funders' array to size 0, blank array
        funders = new address[](0);

        // Check Solidity by example
        // Three different ways to withraw funds - transfer, send, call
        // 1. Transfer
        // msg.sender - address
        // payable(msg.sender) - payable address
        // gas - 2300 and throws error
        // auto reverts
        payable(msg.sender).transfer(address(this).balance);

        // 2. Send
        bool sendSuccess = payable(msg.sender).send(address(this).balance);
        require(sendSuccess, "Send failed");

        // 3. Call - Low level function (study)
        // No gas cap
        // Recommended way 
        (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
        require(callSuccess, "Call failed");
    }

    // Modifiers allow reusable code to be applied to functions, reducing code duplication and improving readability.
    modifier onlyOwner(){
        // require(msg.sender == i_owner, "Must be owner!");
        // _;
        // OR - Below approach saves gas
        if(msg.sender != i_owner)
            revert NotOwner();
        _;
    }


    // The receive function is specifically designed to handle Ether transfers without data and is automatically invoked when Ether. 
    // The fallback function is used for handling calls with data or when the receive function is not defined. 
    // The fallback function can also handle Ether transfers with data.
    // What happens if some sends ETH to this contract without using 'fund' function?
    // 1. recieve
    receive() external payable { 
        fund();
    }

    // 2. fallback
    fallback() external payable {
        fund();
    }
}