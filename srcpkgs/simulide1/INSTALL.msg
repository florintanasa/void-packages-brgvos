To compile Arduino sketches directly from SimulIDE 1.1.0, run as a regular user:

  arduino-cli core update-index
  arduino-cli core install arduino:avr

Then, in the SimulIDE code editor (Compiler Settings -> Tool Path), set the path to:

  /usr/lib/simulide1/arduino-cli
