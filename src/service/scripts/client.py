#!/usr/bin/env python3
import rospy
from service.srv import AddInts

rospy.init_node('client')
rospy.wait_for_service('add')
client = rospy.ServiceProxy('add', AddInts)

a = int(input('Enter a: '))
b = int(input('Enter b: '))
resp = client(a,b)
rospy.loginfo('Response: sum = ' + str(resp))
