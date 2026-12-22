// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Ink Passport Badge
/// @notice Free, soulbound badge for Ink Agent users. One per wallet.
/// @dev Minimal ERC-721. Minting costs only gas, paid by each user's own
///      wallet. The score is the app's transparent activity heuristic,
///      recorded at mint time; it is not an official Ink metric.
contract InkPassportBadge {
    string public constant name = "Ink Passport Badge";
    string public constant symbol = "INKPASS";

    address public immutable builder;
    uint256 public totalSupply;

    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;
    mapping(address => uint256) public tokenOf;
    mapping(uint256 => uint256) public scoreOf;
    mapping(uint256 => uint256) public mintedAt;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event BadgeMinted(address indexed user, uint256 indexed tokenId, uint256 score);

    constructor() {
        builder = msg.sender;
    }

    function mint(uint256 score) external returns (uint256 tokenId) {
        require(score <= 100, "score>100");
        require(tokenOf[msg.sender] == 0, "already minted");
        tokenId = ++totalSupply;
        _owners[tokenId] = msg.sender;
        _balances[msg.sender] += 1;
        tokenOf[msg.sender] = tokenId;
        scoreOf[tokenId] = score;
        mintedAt[tokenId] = block.timestamp;
        emit Transfer(address(0), msg.sender, tokenId);
        emit BadgeMinted(msg.sender, tokenId, score);
    }

    function balanceOf(address owner) external view returns (uint256) {
        require(owner != address(0), "zero address");
        return _balances[owner];
    }

    function ownerOf(uint256 tokenId) external view returns (address) {
        address owner = _owners[tokenId];
        require(owner != address(0), "nonexistent token");
        return owner;
    }

    /// @notice Soulbound: badges cannot be transferred.
    function transferFrom(address, address, uint256) external pure {
        revert("soulbound");
    }

    function safeTransferFrom(address, address, uint256) external pure {
        revert("soulbound");
    }

    function safeTransferFrom(address, address, uint256, bytes calldata) external pure {
        revert("soulbound");
    }

    function approve(address, uint256) external pure {
        revert("soulbound");
    }

    function setApprovalForAll(address, bool) external pure {
        revert("soulbound");
    }

    function getApproved(uint256) external pure returns (address) {
        return address(0);
    }

    function isApprovedForAll(address, address) external pure returns (bool) {
        return false;
    }

    function supportsInterface(bytes4 interfaceId) external pure returns (bool) {
        return interfaceId == 0x01ffc9a7 // ERC165
            || interfaceId == 0x80ac58cd // ERC721
            || interfaceId == 0x5b5e139f; // ERC721Metadata
    }

    function tokenURI(uint256 tokenId) external view returns (string memory) {
        require(_owners[tokenId] != address(0), "nonexistent token");
        string memory score = _toString(scoreOf[tokenId]);
        string memory svg = string(abi.encodePacked(
            "<svg xmlns='http://www.w3.org/2000/svg' width='600' height='600'>",
            "<rect width='600' height='600' rx='48' fill='#17102a'/>",
            "<circle cx='300' cy='210' r='110' fill='#8b5cf6'/>",
            "<text x='300' y='245' font-family='sans-serif' font-size='96' font-weight='bold' fill='#ffffff' text-anchor='middle'>i</text>",
            "<text x='300' y='400' font-family='sans-serif' font-size='40' font-weight='bold' fill='#f4f0ff' text-anchor='middle'>Ink Passport</text>",
            "<text x='300' y='460' font-family='sans-serif' font-size='32' fill='#c4b5fd' text-anchor='middle'>Score ",
            score,
            " / 100</text>",
            "<text x='300' y='520' font-family='sans-serif' font-size='22' fill='#b8aede' text-anchor='middle'>inkonchain.com</text>",
            "</svg>"
        ));
        string memory json = string(abi.encodePacked(
            "{\"name\":\"Ink Passport Badge #", _toString(tokenId),
            "\",\"description\":\"Soulbound Ink Passport badge minted with Ink Agent. Score is a transparent activity heuristic, not an official Ink metric.\",",
            "\"image\":\"data:image/svg+xml;base64,", _base64(bytes(svg)),
            "\",\"attributes\":[{\"trait_type\":\"Score\",\"value\":", score, "}]}"
        ));
        return string(abi.encodePacked("data:application/json;base64,", _base64(bytes(json))));
    }

    function _toString(uint256 value) internal pure returns (string memory) {
        if (value == 0) return "0";
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) { digits++; temp /= 10; }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits--;
            buffer[digits] = bytes1(uint8(48 + (value % 10)));
            value /= 10;
        }
        return string(buffer);
    }

    function _base64(bytes memory data) internal pure returns (string memory) {
        bytes memory table = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
        uint256 len = data.length;
        if (len == 0) return "";
        uint256 encodedLen = 4 * ((len + 2) / 3);
        bytes memory result = new bytes(encodedLen);
        uint256 i;
        uint256 j;
        while (i < len) {
            uint256 a = uint8(data[i++]);
            uint256 b = i < len ? uint8(data[i++]) : 0;
            uint256 c = i < len ? uint8(data[i++]) : 0;
            uint256 triple = (a << 16) | (b << 8) | c;
            result[j++] = table[(triple >> 18) & 0x3F];
            result[j++] = table[(triple >> 12) & 0x3F];
            result[j++] = i > len + 1 ? bytes1("=") : table[(triple >> 6) & 0x3F];
            result[j++] = i > len ? bytes1("=") : table[triple & 0x3F];
        }
        return string(result);
    }
}
