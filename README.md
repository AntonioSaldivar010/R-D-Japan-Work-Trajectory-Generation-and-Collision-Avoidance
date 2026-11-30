# CELLDAS: Robot Trajectory Generation and Collision Avoidance
<img width="800" height="532" alt="image" src="https://github.com/user-attachments/assets/adfd384c-fc65-4f91-b64b-961a13780c72" />

[Demonstration video about CELLDAS System](https://youtu.be/c7leSiqu22o?si=woMurJ824IwSWpk9)

CELLDAS is an automated robotic system developed by MAYEKAWA for food processing applications, integrating multiple robots to perform cutting operations.

In the current configuration, the robots operate sequentially, meaning that each robot performs its cutting task one after another. To reduce the overall execution time, a parallel operation strategy is proposed, allowing multiple robots to perform their cutting tasks simultaneously. However, this approach requires the calculation and implementation of collision avoidance strategies to ensure safe and coordinated robot motion while preventing interference between robots and their respective workspaces.

## Acknowledgments 
I would like to express my sincere gratitude to my advisors and colleagues for 
their valuable guidance and support throughout this work. 
Specially: 
- Shimada Keitaro-san (嶋田圭太郎さん)
- Masaru Tokumoto-san (徳本大さん) 
And Maekawa for giving the opportunity to learn and work with the Robotics 
Group.

## Introduction 
Robot trajectory generation is essential for achieving precise, smooth, and efficient motion in robotic systems. It enables robots to perform complex tasks while satisfying kinematic constraints, minimizing execution time, and ensuring safe operation. Effective trajectory planning is particularly important in industrial applications where accuracy, reliability, and productivity are critical.

## Current status 
Fifth-order polynomial interpolation enables smooth joint trajectories by 
ensuring continuity in position, velocity, and acceleration. By imposing 
appropriate boundary conditions, it reduces abrupt changes in joint motion, 
resulting in smoother velocity and acceleration profiles while improving motion 
stability and reducing mechanical stress. 

## Problem statement 
However, generating robot trajectories that satisfy joint velocity and acceleration 
limits while maintaining accurate motion and minimizing execution time remains 
a significant challenge. Therefore, an effective trajectory planning method is 
required to ensure smooth, efficient, and feasible robot motion without violating 
joint constraints. 

<img width="716" height="455" alt="image" src="https://github.com/user-attachments/assets/bdc2eb12-f553-48bf-835b-eadac3ff4c87" />

## Proposal 
We propose the use of a Time-Optimal Trajectory Generator to find locally 
optimal solutions for sort of trajectories and add collision avoidance computation.

## Problem statement 
Naturally, the need to follow a trajectory with minimal error while maintaining 
smooth articular motion signals is synonym of the implementation of an 
advanced control technique and Trajectory Generation algorithms.

## Objectives 
To accomplish this, the following objectives are proposed: 
- Set up a new ROS2 environment on PC 
- Improve trajectory generation 
- Perform simulations and experiments 
- Prepare a collision avoidance solution with the new trajectory generation 
algorithm

## Experimental setup
For the simulations and experiments it was used Matlab, Simulink, Python (Ruckig), ROS2, RVIZ and Staübli Robots TX2-60 and TX2-90 models.

### Robot TX2-60
<img width="635" height="382" alt="image" src="https://github.com/user-attachments/assets/11c163dc-713a-464c-95d0-57684e488ce1" />

And the videos to the experiments are:

<img width="672" height="654" alt="image" src="https://github.com/user-attachments/assets/0b98283f-075e-4dd8-bf13-2dba31d052aa" />

<img width="823" height="592" alt="image" src="https://github.com/user-attachments/assets/24f9c29b-24cd-4a32-acb5-e8e53ad4e19e" />

[Square trajectory with TX2-60](https://youtu.be/ekttzUFRQHc)

<img width="1076" height="571" alt="image" src="https://github.com/user-attachments/assets/a4286494-dcad-4562-953b-21fe1bba634e" />

<img width="854" height="412" alt="image" src="https://github.com/user-attachments/assets/01d5e2ca-2deb-4e80-afb3-689f0ee79b28" />

[Optional trajectory with TX2-60](https://youtu.be/YPIeadBkTFI)

### Robot TX2-90 in RVIZ

<img width="635" height="415" alt="image" src="https://github.com/user-attachments/assets/c0e8b7e2-adcd-492f-abda-efbc2f3ba699" />

And the videos to the collision avoidance simulations are:
- [No collision avoidance](https://youtu.be/o8vjNBtOqbI)
- [Only Robot 2 avoids collision](https://youtu.be/hIPJAMvNdvs)
- [Both Robots do collision avoidance](https://youtu.be/d0SqE55qpI8)

You can see after timemark second 50 the collision avoidance effect in simulations.

## Discussion
To maintain an accurate track of the trajectory, we derived a path parametrization to make Ruckig (see [2]) find the optimal solution and computed filtered Acceleration and Velocity joint limits by manipulation of the time of each segment. 

Despite the work of Yamamoto in [3] using the work of Tanaka [1] as its foundations, we do not have robots with more than 6 DoF. This is the reason we proposed the second hierarchical task to recover redundancy in the robotic system.

## Conclusion
At the end of this work, we proposed the use of a Time-Optimal Trajectory Generator technique to reduce the end-effector position with respect to a set of waypoints while keeping smoothness in acceleration and velocity joint signals. Performed simulations and experiments to validate the proposed trajectory generator technique.

Also considering a safe distance to do collision avoidance and manage the redundancy grade of the robotic systems to accomplish the objectives. 

## References
[1]  K. Tanaka, “Research on a distance calculation algorithm for collision detection of a multi-fingered robot hand,” Bachelor's Thesis, Chiba University, 2018. 

[2]  L. Berscheid and T. Kroger, “Jerk-limited real-time trajectory generation with arbitrary target states,” Robotics: Science and Systems, 2021. 

[3]  K. Yamamoto, K. Nakamura, and A. Namiki, “Collision avoidance control for origami motion with multi-fingered robot hand,” in Proceedings of the 22nd SICE system integration division annual conference (SI2021), 2021.
