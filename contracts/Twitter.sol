// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Twitter{

    uint constant MAX_LENGTH_OF_TWEET = 280;

    // creating a struct
    struct Tweet{
        address author;
        string content;
        uint256 timestamp;
        uint256 likes;
    }

    mapping (address => Tweet[]) public tweets;
    function createTweet (string memory _tweet) public {
        // we use require keyword it works as our condition
        // if this then continue otherwise revert

        require(bytes(_tweet).length <= MAX_LENGTH_OF_TWEET,"The tweet is too long");

        Tweet memory newTweet = Tweet({
            author: msg.sender,
            content: _tweet,
            timestamp: block.timestamp,
            likes: 0
        });

        tweets[msg.sender].push(newTweet);
    }

    function getTweetByIdx(uint256 idx) public view returns(Tweet memory){
        return tweets[msg.sender][idx];
    } 

    function getAllTweets() public view returns (Tweet[] memory){
        return tweets[msg.sender];
    }
}