// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SupplyChain {

struct Product{

uint id;
string name;
string manufacturer;
string currentOwner;
string status;

}

struct History{

string owner;
string status;
uint timestamp;

}

mapping(uint => Product) public products;

mapping(uint => History[]) public productHistory;

function addProduct(uint _id,string memory _name,string memory _manufacturer) public{

products[_id] = Product(_id,_name,_manufacturer,_manufacturer,"Manufactured");

productHistory[_id].push(
History(_manufacturer,"Manufactured",block.timestamp)
);

}

function updateStatus(uint _id,string memory _owner,string memory _status) public{

products[_id].currentOwner = _owner;
products[_id].status = _status;

productHistory[_id].push(
History(_owner,_status,block.timestamp)
);

}

function getProduct(uint _id) public view returns(Product memory){

return products[_id];

}

function getHistory(uint _id) public view returns(History[] memory){

return productHistory[_id];

}

}