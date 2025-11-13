#!/usr/bin/env python3
import rospy
from service.srv import AddInts, AddIntsResponse

def handle_add_ints(req):
    rospy.loginfo('Req received: ' + str(req.a) + ' + ' + str(req.b))
    sum = req.a + req.b
    resp = AddIntsResponse()
    resp.sum = sum
    return resp

rospy.init_node('server')
rospy.Service('add', AddInts, handle_add_ints)
rospy.loginfo('Ready to handle addition...')
rospy.spin()
