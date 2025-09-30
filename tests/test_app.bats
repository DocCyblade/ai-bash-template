#!/usr/bin/env bats

setup() {
  APP="${BATS_TEST_DIRNAME}/../bin/app.sh"
}

@test "prints version" {
  run "$APP" version
  [ "$status" -eq 0 ]
  [[ "$output" == "0.1.0" ]]
}

@test "greets default name" {
  run "$APP" greet
  [ "$status" -eq 0 ]
  [[ "$output" == *"Hello, friend"* ]]
}

@test "greets custom name" {
  run "$APP" greet --name Ken
  [ "$status" -eq 0 ]
  [[ "$output" == *"Hello, Ken"* ]]
}
