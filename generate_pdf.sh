#!/bin/bash

cp Home.md README.md
cp Summary.txt SUMMARY.md
gitbook pdf . ./bboxiot-documentation.pdf
rm README.md
rm SUMMARY.md
