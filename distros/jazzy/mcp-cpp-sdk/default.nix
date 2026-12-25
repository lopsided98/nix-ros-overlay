
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, cmake, gtest, nlohmann_json, openssl, python3 }:
buildRosPackage {
  pname = "ros-jazzy-mcp-cpp-sdk";
  version = "0.5.0-r1";

  src = fetchurl {
    url = "https://github.com/yurirocha15/mcp_cpp_sdk-release/archive/release/jazzy/mcp_cpp_sdk/0.5.0-1.tar.gz";
    name = "0.5.0-1.tar.gz";
    sha256 = "1d568425b533473b71763e04f704f187dc44f4897f73d537775c88128f0c5c24";
  };

  buildType = "cmake";
  buildInputs = [ cmake ];
  checkInputs = [ gtest python3 ];
  propagatedBuildInputs = [ boost nlohmann_json openssl ];
  nativeBuildInputs = [ cmake ];

  meta = {
    description = "A C++20 SDK for the Model Context Protocol (MCP): servers that give LLM applications tools, resources and prompts, and clients that use them.";
    license = with lib.licenses; [ asl20 ];
  };
}
