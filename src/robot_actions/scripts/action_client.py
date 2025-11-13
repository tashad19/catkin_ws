#!/usr/bin/env python3
import rospy
import actionlib
from robot_actions.msg import MoveRobotAction, MoveRobotGoal

def feedback_cb(feedback):
    rospy.loginfo("Currently robot is at " + str(feedback.curr_x) + ", " + str(feedback.curr_y))

rospy.init_node('client')
client = actionlib.SimpleActionClient('move_robot', MoveRobotAction)

rospy.loginfo("Waiting for server to start..")
client.wait_for_server()

goal = MoveRobotGoal()
goal.x = 1.0
goal.y = 2.0

client.send_goal(goal, feedback_cb=feedback_cb)
client.wait_for_result()

result = client.get_result()
rospy.loginfo("Result: " + str(result))
