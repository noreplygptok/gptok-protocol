// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract TestStack {
    struct S { uint256 a; uint256 b; uint256 c; uint256 d; uint256 e; uint256 f; uint256 g; uint256 h; uint256 i; uint256 j; }
    mapping(uint256 => S) public m;
    function f(uint256 a, uint256 b, uint256 c, uint256 d, uint256 e, uint256 g, uint256 h, uint256 i, uint256 j, uint256 k, uint256 l) external {
        S memory x = S({a:a,b:b,c:c,d:d,e:e,f:g,g:h,h:i,i:j,j:k});
        m[a] = x;
        require(x.a + x.b + x.c + x.d + x.e + x.f + x.g + x.h + x.i + x.j + a + b + c + d + e + g + h + i + j + k + l > 0, "x");
    }
}