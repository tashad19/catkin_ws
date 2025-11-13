#!/usr/bin/env python3
import rospy
from std_msgs.msg import Int32
from sensor_data.msg import Temperature

def callback(msg):
    cel = msg.data
    fah = (cel*1.8)+32
    temp = Temperature()
    temp.celsius = cel
    temp.fahrenheit = fah
    pub = rospy.Publisher('processed_temp', Temperature, queue_size=10)
    pub.publish(temp)

rospy.init_node('converter')
rospy.Subscriber('raw_temp', Int32, callback)
rospy.spin()
