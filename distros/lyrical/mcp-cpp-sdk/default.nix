
# Copyright 2026 Open Source Robotics Foundation
# Distributed under the terms of the BSD license

{ lib, buildRosPackage, fetchurl, boost, cmake, gtest, nlohmann_json, openssl, python3 }:
buildRosPackage {
  pname = "ros-lyrical-mcp-cpp-sdk";
  version = "0.5.0-r1";

  src = fetchurl {
    url = "https://github.com/yurirocha15/mcp_cpp_sdk-release/archive/release/lyrical/mcp_cpp_sdk/0.5.0-1.tar.gz";
    name = "0.5.0-1.tar.gz";
    sha256 = "e72d801b068da6c254e6a745ae464fa8ef0f912059420c1a9389c8888932c8d5";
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
