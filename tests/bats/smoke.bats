#!/usr/bin/env bats

@test "nmap is installed and reports version" {
  run nmap --version
  [ "$status" -eq 0 ]
  [[ "$output" == *"Nmap version"* ]]
}

@test "sqlmap is installed" {
  run sqlmap --version
  [ "$status" -eq 0 ]
}

@test "hydra is installed" {
  run hydra -h
  [ "$status" -eq 255 ] || [ "$status" -eq 0 ]
  [[ "$output" == *"Hydra"* ]]
}

@test "john is installed" {
  run john
  [[ "$output" == *"John the Ripper"* ]]
}

@test "metasploit msfconsole binary present" {
  run which msfconsole
  [ "$status" -eq 0 ]
}

@test "w3m is installed" {
  run which w3m
  [ "$status" -eq 0 ]
}

@test "node version is 22.x" {
  run node --version
  [ "$status" -eq 0 ]
  [[ "$output" == v22.* ]]
}

@test "claude code CLI is on PATH" {
  run which claude
  [ "$status" -eq 0 ]
}

@test "claude code reports a version" {
  run claude --version
  [ "$status" -eq 0 ]
}
