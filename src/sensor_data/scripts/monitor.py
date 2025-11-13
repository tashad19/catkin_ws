#!/usr/bin/env python3
import rospy
from sensor_data.msg import Temperature

def callback(msg):
    cel = msg.celsius
    fah = msg.fahrenheit
    rospy.loginfo("Celsius: " + str(cel) + ", Fahrenheit: " + str(fah))

rospy.init_node('monitor')
rospy.Subscriber('processed_temp', Temperature, callback)
rospy.spin()
