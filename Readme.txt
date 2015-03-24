SEDS Human Handwriting Data Set

This data set is composed of 24 human handwriting motions (20 basic motions and 4 advanced motions). The demonstrations for each motion were collected from pen input using a Tablet-PC.
These motions are saved as '.mat' file and can be found in the folder "recorded_motions".
There are two variables in each '.mat' file:

     o dt: time steps which is 0.02 second for all demonstrations
     o demos: A variable containing all demonstrations (only trajectories).
              The variable 'demos' follows the following format:
              - demos{n}: d x T^n matrix representing the d dimensional
                          trajectories. T^n is the number of datapoint in
                          this demonstration (1 < n < N)

Run the file 'demo_Plot_models.m' to get an idea about how the motions look like.


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%    Copyright (c) 2010 S. Mohammad Khansari-Zadeh, LASA Lab, EPFL,   %%%
%%%          CH-1015 Lausanne, Switzerland, http://lasa.epfl.ch         %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

This library of motion is free for non-commercial academic use. The library 
must not be modified or distributed without prior permission of the authors.
Please acknowledge the authors in any academic publication that have made 
use of this library or part of it. Please use the following paper for the 
reference:

                         **************************
    S. M. Khansari-Zadeh and A. Billard, "Learning Stable Non-Linear Dynamical 
    Systems with Gaussian Mixture Models", IEEE Transaction on Robotics, 2011.
                         **************************

To get latest upadate of the software please visit
                          http://lasa.epfl.ch/khansari

Please send your feedbacks or questions to:
                          mohammad.khansari_at_epfl.ch
