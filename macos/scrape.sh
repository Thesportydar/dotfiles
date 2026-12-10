#!/bin/bash


# This script sends a POST request to the /scrape endpoint of the local server
curl -X POST http://localhost:5001/scrape \
  -H "Content-Type: application/json" \
  -d '[
    {
      "username": "SalvaDiStefano",
      "max_tweets": 5
    },
    {
      "username": "ElEconomista_",
      "max_tweets": 5
    },
    {
      "username": "Ambitocom",
      "max_tweets": 5
    },
    {
      "username": "CronistaCom",
      "max_tweets": 5
    },
    {
      "username": "InversorPerga",
      "max_tweets": 15
    },
    {
      "username": "FinanzasArgy",
      "max_tweets": 15
    },
    {
      "username": "Dosinaga2",
      "max_tweets": 5
    },
    {
      "username": "PabloWende",
      "max_tweets": 5
    },
    {
      "username": "FernandoMarull",
      "max_tweets": 5
    },
    {
      "username": "0800nacho",
      "max_tweets": 5
    },
    {
      "username": "SalvadorVitell1",
      "max_tweets": 5
    },
    {
      "username": "BumperCrop1",
      "max_tweets": 5
    },
    {
      "username": "TargetDeMercado",
      "max_tweets": 10
    },
    {
      "username": "juanjovazquez57",
      "max_tweets": 5
    },
    {
      "username": "pipstoch",
      "max_tweets": 2
    },
    {
      "username": "NauBernues",
      "max_tweets": 4
    },
    {
      "username": "julianyosovitch",
      "max_tweets": 5
    },
    {
      "username": "TenkanTrading",
      "max_tweets": 4
    },
    {
      "username": "vivalabolsa",
      "max_tweets": 4
    }
  ]'
