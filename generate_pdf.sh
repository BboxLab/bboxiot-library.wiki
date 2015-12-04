#!/bin/bash

cp Home.md README.md
gitbook pdf . ./bboxiot-documentation.pdf
rm README.md
