#!/usr/bin/env python3
import rospy
from std_msgs.msg import Int32
import random

rospy.init_node('simulator')
pub = rospy.Publisher('raw_temp', Int32, queue_size=10)
rate = rospy.Rate(10)

while not rospy.is_shutdown():
    cel = random.randint(0, 50)
    pub.publish(cel)
    rospy.loginfo("Simulated temp (in C): " + str(cel))
    rate.sleep()
